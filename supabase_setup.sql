-- 1. Create table for Customers
CREATE TABLE customers (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  phone_number TEXT UNIQUE NOT NULL,
  points INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. Create table for Menu Items
CREATE TABLE menu_items (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  description TEXT,
  price DECIMAL(10, 2) NOT NULL,
  category TEXT DEFAULT 'coffee',
  image_url TEXT,
  is_available BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. Create table for Orders
CREATE TABLE orders (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  staff_id UUID REFERENCES auth.users(id),
  customer_id UUID REFERENCES customers(id),
  total_price DECIMAL(10, 2) NOT NULL,
  points_earned INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 4. Create table for Order Items
CREATE TABLE order_items (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  order_id UUID REFERENCES orders(id) ON DELETE CASCADE,
  menu_item_id UUID REFERENCES menu_items(id),
  quantity INTEGER NOT NULL,
  price DECIMAL(10, 2) NOT NULL
);

-- Insert dummy data for menu items
INSERT INTO menu_items (name, price, category, description) VALUES
('Espresso', 50.00, 'Coffee', 'Rich and intense shot of coffee'),
('Americano', 60.00, 'Coffee', 'Espresso with hot water'),
('Latte', 70.00, 'Coffee', 'Espresso with steamed milk'),
('Cappuccino', 70.00, 'Coffee', 'Espresso with steamed milk and thick foam'),
('Mocha', 80.00, 'Coffee', 'Espresso with chocolate and steamed milk'),
('Green Tea', 65.00, 'Tea', 'Refreshing iced green tea'),
('Thai Tea', 60.00, 'Tea', 'Classic sweet Thai iced tea');
