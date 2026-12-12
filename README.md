# B4 — database normalization coursework (Domein B Level 4)

School module on normalization (0NV → 3NV), originally spreadsheets:
`Oefening 1.xlsx` (vet/pets), `Oefening 2.xlsx` (inventory/rekening),
`Eindopdracht.xlsx` (art dealer, design only), `oefening1 diagram.png`
(ERD), and the module PDF `B4 Docs normalisatie.pdf`. The duplicate
`B4.zip` was removed during modernization (byte-identical to the loose
files); `Eindopdracht .xlsx` was renamed to `Eindopdracht.xlsx`
(trailing-space typo).

## What the assignment was

Module B4 "Normaliseren" (reader: `B4 Docs normalisatie.pdf`,
prerequisite B3): learn Codd's normalization — 0NV inventory, then
1NV/2NV/3NV — with cardinalities (1:1, 1:n, N:M) and the three-level
model. `Oefening 1` normalizes a vet/pets administration (raw sheet →
Klanten/Huisdieren/Dieren/Afspraken/Procedures), `Oefening 2` an
invoice (rekening/order_regel/klant/huisdier to 3NV), and the
`Eindopdracht` normalizes an art-dealer administration
(KLANT/KUNST/KUNSTENAAR/AANKOPEN_KUNST) — assessed via the submitted
documentation and a final conversation.

## Stack after modernization

- MySQL 8.0 via `docker-compose.yml` (project `B4`, service `mysql`,
  `127.0.0.1:3306`, root/rootpassword, database `b4`)
- `schema.sql` — spreadsheet data imported as tables (prefixed per
  exercise: `o1_`, `o2_`, `eind_`), imported on first start. Oefening 1
  uses all 9 visits from the raw sheet; the source's invalid
  "31 APRIL 2019" visit date is stored as 2019-04-30. The Eindopdracht
  tables follow the workbook's 3NV design and start empty (no data rows
  in the source).
- `queries.sql` — verification joins/counts per exercise

## Run

```powershell
docker compose up -d   # from this folder; wait until healthy
docker exec -i mysql mysql -uroot -prootpassword b4 < .\queries.sql
```

## Verify

Pets join to owners/types/procedures, invoice totals compute, and the
`eind_*` design tables exist. A recorded run lives in `b4-query-log.txt`.
