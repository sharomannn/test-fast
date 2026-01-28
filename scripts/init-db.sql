-- Database initialization script for My Awesome API application
-- This script runs when the PostgreSQL container starts for the first time

-- Create the main user
CREATE USER my_awesome_api_user WITH PASSWORD 'my_awesome_api_password';

-- Create the database
CREATE DATABASE my_awesome_api OWNER my_awesome_api_user;

-- Grant privileges
GRANT ALL PRIVILEGES ON DATABASE my_awesome_api TO my_awesome_api_user;

-- Connect to the my_awesome_api database
\c my_awesome_api;

-- Create extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- Set timezone
SET timezone = 'UTC';

-- Grant schema privileges
GRANT ALL ON SCHEMA public TO my_awesome_api_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO my_awesome_api_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO my_awesome_api_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO my_awesome_api_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO my_awesome_api_user;
