SELECT
  i.invoice_number,
  c.company_name,
  i.amount_gtq AS invoice_amount,
  COALESCE(SUM(p.amount_gtq), 0) AS total_paid,
  ROUND(i.amount_gtq - COALESCE(SUM(p.amount_gtq), 0), 2) AS difference_gtq
FROM invoices AS i
JOIN clients AS c ON c.client_id = i.client_id
LEFT JOIN payments AS p ON p.invoice_id = i.invoice_id
GROUP BY i.invoice_id, i.invoice_number, c.company_name, i.amount_gtq
HAVING i.status = 'paid' AND COALESCE(SUM(p.amount_gtq), 0) < i.amount_gtq;

SELECT ticket_id, subject, priority, status, opened_at
FROM support_tickets
WHERE technician_id IS NULL AND status <> 'closed';

SELECT ticket_id, subject, closed_at, resolution_hours
FROM support_tickets
WHERE status = 'closed' AND (resolution_hours IS NULL OR closed_at IS NULL);