# CareBridge · Appointments and clinical workflows

A Java Servlet and JSP application that connects appointment booking, doctor availability, consultations and prescriptions. JDBC connects the application to MySQL.

## Follow a request

| Layer | Start here |
| --- | --- |
| Browser | [Home page](src/main/webapp/index.html) and [patient views](src/main/webapp/patient/) |
| HTTP | [Booking servlet](src/main/java/com/carebridge/controller/BookAppointmentServlet.java) |
| Business rules | [Service classes](src/main/java/com/carebridge/service/) |
| Persistence | [Appointment DAO](src/main/java/com/carebridge/dao/AppointmentDAO.java) and [connection helper](src/main/java/com/carebridge/util/DBConnection.java) |

## Local setup

1. Import the project as a Java web application with a Jakarta Servlet-compatible Tomcat runtime. Use [web.xml](src/main/webapp/WEB-INF/web.xml) for deployment settings.
2. Prepare an isolated MySQL schema that matches the DAO queries. A complete database bootstrap script is still needed for a clean installation.
3. Set `DB_URL` to the JDBC connection URL and provide `DB_USERNAME` and `DB_PASSWORD` in the server environment. Restart Tomcat after changing them.
4. Deploy the web application with its compiled classes and [bundled libraries](src/main/webapp/WEB-INF/lib/). Open the configured context path.

## Manual walkthrough

Use synthetic records only. Check doctor availability, book an appointment as a patient, confirm that the doctor sees it, then verify that a different patient cannot see that appointment. Check cancellation and prescription visibility separately.

This is a development project. Keep real patient records out of demos, issues and screenshots.
