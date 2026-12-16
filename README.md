# cosmetics-sql

Where do shoppers drop off between viewing a product and buying it, and what could a product team do about it?

This is a SQL analysis of five months of event data from an online cosmetics shop, run in two-week sprints like a real product backlog.

## Data
[eCommerce Events History in Cosmetics Shop](https://www.kaggle.com/datasets/mkechinov/ecommerce-events-history-in-cosmetics-shop) (Kaggle): Oct 2019 to Feb 2020, five monthly CSV files. 
Each row is one event: 
  - view
  - cart
  - remove_from_cart
  - purchase
with product, brand, price, user and session.

## Tools
DuckDB, SQL, GitHub Projects for the backlog.

## Questions
1. What share of viewers add to cart, and what share of those buy?
2. Which categories and brands lose the most shoppers between cart and purchase?
3. How does the funnel change by month (does the holiday season look different)?

## Status
Sprint 1 (16–29 Dec): load and clean the data, first funnel query.
Progress is on the project board: 
https://github.com/users/sandra-assaf/projects/1

## Cleaning decisions


## Findings
