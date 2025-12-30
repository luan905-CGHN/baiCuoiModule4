create
database dau_gia;

USE
dau_gia;

CREATE TABLE IF NOT EXISTS product_types
(
    id
    INT
    AUTO_INCREMENT
    PRIMARY
    KEY,
    name
    VARCHAR
(
    255
) NOT NULL
    );

CREATE TABLE IF NOT EXISTS products
(
    id
    INT
    AUTO_INCREMENT
    PRIMARY
    KEY,
    name
    VARCHAR
(
    255
) NOT NULL,
    price DECIMAL
(
    15,
    2
) NOT NULL,
    status VARCHAR
(
    255
) NOT NULL,
    product_type_id INT,
    CONSTRAINT fk_product_type
    FOREIGN KEY
(
    product_type_id
) REFERENCES product_types
(
    id
)
    );


INSERT INTO product_types (name)
VALUES ('Electronics'),
       ('Clothing'),
       ('Books'),
       ('Furniture'),
       ('Toys'),
       ('Sports'),
       ('Beauty'),
       ('Automotive'),
       ('Garden'),
       ('Health'),
       ('Music'),
       ('Movies'),
       ('Games'),
       ('Tools'),
       ('Grocery'),
       ('Outdoors'),
       ('Computers'),
       ('Shoes'),
       ('Jewelry'),
       ('Art');

INSERT INTO products (name, price, status, product_type_id)
VALUES ('Smartphone X', 699.99, 'Active', 1),
       ('Laptop Pro', 1299.99, 'Active', 17),
       ('T-Shirt Blue', 19.99, 'In Stock', 2),
       ('Sofa Bed', 450.00, 'Active', 4),
       ('Action Figure', 25.50, 'Out of Stock', 5),
       ('Tennis Racket', 89.00, 'Active', 6),
       ('Lipstick Red', 15.00, 'Active', 7),
       ('Car Wax', 12.50, 'Active', 8),
       ('Garden Hose', 30.00, 'In Stock', 9),
       ('Vitamin C', 10.00, 'Active', 10),
       ('Classic Rock CD', 12.00, 'Active', 11),
       ('Scifi Movie DVD', 14.00, 'Active', 12),
       ('Board Game', 40.00, 'In Stock', 13),
       ('Hammer', 8.99, 'Active', 14),
       ('Organic Coffee', 18.50, 'Active', 15),
       ('Camping Tent', 120.00, 'Active', 16),
       ('Gaming Mouse', 55.00, 'In Stock', 1),
       ('Running Shoes', 65.00, 'Active', 18),
       ('Gold Necklace', 250.00, 'Active', 19),
       ('Abstract Painting', 500.00, 'Sold', 20);
