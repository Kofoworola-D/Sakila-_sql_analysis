use sakila;
show tables;
select count(*) as total_films from film;
select * from film limit 50;

select film_id, title ,release_year, rental_rate, rating from film limit 50;
select title, rating from film where rating = 'pg';

select title, rental_rate from film where rental_rate > 4.99;
select title, rental_rate from film where rental_rate < 4.99;
select count(*) as rental_rate from film where rental_rate < 4.99;
select avg(rental_rate) from film;

select min(rental_rate) from film;
select sum(rental_rate) from film;
select min(rental_rate) as cheapest from film;
select max(rental_rate) as expensive from film;
select rating, count(*) as total_films from film group by rating;
select avg(rental_rate)  as average_rental_rating, count(*) as total_films from film group by rating;


select title,rental_rate from film order by rental_rate;
select title,rental_rate from film order by rental_rate desc;
select rating  as total_films from film group by rating order by total_films desc;
select rating as total_films from film group by rating having count(*) > 200;
select rating, avg(rental_rate) as avg_rate from film group by rating having avg(rental_rate) > 2.99;
select rating, count(*) as total_films from film group by rating having count(*) >180 order by total_films desc;
select rating, avg(rental_rate) as avg_rate from film group by rating having avg(rental_rate) > 2.50 order by avg_rate desc;



SELECT
    film.title,
    film_actor.actor_id
FROM film
INNER JOIN film_actor
ON film.film_id = film_actor.film_id;

select
film.title,
actor.first_name,
actor.last_name
from film
inner join film_actor
on film.film_id = film_actor.film_id
inner join actor
on film_actor.actor_id = actor.actor_id;
select
actor.first_name,
actor.last_name,
count(*) as  total_films
from film_actor
inner join actor
on film_actor.actor_id = actor.actor_id
group by actor.actor_id, actor.first_name,actor.last_name
order by total_films desc;

SELECT
    customer.first_name,
    customer.last_name,
    COUNT(*) AS total_rentals
FROM rental
INNER JOIN customer
    ON rental.customer_id = customer.customer_id
GROUP BY customer.customer_id, customer.first_name, customer.last_name
ORDER BY total_rentals DESC
LIMIT 5;SELECT
    category.name,
    COUNT(*) AS total_films
FROM film_category
INNER JOIN category
    ON film_category.category_id = category.category_id
GROUP BY category.category_id, category.name
ORDER BY total_films DESC
LIMIT 10;
SELECT
    customer.first_name,
    customer.last_name,
    SUM(payment.amount) AS total_amount_spent
FROM customer
INNER JOIN payment
    ON customer.customer_id = payment.customer_id
GROUP BY
    customer.customer_id,
    customer.first_name,
    customer.last_name
ORDER BY total_amount_spent DESC
LIMIT 10;
SELECT
    store.store_id,
    SUM(payment.amount) AS total_revenue
FROM payment
INNER JOIN staff
    ON payment.staff_id = staff.staff_id
INNER JOIN store
    ON staff.store_id = store.store_id
GROUP BY store.store_id
ORDER BY total_revenue DESC
LIMIT 1;
select
film.title
from film
left join inventory
on film.film_id = inventory.film_id
left join rental
on inventory.inventory_id = rental.inventory_id
where rental.rental-id is null;

SELECT
    actor.first_name,
    actor.last_name,
    COUNT(*) AS total_films
FROM film_actor
INNER JOIN actor
    ON film_actor.actor_id = actor.actor_id
GROUP BY
    actor.actor_id,
    actor.first_name,
    actor.last_name
HAVING COUNT(*) > 30
ORDER BY total_films DESC;

SELECT
    DATE_FORMAT(rental_date, '%Y-%m') AS rental_month,
    COUNT(*) AS total_rentals
FROM rental
GROUP BY DATE_FORMAT(rental_date, '%Y-%m')
ORDER BY rental_month;

SELECT
    film.rating,
    SUM(payment.amount) AS total_revenue
FROM payment
INNER JOIN rental
    ON payment.rental_id = film.rental_id
INNER JOIN inventory
    ON rental.inventory_id = inventory.inventory_id
INNER JOIN film
    ON inventory.film_id = film.film_id
GROUP BY film.rating
ORDER BY total_revenue DESC;






