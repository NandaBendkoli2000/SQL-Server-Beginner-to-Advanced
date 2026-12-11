select * from Employee;

--and here both conditions should be true
select * from Employee where salary = 30000 and department = 'Management'

-- Or here there will be atleast 1 condition should be true
select * from Employee where salary = 30000 or department = 'Management'

--101	Aarav	Sharma	aarav.sharma@example.com	Director	Management	180000	2019-02-10	Mumbai
--116	Samadhan	koli	bendkoli@gmail.com	Devops Engineer	Tech	30000	2026-11-20	Nashik