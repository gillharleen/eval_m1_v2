-- Website app database (OLTP): our own system, 3NF with keys
create schema if not exists web_app;

create table web_app.products (
    product_id    int primary key,
    product_name  text not null,
    category      text not null,
    price         numeric(10,2) not null,
    updated_at    timestamp not null
);

create table web_app.customers (
    customer_id   int primary key,
    full_name     text,
    email         text not null,
    city          text,
    created_at    timestamp not null,
    updated_at    timestamp not null
);

create table web_app.orders (
    order_id      int primary key,
    customer_id   int not null references web_app.customers (customer_id),
    order_date    date not null,
    status        text not null,
    updated_at    timestamp not null
);

create table web_app.order_items (
    order_item_id int primary key,
    order_id      int not null references web_app.orders (order_id),
    product_id    int not null references web_app.products (product_id),
    quantity      int not null,
    unit_price    numeric(10,2) not null
);

insert into web_app.products values
(1, 'Neem Cream',      'Skincare', 24.50, '2026-10-01 09:00:00'),
(2, 'Amla Oil',        'Haircare', 12.00, '2026-10-01 09:00:00'),
(3, 'Tulsi Soap',      'Wellness', 11.00, '2026-10-01 09:00:00'),
(4, 'Kumkumadi Serum', 'Skincare', 48.00, '2026-10-01 09:00:00'),
(5, 'Brahmi Oil',      'Haircare', 18.25, '2026-10-01 09:00:00');

insert into web_app.customers values
(1, 'aArAv   mEhTa', 'aarav.mehta@example.com',       ' delhi ',   '2026-10-26 10:00:00', '2026-10-26 10:00:00'),
(2, 'Priya Nair',    'PRIYA.NAIR@EXAMPLE.COM',        'Bengaluru', '2026-10-27 10:00:00', '2026-11-15 10:00:00'),
(3, 'Rohan Gupta',   '  rohan.gupta@example.com  ',   'Jaipur',    '2026-10-28 10:00:00', '2026-10-28 10:00:00'),
(4, 'Simran Kaur',   'simran.kaur@example.com',       'Amritsar',  '2026-10-29 10:00:00', '2026-10-29 10:00:00');

insert into web_app.orders values
(1, 1, '2026-11-02', 'completed',   '2026-11-02 00:00:00'),
(2, 2, '2026-11-05', ' Completed ', '2026-11-05 00:00:00'),
(3, 3, '2026-11-08', 'shipped',     '2026-11-08 00:00:00'),
(4, 4, '2026-11-12', 'cancelled',   '2026-11-12 00:00:00'),
(5, 2, '2026-11-20', 'shipped',     '2026-11-20 00:00:00');

insert into web_app.order_items values
(1, 1, 1, 2, 24.50),
(2, 1, 2, 1, 12.00),
(3, 2, 4, 1, 48.00),
(4, 3, 3, 3, 11.00),
(5, 4, 5, 1, 18.25),
(6, 5, 2, 2, 12.00),
(7, 5, 1, 0, 24.50);