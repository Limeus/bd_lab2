-- Показать топ-5 самых ценных гостей по потраченной сумме
SELECT * FROM "GuestActivitySummary" LIMIT 5;

-- Найти гостей, которые зарегистрировались, но так и не сделали ни одного бронирования
SELECT full_name, registration_date FROM "GuestActivitySummary"
WHERE total_bookings = 0;