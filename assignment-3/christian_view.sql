CREATE VIEW billing AS
    SELECT
        h.first_name AS first_name,
        h.last_name AS last_name,
        p.iso_payment_currency AS currency,
        SUM(CASE WHEN p.status = 'PAID' THEN p.amount ELSE 0 END) AS total_paid,
        COUNT(p.payment_id) AS payments,
        SUM(CASE WHEN p.status = 'FAILED' THEN 1 ELSE 0 END) AS failed_payments

    FROM human AS h

    INNER JOIN payment_method AS pm
        ON h.human_id = pm.human_id
    INNER JOIN payment AS p
        ON pm.payment_method_id = p.payment_method_id

    GROUP BY
        h.human_id,
        h.first_name,
        h.last_name,
        p.iso_payment_currency