CREATE DATABASE BOOTCAMP;

-- book ( ID, Title ,Category ID , Author ID)

CREATE TABLE bootcamp.book(
ID int ,
 TITLE CHAR(40) ,
 Category_ID int,
 Author_ID int
 );
 drop table Bootcamp.book;
 
 -- Author (ID,Name , BookCategory_ID )
 
 CREATE TABLE bootcamp.Author(
ID int ,
 NAME CHAR(40) ,
 BookCategory_ID int
 );
 
 -- Category (ID, Name)

 CREATE TABLE bootcamp.Category(
ID int ,
 Type_Name CHAR(40) 
 );
 
 

