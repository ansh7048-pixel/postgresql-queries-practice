# PostgreSQL Queries Practice - Practice Project

> Academic / practice project. SQL exercises for learning PostgreSQL with a sample schema only.

## Overview
Progressive SQL practice from basic filtering to joins, aggregation, CTEs and window functions, using a small users/products/orders schema.

## Problem
Backend and data roles need confident SQL. This repository builds that skill with realistic e-commerce-style questions.

## Features / topics
- SELECT, WHERE, ORDER BY, LIMIT
- JOINs across users, orders and products
- GROUP BY, HAVING and aggregate functions
- Subqueries and CTEs (WITH)
- Window functions: ROW_NUMBER, RANK

## Tech stack
PostgreSQL, SQL, pgAdmin / psql

## Architecture
Sample schema (users, products, orders) -> numbered practice queries in queries.sql, grouped from basic to advanced with comments explaining each question.

## Setup
1. Install PostgreSQL and create a practice database.
2. Create users, products and orders tables matching the schema in queries.sql.
3. Insert a few sample rows.
4. Run the queries in psql or pgAdmin and compare results.

## Future scope
- Indexing and EXPLAIN ANALYZE performance notes
- Transactions, constraints and normalisation exercises
- Connecting PostgreSQL to the FastAPI starter project
