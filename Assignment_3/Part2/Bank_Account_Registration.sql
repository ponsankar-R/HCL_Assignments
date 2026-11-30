/*
Task:
Insert the following three account records into the bank_accounts table:

- Account 401: Suresh Kumar, ACC10001, balance 25000.00.
- Account 402: Anitha Devi, ACC10002, balance 45000.00.
- Account 403: Mohan Raj, ACC10003, balance 18000.00.

Do not explicitly specify the status column.
Its default value should automatically be set to Active.
*/


INSERT INTO bank_accounts (account_id, customer_name, account_number, balance)
VALUES
(401, 'Suresh Kumar', 'ACC10001', 25000.00),
(402, 'Anitha Devi', 'ACC10002', 45000.00),
(403, 'Mohan Raj', 'ACC10003', 18000.00);