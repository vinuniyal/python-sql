set search_path to roadmap;
SELECT * FROM roadmap.customers;   
SELECT * FROM roadmap.accounts;    
SELECT * FROM transactions; 

 select txn_Date as date, txn_type as kind, amount as balance from transactions where txn_date > '2026-01-02';
 select customer_id, account_type as kind, opened_on as signin from accounts where account_type = 'current';
 select city as resident, joined_on as signedin from customers where city = 'Mumbai';
 select account_id from transactions where status = 'failed' or status = 'pending'; 