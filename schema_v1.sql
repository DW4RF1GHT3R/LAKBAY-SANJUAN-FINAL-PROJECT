CREATE TABLE user (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(200) NOT NULL,
    is_admin BOOLEAN DEFAULT 0
);

CREATE TABLE resort (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(200) NOT NULL,
    short_name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    image VARCHAR(500) NOT NULL,
    page_link VARCHAR(200) NOT NULL,
    page_route VARCHAR(100)
);

CREATE TABLE booking (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    resort_name VARCHAR(200),
    check_in_date VARCHAR(50),
    check_out_date VARCHAR(50),
    check_in_time VARCHAR(50),
    check_out_time VARCHAR(50),
    adults VARCHAR(10),
    children VARCHAR(10),
    room_type VARCHAR(200),
    FOREIGN KEY (user_id) REFERENCES user(id)
);

CREATE TABLE payment (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    booking_id INTEGER NOT NULL,
    room_type VARCHAR(50) NOT NULL,
    price_per_night FLOAT NOT NULL,
    night INTEGER NOT NULL,
    total_amount FLOAT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    gcash_number VARCHAR(50),
    pay_maya_number VARCHAR(50),
    card_number VARCHAR(50),
    status VARCHAR(50) DEFAULT 'Pending',
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES booking(id) ON DELETE CASCADE
);

CREATE TABLE feedback (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(100) NOT NULL,
    rating INTEGER NOT NULL,
    comments TEXT NOT NULL,
    resort_id INTEGER NOT NULL
);
