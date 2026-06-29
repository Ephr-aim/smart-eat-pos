#!/bin/bash
# Fresh installation script - creates empty database with menu and admin

DB_NAME="bulanda_canteen"
DB_USER="postgres"

echo "========================================="
echo "Bulanda Canteen POS - Fresh Installation"
echo "========================================="

# Drop existing database if exists
echo "Dropping existing database..."
sudo -u postgres psql -c "DROP DATABASE IF EXISTS $DB_NAME;"

# Create new database
echo "Creating new database..."
sudo -u postgres psql -c "CREATE DATABASE $DB_NAME;"

# Create schema
echo "Creating database schema..."
sudo -u postgres psql -d $DB_NAME -f database/schema.sql

# Insert seed data (menu + admin)
echo "Inserting menu items and admin account..."
sudo -u postgres psql -d $DB_NAME -f database/seed.sql

echo "========================================="
echo "Installation complete!"
echo "Default admin login:"
echo "  Username: admin"
echo "  Password: admin123"
echo "========================================="
