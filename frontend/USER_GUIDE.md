# Inventory Management System - User Guide

## Table of Contents
1. [Accessing the Application](#accessing-the-application)
2. [User Interface Overview](#user-interface-overview)
3. [Viewing Products](#viewing-products)
4. [Searching Products](#searching-products)
5. [Adding Products](#adding-products)
6. [Deleting Products](#deleting-products)
7. [Understanding Error Messages](#understanding-error-messages)

## Accessing the Application
1. Start the application by running:
   ```bash
   docker-compose up
   ```
2. Open your web browser
3. Navigate to `http://localhost:3000`
4. The application will load showing the product dashboard

## User Interface Overview
The application interface consists of:
- **Header**: Application title and tagline
- **Search Bar**: At the top for searching products
- **Add Product Form**: Below the search bar for creating new products
- **Product Grid**: Displays products in card format
- **Footer**: Copyright information

## Viewing Products
1. The main dashboard shows all products in a grid layout
2. Each product card displays:
   - Product name
   - Description
   - Price
   - Quantity
   - Category
3. Products are automatically loaded when you access the application

## Searching Products
1. Type any search term in the search bar at the top
2. The system will search across:
   - Product names
   - Descriptions
   - Categories
3. Search results appear instantly as you type
4. To clear search results, delete the search term

## Adding Products
1. Fill out the "Add New Product" form:
   - **Name**: Product name (required)
   - **Category**: Product category (required)
   - **Price**: Product price (must be positive number)
   - **Quantity**: Stock quantity (must be positive integer)
   - **Description**: Detailed product description (required)
2. Click "Add Product" to submit
3. The new product will appear at the top of the product grid

## Deleting Products
1. Locate the product you want to delete
2. Click the "Delete" button at the bottom of the product card
3. The product will be immediately removed from the list
4. There is no confirmation dialog - deleted products cannot be recovered

## Understanding Error Messages
If errors occur, they appear in a red box above the product grid:
- **Validation Errors**: Appear when form inputs are invalid
- **API Errors**: Appear when backend operations fail
- **Network Errors**: Appear when the frontend can't connect to backend

Example error message:
```
Error: Failed to create product
```

## Troubleshooting
If you encounter issues:
1. Check the browser console for detailed errors
2. Verify the backend service is running at `http://localhost:3001`
3. Ensure all form fields are filled correctly when adding products
4. Check network connectivity if API errors persist