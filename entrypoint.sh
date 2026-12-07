#!/bin/bash

# Wait for PostgreSQL to be ready
until pg_isready -h db -p 5432 -U user -d brain_tumor_db; do
  echo "Waiting for database..."
  sleep 2
done

echo "Database is ready!"

# Apply the Prisma schema; this project does not include migration files.
prisma db push

# Start the application with hypercorn
hypercorn app:app --bind 0.0.0.0:5000