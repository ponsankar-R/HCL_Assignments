/*
Task:
Update the available copies of books that:

- Belong to the Programming or Database category.

Set the available_copies value to 5 for every qualifying book.
*/



UPDATE books
SET available_copies = 5
WHERE category IN ('Programming', 'Database');