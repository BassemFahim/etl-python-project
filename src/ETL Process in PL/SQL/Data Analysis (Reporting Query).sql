SELECT customer_name, SUM(amount) AS total_spent
FROM clean_transactions
GROUP BY customer_name;