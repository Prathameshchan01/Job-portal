# JobPortal

JobPortal is a J2EE web application for connecting candidates and employers. Candidates can register, log in, search jobs, apply for openings, and track application status. Employers can register, post jobs, manage their posted jobs, view applicants, and update application statuses.

## Tech Stack

- Java
- JSP
- Servlets
- Hibernate / JPA
- PostgreSQL
- Maven
- Apache Tomcat
- HTML / CSS

## Features

- Common login page for candidates and employers
- Candidate registration and login
- Employer registration and login
- Candidate profile update
- Employer job posting
- View, edit, and delete posted jobs
- Job search by title, skills, or location
- Candidate job application system
- Duplicate application prevention
- Candidate application tracking
- Employer applicant management
- Application status update: Applied, Shortlisted, Rejected, Selected
- Basic professional UI with CSS
- JPA relationships using `@ManyToOne`

## Project Structure

```text
src/main/java/com/jobportal
├── dao
│   ├── CandidateDao.java
│   ├── EmployerDao.java
│   ├── JobDao.java
│   └── JobApplicationDao.java
├── entity
│   ├── Candidate.java
│   ├── Employer.java
│   ├── Job.java
│   └── JobApplication.java
└── servlet
    ├── CommonLoginServlet.java
    ├── RegisterServlet.java
    ├── EmployerRegisterServlet.java
    ├── PostJobServlet.java
    ├── ApplyJobServlet.java
    └── other controller servlets
```

```text
src/main/webapp
├── index.jsp
├── login.jsp
├── register.jsp
├── employer-register.jsp
├── Home.jsp
├── employer-home.jsp
├── view-job.jsp
├── my-application.jsp
├── employer-application.jsp
├── employer-jobs.jsp
├── post-job.jsp
├── edit-job.jsp
└── assets/css/style.css
```

## Database Configuration

Create a PostgreSQL database for the project.

Then update the database settings in:

```text
src/main/resources/META-INF/persistence.xml
```

Make sure to set your own:

- JDBC database URL
- PostgreSQL username
- PostgreSQL password
- Persistence unit name

Example:

```xml
<persistence-unit name="Horizon" transaction-type="RESOURCE_LOCAL">
```

The persistence unit name must match the name used in DAO classes:

```java
Persistence.createEntityManagerFactory("Horizon");
```

If you change the unit name in `persistence.xml`, update the DAO classes also.

Also update these properties according to your local PostgreSQL setup:

```xml
<property name="javax.persistence.jdbc.url" value="jdbc:postgresql://localhost:5432/YourDatabaseName"/>
<property name="javax.persistence.jdbc.user" value="your_username"/>
<property name="javax.persistence.jdbc.password" value="your_password"/>
```

## How to Run

1. Clone the repository.
2. Import the project as a Maven project in Eclipse or IntelliJ.
3. Configure Apache Tomcat.
4. Create the PostgreSQL database.
5. Update `persistence.xml` with your database credentials.
6. Clean and build the project.
7. Deploy the project on Tomcat.
8. Open the application:

```text
http://localhost:8080/Jobportal/
```

## Main User Flows

### Candidate

```text
Register
Login
Update Profile
Search Jobs
Apply for Jobs
View My Applications
Track Application Status
```

### Employer

```text
Register
Login
Post Job
View Posted Jobs
Edit Job
Delete Job
View Applicants
Update Application Status
```

## Notes

- This project uses Hibernate with PostgreSQL.
- If the entity relationships are changed, it is recommended to use a fresh database or clean old tables during development.
- Do not use production database credentials in `persistence.xml` for real-world deployments.
