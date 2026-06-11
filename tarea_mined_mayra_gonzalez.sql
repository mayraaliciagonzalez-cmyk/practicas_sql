-- Insertar un nuevo propietario
INSERT INTO owners (first_name, last_name, company_name, email, phone, tax_id, address_line1, address_line2, city, state, country, postal_code, created_at, updated_at)
VALUES
('Mayra','González', 'Amway','mayra@gmail.com', '75678904','06141101721016','Los planes de Renderos','El Tecolote','San Salvador','SAn Marcos','San Salvador','12345','2026-04-15 01:23:25.356','2026-04-15 01:23:25.356206')

 -- select * from owners
 --select * from accommodations

  INSERT INTO accommodations (owner_id, accommodation_type_id, location_id, name, description, max_guests, bedroom_count, bathroom_count, base_price_per_night, currency_code, check_in_time, check_out_time, is_active, created_at, updated_at) 
  VALUES ('21', '4', '1', 'Costa Azul', 'Alegre', '5', '3', '4', '250.00', 'USD', '12:00:00', '10:00:00', 't', '2026-04-15 01:23:25.356206', '2026-04-15 01:23:25.356206');


INSERT INTO booking_guests (booking_id, first_name, last_name, age, document_number, created_at) 
VALUES ('40', 'Verónica', 'Romero', '48', 'DI73477848', '2026-04-15 01:23:25.356206');

INSERT INTO payments (booking_id, payment_date, amount, payment_method, payment_status, transaction_reference, notes, created_at) 
VALUES ('21', '2026-04-15 01:23:25.356206', '4500.00', 'Tarjeta Debito', 'Completed', 'e927eed7-6789-4802-905d-c0c7c052f08c', NULL, '2026-04-16 01:23:25.356206');

--select
select * from accommodations
select  owner_id, accommodation_type_id, location_id, name, description, max_guests, bedroom_count, bathroom_count, base_price_per_night, currency_code, is_active
from accommodations
where is_active='true';

select * from guests
select guest_id, first_name, last_name, email, phone, date_of_birth, nationality, passport_number, emergency_contact_name, emergency_contact_phone
from guests
where nationality='Italia' or nationality='Spanish';

select * from bookings

select booking_id, guest_id, accommodation_id, room_id, booking_status_id, check_in_date, check_out_date, adult_count, child_count, subtotal_amount, tax_amount, discount_amount, total_amount, special_requests, booking_reference, booked_at 
from bookings
where booked_at between '2026-04-1' and '2026-04-30';

--update
select * from rooms
UPDATE rooms
SET room_price_per_night=300
WHERE room_id=1;

select * from bookings

UPDATE bookings
SET booking_status_id=2
WHERE booking_status_id=1;

--DELETE WHERE
select * from reviews

DELETE FROM reviews WHERE review_title='Great location';

--JOIN INNER

SELECT name, description
FROM accommodations
INNER JOIN bookings
ON accommodations.accommodation_id = bookings.accommodation_id;

--join inner multiple
SELECT accommodations.name, accommodation_types.accommodation_type_id
FROM accommodations
FULL JOIN accommodation_types
ON  accommodations.accommodation_type_id=accommodation_types.accommodation_type_id;

-- PAGOS Y RESERVAS
SELECT guest_id, accommodation_id, room_id, booking_status_id, check_in_date, check_out_date
FROM bookings
INNER JOIN payments 
ON bookings.booking_id = payments.booking_id;

--LEFT JOIN
SELECT reviews.review_title, reviews.review_text, guests.guest_id, guests.first_name, guests.last_name
FROM reviews
LEFT JOIN guests ON guests.guest_id = reviews.guest_id
ORDER BY guests.first_name;

select * from accommodations

select * from bookings

--LETF JOIN SIN RESERVAS
SELECT 
    a.accommodation_id,
    a.name,
    a.base_price_per_night,
    a.currency_code
FROM accommodations a
LEFT JOIN bookings b ON a.accommodation_id = b.accommodation_id
WHERE b.booking_id IS NULL
ORDER BY a.accommodation_id;

--AGG Total de ingresos
SELECT SUM(total_amount)
FROM bookings;

--Promedio de Rating
SELECT AVG(rating)
FROM reviews;

--HAVING + GROUP BY

SELECT country, COUNT(owner_id) AS Number of owners
FROM owners
GROUP BY country
HAVING COUNT(owner_id) > 3;




--count + limit

SELECT 
    a.accommodation_id,
    a.name,
    COUNT(b.booking_id) AS total_reservas
FROM accommodations a
INNER JOIN bookings b ON a.accommodation_id = b.accommodation_id
GROUP BY a.accommodation_id, a.name
ORDER BY total_reservas DESC
LIMIT 5;

--HAVING GROUP BY
SELECT 
    a.accommodation_id,
    a.name,
    COUNT(b.booking_id) AS total_reservas
FROM accommodations a
INNER JOIN bookings b ON a.accommodation_id = b.accommodation_id
GROUP BY a.accommodation_id, a.name
HAVING COUNT(b.booking_id) > 3
ORDER BY total_reservas DESC;

--SUBCONSULTA

SELECT 
    accommodation_id,
    name,
    base_price_per_night,
    currency_code
FROM accommodations
WHERE base_price_per_night = (
    SELECT MAX(base_price_per_night)
    FROM accommodations
);