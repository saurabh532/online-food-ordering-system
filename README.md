# Online Food Ordering and Delivery System

[![Java](https://img.shields.io/badge/Java-JSP-orange)](https://www.oracle.com/java/) [![Database](https://img.shields.io/badge/Database-MySQL-blue)](https://www.mysql.com/) [![Server](https://img.shields.io/badge/Server-Apache%20Tomcat-red)](https://tomcat.apache.org/) ![Project](https://img.shields.io/badge/Project-Academic-green)

A web-based food ordering and restaurant management application that demonstrates the complete workflow from customer order placement to food preparation, delivery assignment and order completion.

Originally developed in **2019** as a third-year Bachelor of Engineering (Information Technology) academic project. The application was revisited in **2026** to restore the database and reconstruct the missing hotel staff workflow while retaining the original JSP-based architecture and classic interface.

## Features

| Module | Functionality |
| --- | --- |
| Customer | Registration, login, menu browsing, order placement and invoice generation |
| Administrator | Manage food items and delivery personnel (add, update and delete) |
| Hotel staff | Receive orders, accept orders, set preparation time, monitor countdown, mark food ready and assign delivery personnel |
| Delivery personnel | View assigned orders, confirm pickup and mark orders as delivered |

## Order workflow

```mermaid
flowchart TD
    A[Customer places order] --> B[Pending]
    B --> C[Hotel staff accepts order]
    C --> D[Preparing: countdown timer]
    D --> E[Staff marks food ready]
    E --> F[Assign delivery personnel]
    F --> G[Delivery personnel confirms pickup]
    G --> H[Out for delivery]
    H --> I[Delivered]
```

The preparation deadline is stored in MySQL so that the countdown persists across page refreshes. Timer expiration is a visual warning; hotel staff must explicitly mark the food as ready. Each order row is handled as an individual task.

## Technology stack

| Layer | Technology |
| --- | --- |
| Frontend | HTML, CSS, JavaScript |
| Server-side application | Java, JavaServer Pages (JSP) |
| Database access | JDBC, MySQL Connector/J |
| Database | MySQL |
| Web server / servlet container | Apache Tomcat |
| Version control | Git and GitHub |

## Project structure

```text
online-food-ordering-system/
├── web/
│   ├── images/
│   ├── META-INF/
│   ├── WEB-INF/
│   ├── index.jsp
│   ├── admin_home.jsp
│   ├── hotel_login.jsp
│   ├── delivery_login.jsp
│   └── ...                 # Remaining JSP pages
├── database/
│   ├── takeaway.sql        # Reconstructed base schema
│   └── hotel_workflow.sql  # Hotel workflow tables and trigger
├── docs/                  # Optional screenshots and documentation
├── .gitignore
└── README.md
```

## Application architecture

```mermaid
flowchart LR
    A[Web browser] --> B[Apache Tomcat]
    B --> C[JSP / Java application]
    C --> D[JDBC / Connector-J]
    D --> E[(MySQL: takeaway)]
```

## Local setup

### 1. Prerequisites

The restoration environment uses Windows, Java JDK 25, Apache Tomcat 9, MySQL 8.4 and MySQL Connector/J 8.4. Install these components and ensure MySQL is running. Git is required if cloning the repository. The project does not require Node.js, Maven or an IDE to deploy its JSP pages.

### 2. Prepare the database

Open CMD from the repository root and start the MySQL client:

```cmd
mysql -u root -p
```

At the MySQL prompt, execute the scripts using the actual absolute paths on your computer (forward slashes are convenient on Windows):

```sql
SOURCE E:/Projects/online-food-ordering-system/database/takeaway.sql;
SOURCE E:/Projects/online-food-ordering-system/database/hotel_workflow.sql;
USE takeaway;
SHOW TABLES;
```

The first script creates the seven original tables. The second creates `hotel_login` and `order_workflow` and installs a trigger that registers new order rows in the workflow. Back up any existing database before applying the scripts.

### 3. Configure the database connection

The application expects MySQL at `localhost:3306`, database `takeaway`, and the local `root` account. Set the `TAKEAWAY_DB_PASSWORD` environment variable on your computer. In CMD, for the current session:

```cmd
set "TAKEAWAY_DB_PASSWORD=YOUR_LOCAL_MYSQL_PASSWORD"
```

Replace the placeholder locally. Alternatively, define the variable in Windows User Environment Variables and open a new CMD window. Start Tomcat from a process that has this variable available.

The JSP database connections should read the password via `System.getenv("TAKEAWAY_DB_PASSWORD")`. Do not commit real passwords, local configuration files or database dumps. The original sources must be updated to use this variable before publishing.

### 4. Create local application accounts

Application accounts are separate from the MySQL connection account. The schema files should not contain actual account passwords. On a fresh database, create local administrator and hotel accounts using your own test credentials:

```sql
USE takeaway;
INSERT INTO admin_login (admin_name, password)
VALUES ('admin', 'REPLACE_WITH_LOCAL_ADMIN_PASSWORD');
INSERT INTO hotel_login (username, password)
VALUES ('hotel', 'REPLACE_WITH_LOCAL_HOTEL_PASSWORD');
```

Replace the placeholders before executing. Register a customer using the application registration page and use the administrator module to add food items and delivery personnel. Alternatively, maintain a private `database/seed.local.sql` file for local test records and exclude it from Git. These instructions assume a fresh database; do not repeat account inserts for existing usernames.

### 5. Deploy to Apache Tomcat

1. Copy the MySQL Connector/J JAR into the Tomcat `lib` directory.
2. Copy the **contents** of the repository's `web/` directory into `<TOMCAT_HOME>/webapps/takeaway/` (the JSP files must be directly inside `takeaway/`).
3. Do not copy database scripts, repository metadata or local credential files into the deployed web application.
4. From CMD, navigate to your actual Tomcat `bin` directory and start the server:

```cmd
cd /d "C:\Apache\apache-tomcat-9.0.124\bin"
catalina.bat run
```

Adjust the example installation path to match your computer. Keep the server local for demonstration purposes.

### 6. Access the application

| Module | Local URL |
| --- | --- |
| Customer | http://localhost:8080/takeaway/index.jsp |
| Administrator | http://localhost:8080/takeaway/admin_home.jsp |
| Hotel staff | http://localhost:8080/takeaway/hotel_login.jsp |
| Delivery personnel | http://localhost:8080/takeaway/delivery_login.jsp |

## Database overview

| Table | Description |
| --- | --- |
| `customer` | Customer profiles |
| `login` | Customer login details |
| `admin_login` | Administrator login details |
| `menu` | Food items and prices |
| `orders` | Ordered items, quantities, amounts and customer references |
| `delivery` | Delivery personnel profiles |
| `dlogin` | Delivery personnel login details |
| `hotel_login` | Hotel staff login details |
| `order_workflow` | Order status, preparation deadline and delivery assignment |

## Demonstration workflow

1. Log in as an administrator and add food items and delivery personnel.
2. Register or log in as a customer, browse the menu and place an order.
3. Log in as hotel staff and accept the pending order with an estimated preparation time.
4. Mark the food as ready and assign a delivery person.
5. Log in as the assigned delivery person, confirm pickup and complete delivery.
6. Refresh the relevant dashboards to verify the updated order status.

## Project scope and limitations

This repository preserves an academic application and its original technology choices. The base database schema and hotel workflow were reconstructed during restoration, not recovered verbatim from the 2019 implementation. Dashboard updates require refreshing the page, and real-time customer tracking and online payment processing are outside the current scope. The application is intended for local educational demonstration, not production deployment; legacy authentication and database handling would require modernization before public hosting.

## Author

**Saurabh Wagh**  
Bachelor of Engineering in Information Technology, Savitribai Phule Pune University  
Original academic project: 2019 | Restoration: 2026
