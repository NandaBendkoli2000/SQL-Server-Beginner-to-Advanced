-- adding the new clm 
alter table Employee add mobile_no int ;

-- change the datatype of mobile_no 
alter table Employee alter column mobile_no varchar(50);


-- adding multiple clm
alter table Employee add gender varchar(50) , experience int

-- drop the clm name 
alter table Employee drop column gender;

-- adding constraints
alter table Employee alter column mobile_no varchar(20) not null

select * from Employee
