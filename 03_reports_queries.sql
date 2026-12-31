SELECT
  c.client_id,
  c.company_name,
  c.tax_id,
  COUNT(i.invoice_id) AS overdue_invoices,
  ROUND(SUM(i.amount_gtq - COALESCE(p.paid_gtq, 0)), 2) AS pending_balance_gtq
FROM clients AS c
INNER JOIN invoices AS i ON i.client_id = c.client_id
LEFT JOIN (
  SELECT invoice_id, SUM(amount_gtq) AS paid_gtq
  FROM payments
  GROUP BY invoice_id
) AS p ON p.invoice_id = i.invoice_id
WHERE i.status = 'overdue'
GROUP BY c.client_id, c.company_name, c.tax_id
ORDER BY pending_balance_gtq DESC;

SELECT
  t.technician_id,
  t.full_name,
  t.specialty,
  COUNT(st.ticket_id) AS closed_tickets,
  ROUND(AVG(st.resolution_hours), 2) AS avg_resolution_hours
FROM technicians AS t
INNER JOIN support_tickets AS st ON st.technician_id = t.technician_id
WHERE st.status = 'closed' AND st.resolution_hours IS NOT NULL
GROUP BY t.technician_id, t.full_name, t.specialty
HAVING COUNT(st.ticket_id) >= 1
ORDER BY avg_resolution_hours ASC;

WITH monthly_payments AS (
  SELECT substr(payment_date, 1, 7) AS ym, SUM(amount_gtq) AS collected_gtq
  FROM payments
  GROUP BY substr(payment_date, 1, 7)
),
monthly_tickets AS (
  SELECT
    substr(opened_at, 1, 7) AS ym,
    COUNT(*) AS total_tickets,
    SUM(CASE WHEN priority = 'high' THEN 1 ELSE 0 END) AS high_priority_tickets,
    SUM(CASE WHEN status = 'closed' THEN 1 ELSE 0 END) AS closed_tickets
  FROM support_tickets
  GROUP BY substr(opened_at, 1, 7)
)
SELECT
  COALESCE(mp.ym, mt.ym) AS period_ym,
  ROUND(COALESCE(mp.collected_gtq, 0), 2) AS collected_gtq,
  COALESCE(mt.total_tickets, 0) AS total_tickets,
  COALESCE(mt.high_priority_tickets, 0) AS high_priority_tickets,
  COALESCE(mt.closed_tickets, 0) AS closed_tickets
FROM monthly_payments AS mp
LEFT JOIN monthly_tickets AS mt ON mp.ym = mt.ym
ORDER BY period_ym;