-- Задача: Вывести список всех объектов недвижимости и перечислить все удобства,
-- которые в них есть.

SELECT
    p.title AS property_title,
    p.city,
    a.name AS amenity_name
FROM
    "Property" p
INNER JOIN
    "PropertyAmenity" pa ON p.id = pa.property_id -- Шаг 1: Соединяем недвижимость со связующей таблицей
INNER JOIN
    "Amenity" a ON pa.amenity_id = a.id -- Шаг 2: Соединяем связующую таблицу с удобствами
ORDER BY
    p.title, a.name;