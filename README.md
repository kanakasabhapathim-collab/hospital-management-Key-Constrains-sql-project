📌 Project Overview

This project demonstrates the implementation of important SQL database concepts using a Hospital Management System.

The project focuses on database keys, relationships, constraints, referential integrity, and employee hierarchy.

🛠️ Technologies Used

- PostgreSQL
- SQL
- GitHub

📚 SQL Concepts Covered

1. Primary Key

- Created tables using primary keys.
- Tested duplicate primary key values.
- Tested NULL values.
- Observed primary key constraint violations.

2. Foreign Key

- Created relationships between departments and doctors.
- Tested insertion of doctors with non-existing departments.
- Tested deletion of departments referenced by doctors.
- Demonstrated referential integrity.

3. Composite Key

- Created a composite key using:
  - patient_id
  - doctor_id
  - appointment_date
- Tested duplicate combinations.
- Tested the same patient with different doctors.
- Tested the same doctor with different patients.

4. Unique Key

- Applied UNIQUE constraints to phone numbers and email addresses.
- Tested duplicate phone numbers.
- Tested duplicate email addresses.

5. Candidate Key

Identified possible candidate keys and selected one as the primary key.

Other candidate keys were classified as alternate keys.

6. Alternate Key

Implemented alternate keys using UNIQUE constraints and tested duplicate values.

7. Super Key

Identified possible super keys and determined which combinations were minimal.

The minimal super keys were then classified as candidate keys.

8. Natural Key

Compared "policy_number" with "insurance_id" to understand the difference between natural and surrogate keys.

9. Surrogate Key

Implemented an automatically generated "record_id" as the primary key.

Multiple records could be created for the same patient while maintaining unique record IDs.

10. Multiple Foreign Keys

Created relationships between:

- Patients
- Doctors
- Rooms
- Admissions

Tested invalid patient, doctor, and room references.

11. Composite Foreign Key

Created a composite primary key in "doctor_schedule" and used the same combination as a composite foreign key in "appointments".

12. Self-Referencing Foreign Key

Created an employee hierarchy using a self-referencing foreign key.

Employees can report to other employees, while invalid manager IDs are rejected.

🎯 Key Learning Outcomes

Through this project, I learned how to:

- Design relational database tables
- Create primary and foreign keys
- Use composite keys
- Implement UNIQUE constraints
- Identify candidate and alternate keys
- Understand super keys
- Differentiate natural and surrogate keys
- Maintain referential integrity
- Create multiple foreign-key relationships
- Implement composite foreign keys
- Create self-referencing relationships
- Test database constraints using valid and invalid data

📂 Project Files

File| Description
"Keys_test.sql"| Complete SQL implementation and test queries

👨‍💻 Author

Kanakasabhapathi

Data Analytics Learner
