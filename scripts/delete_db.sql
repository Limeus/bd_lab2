-- Удаляем таблицы в обратном порядке из-за внешних ключей
DROP TABLE IF EXISTS "PropertyAmenity";
DROP TABLE IF EXISTS "PropertyImage";
DROP TABLE IF EXISTS "Review";
DROP TABLE IF EXISTS "Booking";
DROP TABLE IF EXISTS "Property";
DROP TABLE IF EXISTS "Amenity";
DROP TABLE IF EXISTS "Guest";
DROP TABLE IF EXISTS "Host";

-- Удаляем пользовательский тип данных
DROP TYPE IF EXISTS BOOKING_STATUS;