# SmartCanteen

**Food Pre-Ordering and Demand Management System**

SmartCanteen is a web-based canteen ordering and demand-management application. Students and staff can view daily menus, place and pay for orders before a configurable cutoff, and collect meals using a QR code or manual order-ID verification. Canteen administrators and kitchen staff can manage menus, monitor confirmed demand, and track preparation and collection.

## Project goals

- Reduce queues through advance ordering.
- Give kitchen staff reliable, item-wise demand before meal preparation.
- Reduce overproduction and food waste.
- Provide clear order, payment, preparation, and pickup tracking.

## Technology stack

| Layer | Technology |
|---|---|
| Frontend | React, JavaScript, HTML5, CSS3 |
| Backend | Java 21, Spring Boot, REST APIs |
| Database | PostgreSQL, Spring Data JPA / Hibernate |
| Database migrations | Flyway |
| Security | Spring Security, JWT, BCrypt |
| Build | Maven Wrapper |
| API testing | Postman |
| Automated tests | JUnit, Mockito |
| Version control | Git, GitHub |

The application will use a **modular monolith** architecture. Kafka, microservices, Kubernetes, ML forecasting, delivery, and multi-branch support are outside the MVP scope.

## Core roles

- Student
- Staff
- Canteen Administrator
- Kitchen Staff
- Pickup Staff

## Key business rules

- Breakfast, lunch, and dinner are independent meal sessions.
- Each menu is associated with a service date and meal session.
- Ordering, cart modification, and cancellation close exactly two hours before the configured meal start.
- A five-minute settlement grace period is allowed only for payment attempts initiated before cutoff.
- Confirmed kitchen demand is finalized after the grace period.
- Payment is online-only in the MVP. The backend verifies payment signatures and transaction details; frontend success screens are not trusted.
- Pickup is verified using a unique QR token or manual order-ID lookup. Duplicate collection is prevented.

## Repository layout

```text
SmartCanteen/
├── backend/       # Spring Boot application
├── frontend/      # React application
├── database/      # Database-related scripts and notes
├── docs/          # Requirements, architecture and API documentation
└── README.md
```

## Development status

Currently initializing the repository and project foundation. Features will be delivered in verified milestones.

## Local development

Setup instructions will be added as the backend and frontend foundations are created. Never commit passwords, JWT secrets, payment credentials, or environment files containing secrets.
