# Gym Management System Database

## Overview

Gym Management System Database is a relational database system designed to support core gym business operations, including membership management, trainer scheduling, attendance tracking, and transaction recording.

This project was developed as part of an Oracle Database certification final project using Oracle APEX and SQL/PLSQL. The repository has been refactored into a modular structure to reflect better database engineering practices.

The system focuses on data integrity, normalization, and database-level business logic implementation.

---

## System Features

- 9 relational entities with normalized structure
- Primary Key and Foreign Key constraints
- Check constraints for status validation
- Relational integrity enforcement
- Analytical queries using JOIN & GROUP BY
- View for membership expiration tracking
- Sequence for auto-generated primary keys
- PL/SQL Procedure for new member registration
- PL/SQL Function to determine membership status
- Trigger for automatic default schedule status

---

## Database Design Process

The database was designed in a structured workflow:
1. Logical ERD design using Oracle SQL Data Modeler
2. Conversion to relational model
3. Definition of PK, FK, and constraints
4. Implementation in Oracle APEX
5. Advanced SQL & PL/SQL enhancement

Design artifacts are available in the `docs/` folder:
- Logical ERD
- Relational Model
- Final Project Report
- Presentation Slides

---

## ERD Preview

### Logical Model
<p align="center">
  <img src="docs/erd-logical-model.png" width="800"/>
</p>

### Relational Model
<p align="center">
  <img src="docs/relational-model.png" width="800"/>
</p>

---

## Database Entities

- MEMBER
- MEMBERSHIP
- MEMBERSHIP_PLAN
- TRAINER
- TRAINER_SALARY_HISTORY
- SCHEDULE
- ATTENDANCE
- TRANSACTIONS
- PAYMENT_METHOD

---

## Technical Implementation

### Relational Design
- Logical model → Relational model transformation
- Normalization applied (up to Third Normal Form)
- Explicit PK & FK relationships
- Check constraints for controlled attributes (e.g., schedule status)
- Referential integrity enforcement

### Advanced SQL & PL/SQL
- Complex JOIN queries
- Aggregation using GROUP BY
- Custom Views for derived business insights
- Sequences for auto-generated IDs
- Stored Procedure for automated member registration
- Function for membership active/expired status
- Trigger for default schedule status

---

## Repository Structure

```
gym-management-system-database/
│
├── advanced/
│   ├── functions.sql
│   ├── procedures.sql
│   ├── queries.sql
│   └── triggers.sql
│
├── ddl/
│   └── gym_schema.ddl
│
├── dml/
│   ├── insert_initial_data.sql
│   ├── insert_schedule_6months.sql
│   ├── insert_attendance_6months_1.sql
│   └── insert_attendance_6months_2.sql
│
├── docs/
│   ├── erd-logical-model.png
│   ├── relational-model.png
│   ├── project-report.pdf
│   └── presentation-slides.pdf
│
└── README.md
```

Note: File names in this repository have been refactored for better modularization and clarity compared to the original academic submission.

---

## How to Run

1. Execute `ddl/gym_schema.ddl` to create tables and constraints.
2. Run `dml/insert_initial_data.sql` to insert base data.
3. Execute schedule and attendance scripts:
   - `insert_schedule_6months.sql`
   - `insert_attendance_6months_1.sql`
   - `insert_attendance_6months_2.sql`
4. Execute advanced SQL/PLSQL scripts inside the `advanced/` folder.

All scripts are intended to be executed within Oracle APEX SQL Scripts or Oracle SQL Developer.

---

## Purpose

This project demonstrates:
- Structured relational database design
- Practical normalization implementation
- Database-level business logic using PL/SQL
- Data integrity enforcement using constraints & triggers
- Modular SQL script organization
- End-to-end database system implementation

---

## Tech Stack

- Oracle APEX
- Oracle SQL Developer
- Oracle SQL Data Modeler
- SQL
- PL/SQL

---

👤 Authors

Mario Suryowisnu Wicaksono | Jason Evan Hendarko | Felix Jackquin Kwok Kenzi

**LinkedIn:**
- www.linkedin.com/in/marioswicaksono
- www.linkedin.com/in/jason-evan-hendarko
- www.linkedin.com/in/felix-jackquin-kwok-kenzi-71a927261/