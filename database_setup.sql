-- Farm Fresh Organic Farm Database Setup
-- Create database and tables for the application

CREATE DATABASE IF NOT EXISTS jdbc_connect;
USE jdbc_connect;

-- Create customer table
CREATE TABLE IF NOT EXISTS customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data for testing
INSERT INTO customers (username, password, email, full_name, phone, address) VALUES
('admin', 'admin123', 'admin@greenvalleyfarm.com', 'Farm Administrator', '(555) 123-FARM', 'Green Valley Farm, 456 Organic Lane, Farmington Valley, CA 95123'),
('customer1', 'password123', 'customer1@example.com', 'John Smith', '(555) 234-5678', '123 Main St, City, State 12345'),
('farmer', 'farm123', 'farmer@greenvalleyfarm.com', 'Michael Thompson', '(555) 345-6789', 'Green Valley Farm, 456 Organic Lane, Farmington Valley, CA 95123');

-- Create products table
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    category VARCHAR(50),
    image_path VARCHAR(200),
    stock_quantity INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample products
INSERT INTO products (name, description, price, category, stock_quantity) VALUES
('Fresh Organic Tomatoes', 'Locally grown organic tomatoes, perfect for salads and cooking', 8.99, 'Vegetables', 50),
('Organic Carrots', 'Sweet and crunchy organic carrots, rich in vitamins', 6.99, 'Vegetables', 75),
('Organic Lettuce', 'Fresh, crisp organic lettuce for healthy salads', 4.99, 'Vegetables', 100),
('Organic Apples', 'Sweet and juicy organic apples from our orchard', 7.99, 'Fruits', 60),
('Organic Strawberries', 'Fresh, sweet organic strawberries', 12.99, 'Fruits', 30);

-- Create orders table
CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2),
    status VARCHAR(20) DEFAULT 'pending',
    shipping_address TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Create order_items table
CREATE TABLE IF NOT EXISTS order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Create testimonials table
CREATE TABLE IF NOT EXISTS testimonials (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    testimonial_text TEXT NOT NULL,
    rating INT DEFAULT 5,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample testimonials
INSERT INTO testimonials (customer_name, testimonial_text, rating) VALUES
('Sarah Johnson', 'Green Valley Farm has transformed our family''s health with their incredible organic produce. The taste is incomparable and knowing it''s grown naturally gives us peace of mind.', 5),
('Emily Davis', 'Green Valley Farm has completely changed how we eat. Their organic vegetables are so fresh and flavorful, and we love supporting sustainable farming practices.', 5),
('Robert Wilson', 'The quality of produce from Green Valley Farm is outstanding. We''ve been customers for over 5 years and have never been disappointed.', 5);

-- Create blog_posts table
CREATE TABLE IF NOT EXISTS blog_posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    author VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    image_path VARCHAR(200)
);

-- Insert sample blog posts
INSERT INTO blog_posts (title, content, author) VALUES
('Sustainable Farming: The Future of Agriculture', 'Learn about the importance of sustainable farming practices and how they benefit both the environment and our health.', 'Michael Thompson'),
('Organic Farming Benefits for Health and Environment', 'Discover the numerous benefits of organic farming for your family''s health and the environment.', 'John Anderson'),
('Seasonal Growing Guide for Organic Vegetables', 'A comprehensive guide to growing organic vegetables throughout the seasons.', 'Green Valley Farm Team');

COMMIT;
