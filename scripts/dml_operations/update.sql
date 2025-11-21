-- Задача: Гость 'Елена Смирнова' изменила свой номер телефона.
UPDATE "Guest"
SET phone_number = '+79770001122'
WHERE full_name = 'Елена Смирнова';

-- Задача: У бронирования с ID=3 наступила дата заезда. 
-- Меняем его статус с 'CONFIRMED' на 'CHECKED-IN'.
UPDATE "Booking"
SET booking_status = 'CHECKED-IN'
WHERE id = 3;

-- Задача: Владельцы решили поднять цены на 10% для всей недвижимости в Москве в связи с высоким сезоном.
UPDATE "Property"
SET price_per_night = price_per_night * 1.10
WHERE city = 'Москва';