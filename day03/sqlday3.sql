set search_path to roadmap;

-- In one query show COUNT(*), COUNT(city) and COUNT(DISTINCT city).
SELECT COUNT(*) AS total_rows, COUNT(city) AS city_not_null, COUNT(DISTINCT city) AS unique_cities FROM contacts;

--In one query show COUNT(phone) and COUNT(email).
SELECT COUNT(phone) AS total_phones, COUNT(email) AS total_emails FROM contacts;

--List the contacts whose city is NULL.
SELECT * FROM contacts WHERE city IS NULL;

-- List contacts whose city is an empty string.
SELECT * FROM contacts WHERE city = '';

--How many rows does WHERE city = NULL return.
SELECT * FROM contacts WHERE city = NULL;
-- '=' doesnt work in null

--Count contacts whose city is exactly Delhi, then count using LOWER().
SELECT COUNT(*) FROM contacts WHERE city = 'Delhi';
SELECT COUNT(*) FROM contacts WHERE LOWER(city) = 'delhi';


--Show every contact with 'Unknown' in place of missing city using COALESCE.
SELECT contact_id, name, COALESCE(city, 'Unknown') AS city, phone, email FROM contacts;

--List contacts with both phone and email missing.
SELECT * FROM contacts WHERE phone IS NULL AND email IS NULL;

--Count contacts whose city is NULL or an empty string.
SELECT COUNT(*) FROM roadmap.contacts WHERE city IS NULL OR city = '';