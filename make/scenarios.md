# Make scenarios

## 1. Approved Content Dispatcher

Trigger: signed webhook from Vercel.

Flow:

1. Verify signature and idempotency.
2. Check `dry_run`.
3. Route by platform and format.
4. Fetch public asset URL.
5. Publish through verified module.
6. Return external ID.
7. Call completion webhook.
8. On failure, call failure webhook.

## 2. Metrics Collector

- Run at bounded intervals.
- Fetch insights for owned content only.
- Normalize keys.
- Send snapshot.
- Do not overwrite historic snapshots.

## 3. Drive Asset Intake

- Watch approved intake folder.
- Create asset record.
- Do not transcribe client files automatically.
- Notify editor.

## 4. Weekly Report

- Trigger Friday after metric collection.
- Request report.
- Update Notion.
- Email Mateo.
- Never publish externally.

## Required safeguards

- Separate development and production connections.
- Restrict scenario editing.
- Store no passwords in notes.
- Use connection objects.
- Enable error handlers.
- Cap retries.
- Add kill switch.
