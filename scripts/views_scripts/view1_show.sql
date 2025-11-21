-- Посмотреть полную сводку по всем объектам
SELECT * FROM "PropertyPerformance";

-- Найти самые эффективные объекты в Санкт-Петербурге
SELECT * FROM "PropertyPerformance"
WHERE city = 'Санкт-Петербург'
ORDER BY total_revenue DESC;