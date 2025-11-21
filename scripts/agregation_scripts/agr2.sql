-- Задача: Рассчитать среднюю стоимость ночи и максимальное количество гостей для
--  недвижимости в каждом городе.

SELECT
    city,
    -- Округляем среднюю цену до 2 знаков после запятой для удобства
    ROUND(AVG(price_per_night), 2) AS average_price,
    MAX(max_guests) AS max_capacity
FROM
    "Property"
GROUP BY
    city -- Группируем все объекты по городам
ORDER BY
    average_price DESC; -- Сортируем города от самых дорогих к самым дешевым