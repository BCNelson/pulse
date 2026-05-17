// Package workflows defines the DBOS durable workflows that drive
// background work in Pulse. It wires together:
//
//   - notification.fanout — invoked per dbos_outbox row. Two steps:
//     ResolveRecipients (read) and WriteAndNotify (writes notifications
//     rows + emits pg_notify). DBOS checkpoints each step so a crash
//     mid-fanout resumes from the last completed step on restart.
//
//   - retention.sweep — scheduled daily by DBOS via ApplySchedules.
//     One step wraps retention.Service.Sweep.
//
// RegisterAll attaches both workflows + their queues + the retention
// schedule to a DBOSContext and returns a Dispatcher that the outbox
// drainer uses to start workflows by name.
//
// Workflow versioning: changing the number or order of steps in any
// workflow here requires bumping dbos.Config.ApplicationVersion in
// cmd/api/main.go to avoid replay corruption of in-flight workflows.
package workflows

import (
	"context"
	"encoding/json"
	"fmt"

	"github.com/dbos-inc/dbos-transact-golang/dbos"

	"github.com/bcnelson/pulse/services/api/internal/notification"
	"github.com/bcnelson/pulse/services/api/internal/retention"
)

// Queue + schedule names. Workflow names are owned by the domain
// packages (notification.FanoutWorkflowName, retention.WorkflowName).
const (
	NotificationsQueue = "notifications"
	RetentionQueue     = "retention"

	// RetentionCron fires at 03:00:00 UTC every day. DBOS uses 6-field
	// cron (seconds | minute | hour | day-of-month | month | day-of-week).
	// UTC explicit so dev TZ drift doesn't shift the sweep window.
	RetentionCron     = "0 0 3 * * *"
	RetentionTimezone = "UTC"
)

// Services bundles the domain services workflows depend on.
type Services struct {
	Notif     *notification.Service
	Retention *retention.Service
}

// Registered is what RegisterAll returns: a Dispatcher that satisfies
// outbox.Dispatcher and the workflow functions themselves (for tests that
// want to RunWorkflow directly without going through the outbox).
type Registered struct {
	Dispatcher       *Dispatcher
	NotificationWF   dbos.Workflow[notification.FanoutPayload, bool]
	RetentionSweepWF dbos.ScheduledWorkflowFunc
}

// RegisterAll wires every workflow, queue, and schedule into dctx.
// Always call before dbos.Launch; safe to call when --mode=api so producers
// can name workflows even on a process that never executes them.
func RegisterAll(dctx dbos.DBOSContext, svc Services) (*Registered, error) {
	if svc.Notif == nil {
		return nil, fmt.Errorf("workflows: Notif service is required")
	}
	if svc.Retention == nil {
		return nil, fmt.Errorf("workflows: Retention service is required")
	}

	notifSvc := svc.Notif
	retSvc := svc.Retention

	notificationFanout := func(ctx dbos.DBOSContext, p notification.FanoutPayload) (bool, error) {
		srcID, actorID, err := notifSvc.ParseFanoutIDs(p)
		if err != nil {
			return false, err
		}
		recipients, err := dbos.RunAsStep(ctx, func(stepCtx context.Context) ([]notification.Recipient, error) {
			return notifSvc.ResolveRecipients(stepCtx, p, srcID, actorID)
		}, dbos.WithStepName("resolveRecipients"))
		if err != nil {
			return false, fmt.Errorf("resolve recipients: %w", err)
		}
		_, err = dbos.RunAsStep(ctx, func(stepCtx context.Context) (bool, error) {
			return true, notifSvc.WriteAndNotify(stepCtx, p.SourceType, srcID, recipients)
		}, dbos.WithStepName("writeAndNotify"))
		if err != nil {
			return false, fmt.Errorf("write and notify: %w", err)
		}
		return true, nil
	}

	retentionSweep := func(ctx dbos.DBOSContext, _ dbos.ScheduledWorkflowInput) (any, error) {
		return dbos.RunAsStep(ctx, func(stepCtx context.Context) (*retention.SweepResult, error) {
			return retSvc.Sweep(stepCtx)
		}, dbos.WithStepName("sweep"))
	}

	dbos.NewWorkflowQueue(dctx, NotificationsQueue, dbos.WithGlobalConcurrency(8))
	dbos.NewWorkflowQueue(dctx, RetentionQueue, dbos.WithGlobalConcurrency(1))

	dbos.RegisterWorkflow(dctx, notificationFanout,
		dbos.WithWorkflowName(notification.FanoutWorkflowName))
	dbos.RegisterWorkflow(dctx, retentionSweep,
		dbos.WithWorkflowName(retention.WorkflowName))

	if err := dbos.ApplySchedules(dctx, []dbos.ApplySchedulesRequest{{
		ScheduleName: retention.WorkflowName,
		WorkflowFn:   retentionSweep,
		Schedule:     RetentionCron,
		CronTimezone: RetentionTimezone,
		QueueName:    RetentionQueue,
	}}); err != nil {
		return nil, fmt.Errorf("apply schedules: %w", err)
	}

	return &Registered{
		Dispatcher: &Dispatcher{
			dctx:           dctx,
			notificationWF: notificationFanout,
		},
		NotificationWF:   notificationFanout,
		RetentionSweepWF: retentionSweep,
	}, nil
}

// Dispatcher routes outbox rows to the correct DBOS workflow. Satisfies
// outbox.Dispatcher.
type Dispatcher struct {
	dctx           dbos.DBOSContext
	notificationWF dbos.Workflow[notification.FanoutPayload, bool]
}

// Dispatch starts the workflow named workflowName with input. workflowID
// is passed via WithWorkflowID so DBOS dedupes a re-enqueue after a
// drainer crash between RunWorkflow and the outbox DELETE.
func (d *Dispatcher) Dispatch(ctx context.Context, workflowName, workflowID string, input json.RawMessage) error {
	dctx := dbos.From(d.dctx, ctx)
	switch workflowName {
	case notification.FanoutWorkflowName:
		var p notification.FanoutPayload
		if err := json.Unmarshal(input, &p); err != nil {
			return fmt.Errorf("unmarshal %s payload: %w", workflowName, err)
		}
		_, err := dbos.RunWorkflow(dctx, d.notificationWF, p,
			dbos.WithWorkflowID(workflowID),
			dbos.WithQueue(NotificationsQueue))
		return err
	default:
		return fmt.Errorf("workflows: no dispatcher for workflow %q", workflowName)
	}
}
