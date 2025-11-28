PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  email TEXT UNIQUE,
  password TEXT,
  role TEXT
);

CREATE TABLE IF NOT EXISTS doctors (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  specialty TEXT,
  hospital TEXT,
  contact TEXT
);

CREATE TABLE IF NOT EXISTS hospitals (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  address TEXT,
  contact TEXT
);

CREATE TABLE IF NOT EXISTS appointments (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER,
  doctor_id INTEGER,
  date TEXT,
  status TEXT,
  FOREIGN KEY(user_id) REFERENCES users(id),
  FOREIGN KEY(doctor_id) REFERENCES doctors(id)
);

CREATE TABLE IF NOT EXISTS donations (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  donor_id INTEGER,
  recipient_id INTEGER,
  type TEXT,
  amount REAL,
  date TEXT,
  FOREIGN KEY(donor_id) REFERENCES users(id),
  FOREIGN KEY(recipient_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS notifications (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER,
  message TEXT,
  is_read INTEGER DEFAULT 0,
  created_at TEXT,
  FOREIGN KEY(user_id) REFERENCES users(id)
);

-- Sample data
INSERT INTO users (name, email, password, role) VALUES
  ('Alice', 'alice@example.com', '1234', 'patient'),
  ('Dr. Bob', 'bob@hospital.com', 'abcd', 'doctor'),
  ('Charlie', 'charlie@example.com', 'pass', 'donor');

INSERT INTO doctors (name, specialty, hospital, contact) VALUES
  ('Dr. Bob', 'Cardiology', 'City Hospital', '123-456-7890');

INSERT INTO hospitals (name, address, contact) VALUES
  ('City Hospital', '123 Main St', '987-654-3210');

INSERT INTO appointments (user_id, doctor_id, date, status) VALUES
  (1, 1, '2025-09-05 10:00:00', 'pending');

INSERT INTO donations (donor_id, recipient_id, type, amount, date) VALUES
  (3, 1, 'blood', 0, '2025-09-02');

INSERT INTO notifications (user_id, message, is_read, created_at) VALUES
  (1, 'Your appointment is pending', 0, '2025-09-01 12:00:00');
