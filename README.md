# Online Examination System

An Online Examination System developed using Core Java, JSP, Servlets, JDBC and MySQL. This web application allows students to register, log in, attend online exams and view their results. Admin can manage exams, questions, students and results.

## Features

### Student Module
- Student Registration and Login
- View Available Exams
- Attend Multiple Choice Questions (MCQ) Exams
- Automatic Exam Submission using Timer
- View Exam Results
- View Previous Exam History

### Admin Module
- Admin Login
- Add and Manage Exams
- Add Questions
- Edit and Delete Exams
- View Registered Students
- View All Exam Results

## Technologies Used
- Java (Core Java)
- JSP
- Jakarta Servlets
- JDBC
- MySQL
- HTML
- CSS
- Apache Tomcat 10
- Maven
- IntelliJ IDEA

## Database
Database Name: `online_exam`

Main Tables:
- users
- exams
- questions
- results

## Installation and Setup

1. Clone this repository.
2. Open the project in IntelliJ IDEA.
3. Configure MySQL database.
4. Create the `online_exam` database and required tables.
5. Configure database environment variables:
   - `DB_URL`
   - `DB_USER`
   - `DB_PASSWORD`
6. Build the project using Maven.
7. Deploy the generated WAR file to Apache Tomcat 10.
8. Start Tomcat and open the application in your browser.

## Project Status
Core features are implemented and tested locally. Online deployment is planned.

## Developer
Muskan Bharti
