CREATE TABLE users (
    id SERIAL PRIMARY KEY, #each user id
    name VARCHAR(100) NOT NULL, #user name
    email VARCHAR(255) UNIQUE NOT NULL, #mail
    password VARCHAR(255) NOT NULL, #password stored not use plain text
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP #User eppo create pannanga nu store pannum.
);