-- Задача: Зарегистрировать нового владельца "Сергей Максимов", который добавляет свою квартиру в Санкт-Петербурге.
INSERT INTO "Host" (full_name, email, phone_number, registration_date) VALUES
('Сергей Максимов', 'sergey.m@example.com', '+79991112233', NOW());

-- Добавляем его недвижимость, используя ID только что созданного владельца.
-- Предполагаем, что новому владельцу присвоился ID = 4 (т.к. до этого было 3 владельца).
INSERT INTO "Property" (host_id, title, description, address, city, price_per_night, max_guests, created_at) VALUES
(4, 'Современная квартира у метро', 'Светлая квартира с дизайнерским ремонтом в новом доме.', 'пр. Космонавтов, 65', 'Санкт-Петербург', 6000, 4, NOW());

-- Задача: Новый гость "Виктория Павлова" регистрируется на платформе 
-- и сразу бронирует квартиру Сергея.
INSERT INTO "Guest" (full_name, email, phone_number, registration_date) VALUES
('Виктория Павлова', 'victoria.p@example.com', '+79005556677', CURRENT_DATE);

-- Создаем бронирование.
-- Предполагаем, что новой гостье присвоился ID = 6, а новой недвижимости ID = 5.
INSERT INTO "Booking" (guest_id, property_id, check_in_date, check_out_date, total_price, booking_status, created_at) VALUES
(6, 5, '2024-01-10 14:00:00', '2024-01-15 12:00:00', 30000, 'CONFIRMED', NOW());