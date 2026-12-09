--Compare fever & cold sales in sept-oct 2026 
--with sep-oct 2025, by region, with YOY


WITH
	CTE AS (
		SELECT
			CITIES.region,
			ORDERS.ORDER_DATETIME,
			SUM(ORDER_ITEMS.QUANTITY * ORDER_ITEMS.UNIT_PRICE) AS SALES
		FROM
			CITIES
			JOIN CUSTOMERS USING (CITY_ID)
			JOIN ORDERS USING (CUSTOMER_ID)
			JOIN ORDER_ITEMS USING (ORDER_ID)
			JOIN PRODUCTS USING (PRODUCT_ID)
		WHERE
			PRODUCTS.CATEGORY = 'Fever & Cold'
			AND ORDER_ITEMS.ITEM_STATUS = 'Fulfilled'
		GROUP BY
			CITIES.region,
			ORDERS.ORDER_DATETIME
	),
	CTE2025 AS (
		SELECT
			region,
			SUM(SALES) AS sales_25
		FROM
			CTE
		WHERE
			ORDER_DATETIME > '2025-08-31'
			AND ORDER_DATETIME < '2025-11-01'
		GROUP BY
			region
	),
	CTE2026 AS (
		SELECT
			region,
			SUM(SALES) AS sales_26
		FROM
			CTE
		WHERE
			ORDER_DATETIME > '2026-08-31'
			AND ORDER_DATETIME < '2026-11-01'
		GROUP BY
			region
	)
SELECT
	CTE2025.region,CTE2025.sales_25,CTE2026.sales_26,
	concat(round((CTE2026.sales_26-CTE2025.sales_25)/CTE2025.sales_25,2)*100,'%') as YOY
FROM
	CTE2025 join 
	cte2026
	using(region);