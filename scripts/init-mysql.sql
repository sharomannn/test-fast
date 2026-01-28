-- MySQL initialization script for My Awesome API
-- This script is executed when the MySQL container is first created

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS `my_awesome_api` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create user if it doesn't exist and grant privileges
CREATE USER IF NOT EXISTS 'my_awesome_api_user'@'%' IDENTIFIED BY 'my_awesome_api_password';

-- Grant all privileges on the database to the user
GRANT ALL PRIVILEGES ON `my_awesome_api`.* TO 'my_awesome_api_user'@'%';

-- Flush privileges to apply changes
FLUSH PRIVILEGES;

-- Switch to the created database
USE `my_awesome_api`;

-- Create initial tables (if needed)
-- This is where you can add any initial table creation
-- Note: Alembic migrations will handle the actual schema creation

-- Show current database and user
SELECT DATABASE() as current_database;
SELECT CURRENT_USER() as current_user;
