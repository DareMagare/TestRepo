import './globals.css';
import type { Metadata } from 'next';

export const metadata: Metadata = {
  title: 'Product Inventory Management',
  description: 'Manage your product inventory with this simple application',
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en">
      <body className="min-h-screen bg-gray-50">
        <div className="container mx-auto px-4 py-8">
          <header className="mb-8">
            <h1 className="text-3xl font-bold text-gray-800">Product Inventory Management</h1>
            <p className="text-gray-600">Manage your products with ease</p>
          </header>
          <main>{children}</main>
          <footer className="mt-12 text-center text-gray-500 text-sm">
            <p>© {new Date().getFullYear()} Product Inventory Management System</p>
          </footer>
        </div>
      </body>
    </html>
  );
}