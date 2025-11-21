-- Задача: Создать единый отчет, который показывает ключевые показатели эффективности 
-- для каждого объекта недвижимости. Это позволит владельцам быстро оценивать, какие объекты 
-- приносят больше всего денег и нравятся гостям.

CREATE OR REPLACE VIEW "PropertyPerformance" AS
SELECT
    p.id AS property_id,
    p.title AS property_title,
    p.city,
    h.full_name AS host_name,
    
    -- Вычисляем общую выручку только по завершенным бронированиям
    COALESCE(SUM(CASE WHEN b.booking_status = 'CHECKED-OUT' THEN b.total_price ELSE 0 END), 0) AS total_revenue,
    
    -- Считаем общее количество бронирований (кроме отмененных)
    COUNT(DISTINCT CASE WHEN b.booking_status != 'CANCELLED' THEN b.id END) AS total_bookings,
    
    -- Считаем количество и средний рейтинг отзывов
    COUNT(DISTINCT r.id) AS reviews_count,
    COALESCE(ROUND(AVG(r.rating), 2), 0.0) AS average_rating,

    -- Дата последнего бронирования как показатель актуальности
    MAX(b.created_at) AS last_booking_date
FROM
    "Property" p
-- Присоединяем владельцев, чтобы видеть их имена
JOIN "Host" h ON p.host_id = h.id
-- Используем LEFT JOIN, чтобы в отчет попали даже те объекты, у которых еще нет бронирований
LEFT JOIN "Booking" b ON p.id = b.property_id
LEFT JOIN "Review" r ON b.id = r.booking_id
GROUP BY
    p.id, h.full_name
ORDER BY
    total_revenue DESC;