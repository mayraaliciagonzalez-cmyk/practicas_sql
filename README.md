# accommodations_tourism — Base de Datos

## Motor de Base de Datos

| Propiedad | Valor |
|---|---|
| **Motor** | PostgreSQL |
| **Versión mínima** | 14+ |
| **Encoding** | UTF8 |
| **Locale** | en_US.UTF-8 |
| **Nombre de la BD** | `accommodations_tourism` |

---

## Esquema de Tablas

### 1. `owners` — Propietarios
| Columna | Tipo | Restricciones |
|---|---|---|
| `owner_id` | bigint | PK, NOT NULL |
| `first_name` | varchar(100) | NOT NULL |
| `last_name` | varchar(100) | NOT NULL |
| `company_name` | varchar(150) | |
| `email` | varchar(150) | NOT NULL |
| `phone` | varchar(30) | |
| `tax_id` | varchar(50) | |
| `address_line1` | varchar(150) | |
| `address_line2` | varchar(150) | |
| `city` | varchar(100) | |
| `state` | varchar(100) | |
| `country` | varchar(100) | |
| `postal_code` | varchar(20) | |
| `created_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |
| `updated_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |

---

### 2. `locations` — Ubicaciones
| Columna | Tipo | Restricciones |
|---|---|---|
| `location_id` | bigint | PK, NOT NULL |
| `country` | varchar(100) | NOT NULL |
| `state` | varchar(100) | |
| `city` | varchar(100) | NOT NULL |
| `district` | varchar(100) | |
| `address_line1` | varchar(150) | NOT NULL |
| `address_line2` | varchar(150) | |
| `postal_code` | varchar(20) | |
| `latitude` | numeric(9,6) | |
| `longitude` | numeric(9,6) | |
| `created_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |

---

### 3. `accommodation_types` — Tipos de Alojamiento
| Columna | Tipo | Restricciones |
|---|---|---|
| `accommodation_type_id` | integer | PK, NOT NULL |
| `type_name` | varchar(50) | NOT NULL |
| `description` | text | |

---

### 4. `accommodations` — Alojamientos
| Columna | Tipo | Restricciones |
|---|---|---|
| `accommodation_id` | bigint | PK, NOT NULL |
| `owner_id` | bigint | FK → owners, NOT NULL |
| `accommodation_type_id` | integer | FK → accommodation_types, NOT NULL |
| `location_id` | bigint | FK → locations, NOT NULL |
| `name` | varchar(150) | NOT NULL |
| `description` | text | |
| `max_guests` | integer | NOT NULL, CHECK > 0 |
| `bedroom_count` | integer | DEFAULT 1, CHECK >= 0 |
| `bathroom_count` | integer | DEFAULT 1, CHECK >= 0 |
| `base_price_per_night` | numeric(10,2) | NOT NULL, CHECK >= 0 |
| `currency_code` | char(3) | DEFAULT 'USD' |
| `check_in_time` | time | |
| `check_out_time` | time | |
| `is_active` | boolean | DEFAULT true |
| `created_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |
| `updated_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |

---

### 5. `amenities` — Amenidades
| Columna | Tipo | Restricciones |
|---|---|---|
| `amenity_id` | integer | PK, NOT NULL |
| `amenity_name` | varchar(100) | NOT NULL |
| `description` | text | |

---

### 6. `accommodation_amenities` — Amenidades por Alojamiento *(tabla pivote)*
| Columna | Tipo | Restricciones |
|---|---|---|
| `accommodation_id` | bigint | PK, FK → accommodations (CASCADE) |
| `amenity_id` | integer | PK, FK → amenities (CASCADE) |

---

### 7. `rooms` — Habitaciones
| Columna | Tipo | Restricciones |
|---|---|---|
| `room_id` | bigint | PK, NOT NULL |
| `accommodation_id` | bigint | FK → accommodations (CASCADE), NOT NULL |
| `room_name` | varchar(100) | NOT NULL |
| `room_code` | varchar(50) | |
| `floor_number` | integer | |
| `capacity` | integer | NOT NULL, CHECK > 0 |
| `bed_count` | integer | DEFAULT 1, CHECK >= 0 |
| `room_price_per_night` | numeric(10,2) | CHECK >= 0 |
| `is_available` | boolean | DEFAULT true |
| `created_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |
| `updated_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |

---

### 8. `guests` — Huéspedes
| Columna | Tipo | Restricciones |
|---|---|---|
| `guest_id` | bigint | PK, NOT NULL |
| `first_name` | varchar(100) | NOT NULL |
| `last_name` | varchar(100) | NOT NULL |
| `email` | varchar(150) | NOT NULL |
| `phone` | varchar(30) | |
| `date_of_birth` | date | |
| `nationality` | varchar(100) | |
| `passport_number` | varchar(50) | |
| `emergency_contact_name` | varchar(150) | |
| `emergency_contact_phone` | varchar(30) | |
| `created_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |
| `updated_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |

---

### 9. `booking_statuses` — Estados de Reserva
| Columna | Tipo | Restricciones |
|---|---|---|
| `booking_status_id` | integer | PK, NOT NULL |
| `status_name` | varchar(50) | NOT NULL |
| `description` | text | |

---

### 10. `bookings` — Reservas
| Columna | Tipo | Restricciones |
|---|---|---|
| `booking_id` | bigint | PK, NOT NULL |
| `guest_id` | bigint | FK → guests, NOT NULL |
| `accommodation_id` | bigint | FK → accommodations, NOT NULL |
| `room_id` | bigint | FK → rooms |
| `booking_status_id` | integer | FK → booking_statuses, NOT NULL |
| `check_in_date` | date | NOT NULL |
| `check_out_date` | date | NOT NULL, CHECK > check_in_date |
| `adult_count` | integer | DEFAULT 1, CHECK >= 1 |
| `child_count` | integer | DEFAULT 0, CHECK >= 0 |
| `total_nights` | integer | GENERATED (check_out - check_in) |
| `subtotal_amount` | numeric(10,2) | NOT NULL, CHECK >= 0 |
| `tax_amount` | numeric(10,2) | DEFAULT 0, CHECK >= 0 |
| `discount_amount` | numeric(10,2) | DEFAULT 0, CHECK >= 0 |
| `total_amount` | numeric(10,2) | NOT NULL, CHECK >= 0 |
| `special_requests` | text | |
| `booking_reference` | varchar(50) | NOT NULL |
| `booked_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |
| `created_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |
| `updated_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |

---

### 11. `booking_guests` — Huéspedes por Reserva
| Columna | Tipo | Restricciones |
|---|---|---|
| `booking_guest_id` | bigint | PK, NOT NULL |
| `booking_id` | bigint | FK → bookings (CASCADE), NOT NULL |
| `first_name` | varchar(100) | NOT NULL |
| `last_name` | varchar(100) | NOT NULL |
| `age` | integer | CHECK >= 0 |
| `document_number` | varchar(50) | |
| `created_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |

---

### 12. `payments` — Pagos
| Columna | Tipo | Restricciones |
|---|---|---|
| `payment_id` | bigint | PK, NOT NULL |
| `booking_id` | bigint | FK → bookings (CASCADE), NOT NULL |
| `payment_date` | timestamp | DEFAULT CURRENT_TIMESTAMP |
| `amount` | numeric(10,2) | NOT NULL, CHECK >= 0 |
| `payment_method` | varchar(50) | NOT NULL |
| `payment_status` | varchar(50) | NOT NULL |
| `transaction_reference` | varchar(100) | |
| `notes` | text | |
| `created_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |

---

### 13. `reviews` — Reseñas
| Columna | Tipo | Restricciones |
|---|---|---|
| `review_id` | bigint | PK, NOT NULL |
| `booking_id` | bigint | FK → bookings (CASCADE), NOT NULL |
| `guest_id` | bigint | FK → guests, NOT NULL |
| `accommodation_id` | bigint | FK → accommodations, NOT NULL |
| `rating` | integer | NOT NULL, CHECK 1–5 |
| `review_title` | varchar(150) | |
| `review_text` | text | |
| `review_date` | timestamp | DEFAULT CURRENT_TIMESTAMP |
| `created_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |

---

### 14. `staff_users` — Usuarios del Sistema
| Columna | Tipo | Restricciones |
|---|---|---|
| `staff_user_id` | bigint | PK, NOT NULL |
| `first_name` | varchar(100) | NOT NULL |
| `last_name` | varchar(100) | NOT NULL |
| `email` | varchar(150) | NOT NULL |
| `password_hash` | text | NOT NULL |
| `role_name` | varchar(50) | NOT NULL |
| `is_active` | boolean | DEFAULT true |
| `created_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |
| `updated_at` | timestamp | DEFAULT CURRENT_TIMESTAMP |

---

## Relaciones (Foreign Keys)

```
owners ──────────────────────────► accommodations
locations ───────────────────────► accommodations
accommodation_types ─────────────► accommodations
accommodations ──────────────────► accommodation_amenities
amenities ───────────────────────► accommodation_amenities
accommodations ──────────────────► rooms
guests ──────────────────────────► bookings
accommodations ──────────────────► bookings
rooms ───────────────────────────► bookings
booking_statuses ────────────────► bookings
bookings ────────────────────────► booking_guests  (CASCADE)
bookings ────────────────────────► payments        (CASCADE)
bookings ────────────────────────► reviews         (CASCADE)
guests ──────────────────────────► reviews
accommodations ──────────────────► reviews
```

---

## Instrucciones de Restauración

```bash
# 1. Crear la base de datos
psql -U postgres -c "CREATE DATABASE accommodations_tourism
  WITH TEMPLATE=template0 ENCODING='UTF8'
  LOCALE_PROVIDER=libc LOCALE='en_US.UTF-8';"

# 2. Restaurar el esquema y datos
psql -U postgres -d accommodations_tourism -f accommodation_database_restore.sql
```
