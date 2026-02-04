-- Create services table
CREATE TABLE services(
  service_id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL
);

-- Create customers table
CREATE TABLE customers(
  customer_id SERIAL PRIMARY KEY,
  name VARCHAR(40) NOT NULL,
  phone VARCHAR(12) UNIQUE NOT NULL
);

-- Create appointments table
CREATE TABLE appointments(
  appointment_id SERIAL PRIMARY KEY,
  customer_id INT NOT NULL,
  service_id INT NOT NULL,
  time VARCHAR(30),
  FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY(service_id) REFERENCES services(service_id)
);

-- Insert services
INSERT INTO services(name) VALUES('cut');
INSERT INTO services(name) VALUES('color');
INSERT INTO services(name) VALUES('perm');
INSERT INTO services(name) VALUES('style');
INSERT INTO services(name) VALUES('trim');
