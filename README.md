# 🏦 Banking Application — Microservices Architecture

A fully functional **Banking Application** built with a **Microservices Architecture** using Spring Boot, Docker, and Spring Cloud. Supports user management, account creation, fund transfers, and transaction history — all routed through a centralized API Gateway.

---

## 🎥 Live Demo

https://www.loom.com/share/5ec12177f32143d18c7ee0426b9a4085

> Click the badge above to watch a live API testing demo of all microservices in action.

---

## 🏗️ Architecture

```
                        ┌─────────────────────┐
                        │    API Gateway       │
                        │    (Port: 8080)      │
                        │  Swagger UI Here     │
                        └──────────┬──────────┘
                                   │
              ┌────────────────────┼────────────────────┐
              │                    │                    │
              ▼                    ▼                    ▼
    ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
    │   User Service  │  │ Account Service │  │  Fund Transfer  │
    │   (Port: 8082)  │  │  (Port: 8081)   │  │  (Port: 8085)   │
    └────────┬────────┘  └────────┬────────┘  └────────┬────────┘
             │                    │                    │
             ▼                    ▼                    ▼
    ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
    │ Transaction Svc │  │Sequence Generator│  │ Service Registry│
    │  (Port: 8084)   │  │  (Port: 8083)   │  │ Eureka (8761)   │
    └────────┬────────┘  └────────┬────────┘  └─────────────────┘
             │                    │
             └────────┬───────────┘
                      ▼
             ┌─────────────────┐
             │   MySQL 8.0     │
             │  (Port: 3306)   │
             └─────────────────┘
```

---

## 🧩 Microservices Overview

| Service | Port | Responsibility |
|---|---|---|
| **API Gateway** | 8080 | Single entry point, routes all requests, hosts Swagger UI |
| **Service Registry** | 8761 | Eureka server — service discovery & registration |
| **User Service** | 8082 | User registration, profile management |
| **Account Service** | 8081 | Bank account creation, balance management |
| **Fund Transfer Service** | 8085 | Transfer funds between accounts |
| **Transaction Service** | 8084 | Transaction history and records |
| **Sequence Generator** | 8083 | Generates unique account/transaction numbers |

---

## ⚙️ Tech Stack

| Category | Technology |
|---|---|
| **Language** | Java 17 |
| **Framework** | Spring Boot 2.7.14 |
| **Service Discovery** | Spring Cloud Netflix Eureka |
| **API Gateway** | Spring Cloud Gateway |
| **ORM** | Spring Data JPA / Hibernate |
| **Database** | MySQL 8.0 |
| **API Documentation** | SpringDoc OpenAPI (Swagger UI) |
| **Inter-service Communication** | OpenFeign |
| **Containerization** | Docker & Docker Compose |
| **Build Tool** | Maven |

---

## 🚀 Getting Started

### Prerequisites

- Java 17+
- Maven 3.8+
- Docker & Docker Compose

### Option 1 — Run with Docker (Recommended)

```bash
# Clone the repository
git clone https://github.com/Nchandramani/Banking-Microservices.git
cd banking-microservices

# Build all services
build-all.bat        # Windows
# or
./build-all.sh       # Mac/Linux

# Start all containers
docker-compose up -d
```

All 8 containers will start automatically (MySQL, Eureka, API Gateway + 5 microservices).

### Option 2 — Run Locally

```bash
# Start services in this order:
# 1. Start MySQL locally on port 3306
# 2. Start Service Registry
cd service-registry && mvn spring-boot:run

# 3. Start API Gateway
cd api-gateway && mvn spring-boot:run

# 4. Start remaining services (any order)
cd user-service && mvn spring-boot:run
cd account-service && mvn spring-boot:run
cd sequence-generator && mvn spring-boot:run
cd fund-transfer && mvn spring-boot:run
cd transaction-service && mvn spring-boot:run
```

---

## 🌐 Access the Application

| URL | Description |
|---|---|
| `http://localhost:8080/swagger-ui.html` | Swagger UI — test all APIs |
| `http://localhost:8761` | Eureka Dashboard — view registered services |

---

## 📋 API Endpoints

### User Service
| Method | Endpoint | Description |
|---|---|---|
| POST | `/user-service/users` | Create a new user |
| GET | `/user-service/users/{userId}` | Get user by ID |
| PUT | `/user-service/users/{userId}` | Update user |

### Account Service
| Method | Endpoint | Description |
|---|---|---|
| POST | `/account-service/accounts` | Create a bank account |
| GET | `/account-service/accounts/{accountNumber}` | Get account details |

### Fund Transfer Service
| Method | Endpoint | Description |
|---|---|---|
| POST | `/fund-transfer/transfer` | Transfer funds between accounts |
| GET | `/fund-transfer/transfer/{referenceId}` | Get transfer details |

### Transaction Service
| Method | Endpoint | Description |
|---|---|---|
| GET | `/transaction-service/transactions/{accountNumber}` | Get transaction history |

---

## 🐳 Docker Architecture

All services are containerized and orchestrated with Docker Compose:

```yaml
Services:
  mysql          → Database (port 3307 external)
  service-registry → Eureka (port 8761)
  api-gateway    → Gateway (port 8080)
  user-service   → (port 8082)
  account-service → (port 8081)
  fund-transfer  → (port 8085)
  transaction-service → (port 8084)
  sequence-generator → (port 8083)
```

Services start in the correct order using Docker health checks — MySQL and Eureka must be healthy before other services start.

---

## 📁 Project Structure

```
Banking-Application/
├── docker-compose.yml
├── init.sql
├── build-all.bat
├── build-all.sh
├── api-gateway/
│   ├── Dockerfile
│   └── src/
├── service-registry/
│   ├── Dockerfile
│   └── src/
├── user-service/
│   ├── Dockerfile
│   └── src/
├── account-service/
│   ├── Dockerfile
│   └── src/
├── fund-transfer/
│   ├── Dockerfile
│   └── src/
├── transaction-service/
│   ├── Dockerfile
│   └── src/
└── sequence-generator/
    ├── Dockerfile
    └── src/
```

---

## 🔑 Key Features

- **Service Discovery** — All services auto-register with Eureka; no hardcoded URLs between services
- **Centralized Routing** — All API calls go through the API Gateway on port 8080
- **Aggregated Swagger UI** — One Swagger UI at the gateway shows APIs from all 5 microservices
- **Database per Service** — Each service has its own isolated MySQL database (microservice best practice)
- **Docker Health Checks** — Services wait for dependencies to be healthy before starting
- **OpenFeign** — Type-safe HTTP client for inter-service communication

---

📸 Screenshots
Eureka Dashboard — All Services Registered
All 6 services visible and UP in Eureka service registry
![img.png](screenshots/img.png)
Swagger UI — Aggregated API Documentation
Single Swagger UI showing APIs from all microservices via the API Gateway
![img.png](screenshots/img2.png)

## 👨‍💻 Author

Chandramani Nishad
- LinkedIn: https://www.linkedin.com/in/chandramani-nishad/
- GitHub: https://github.com/Nchandramani