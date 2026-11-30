/*
Task:
Update the contact number of the patient who:

- Has patient ID 1003.
- Has an incorrectly entered contact number.

Set the correct contact number to 9876543212.
*/


UPDATE patients
SET contact_number = '9876543212'
WHERE patient_id = 1003;