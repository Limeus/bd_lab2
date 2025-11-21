-- Получить полный отчет по последним 20 бронированиям
SELECT * FROM "DetailedBookingsReport" LIMIT 20;

-- Найти все предстоящие подтвержденные бронирования для гостя "Ольга Кузнецова"
SELECT booking_id, property_title, check_in_date, duration_days
FROM "DetailedBookingsReport"
WHERE guest_name = 'Ольга Кузнецова' AND booking_status = 'CONFIRMED';