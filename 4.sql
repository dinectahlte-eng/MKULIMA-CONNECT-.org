
-- Add profile fields to users table
ALTER TABLE users ADD COLUMN profile_image_url TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN location TEXT;

-- Create comments table
CREATE TABLE comments (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  post_id INTEGER NOT NULL,
  user_id INTEGER NOT NULL,
  content TEXT NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Create notifications table
CREATE TABLE notifications (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER NOT NULL,
  type TEXT NOT NULL,
  title TEXT NOT NULL,
  message TEXT NOT NULL,
  is_read BOOLEAN DEFAULT 0,
  related_id INTEGER,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Create price_data table for admin-managed prices
CREATE TABLE price_data (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  crop TEXT NOT NULL,
  country TEXT NOT NULL,
  price REAL NOT NULL,
  unit TEXT NOT NULL,
  trend TEXT DEFAULT 'stable',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Insert initial East African price data
INSERT INTO price_data (crop, country, price, unit, trend) VALUES
('Mahindi', 'Tanzania', 800, 'kilo', 'up'),
('Maharage', 'Tanzania', 2500, 'kilo', 'stable'),
('Mchele', 'Tanzania', 2000, 'kilo', 'down'),
('Mahindi', 'Kenya', 850, 'kilo', 'up'),
('Maharage', 'Kenya', 2800, 'kilo', 'up'),
('Mchele', 'Kenya', 2200, 'kilo', 'stable'),
('Mahindi', 'Uganda', 750, 'kilo', 'stable'),
('Maharage', 'Uganda', 2300, 'kilo', 'down'),
('Mchele', 'Uganda', 1900, 'kilo', 'up'),
('Mahindi', 'Rwanda', 900, 'kilo', 'up'),
('Maharage', 'Rwanda', 2600, 'kilo', 'stable'),
('Mchele', 'Rwanda', 2100, 'kilo', 'down'),
('Mahindi', 'Burundi', 780, 'kilo', 'stable'),
('Maharage', 'Burundi', 2400, 'kilo', 'up'),
('Mchele', 'Burundi', 1950, 'kilo', 'stable');
