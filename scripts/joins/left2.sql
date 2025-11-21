-- Задача: Найти всех зарегистрированных гостей и показать, сколько бронирований сделал каждый,
-- включая тех, у кого их ноль.

SELECT
    g.full_name,
    g.email,
    COUNT(b.id) AS total_bookings
FROM
    "Guest" g -- Левая таблица: берем ВСЕХ гостей
LEFT JOIN
    "Booking" b ON g.id = b.guest_id
GROUP BY
    g.id, g.full_name, g.email
ORDER BY
    total_bookings ASC, g.full_name;