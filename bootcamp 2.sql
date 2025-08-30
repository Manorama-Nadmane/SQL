
use bootcamp;

-- book 

  INSERT INTO book ( ID,Title ,Category_ID , Author_ID) VALUES (1,"AI A Modern Approach",1,1);
  INSERT INTO book (ID, Title, Category_ID, Author_ID) VALUES (2, 'Foundation', 2, 2);
  INSERT INTO book (ID, Title, Category_ID, Author_ID) VALUES (3, 'Cosmos', 3, 3);
  INSERT INTO book (ID, Title, Category_ID, Author_ID) VALUES(4, 'The Republic', 4, 4);
  INSERT INTO book (ID, Title, Category_ID, Author_ID) VALUES(5, 'Sapiens', 5, 5);
  INSERT INTO book (ID, Title, Category_ID, Author_ID) VALUES(6, 'The Book of Numbers', 6, 6);
  INSERT INTO book (ID, Title, Category_ID, Author_ID) VALUES(7, 'Thinking, Fast and Slow', 7, 7);
  INSERT INTO book (ID, Title, Category_ID, Author_ID) VALUES (8, 'The Wealth of Nations', 8, 8);
  INSERT INTO book (ID, Title, Category_ID, Author_ID) VALUES(9, 'Treatise on Painting', 9, 9);
  INSERT INTO book (ID, Title, Category_ID, Author_ID) VALUES(10, 'Democracy and Education', 10, 10);
  
  -- Author
  
  INSERT INTO Author (ID, NAME, BookCategory_ID) VALUES (1, 'Stuart Russell', 1);
  INSERT INTO Author (ID, NAME, BookCategory_ID) VALUES (2, 'Isaac Asimov', 2);
  INSERT INTO Author (ID, NAME, BookCategory_ID) VALUES (3, 'Carl Sagan', 3);
  INSERT INTO Author (ID, NAME, BookCategory_ID) VALUES (4, 'Plato', 4);
  INSERT INTO Author (ID, NAME, BookCategory_ID) VALUES (5, 'Yuval Noah Harari', 5);
  INSERT INTO Author (ID, NAME, BookCategory_ID) VALUES (6, 'Paul Erdős', 6);
  INSERT INTO Author (ID, NAME, BookCategory_ID) VALUES (7, 'Daniel Kahneman', 7);
  INSERT INTO Author (ID, NAME, BookCategory_ID) VALUES (8, 'Adam Smith', 8);
  INSERT INTO Author (ID, NAME, BookCategory_ID) VALUES (9, 'Leonardo da Vinci', 9);
  INSERT INTO Author (ID, NAME, BookCategory_ID) VALUES (10, 'John Dewey', 10);
  
  -- Category
  
  INSERT INTO Category (ID,Type_Name) VALUES (1, 'Technology');
  INSERT INTO Category (ID,Type_Name) VALUES (2, 'Science Fiction');
  INSERT INTO Category (ID,Type_Name) VALUES (3, 'Science');
  INSERT INTO Category (ID,Type_Name) VALUES (4, 'Philosophy');
  INSERT INTO Category (ID,Type_Name) VALUES (5, 'History');
  INSERT INTO Category (ID,Type_Name) VALUES (6, 'Mathematics');
  INSERT INTO Category (ID,Type_Name) VALUES (7, 'Psychology');
  INSERT INTO Category (ID,Type_Name) VALUES (8, 'Economics');
  INSERT INTO Category (ID,Type_Name) VALUES (9, 'Art');
  INSERT INTO Category (ID,Type_Name) VALUES (10, 'Education');