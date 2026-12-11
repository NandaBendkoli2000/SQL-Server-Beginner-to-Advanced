

--this two are used to listing the all existing databases

--this will give all db names and remarks and size of db
exec sp_databases;

--and this gives just db name no size and remakrs 
select name from sys.databases