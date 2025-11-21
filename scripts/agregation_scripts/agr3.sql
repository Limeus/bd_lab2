-- Задача: Посчитать общую сумму денег, заработанную с каждого объекта недвижимости,
-- учитывая только завершенные бронирования (CHECKED-OUT).

SELECT
    p.title AS property_title,
    p.city,
    SUM(b.total_price) AS total_revenue
FROM
    "Booking" b
JOIN
    "Property" p ON b.property_id = p.id
WHERE
    b.booking_status = 'CHECKED-OUT' -- Фильтруем только завершенные и оплаченные бронирования
GROUP BY
    p.id, p.title, p.city -- Группируем по объекту недвижимости
ORDER BY
    total_revenue DESC; -- Показываем самые прибыльные объекты вверху