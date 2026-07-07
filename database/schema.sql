-- Database Schema for FindPhone Application
-- Sistema para rastrear y encontrar dispositivos móviles

CREATE TABLE IF NOT EXISTS users (
  id VARCHAR(64) PRIMARY KEY,
  email VARCHAR(255) NOT NULL UNIQUE,
  google_sub VARCHAR(255) UNIQUE,
  keyword_hash VARCHAR(255) NOT NULL,
  api_token_hash VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL
);

CREATE TABLE IF NOT EXISTS locations (
  id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  user_id VARCHAR(64) NOT NULL,
  captured_at DATETIME NOT NULL,
  latitude DECIMAL(10, 7) NOT NULL,
  longitude DECIMAL(10, 7) NOT NULL,
  accuracy DECIMAL(10, 2),
  altitude DECIMAL(10, 2),
  speed DECIMAL(10, 2),
  heading DECIMAL(10, 2),
  battery_level DECIMAL(5, 4),
  address VARCHAR(500),
  address_json JSON,
  created_at DATETIME NOT NULL,
  CONSTRAINT fk_locations_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE
);

CREATE INDEX idx_locations_user_time
  ON locations (user_id, captured_at DESC);
