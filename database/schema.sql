CREATE TABLE genres(
	id SERIAL PRIMARY KEY,
	genre VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE games(
	id SERIAL PRIMARY KEY,
	title VARCHAR(100) NOT NULL UNIQUE,
	description TEXT,
	release_date DATE NOT NULL,
	image_url TEXT,
	id_genre INT NOT NULL REFERENCES genres(id) ON DELETE RESTRICT,
	developer VARCHAR(50) NOT NULL
);

CREATE TABLE users(
	id SERIAL PRIMARY KEY,
	username VARCHAR(20) NOT NULL UNIQUE,
	email VARCHAR(75) NOT NULL UNIQUE,
	password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE user_games(
	id SERIAL PRIMARY KEY,
	user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
	game_id INT NOT NULL REFERENCES games(id) ON DELETE CASCADE,
	UNIQUE (user_id, game_id),
	status VARCHAR(20) NOT NULL DEFAULT 'Not started'
		CHECK(status IN ('Completed', 'Playing', 'Not started')),
	hours_playing NUMERIC(8,2) NOT NULL DEFAULT 0
		CHECK(hours_playing >= 0),
	rating INT 
		CHECK(rating >= 1 AND rating <= 10),
	review TEXT,
	added_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);