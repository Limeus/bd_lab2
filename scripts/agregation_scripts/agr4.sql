-- Задача: Найти средний, минимальный и максимальный рейтинг для каждого объекта недвижимости,
-- у которого есть более одного отзыва.

SELECT
    p.title AS property_title,
    COUNT(r.id) AS reviews_count,
    ROUND(AVG(r.rating), 2) AS average_rating,
    MIN(r.rating) AS min_rating,
    MAX(r.rating) AS max_rating
FROM
    "Review" r
JOIN
    "Booking" b ON r.booking_id = b.id
JOIN
    "Property" p ON b.property_id = p.id
GROUP BY
    p.id, p.title
HAVING
    COUNT(r.id) > 1 -- Фильтруем результаты ПОСЛЕ агрегации: оставляем только те, где отзывов больше одного
ORDER BY
    average_rating DESC;