
# BookMyShow – Data Modeling Assignment

This repository contains the solution for the **BookMyShow Data Modeling Assignment**.  
The objective is to design a normalized relational database schema and write SQL queries
to support listing movie shows for a given theatre and date.

---

## 📌 Problem Statement

BookMyShow is a ticketing platform where users can view and book movie tickets.
For a selected theatre, the platform shows movies running for the next 7 days.
When a user selects a date, all shows running in that theatre along with their
show timings are displayed.

---

## 📂 Repository Structure

```
.
├── bookmyshow_schema.sql
└── README.md
```

---

## 🧱 Entities & Tables

### 1. Theatre
Represents a physical cinema location.

- `theatre_id` (PK)
- `name`
- `city`

### 2. Movie
Represents a movie that can be screened in theatres.

- `movie_id` (PK)
- `title`
- `language`
- `duration_minutes`

### 3. Show Schedule
Represents a specific movie screening in a theatre.

- `show_id` (PK)
- `theatre_id` (FK → theatre)
- `movie_id` (FK → movie)
- `show_date`
- `show_time`

---

## 🧮 Normalization

The database schema follows:

- **1NF** – All attributes contain atomic values  
- **2NF** – No partial dependency on composite keys  
- **3NF** – No transitive dependency between non-key attributes  
- **BCNF** – All determinants are candidate keys  

---

## 🛠️ SQL Script Details

The file `bookmyshow_schema.sql` contains:

- `CREATE TABLE` statements with constraints
- Sample `INSERT` statements
- Query to list all shows for a given theatre and date (P2)
- Fully executable on **MySQL**

---

## ▶️ How to Run

1. Open MySQL client or MySQL Workbench
2. Select your database
3. Run:

```sql
SOURCE bookmyshow_schema.sql;
```

---

## 🔍 Sample Query (P2)

Lists all shows running in a given theatre on a given date along with timings:

```sql
SELECT
    m.title AS movie_name,
    s.show_time
FROM show_schedule s
JOIN movie m ON s.movie_id = m.movie_id
JOIN theatre t ON s.theatre_id = t.theatre_id
WHERE t.theatre_id = 1
  AND s.show_date = '2026-01-20'
ORDER BY s.show_time;
```

---

## ✅ Conclusion

This schema cleanly models theatres, movies, and show schedules while adhering
to database normalization standards. It is scalable and can be extended to include
seat allocation, bookings, pricing, and users in the future.

---

**Author:** Atul Mishra 
**Database:** MySQL
