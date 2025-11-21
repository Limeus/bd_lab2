-- Задача: Собрать аналитику по каждому гостю: сколько денег он потратил,
-- сколько бронирований совершил, когда был активен в последний раз.
-- Это помогает выявлять VIP-клиентов.

CREATE OR REPLACE VIEW "GuestActivitySummary" AS
SELECT
    g.id AS guest_id,
    g.full_name,
    g.registration_date,
    
    COALESCE(SUM(b.total_price), 0) AS total_spent,
    COUNT(b.id) AS total_bookings,
    
    MIN(b.created_at) AS first_booking_date,
    MAX(b.created_at) AS last_booking_date
FROM
    "Guest" g

LEFT JOIN "Booking" b ON g.id = b.guest_id AND b.booking_status != 'CANCELLED'
GROUP BY
    g.id, g.full_name, g.registration_date
ORDER BY
    total_spent DESC;