CREATE TABLE tasks (
    id SERIAL PRIMARY KEY, 
    user_id INTEGER NOT NULL, #Idhu which user created this task nu identify pannum.users id = 1,name = Kavin
    title VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);