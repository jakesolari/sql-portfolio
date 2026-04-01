SELECT staff.first_name, staff.last_name, 
	COUNT(rental.rental_id) AS total_rentals, 
	ROUND(SUM(payment.amount), 2) AS total_amount_collected
FROM staff
JOIN payment ON staff.staff_id = payment.staff_id
JOIN rental ON payment.rental_id = rental.rental_id
GROUP BY staff.first_name, staff.last_name;

SELECT category.name, ROUND(AVG(film.rental_rate), 2) AS average_rental_rate
FROM category
JOIN film_category ON category.category_id = film_category.category_id
JOIN film ON film_category.film_id = film.film_id
GROUP BY category.name
HAVING AVG(film.rental_rate) > 2.50

SELECT customer.first_name, customer.last_name, COUNT(rental.rental_id) AS total_number_of_rentals, 
	SUM(payment.amount) AS total_amount_spent
FROM customer
JOIN rental ON customer.customer_id = rental.customer_id
JOIN payment ON rental.rental_id = payment.rental_id
GROUP BY customer.first_name, customer.last_name
HAVING COUNT(rental.rental_id) > 30 AND SUM(payment.amount) > 100

