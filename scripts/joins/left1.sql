-- Задача: Показать все объекты недвижимости, даже те, у которых еще нет ни одного отзыва,
-- и рассчитать их средний рейтинг.

SELECT
    p.title AS property_title,
    p.city,
    -- COALESCE заменяет NULL на 0.0 для объектов без отзывов
    COALESCE(ROUND(AVG(r.rating), 2), 0.0) AS average_rating,
    COUNT(r.id) AS reviews_count
FROM
    "Property" p -- Левая таблица: берем ВСЕ объекты
LEFT JOIN
    "Booking" b ON p.id = b.property_id
LEFT JOIN
    "Review" r ON b.id = r.booking_id
GROUP BY
    p.id, p.title, p.city
ORDER BY
    average_rating DESC, reviews_count DESC;