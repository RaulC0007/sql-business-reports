INSERT INTO clients (company_name, tax_id, city, created_at) VALUES
  ('Comercial del Sur S.A.', '1048291-5', 'Guatemala City', '2026-01-10'),
  ('Logistica Pradera', '8834120-9', 'Guatemala City', '2026-02-05'),
  ('Clinica Zona 10', '5521904-2', 'Guatemala City', '2026-02-18'),
  ('Distribuidora Altos', '9912345-K', 'Quetzaltenango', '2026-03-01');

INSERT INTO technicians (full_name, specialty) VALUES
  ('Carlos Mendez', 'Networking & VPN'),
  ('Ana Morales', 'Windows & Endpoint'),
  ('Luis Castillo', 'ERP & Databases');

INSERT INTO invoices (client_id, invoice_number, issue_date, due_date, amount_gtq, status) VALUES
  (1, 'INV-2026-001', '2026-09-01', '2026-09-30', 4500.00, 'paid'),
  (1, 'INV-2026-004', '2026-10-05', '2026-11-04', 6200.00, 'overdue'),
  (2, 'INV-2026-002', '2026-09-10', '2026-10-10', 3800.00, 'overdue'),
  (2, 'INV-2026-005', '2026-11-01', '2026-12-01', 5100.00, 'pending'),
  (3, 'INV-2026-003', '2026-10-01', '2026-10-31', 7400.00, 'paid'),
  (3, 'INV-2026-006', '2026-11-10', '2026-12-10', 2950.00, 'overdue'),
  (4, 'INV-2026-007', '2026-11-15', '2026-12-15', 4100.00, 'paid'),
  (4, 'INV-2026-008', '2026-12-01', '2026-12-31', 3000.00, 'paid');

INSERT INTO payments (invoice_id, payment_date, amount_gtq, method) VALUES
  (1, '2026-09-25', 4500.00, 'transfer'),
  (2, '2026-10-20', 2000.00, 'transfer'),
  (5, '2026-10-28', 7400.00, 'card'),
  (7, '2026-12-10', 4100.00, 'check'),
  (8, '2026-12-12', 1200.00, 'transfer');

INSERT INTO support_tickets (client_id, technician_id, subject, priority, status, opened_at, closed_at, resolution_hours) VALUES
  (1, 1, 'Site-to-site VPN drop', 'high', 'closed', '2026-09-12 09:00', '2026-09-12 13:30', 4.5),
  (1, 2, 'Printer spooler stuck', 'medium', 'closed', '2026-10-14 10:00', '2026-10-14 12:00', 2.0),
  (2, 1, 'Firewall rule review', 'high', 'closed', '2026-10-18 08:30', '2026-10-18 16:30', 8.0),
  (2, 3, 'SQL backup job alert', 'high', 'in_progress', '2026-11-20 11:00', NULL, NULL),
  (3, 2, 'Windows 11 update loop', 'medium', 'closed', '2026-11-05 14:00', '2026-11-05 17:00', 3.0),
  (3, 3, 'Report export timeout', 'low', 'closed', '2026-11-22 09:15', '2026-11-22 10:45', 1.5),
  (4, NULL, 'New workstation onboarding', 'low', 'open', '2026-12-18 15:00', NULL, NULL),
  (4, 1, 'DNS latency spikes', 'medium', 'closed', '2026-12-20 10:00', '2026-12-20 14:00', 4.0);