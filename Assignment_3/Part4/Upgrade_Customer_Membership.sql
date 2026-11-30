/*
Task:
Upgrade customers who:

- Have spent at least 75000.00.

Make the following changes:

- Set their membership to Gold.
- Set their discount percentage to 15.00.
*/


UPDATE customers
SET membership = 'Gold',
    discount = 15.00
WHERE total_spent >= 75000.00;