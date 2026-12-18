# Smart Inventory Management System

## Project Overview
Smart Inventory Management System is a web-based application developed using Java and MySQL. It helps administrators manage products, monitor stock levels, and maintain inventory transactions efficiently.

## Technologies Used
- Java
- JSP and Servlets
- MySQL
- HTML and CSS
- JavaScript
- Apache Tomcat 10
- Maven
- Visual Studio Code

## Main Features
- User Registration and Login
- Dashboard
- Add, View, Update and Delete Products
- Stock In and Stock Out Management
- Transaction History
- Low Stock Alerts
- Product Search
- Category Filter
- Secure User Session Management

## Project Structure
- `src/main/java` – Java source files
- `src/main/webapp` – JSP pages and web resources
- `pom.xml` – Maven configuration
- `.gitignore` – Git ignored files

## Database
MySQL database: `smart_inventory`

Database connection settings should be configured using environment variables:
- `DB_URL`
- `DB_USER`
- `DB_PASSWORD`

## How to Run
1. Install Java JDK 21.
2. Install MySQL Server.
3. Install Apache Maven.
4. Configure the MySQL database.
5. Build the project using Maven:

```bash
mvn clean package
```

6. Deploy the generated WAR file to Apache Tomcat 10.
7. Start Tomcat and open the application in your browser.

## Developer
Smart Inventory Management System – Academic Mini Project

