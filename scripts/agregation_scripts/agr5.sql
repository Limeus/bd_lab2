-- Задача: Найти гостя, который совершил больше всего бронирований.

SELECT
    g.full_name AS guest_name,
    g.email,
    COUNT(b.id) AS total_bookings
FROM
    "Guest" g
JOIN
    "Booking" b ON g.id = b.guest_id
GROUP BY
    g.id, g.full_name, g.email
ORDER BY
    total_bookings DESC
LIMIT 1; -- Оставляем только одну, самую верхнюю запись после сортировки