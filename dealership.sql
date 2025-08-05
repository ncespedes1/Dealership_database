DROP TABLE --insert table

CREATE TABLE car(
    id INTEGER PRIMARY KEY,
    make VARCHAR(60),
    model VARCHAR(60),
    year INTEGER,
    color VARCHAR(60)
);


CREATE TABLE salesperson(
    id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(360),
    phone_no VARCHAR(20),
    joined_at DATE
);


CREATE TABLE customer(
    id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(360),
    phone_no VARCHAR(20)
);

CREATE TABLE invoice(
    id INTEGER PRIMARY KEY,
    car_id INTEGER NOT NULL,
    salesperson_id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    sales_date DATE,
    sales_price FLOAT,

    FOREIGN KEY (car_id) REFERENCES car(id),
    FOREIGN KEY (salesperson_id) REFERENCES salesperson(id),
    FOREIGN KEY (customer_id) REFERENCES customer(id)
);

CREATE TABLE service_ticket(
    id INTEGER PRIMARY KEY,
    car_id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    price FLOAT,
    serviced_at DATE,

    FOREIGN KEY(car_id) REFERENCES car(id),
    FOREIGN KEY(customer_id) REFERENCES customer(id)
);

CREATE TABLE mechanic(
    id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(360),
    phone_no VARCHAR(20)
);

--JUNCTION TABLE
CREATE TABLE service(
    ticket_id INTEGER NOT NULL,
    mechanic_id INTEGER NOT NULL,

    FOREIGN KEY(ticket_id) REFERENCES service_ticket(id),
    FOREIGN KEY(mechanic_id) REFERENCES mechanic(id)
);


------------- INSERT 5 RECORDS EACH ------------

--car

INSERT INTO car (id, make, model, year, color) 
VALUES 
( 1, 'Toyota', 'Camry', 2023, 'red'),
( 2, 'Honda', 'Civic', 2024, 'grey'),
( 3, 'Ford', 'Mustang', 2023, 'white'),
( 4, 'Toyota', 'Camry', 2022, 'black'),
( 5, 'Lexus', 'RX', 2023, 'red');

--salesperson

INSERT INTO salesperson (id, first_name, last_name, email, phone_no, joined_at) 
VALUES 
( 1, 'Nik', 'Nak', 'niknak@email.com', '555-123-4567','2021-05-13'),
( 2, 'Bing', 'Bong', 'bingbong@email.com', '555-246-4680','2009-02-03'),
( 3, 'Zel', 'Da', 'zelda@email.com', '555-000-5500','2008-04-13'),
( 4, 'Lolly', 'Pop', 'lollypop@email.com', '555-444-3333','2024-06-09'),
( 5, 'Marsh', 'Mellow', 'marshmellow@email.com', '555-987-6543','2024-03-20');

--customer

INSERT INTO customer (id, first_name, last_name, email, phone_no) 
VALUES 
( 1, 'Geralt', 'ofRivia', 'thewitcher@email.com', '123-987-6543'),
( 2, 'Pac', 'Man', 'pacman@email.com', '123-987-6543'),
( 3, 'Sonic', 'Hedgehog', 'speedyboi@email.com', '123-987-6543'),
( 4, 'Donkey', 'Kong', 'bananas@email.com', '123-987-6543'),
( 5, 'Ganon', 'Dragmire', 'hyrulesux@email.com', '123-987-6543');

--invoice

INSERT INTO invoice (id, car_id, salesperson_id, customer_id, sales_date, sales_price) 
VALUES
    (1, 1, 1, 1, '2024-10-02', 40000.00),
    (2, 2, 2, 1, '2024-10-02', 20000.00),
    (3, 3, 2, 2, '2024-10-02', 30000.00),
    (4, 4, 4, 5, '2024-10-02', 25000.00),
    (5, 5, 3, 3, '2024-10-02', 35000.00);


--ticket

INSERT INTO service_ticket (id, car_id, customer_id, price, serviced_at)
VALUES
    (1, 1, 1, 300.00, '2025-01-03'),
    (2, 4, 5, 200.00, '2025-01-15'),
    (3, 2, 1, 350.00, '2025-02-06'),
    (4, 3, 2, 180.00, '2025-04-12'),
    (5, 5, 3, 220.00, '2025-06-27');


--mechanic  

INSERT INTO mechanic (id, first_name, last_name, email, phone_no) 
VALUES 
( 1, 'Bob', 'theBuilder', 'icanfixit@email.com', '777-321-9999'),
( 2, 'Egg', 'Man', 'dreggman@email.com', '777-123-4455'),
( 3, 'Iron', 'Man', 'bestever@email.com', '777-898-7654'),
( 4, 'Opt', 'Prime', 'rollout@email.com', '777-101-0101'),
( 5, 'Shadow', 'Heart', 'healer@email.com', '777-305-1177');

INSERT INTO service (ticket_id, mechanic_id)
VALUES
(1, 2),
(1, 3),
(2, 4),
(3, 2),
(4, 5),
(5, 1);
