# Urban Farming Support System

A beginner-friendly Java Servlet + JSP + JDBC + MySQL starter web application.

## Requirements
- JDK 21
- Apache NetBeans (Maven project support)
- Apache Tomcat 10.1+
- MySQL Server and MySQL Workbench

## Setup
1. Create the database by running `database/urban_farming.sql` in MySQL Workbench.
2. Open `src/main/java/com/urbanfarming/util/DBConnection.java` and change the MySQL username/password to yours.
3. Open this folder as a Maven project in NetBeans.
4. Configure Apache Tomcat 10.1 or newer in NetBeans.
5. Clean and Build, then Run the project.
6. Open `http://localhost:8080/UrbanFarmingSupportSystem/`.

## Demo accounts
All demo accounts use password `farm123`:
- admin@farm.local / Administrator
- farmer@farm.local / Farmer
- agronomist@farm.local / Agronomist
- manager@farm.local / Farm Manager

**Important:** This classroom starter uses SHA-256 for demo password hashing. For a production system, use a password-hashing algorithm such as Argon2id or bcrypt, HTTPS, CSRF protection, validation, and stronger authorization checks.

## Current working features
- Login and logout using HttpSession
- Role-specific dashboard navigation
- Farmer plot listing and adding plots
- MySQL database connection through JDBC
- Starter database tables for crops, equipment, tasks, harvests, sales, advice, and sensor readings

The remaining modules are represented in the database and navigation so the group can implement them incrementally. IoT data is simulated by inserting readings into `sensor_readings`; no physical device is required for the classroom demo.
