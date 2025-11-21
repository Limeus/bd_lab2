-- Задача: Получить список всех подтвержденных бронирований (CONFIRMED),
-- отображая имя гостя, название объекта и город.

SELECT
    b.id AS booking_id,
    g.full_name AS guest_name,
    p.title AS property_title,
    p.city,
    b.check_in_date,
    b.check_out_date
FROM
    "Booking" b
INNER JOIN
    "Guest" g ON b.guest_id = g.id -- Соединяем бронирования с гостями по их ID
INNER JOIN
    "Property" p ON b.property_id = p.id -- Соединяем бронирования с недвижимостью по их ID
WHERE
    b.booking_status = 'CONFIRMED'
ORDER BY
    b.check_in_date;