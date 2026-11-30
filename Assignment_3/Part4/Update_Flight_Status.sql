/*
Task:
Change the status of flights that:

- Originate from Chennai or Coimbatore.
- Currently have a Scheduled status.

Set their status to Delayed.
*/



UPDATE flights
SET status = 'Delayed'
WHERE source_city IN ('Chennai', 'Coimbatore')
AND status = 'Scheduled';