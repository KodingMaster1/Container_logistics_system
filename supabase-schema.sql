-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create containers table
CREATE TABLE containers (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    container_number VARCHAR(50) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'available' CHECK (status IN ('available', 'in_transit', 'delivered', 'maintenance')),
    location VARCHAR(255) NOT NULL,
    destination VARCHAR(255) NOT NULL,
    driver_id UUID REFERENCES drivers(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create drivers table
CREATE TABLE drivers (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20) NOT NULL,
    license_number VARCHAR(50) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'available' CHECK (status IN ('available', 'on_delivery', 'off_duty')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create deliveries table
CREATE TABLE deliveries (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    container_id UUID NOT NULL REFERENCES containers(id) ON DELETE CASCADE,
    driver_id UUID NOT NULL REFERENCES drivers(id) ON DELETE CASCADE,
    pickup_location VARCHAR(255) NOT NULL,
    delivery_location VARCHAR(255) NOT NULL,
    scheduled_pickup TIMESTAMP WITH TIME ZONE NOT NULL,
    scheduled_delivery TIMESTAMP WITH TIME ZONE NOT NULL,
    status VARCHAR(20) DEFAULT 'scheduled' CHECK (status IN ('scheduled', 'in_transit', 'delivered', 'cancelled')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create updated_at trigger function
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for updated_at
CREATE TRIGGER update_containers_updated_at BEFORE UPDATE ON containers FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_drivers_updated_at BEFORE UPDATE ON drivers FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_deliveries_updated_at BEFORE UPDATE ON deliveries FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Create indexes for better performance
CREATE INDEX idx_containers_status ON containers(status);
CREATE INDEX idx_containers_driver_id ON containers(driver_id);
CREATE INDEX idx_drivers_status ON drivers(status);
CREATE INDEX idx_deliveries_status ON deliveries(status);
CREATE INDEX idx_deliveries_container_id ON deliveries(container_id);
CREATE INDEX idx_deliveries_driver_id ON deliveries(driver_id);
CREATE INDEX idx_deliveries_scheduled_pickup ON deliveries(scheduled_pickup);

-- Insert sample data
INSERT INTO drivers (name, email, phone, license_number, status) VALUES
('John Smith', 'john.smith@company.com', '+1 (555) 123-4567', 'DL-123456789', 'available'),
('Sarah Johnson', 'sarah.johnson@company.com', '+1 (555) 234-5678', 'DL-234567890', 'on_delivery'),
('Mike Davis', 'mike.davis@company.com', '+1 (555) 345-6789', 'DL-345678901', 'off_duty'),
('Lisa Wilson', 'lisa.wilson@company.com', '+1 (555) 456-7890', 'DL-456789012', 'available');

INSERT INTO containers (container_number, status, location, destination, driver_id) VALUES
('CTN-001-123456-ABC', 'available', 'Port of Los Angeles', 'Port of Miami', NULL),
('CTN-002-123457-DEF', 'in_transit', 'In Transit', 'Port of Seattle', (SELECT id FROM drivers WHERE name = 'Sarah Johnson')),
('CTN-003-123458-GHI', 'delivered', 'Port of Miami', 'Port of Miami', (SELECT id FROM drivers WHERE name = 'John Smith')),
('CTN-004-123459-JKL', 'maintenance', 'Maintenance Yard', 'N/A', NULL);

INSERT INTO deliveries (container_id, driver_id, pickup_location, delivery_location, scheduled_pickup, scheduled_delivery, status) VALUES
((SELECT id FROM containers WHERE container_number = 'CTN-002-123457-DEF'), 
 (SELECT id FROM drivers WHERE name = 'Sarah Johnson'),
 'Port of Los Angeles', 'Port of Seattle', 
 NOW() - INTERVAL '2 hours', NOW() + INTERVAL '4 hours', 'in_transit'),
((SELECT id FROM containers WHERE container_number = 'CTN-001-123456-ABC'), 
 (SELECT id FROM drivers WHERE name = 'John Smith'),
 'Port of Los Angeles', 'Port of Miami', 
 NOW() + INTERVAL '1 day', NOW() + INTERVAL '2 days', 'scheduled'); 