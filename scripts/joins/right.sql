-- Задача: Показать все отзывы и, если возможно, информацию о госте, который его оставил.

-- Пример с RIGHT JOIN (менее распространенный)
SELECT
    g.full_name,
    r.rating,
    r.comment
FROM
    "Guest" g
RIGHT JOIN
    "Review" r ON g.id = r.guest_id;

-- Тот же самый результат, но с использованием LEFT JOIN (более читаемый и предпочтительный)
SELECT
    g.full_name,
    r.rating,
    r.comment
FROM
    "Review" r
LEFT JOIN
    "Guest" g ON r.guest_id = g.id;