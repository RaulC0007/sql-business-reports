PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS clients (
  client_id INTEGER PRIMARY KEY AUTOINCREMENT,
  company_name TEXT NOT NULL,
  tax_id TEXT NOT NULL UNIQUE,
  city TEXT NOT NULL DEFAULT 'Guatemala City',
  created_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS technicians (
  technician_id INTEGER PRIMARY KEY AUTOINCREMENT,
  full_name TEXT NOT NULL,
  specialty TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS invoices (
  invoice_id INTEGER PRIMARY KEY AUTOINCREMENT,
  client_id INTEGER NOT NULL,
  invoice_number TEXT NOT NULL UNIQUE,
  issue_date TEXT NOT NULL,
  due_date TEXT NOT NULL,
  amount_gtq REAL NOT NULL CHECK (amount_gtq >= 0),
  status TEXT NOT NULL CHECK (status IN ('paid', 'pending', 'overdue', 'void')),
  FOREIGN KEY (client_id) REFERENCES clients(client_id)
);

CREATE TABLE IF NOT EXISTS payments (
  payment_id INTEGER PRIMARY KEY AUTOINCREMENT,
  invoice_id INTEGER NOT NULL,
  payment_date TEXT NOT NULL,
  amount_gtq REAL NOT NULL CHECK (amount_gtq > 0),
  method TEXT NOT NULL CHECK (method IN ('transfer', 'card', 'check', 'cash')),
  FOREIGN KEY (invoice_id) REFERENCES invoices(invoice_id)
);

CREATE TABLE IF NOT EXISTS support_tickets (
  ticket_id INTEGER PRIMARY KEY AUTOINCREMENT,
  client_id INTEGER NOT NULL,
  technician_id INTEGER,
  subject TEXT NOT NULL,
  priority TEXT NOT NULL CHECK (priority IN ('low', 'medium', 'high')),
  status TEXT NOT NULL CHECK (status IN ('open', 'in_progress', 'closed')),
  opened_at TEXT NOT NULL,
  closed_at TEXT,
  resolution_hours REAL,
  FOREIGN KEY (client_id) REFERENCES clients(client_id),
  FOREIGN KEY (technician_id) REFERENCES technicians(technician_id)
);