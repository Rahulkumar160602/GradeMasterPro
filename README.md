📘 GradeMasterPro

GradeMasterPro is a student grade management system built using Jakarta EE (Servlets & JSP), Hibernate ORM, MySQL, and Tomcat.
It provides teachers and administrators with tools to manage students, record subject-wise grades, generate reports, and analyze performance.

✨ Features

✅ User Authentication & Roles

Teacher login → Add/view grades

Admin login → Full student management

✅ Student Management

Add/update/delete student details

Maintain subject-wise grades

Track grade history

✅ Grading System

Calculate class averages

Identify top-performing students

Real-time GPA calculation

✅ Audit Logging

Every student/grade operation is recorded (who did what & when).

✅ Reports & Visualization

Export grades to Excel/PDF

Generate charts (using JFreeChart)

Email notifications (using JavaMail API)

✅ Search & Filter

Search students by ID, name, or subject

Filter top scorers

🛠️ Tech Stack
Layer	Tools & Frameworks
Frontend	JSP, HTML5, CSS3, Bootstrap
Backend	Jakarta Servlet API, JSP, Hibernate ORM
Database	MySQL
Server	Apache Tomcat 10
Build Tool	Maven
Other Tools	JavaMail API, JFreeChart, Apache POI (Excel), iText (PDF)
⚙️ Project Architecture

3-Layered Architecture

UI Layer – JSP pages (login, student list, grade forms, reports)

Service Layer – Business logic (StudentService, GradeService, AuditService)

Persistence Layer – Hibernate + DAO classes for DB access

📂 Project Structure
GradeMasterPro/
│── src/main/java/com/grademasterpro/
│   ├── model/        # Student, Grade, Audit entities
│   ├── dao/          # DAO classes for DB operations
│   ├── service/      # Business logic (StudentService, etc.)
│   ├── servlet/      # Controllers (StudentServlet, LoginServlet, etc.)
│
│── src/main/webapp/
│   ├── index.jsp     # Homepage with class average
│   ├── login.jsp     # User login page
│   ├── students.jsp  # Student management UI
│   ├── grades.jsp    # Add/view grades
│
│── pom.xml           # Maven dependencies

🚀 How to Run

Clone the repository:

git clone https://github.com/your-username/GradeMasterPro.git


Import into Eclipse/IntelliJ as a Maven project.

Configure MySQL database:

CREATE DATABASE grademasterpro;


Update hibernate.cfg.xml with DB credentials.

Run on Apache Tomcat 10.

Visit:

http://localhost:8080/GradeMasterPro

📊 Future Enhancements

REST API for mobile integration

AI-based performance prediction

More export formats (CSV, JSON)

Multi-language support

👨‍💻 Author

Rahul Kumar

GitHub: your-username

LinkedIn: (add if you want)

📜 License

This project is licensed under the MIT License – you’re free to use, modify, and distribute.
