-- Задача: Создать "плоскую" таблицу со всей ключевой информацией о каждом бронировании,
-- объединив данные из 4 разных таблиц. Это представление идеально подходит для менеджеров,
-- которым нужно видеть полную картину по каждому бронированию без необходимости писать сложные JOIN.

CREATE OR REPLACE VIEW "DetailedBookingsReport" AS
SELECT
    b.id AS booking_id,
    b.created_at AS booking_creation_date,
    b.booking_status,
    
    -- Информация о госте
    g.id AS guest_id,
    g.full_name AS guest_name,
    g.email AS guest_email,
    
    -- Информация об объекте и его владельце
    p.id AS property_id,
    p.title AS property_title,
    p.city AS property_city,
    h.full_name AS host_name,
    
    -- Даты и вычисляемая длительность
    b.check_in_date,
    b.check_out_date,
    (b.check_out_date::DATE - b.check_in_date::DATE) AS duration_days,
    
    b.total_price
FROM
    "Booking" b
INNER JOIN "Guest" g ON b.guest_id = g.id
INNER JOIN "Property" p ON b.property_id = p.id
INNER JOIN "Host" h ON p.host_id = h.id
ORDER BY
    b.created_at DESC;