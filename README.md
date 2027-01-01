# Cookie Kitchen (Cookie Grandma)

A B2C online cookie shop built with Java Servlets, JSP and JDBC, without a web framework. Customers browse, fill a cart and place orders. Admins manage orders and products.

## Features

**Customers**
- Register, log in and log out, with BCrypt password hashing
- Menu with search and category filter, and product detail pages
- Database-backed cart with an item count in the navbar
- Checkout with Cash on Delivery or a demo "online" option (no real payment)
- Order success page and order history with status stamps

**Admins**
- Dashboard: total orders, orders by status, revenue, customer count and low-stock list
- Move orders through their statuses, or cancel them and restock
- Add, edit and retire products

## Tech stack

Java 21, Jakarta Servlet 6, JSP and JSTL 3, JDBC, MySQL/MariaDB, Maven, Tomcat 10.1, HTML, CSS and vanilla JavaScript.

## Project structure

```
src/main/java/
  model/      data classes
  dao/        SQL access
  servlet/    request handling
  filter/     login check, admin check, cart count
  util/       database connection
  exception/  order errors
src/main/webapp/   JSP pages, css/, js/, admin/
database/          schema and sample data
```

## Design decisions

- **Cart in the database:** it survives logout and restarts.
- **Checkout in one transaction:** the address, stock, order, items and cart change together, or everything rolls back.
- **No overselling:** stock is reduced only where `stock >= quantity`.
- **Price snapshot:** `order_items.price_at_purchase` keeps old orders correct after price changes.
- **`BigDecimal` for money:** avoids floating-point rounding errors.
- **Ownership checks:** the user id comes from the session, never from the request.
- **State machine in an enum:** `PLACED -> BAKING -> OUT_FOR_DELIVERY -> DELIVERED`, and only a `PLACED` order can be cancelled.
- **Conditional updates:** a status changes only if it still has the expected value.
- **Tokens and redirects:** checkout and admin forms carry a session token.
- **Retire, don't delete:** products are marked unavailable so order history stays intact.

## Setup

Requirements: JDK 21, Maven, Tomcat 10.1 and MySQL or MariaDB (XAMPP works).

1. Clone the repository.
   ```
   git clone https://github.com/Rudra-salunke/cookie-kitchen.git
   ```
2. Create a database named `cookie_kitchen`.
3. Import `database/schema.sql`, then `database/semple_data.sql`.
4. Copy `src/main/resources/db.properties.example` to `db.properties` in the same folder and set your login. For an empty password, write `db.password=` with no quotes.
5. Build with `mvn clean package` and deploy `target/Cookie-kitchen.war` to Tomcat, or run it from IntelliJ with Smart Tomcat.
6. Open `http://localhost:8080/Cookie-kitchen/`.

### Create an admin

Register a normal account, then run this and log in again:

```sql
UPDATE users SET role = 'ADMIN' WHERE email = 'your@email.com';
```

## Known limitations

- Online payment is a demo, and there is no payment status or refund handling.
- Editing a product overwrites its stock with the entered value.
- A failed admin form validation does not keep what was typed.
- The `reviews` table exists, but reviews are not built yet.
- The admin pages are not fully styled yet.
- There are no automated tests yet.
