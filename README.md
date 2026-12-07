# DSA Loan Service – JSP Edition

Ready-to-import Spring Boot MVC sample project for managing bank-loan enquiries and DSA follow-ups.

## Stack
Java 21, Spring Boot 3.5.9, Spring MVC, JSP, JSTL, Spring Data JPA, Hibernate, MySQL 8, Maven.

## Import and run
1. Extract the ZIP.
2. In STS: File → Import → Existing Maven Projects → select this folder.
3. In VS Code: open this folder (Java and Spring Boot extensions recommended).
4. Run `database/dsa_loan_db.sql` in MySQL Workbench.
5. Set your MySQL username/password in `src/main/resources/application.properties`.
6. Run `DsaLoanServiceApplication.java` as Spring Boot App, or `mvn spring-boot:run`.
7. Visit http://localhost:8080

JSP files are under `src/main/webapp/WEB-INF/views/`. View resolver is configured in `application.properties`.
This project uses WAR packaging because JSP support is intended for WAR deployment. The WAR is also executable with Spring Boot.

## Included
Dashboard, create/list/search/view/edit/delete leads, update status and remarks, server-side validation, six sample fictional customer records.

## Demo limitations
Educational prototype only. No real lender integration, credit bureau checks, KYC verification, e-signatures, payment collection, authentication or automated loan approval. Use fictional records only; do not store Aadhaar, PAN, bank account details or real financial documents. Add Spring Security, access controls, consent handling and audit logs before any real deployment.
