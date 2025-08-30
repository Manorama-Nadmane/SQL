-- string function

-- CONCAT

SELECT concat("MANORAMA"," ","NADAMANE")AS FULL_NAME;

-- CHAR_LENGHT

SELECT CHAR_LENGTH("WELCOME") AS NAME_LENGHT;

-- UPPER AND LOWER

SELECT upper("MANORAMA") AS UPPER_NAME;
select lower("NADAMAE") AS LOWER_NAME;

-- REPLACE
-- REPLACE(MAIN STRING, WHAT TO RPLACE, REPLACE WITH IT VALUE)

SELECT REPLACE("WELCOME HOME", "HOME", "HOUSE") AS REPLACE_CALUSE ;

-- LEFT, RIGHT, SUBSTRING

SELECT LEFT("HELLO WORLD",5) AS LEFT_PART;
SELECT RIGHT("HELLO WORLD",5) AS RIGHT_PART;
SELECT substring("HELLO WORLD",3,9)AS SUBS;

-- reverse

select reverse("world") as rev;

-- MATH FUNCTION

-- SQRT

select sqrt(625) as val;

-- PI

select pi() as pi_val;

-- SQURRE

select square(15) as val;

-- ROUND

select round(125.391,1) as val;
select round(pi(),1) as val;

-- CELING AND FLOOR


select ceiling(45.35) as val;
select floor(45.76) as val;

-- DATE FUNCTIONS

-- NOW
	select now() as current_date_time;
    
    -- cutdate
    select curdate() as cur_date;
    
    -- curtime
        select curtime() as cur_time;
        
        -- DATE
        
        select date('2025-09-26 16:44:52:571') as con_date ;
        
        -- EXTRACT
        -- EXTRACT(UNIT FROM DATE)
        
		select EXTRACT( MICROSECOND FROM '2025-09-26 16:44:52.571') as MICROSEC;
		select EXTRACT( SECOND FROM '2025-09-26 16:44:52:571') as SEC;
		select EXTRACT( MINUTE FROM '2025-09-26 16:44:52:571') as MIN;
		select EXTRACT( HOUR FROM '2025-09-26 16:44:52:571') as HO;
		select EXTRACT( DAY FROM '2025-09-26 16:44:52:571') as D;
		select EXTRACT( WEEK FROM '2025-02-26 16:44:52:571') as WK;
		select EXTRACT( QUARTER FROM '2025-09-26 16:44:52:571') as QF;
        
        -- AGGREGATE FUNCTIONS
        -- MAX,MIN ,AVG,  SUM, COUNT
        
        -- AVG
        
        SELECT avg(AGE) FROM ITVEDANT.K309;
        
        -- MAX
        
	    SELECT MAX(FIRRST_NAME) FROM ITVEDANT.K309;
        
        -- MIN
        
		SELECT MIN(FIRRST_NAME) FROM ITVEDANT.K309;
        
        -- COUNT
        
	  SELECT COUNT(AGE) FROM ITVEDANT.K309;
      
      -- SUKM
      
	 SELECT SUM(AGE) FROM ITVEDANT.K309;
     
     -- GROUP BY
     
	SELECT GENDER, SUM(AGE) FROM ITVEDANT.K309A GROUP BY GENDER;
 SELECT GENDER,AGE, SUM(AGE) FROM ITVEDANT.K309A GROUP BY  1,2;  
  SELECT GENDER,AGE, SUM(AGE) FROM ITVEDANT.K309A GROUP BY  1,2 ORDER BY 3;
  SELECT GENDER,AVG(AGE) FROM ITVEDANT.K309A GROUP BY GENDER;
  SELECT GENDER,MIN(AGE) FROM ITVEDANT.K309A GROUP BY GENDER;



     
     




        
        





        

        