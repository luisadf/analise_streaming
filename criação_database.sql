DROP DATABASE IF EXISTS streaming_db;
CREATE DATABASE streaming_db;
USE streaming_db;

-- USERS
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender ENUM('Male', 'Female', 'Other'),
    country VARCHAR(50),
    subscription_status ENUM('Free', 'Standard', 'Premium')
);

-- VIDEOS
CREATE TABLE videos (
    video_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200),
    genre VARCHAR(50),
    language_spoken VARCHAR(50),
    duration_minutes INT
);

-- DEVICES
CREATE TABLE devices (
    device_id INT AUTO_INCREMENT PRIMARY KEY,
    device_type VARCHAR(50)
);

-- SESSIONS (fato)
CREATE TABLE sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    video_id INT,
    device_id INT,
    duration_watched DECIMAL(10,2),
    playback_quality ENUM('SD','HD','4K'),
    rating INT,
    interaction_events INT,
    session_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (video_id) REFERENCES videos(video_id),
    FOREIGN KEY (device_id) REFERENCES devices(device_id)
);
