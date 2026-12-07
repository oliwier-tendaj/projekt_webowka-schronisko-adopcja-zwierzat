CREATE TABLE users (
    id         SERIAL PRIMARY KEY,
    email      VARCHAR(255),
    password   VARCHAR(255),
    first_name VARCHAR(100),
    last_name  VARCHAR(100),
    role       VARCHAR(20)
);

CREATE TABLE animals (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(100),
    species     VARCHAR(50),
    breed       VARCHAR(100),
    age         INT,
    description TEXT,
    status      VARCHAR(20)
);

CREATE TABLE volunteers (
    id      SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id)
);

CREATE TABLE adoption_applications (
    id        SERIAL PRIMARY KEY,
    user_id   INT REFERENCES users(id),
    animal_id INT REFERENCES animals(id),
    status    VARCHAR(20)
);

CREATE TABLE walk_slots (
    id        SERIAL PRIMARY KEY,
    animal_id INT REFERENCES animals(id),
    starts_at TIMESTAMP,
    ends_at   TIMESTAMP
);

CREATE TABLE walk_signups (
    id           SERIAL PRIMARY KEY,
    slot_id      INT REFERENCES walk_slots(id),
    volunteer_id INT REFERENCES volunteers(id)
);

CREATE TABLE health_records (
    id          SERIAL PRIMARY KEY,
    animal_id   INT REFERENCES animals(id),
    name        VARCHAR(150),
    entry_date  DATE
);

CREATE TABLE animal_history (
    id         SERIAL PRIMARY KEY,
    animal_id  INT REFERENCES animals(id),
    event_date DATE,
    note       TEXT
);

CREATE TABLE animal_photos (
    id        SERIAL PRIMARY KEY,
    animal_id INT REFERENCES animals(id),
    url       VARCHAR(255)
);
