select * from bootcamp.book;
 
 select * from bootcamp.author;
 
 select * from  bootcamp.category;
 
 -- write a query that will display only titles of the books from book table
 
 select title from book;
 
  -- write a query that will display only authors of the books from author table
 
select name from author;
  
-- write a query that will display only categories of the books from category table

select type_name from category;

-- write a query and filter data such that values have category id as 1

select * from book where category_id =1;

-- write a query and filter data such that values have type name  as  technology

select * from category where Type_name = "Technology";

-- write a query which will display category ids with their respective amount of books

select Category_ID, count(title) from book group by 1 ;

-- write a query which will display category ids with their respective amount of books

select Author_id, count(title) from book group by 1 ;

-- 

select distinct author_id from book;

--

select sum(id) from book;

-- write a query to display highest amount of book writen by single author

select Author_ID,count(title) from book group by 1 order by 2 desc limit 1;




