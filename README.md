![CareBridge — Patient appointments & clinical workflows](.github/readme-banner.svg)

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![Jakarta Servlets](https://img.shields.io/badge/Jakarta%20Servlets-0F766E?style=for-the-badge)
![JSP](https://img.shields.io/badge/JSP-2563EB?style=for-the-badge)
![JDBC](https://img.shields.io/badge/JDBC-7C3AED?style=for-the-badge)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)

# CareBridge

A Java web application that connects patient, doctor and administrator workflows in one place. Explore appointment scheduling, consultations and prescription handling using Servlets, JSP and JDBC.

## What the project contains

| Workflow | Implementation focus |
| --- | --- |
| Patient | Registration, doctor search, availability, booking, appointments and prescriptions |
| Doctor | Schedule and availability, appointment decisions, consultations and prescriptions |
| Administrator | Users, doctors, patients and appointments |
| Shared | Authentication and role filters, notifications, password-reset flows |

## Application architecture

```mermaid
flowchart LR
  UI[HTML and JSP] --> C[Servlet controllers]
  C --> S[Service layer]
  S --> D[DAO layer]
  D --> DB[(MySQL via JDBC)]
  C --> F[Authentication and role filters]
  classDef ui fill:#DDF7F3,stroke:#087F73,color:#123D3A
  classDef backend fill:#DAEAFE,stroke:#2563EB,color:#173B70
  classDef data fill:#FAE8FF,stroke:#9333EA,color:#4C166A
  class UI ui
  class C,S,F backend
  class D,DB data
```

## Explore the code

- [Servlet controllers](src/main/java/com/carebridge/controller/)
- [Service layer](src/main/java/com/carebridge/service/)
- [DAO layer](src/main/java/com/carebridge/dao/)
- [Application views and static resources](src/main/webapp/)

## Local setup notes

Use a compatible JDK, a Jakarta Servlet-compatible application server such as Tomcat, and a local MySQL database. Inspect the database configuration and schema requirements before starting; configure your own local credentials, never commit secrets, and use synthetic patient records.

This is an educational software project; local setup and production readiness have not been independently verified.
