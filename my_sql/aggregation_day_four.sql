USE sakila;

SHOW FULL TABLES;

SELECT *
FROM
    > store AS s
    INNER JOIN staff AS st ON st.staff_id = s.manager_staff_id
    INNER JOIN address AS ad ON ad.address_id = s.address_id
GROUP BY
    s.store_id;

WITH
    store_payments AS (
        -- Pre-aggregate payments down to the store level to avoid fan-out distortion
        SELECT
            s.store_id,
            COUNT(DISTINCT r.rental_id) AS total_rentals,
            SUM(p.amount) AS total_revenue,
            AVG(p.amount) AS avg_rental_value
        FROM
            store s
            JOIN staff st ON s.store_id = st.store_id -- connect store_id two table
            JOIN rental r ON st.staff_id = r.staff_id -- add staff id to store 
            JOIN payment p ON r.rental_id = p.rental_id -- add rental_id id to store
        GROUP BY
            s.store_id
    ),
    store_inventory AS (
        -- Separate CTE for inventory sizing metrics
        SELECT
            store_id,
            COUNT(inventory_id) AS total_inventory_items
        FROM inventory
        GROUP BY
            store_id
    )
SELECT
    ci.city,
    co.country,
    sp.store_id,
    COALESCE(si.total_inventory_items, 0) AS total_inventory_items,
    COALESCE(sp.total_rentals, 0) AS total_rentals,
    COALESCE(sp.total_revenue, 0.00) AS total_revenue,
    ROUND(
        COALESCE(sp.avg_rental_value, 0.00),
        2
    ) AS avg_rental_value
FROM
    store s
    JOIN address a ON s.address_id = a.address_id
    JOIN city ci ON a.city_id = ci.city_id
    JOIN country co ON ci.country_id = co.country_id
    LEFT JOIN store_payments sp ON s.store_id = sp.store_id
    LEFT JOIN store_inventory si ON s.store_id = si.store_id;