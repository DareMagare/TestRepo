import express, { Express, Request, Response } from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import mongoose from 'mongoose';

// Load environment variables
dotenv.config();

// Create Express app
const app: Express = express();
const port = process.env.PORT || 3001;

// Middleware
app.use(cors());
app.use(express.json());

// MongoDB connection
const mongoURI = process.env.MONGODB_URI || 'mongodb://localhost:27017/inventory';
mongoose.connect(mongoURI)
  .then(() => console.log('Connected to MongoDB'))
  .catch((err) => console.error('MongoDB connection error:', err));

// Product Schema
interface IProduct {
  name: string;
  description: string;
  price: number;
  quantity: number;
  category: string;
  createdAt?: Date;
  updatedAt?: Date;
}

const productSchema = new mongoose.Schema<IProduct>({
  name: { type: String, required: true, trim: true },
  description: { type: String, required: true, trim: true },
  price: { type: Number, required: true, min: 0 },
  quantity: { type: Number, required: true, min: 0 },
  category: { type: String, required: true, trim: true }
}, {
  timestamps: true
});

const Product = mongoose.model<IProduct>('Product', productSchema);

// Validation helper function
const validateProduct = (product: any): string | null => {
  if (!product.name || product.name.trim() === '') {
    return 'Product name is required';
  }
  if (!product.description || product.description.trim() === '') {
    return 'Product description is required';
  }
  if (product.price === undefined || product.price < 0) {
    return 'Product price must be a non-negative number';
  }
  if (product.quantity === undefined || product.quantity < 0) {
    return 'Product quantity must be a non-negative number';
  }
  if (!product.category || product.category.trim() === '') {
    return 'Product category is required';
  }
  return null;
};

// Routes
// Get all products
app.get('/api/products', async (req: Request, res: Response): Promise<Response> => {
  try {
    const page = parseInt(req.query.page as string) || 1;
    const limit = parseInt(req.query.limit as string) || 10;
    const skip = (page - 1) * limit;
    
    const products = await Product.find()
      .skip(skip)
      .limit(limit)
      .sort({ createdAt: -1 });
    
    const total = await Product.countDocuments();
    
    return res.json({
      products,
      pagination: {
        page,
        limit,
        total,
        pages: Math.ceil(total / limit)
      }
    });
  } catch (err) {
    console.error('Error fetching products:', err);
    return res.status(500).json({ message: 'Error fetching products', error: err instanceof Error ? err.message : 'Unknown error' });
  }
});

// Get product by ID
app.get('/api/products/:id', async (req: Request, res: Response): Promise<Response> => {
  try {
    const product = await Product.findById(req.params.id);
    if (!product) {
      return res.status(404).json({ message: 'Product not found' });
    }
    return res.json(product);
  } catch (err) {
    console.error('Error fetching product:', err);
    return res.status(500).json({ message: 'Error fetching product', error: err instanceof Error ? err.message : 'Unknown error' });
  }
});

// Create new product
app.post('/api/products', async (req: Request, res: Response): Promise<Response> => {
  try {
    // Validate product data
    const validationError = validateProduct(req.body);
    if (validationError) {
      return res.status(400).json({ message: validationError });
    }
    
    const product = new Product(req.body);
    const savedProduct = await product.save();
    return res.status(201).json(savedProduct);
  } catch (err) {
    console.error('Error creating product:', err);
    return res.status(400).json({ message: 'Error creating product', error: err instanceof Error ? err.message : 'Unknown error' });
  }
});

// Update product
app.put('/api/products/:id', async (req: Request, res: Response): Promise<Response> => {
  try {
    // Validate product data
    const validationError = validateProduct(req.body);
    if (validationError) {
      return res.status(400).json({ message: validationError });
    }
    
    const product = await Product.findByIdAndUpdate(
      req.params.id, 
      req.body, 
      { new: true, runValidators: true }
    );
    
    if (!product) {
      return res.status(404).json({ message: 'Product not found' });
    }
    return res.json(product);
  } catch (err) {
    console.error('Error updating product:', err);
    return res.status(400).json({ message: 'Error updating product', error: err instanceof Error ? err.message : 'Unknown error' });
  }
});

// Delete product
app.delete('/api/products/:id', async (req: Request, res: Response): Promise<Response> => {
  try {
    const product = await Product.findByIdAndDelete(req.params.id);
    if (!product) {
      return res.status(404).json({ message: 'Product not found' });
    }
    return res.json({ message: 'Product deleted successfully', product });
  } catch (err) {
    console.error('Error deleting product:', err);
    return res.status(500).json({ message: 'Error deleting product', error: err instanceof Error ? err.message : 'Unknown error' });
  }
});

// Search products
app.get('/api/products/search/:query', async (req: Request, res: Response): Promise<Response> => {
  try {
    const query = req.params.query;
    const products = await Product.find({
      $or: [
        { name: { $regex: query, $options: 'i' } },
        { description: { $regex: query, $options: 'i' } },
        { category: { $regex: query, $options: 'i' } }
      ]
    }).sort({ createdAt: -1 });
    
    return res.json(products);
  } catch (err) {
    console.error('Error searching products:', err);
    return res.status(500).json({ message: 'Error searching products', error: err instanceof Error ? err.message : 'Unknown error' });
  }
});

// Health check
app.get('/health', (req: Request, res: Response): Response => {
  return res.json({ status: 'OK', message: 'Inventory API is running' });
});

// Start server
app.listen(port, () => {
  console.log(`Inventory API server running on port ${port}`);
});

export default app;