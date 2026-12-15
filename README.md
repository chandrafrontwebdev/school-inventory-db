# School Room Inventory Database

A MySQL database design for managing school room inventory, replacing manual/spreadsheet records that are prone to redundancy and hard to track when items move between rooms.

## Background

School inventory is spread across many rooms — furniture, electronics, and supplies — each recorded with its procurement year, quantity, and physical condition (good/damaged). Manual record-keeping makes it difficult to track item locations, update condition status, and produce per-room inventory reports. This project designs a normalized database structure (1NF–3NF) as the foundation of a centralized inventory system.

## Database Features

- Item master data by category, name, brand, and unit
- Item placement per room with procurement year, quantity, and condition
- A person in charge assigned to every room
- Item transfer history between rooms
- Ready-to-use report queries: inventory per room, per-room summary, damaged items, totals by category, item search, and transfer history

## Table Structure

| Table | Purpose |
|---|---|
| `penanggung_jawab` | Room supervisors (person in charge) |
| `ruangan` | Rooms and their assigned supervisor |
| `barang` | Item master data (category, name, brand, unit) |
| `inventaris_ruangan` | Item placement in a room: year, quantity, condition |
| `mutasi` | Item transfer history between rooms |
| `users` | System user accounts (admin/staff) |

Main relationships: one room has many inventory rows; one item can be placed in many rooms; each transfer records the source and destination room of one inventory row.

## How to Use

1. Import `schema.sql` to create the `db_inventaris_sekolah` database and all tables.
2. Import `seed.sql` for sample data (3 rooms: Principal's Office, Administration Office, Teachers' Room).
3. Run the queries in `queries.sql` for inventory reports.

```bash
mysql -u root -p < schema.sql
mysql -u root -p < seed.sql
mysql -u root -p < queries.sql
```

You can also import through phpMyAdmin (XAMPP/Laragon): create the database, then use the Import tab for each file in order.

## Tech Stack

- MySQL / MariaDB (InnoDB, utf8mb4)
- Design: ERD, LRS, normalization 1NF–3NF

## Data Notes

Sample data is adapted from a real school room inventory report. Supervisor names and employee IDs are replaced with placeholders for privacy; item names are cleaned up from typos in the source document (e.g. "Eletronik" → "Elektronik", "Sounsistem" → "Sound System").
