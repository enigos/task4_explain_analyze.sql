SET search_path TO skillbox, public;

EXPLAIN
SELECT t.task_name, u.username
FROM tasks t
JOIN users u ON t.author_id = u.user_id
WHERE t.task_id < 10;
-- Вывод: Index Scan не используется, т.к. PostgreSQL выбрал Seq Scan (таблицы маленькие).
-- Соединение выполнено через Hash Join.

EXPLAIN
SELECT m.manager_name, COUNT(u.user_id)
FROM managers m
JOIN users u ON m.manager_id = u.manager_id
GROUP BY m.manager_name;
-- Вывод: видно, каким способом выполняется группировка (HashAggregate/GroupAggregate).
-- Если Seq Scan — индексы не задействованы (часто из-за малого объёма данных).

EXPLAIN ANALYZE
SELECT ug.user_id, g.group_name
FROM user_group ug
JOIN groups g ON ug.group_id = g.group_id
WHERE g.group_name = 'Разработка';
-- Вывод:
-- Используется Index Scan по groups.group_name.
-- Для user_group используется Bitmap Index Scan по idx_user_group_group_id.
-- Видны actual rows и Execution Time — это реальный план выполнения.