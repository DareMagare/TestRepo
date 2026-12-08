# Inventory Management API Documentation

This document provides detailed information about the Inventory Management API, which allows you to manage product inventory data.

## Table of Contents
1. [Getting Started](#getting-started)
2. [API Endpoints](#api-endpoints)
3. [Request/Response Examples](#requestresponse-examples)
4. [Error Handling](#error-handling)

## Getting Started

### Prerequisites
- Node.js v18+
- MongoDB
- Docker (optional)

### Installation
```bash
cd backend
npm install
```

### Running the API
```bash
# Development mode (with hot-reload)
npm run dev

# Production mode
npm run build
npm start
```

### Environment Variables
Create a `.env` file with:
```
PORT=3001
MONGODB_URI=mongodb://localhost:27017/inventory
```

## Design Overview

The Inventory Management API follows a three-tier architecture:

1. **Presentation Layer**: Handles HTTP requests/responses (Express routes)
2. **Application Layer**: Contains business logic and validation
3. **Data Layer**: Manages data storage and retrieval (MongoDB)

### Component Diagram
```mermaid
graph TD
    subgraph Docker Containers
        A[Frontend - Next.js] --> B[Backend - Express API]
        B --> C[(MongoDB)]
    end
    
    U[User] --> A
    A --> U
```

### API Flow Sequence (Create Product Example)
```mermaid
sequenceDiagram
    participant User
    participant Frontend
    participant API[Backend API]
    participant DB[(MongoDB)]
    
    User->>Frontend: Submit product form
    Frontend->>API: POST /api/products (with product data)
    API->>API: Validate product data
    API->>DB: Save product
    DB-->>API: Saved product document
    API-->>Frontend: 201 Created with product data
    Frontend-->>User: Display success message
```

### Test Diagram - Time Sequence
```mermaid
timeline
    title World War II: Key Events

    1939-03-08  Start: Germany invades Poland
    1945-06-01  End: Victory in Europe (Germany's surrender)

    |   |   |
    |---|---|
    | 1939 | 1941 | 1942 | 1943 |
    | 1940  | - | - | - | - |
    | 1941  | - | - | - | - |
    | 1942  | - | - | - | - |
    | 1943  | - | - | - | - |

    Event: Invasion of Poland
    Description: German forces invade Poland, triggering declarations of war.

    Event: Battle of Britain (1940)
    Description: A major aerial battle between the Royal Air Force and the Luftwaffe.

    Event: Pearl Harbor (December 7, 1941)
    Description: Japanese attack on Pearl Harbor, leading to the United States entering the war.
```

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET    | /health | API health check |
| GET    | /api/products | List products (paginated) |
| GET    | /api/products/{id} | Get product by ID |
| POST   | /api/products | Create new product |
| PUT    | /api/products/{id} | Update product |
| DELETE | /api/products/{id} | Delete product |
| GET    | /api/products/search/{query} | Search products |

## Request/Response Examples

### Create Product
**Request:**
```http
POST /api/products
Content-Type: application/json

{
  "name": "Wireless Headphones",
  "description": "Noise-cancelling wireless headphones",
  "price": 199.99,
  "quantity": 50,
  "category": "Electronics"
}
```

**Response:**
```http
HTTP/1.1 201 Created
Content-Type: application/json

{
  "_id": "64c9a8e5a88e1f001f3e5a82",
  "name": "Wireless Headphones",
  "description": "Noise-cancelling wireless headphones",
  "price": 199.99,
  "quantity": 50,
  "category": "Electronics",
  "createdAt": "2023-08-01T12:34:56.789Z",
  "updatedAt": "2023-08-01T12:34:56.789Z"
}
```

### Get Products (Paginated)
**Request:**
```http
GET /api/products?page=2&limit=5
```

**Response:**
```http
HTTP/1.1 200 OK
Content-Type: application/json

{
  "products": [
    // Array of product objects
  ],
  "pagination": {
    "page": 2,
    "limit": 5,
    "total": 23,
    "pages": 5
  }
}
```

## Error Handling
The API returns standardized error responses:

- **400 Bad Request**: Invalid input data
- **404 Not Found**: Resource not found
- **500 Internal Server Error**: Server-side error

Example error response:
```json
{
  "message": "Error message",
  "error": "Detailed error description"
}
```

## OpenAPI Specification
The full API specification is available in [openapi.yaml](openapi.yaml). You can use this file with tools like:
- [Swagger UI](https://swagger.io/tools/swagger-ui/)
- [Postman](https://www.postman.com/)
- [Redoc](https://redoc.ly/)