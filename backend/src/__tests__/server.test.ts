import request from 'supertest';
import app from '../server';

describe('Inventory API', () => {
  // Test health check endpoint
  describe('GET /health', () => {
    it('should return health status', async () => {
      const response = await request(app).get('/health');
      expect(response.status).toBe(200);
      expect(response.body.status).toBe('OK');
    });
  });

  // Test product endpoints
  describe('Product API', () => {
    const testProduct = {
      name: 'Test Product',
      description: 'A test product for unit testing',
      price: 99.99,
      quantity: 10,
      category: 'Test Category'
    };

    let createdProductId: string;

    // Test creating a product
    it('should create a new product', async () => {
      const response = await request(app)
        .post('/api/products')
        .send(testProduct);
      
      expect(response.status).toBe(201);
      expect(response.body.name).toBe(testProduct.name);
      expect(response.body.description).toBe(testProduct.description);
      expect(response.body.price).toBe(testProduct.price);
      expect(response.body.quantity).toBe(testProduct.quantity);
      expect(response.body.category).toBe(testProduct.category);
      
      createdProductId = response.body._id;
    });

    // Test getting all products
    it('should get all products', async () => {
      const response = await request(app).get('/api/products');
      expect(response.status).toBe(200);
      expect(Array.isArray(response.body.products)).toBe(true);
      expect(response.body.products.length).toBeGreaterThanOrEqual(1);
    });

    // Test getting a product by ID
    it('should get a product by ID', async () => {
      const response = await request(app).get(`/api/products/${createdProductId}`);
      expect(response.status).toBe(200);
      expect(response.body.name).toBe(testProduct.name);
    });

    // Test updating a product
    it('should update a product', async () => {
      const updatedProduct = {
        ...testProduct,
        name: 'Updated Test Product',
        price: 149.99
      };

      const response = await request(app)
        .put(`/api/products/${createdProductId}`)
        .send(updatedProduct);
      
      expect(response.status).toBe(200);
      expect(response.body.name).toBe(updatedProduct.name);
      expect(response.body.price).toBe(updatedProduct.price);
    });

    // Test searching for products
    it('should search for products', async () => {
      const response = await request(app).get('/api/products/search/Test');
      expect(response.status).toBe(200);
      expect(Array.isArray(response.body)).toBe(true);
      expect(response.body.length).toBeGreaterThanOrEqual(1);
    });

    // Test deleting a product
    it('should delete a product', async () => {
      const response = await request(app).delete(`/api/products/${createdProductId}`);
      expect(response.status).toBe(200);
      expect(response.body.message).toBe('Product deleted successfully');
    });
  });
});