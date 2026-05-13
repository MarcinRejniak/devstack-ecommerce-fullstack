# 🛒 DevStack Shop - Full Stack E-commerce Platform

[![Java](https://img.shields.io/badge/Java-25%2B-orange.svg)](https://www.oracle.com/java/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-4.0.3-brightgreen.svg)](https://spring.io/projects/spring-boot)
[![Angular](https://img.shields.io/badge/Angular-21.2.0-red.svg)](https://angular.io/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-blue.svg)](https://www.mysql.com/)
[![Docker](https://img.shields.io/badge/Docker-Orchestrated-blue.svg)](https://www.docker.com/)

A modern, high-performance e-commerce platform built using a **Monorepo architecture**. This project serves as a technical showcase of modern reactive programming, high-performance backend architecture, and robust frontend state management, all orchestrated via **Docker Compose**.

---

## 📂 Monorepo Structure

The project is organized into logical modules to manage the entire stack from a single repository:

*   **`01-backend/`** – RESTful API built with Spring Boot 4 and Java 25.
*   **`02-frontend/`** – Modern Angular 21 UI leveraging **Signals** for state management.
*   **`03-db-scripts/`** – SQL initialization scripts automatically loaded by Docker.
*   **`docker-compose.yml`** – The orchestration layer to spin up the entire environment.

**Note:** History of previous commits can be found in legacy repositories:
* [Legacy Backend](https://github.com/MarcinRejniak/e-commerce-spring-boot)
* [Legacy Frontend](https://github.com/MarcinRejniak/e-commerce-angular)

---

## 📸 App Preview

A visual walkthrough of the core features and user experience of the DevStack Shop platform.

### 📦 Dynamic Product Catalog
The application leverages high-performance **server-side pagination (Spring Boot 4)** to ensure seamless browsing of thousands of products with minimal network overhead and optimized database queries.

| First 10 products | Second page of products |
|---|---|
| ![First 10 products](assets/screenshots/img.png) | ![Second page of products](assets/screenshots/img_1.png) |

---

### 🔍 Smart Search & Filtering
Fast and efficient keyword-based discovery. The backend is optimized to handle dynamic search queries, allowing users to find specific technologies or topics (e.g., "Python") instantly.

![Searching by keyword](assets/screenshots/img_8.png)
*Keyword-based product filtering with real-time UI updates.*

---

### 📖 Product Deep-Dive
Each product features a dedicated detail page where data is fetched asynchronously using **Angular 21's modern routing**, providing an instantaneous and responsive user experience.

![Java Book's details page](assets/screenshots/img_2.png)
*Detail view with dynamic data fetching and clean UI architecture.*

---

### 🌍 Dynamic Geographic Data Integration
A core technical highlight: The application reactively fetches and synchronizes country and state data from external APIs.
* **Reactive Sync:** Selecting a country automatically triggers a filtered fetch for corresponding states.
* **Defensive Mapping:** The **Java 21** backend ensures stability by handling polymorphic responses from third-party geographic services.

| Country Selection | Dynamic State Loading |
|---|---|
| ![Country list](assets/screenshots/img_6.png) | ![State list](assets/screenshots/img_7.png) |

---

### 🛒 Reactive Shopping Experience (Signals-Driven)
Cart management is powered entirely by **Angular Signals**, eliminating the need for manual change detection or heavy RxJS subscriptions. This ensures 100% data consistency across the UI in real-time.

| Cart Details | Cart Summary |
|---|---|
| ![Cart details](assets/screenshots/img_3.png) | ![Cart summary](assets/screenshots/img_5.png) |

---

### 🛡️ Frontend Validation & UX
The checkout flow features a robust **Angular-side validation system**. By leveraging **Angular 21's Reactive Forms**, the application provides immediate visual feedback, ensuring a seamless user experience and preventing the submission of incomplete data.

![Invalid data form](assets/screenshots/img_4.png)
*Real-time error handling and feedback powered by custom DevStackValidators.*

---

### 🛡️ Secure Authentication & OAuth2
The checkout flow is protected by **Auth0**, providing a robust and secure **OAuth2** authentication layer. This integration ensures that user identities are managed safely, utilizing modern security protocols for a professional-grade e-commerce experience.

![Auth0 Login Integration](assets/screenshots/img_9.png)
*Auth0-powered login flow for secure user authentication.*

---

## 🌟 Key Features

* **Dynamic Geographic Data:** Full integration with external REST APIs (Altoal) to fetch countries and states dynamically.
* **Advanced Checkout System:** * Address synchronization (Shipping to Billing) with Signal-based state management.
    * Real-time validation and error handling.
* **Reactive State Management:** Utilizing **Angular Signals** for the shopping cart and UI state, replacing traditional RxJS Subjects for better performance and readability.
* **Robust Backend:** * RESTful API with Spring Boot.
    * Data persistence using Spring Data JPA & Hibernate.
    * Pagination, filtering, and searching capabilities.
* **Custom Validation:** Implemented proprietary validators (e.g., `notOnlyWhitespace`) to ensure high-quality user data.

---

## 🛠 Tech Stack

### Backend
- **Core:** Java 25+, Spring Boot 4.0.3
- **Data:** Spring Data JPA, Hibernate, MySQL
- **Security:** OAuth2 (Auth0 Integration), JWT
- **Infrastructure:** Docker, Maven, Lombok

### Frontend
- **Core:** Angular 21.2.0, TypeScript
- **Server:** Nginx (Multi-stage Docker build)
- **State:** Angular Signals (Modern reactive approach)
- **Styling:** CSS3 (Custom Variables), Bootstrap 5, FontAwesome

---

## 🚀 How to Run the Application

### 📋 Prerequisites
* **Docker** and **Docker Compose** installed.

### ⚙️ 1. Configuration
Create a `.env` file in the **root directory**:

```env
# Database Configuration
DB_NAME=full-stack-ecommerce
DB_USER=springstudent
DB_PASSWORD=springstudent
DB_ROOT_PASSWORD=root
```
### 🏃️ 2. Launching

docker-compose up -d --build

Note: If the backend fails to connect on the first run while the DB is initializing, use: docker-compose restart backend.

### 🌐 3. Access

Frontend UI: http://localhost:4200

Backend API: http://localhost:8081/api

### 🛑 4. Stopping

docker-compose down