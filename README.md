# Supéria Campus

**A Java EE school management application.**

Supéria Campus is a web-based school management application designed to simplify academic administration and provide dedicated spaces for administrators, teachers, and students.

## Features

- **Authentication:** Role-based access for administrators, teachers, and students.
- **Student Management:** Manage student information and academic records.
- **Teacher Management:** Manage teachers and their assigned subjects.
- **Course Management:** Organize and manage academic subjects.
- **Grade Management:** Enter, manage, and consult student grades.
- **Student Portal:** Allow students to access their academic information.
- **Search:** Find student records efficiently.

## Technologies

| Technology | Purpose |
|---|---|
| Java EE | Backend development |
| JSP | Dynamic web pages |
| Servlets | Request handling |
| JDBC | Database connectivity |
| MySQL | Database management |
| HTML / CSS | Frontend |
| Apache Tomcat | Application server |
| Eclipse IDE | Development environment |

## Project Structure

```text
superia-campus/
├── src/
│   └── main/
│       ├── java/
│       │   └── ma/ecole/
│       │       ├── dao/
│       │       ├── model/
│       │       ├── service/
│       │       └── web/
│       └── webapp/
│           ├── WEB-INF/
│           ├── css/
│           ├── images/
│           └── accueil.jsp
├── gestion_ecole.sql
├── .classpath
├── .project
└── .gitignore
```

## Getting Started

### Prerequisites

- Java Development Kit (JDK)
- Eclipse IDE for Enterprise Java and Web Developers
- Apache Tomcat
- MySQL Server

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/oussamalembarki/superia-campus.git
   ```

2. Import the project into Eclipse as an existing Eclipse project.

3. Create the MySQL database and import `gestion_ecole.sql`.

4. Configure the database connection in the project.

5. Configure Apache Tomcat in Eclipse.

6. Run the application on the server.

## Project Status

Under development.

---

Developed as an academic project.
