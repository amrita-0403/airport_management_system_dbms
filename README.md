# Airport Management System (DBMS Project)

## Overview

The **Airport Management System** is a database project designed to manage passenger details, flight information, airline data, bookings, and payments.
The system demonstrates how relational databases can efficiently organize and retrieve data related to airport operations.

This project was implemented using **SQLPlus (Oracle)** and includes database schema creation, data insertion, and multiple SQL queries for retrieving meaningful information.

## Objectives

* To design a relational database for managing airport operations.
* To implement tables with primary keys and foreign key relationships.
* To perform SQL queries using joins, aggregation, and subqueries.
* To demonstrate practical use of DBMS concepts.

## Database Schema

The database contains the following main entities:

1. **Passenger**
  Stores passenger personal details and seat information.

2. **Airline**
   Contains airline status and seat capacity details.

3. **Flight**
   Stores flight information such as flight number, destination, and schedule.

4. **Booking**
   Maintains booking records linking passengers and flights.

5. **Payment**
   Records payment details for bookings.

These tables are related using foreign key constraints to maintain data integrity.


## Features
* Creation of relational database tables
* Implementation of Primary Key and Foreign Key constraints
* Sample data insertion for testing
* Multiple SQL queries demonstrating database operations
* Joins between multiple tables
* Aggregation queries using GROUP BY, HAVING, and COUNT
* Subqueries and filtering

## Technologies Used

Tool: SQLPlus
Language: SQL

## Example Queries
Some example queries implemented in this project include:
* Listing all confirmed bookings
* Displaying passenger names with their booking amount
* Showing booking details with payment information
* Counting passengers booked per flight
* Calculating total revenue collected per flight
* Finding passengers with the highest booking amount

## Project Structure
Airport-Management-System
airport_management.sql
schema.jpg
README.md

