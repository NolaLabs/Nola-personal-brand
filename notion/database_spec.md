# Notion database specification

## Content Pipeline

Properties:

- Name — title.
- Supabase ID — text.
- Status — select.
- Platform — multi-select.
- Format — select.
- Pillar — select.
- Publish Date — date.
- Score — number.
- Confidentiality Risk — number.
- Evidence Ready — checkbox.
- Mateo Approved — checkbox.
- Final Copy — text.
- Asset URL — URL.
- Experiment — relation.
- Last Sync — date.

## Idea Inbox

- Idea — title.
- Observation — text.
- Source Type — select.
- Source Link — URL.
- Pillar — select.
- Audience — multi-select.
- Score — number.
- Risk — number.
- Selected — checkbox.
- Supabase ID — text.

## Evidence Cards

- Claim — title.
- Classification — select.
- Metric Value — number.
- Unit — text.
- Period — text.
- Method — text.
- Limitations — text.
- Reidentification Risk — number.
- Public Use Approved — checkbox.
- Approved By — person.
- Approval Date — date.
- Supabase ID — text.

## Experiments

- Name — title.
- Hypothesis — text.
- Variable — text.
- Control — text.
- Variant — text.
- Primary Metric — select.
- Status — select.
- Decision — text.
- Supabase ID — text.
