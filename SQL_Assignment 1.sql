
-- 1.	List all the books that are written by Author Loni and has price  less then 600.
select * from BOOKS
WHERE AUTHOR_NAME = 'Loni' AND COST < 600

-- 2.	List the Issue details for the books that are not returned yet.
select * from ISSUE
where RETURN_DATE is null

-- 3.	Update all the blank return_date with 31-Dec-06 excluding 7005 and 7006.
update ISSUE
set return_date= to_date('31-DEC-2006','DD-MM-YYYY')
where return_date is null and LIB_ISSUE_ID not in (7005, 7006);

-- 4.	List all the Issue details that have books issued for more then 30 days.
select * from ISSUE
where (nvl(return_date, SYSDATE) - Issue_Date)> 30;

-- 5.	List all the books that have price in range of 500 to 750 and has category as Database.
select * from books 
where cost between 500 and 750
and Category ='Database';

-- 6.	List all the books that belong to any one of the following categories Science, Database, Fiction, Management.
select * from books
where Category in ('Science','Database','Fiction','Management');

-- 7.	List all the members in the descending order of Penalty due on them.
select * from MEMBER
order by Penalty_Amount Desc;

-- 8.	List all the books in ascending order of category and descending order of price.
select * from books
order by Category ASC, Cost DESC;

-- 9.	List all the books that contain word SQL in the name of the book.
select * from BOOKS
where BOOK_NAME like '%SQL%';

-- 10.	List all the members whose name starts with R or G and contains letter I in it.
select * from MEMBER
where (MEMBER_NAME like 'R%' or MEMBER_NAME like 'G%')
and MEMBER_NAME like '%i%';

-- 11.	List the entire book name in Init cap and author in upper case in the descending order of the book name.
SELECT Initcap(Book_Name) as Book_Name,
UPPER(Author_name) as Author_Name
from BOOKS
order by BOOK_NAME desc;

-- 12.	List the Issue Details for all the books issue by member 101  with Issue_date and Return Date in following format. ‘Monday, July, 10, 2006’.
SELECT LIB_ISSUE_ID, to_char(Issue_date, 'Day, Month, DD, YYYY'), to_char(Return_Date,'Day, Month, DD, YYYY') 
from ISSUE
where MEMBER_ID=101;

-- 13.	List the data in the book table with category data displayed as  D for Database, S for Science, R for RDBMS and O for all the others.
SELECT BOOK_NAME, Book_No, Author_name, Cost,
CASE Category when 'Database' THEN 'D'
              when 'Science' Then 'S'
              when 'RDBMS' THEN 'R'
              else 'O'
end as Category_Code
from books;

-- 14.	List all the members that became the member in the year 2006.
select * from member
where EXTRACT(year FROM ACC_OPEN_DATE) =2006;

-- 15.	List the Lib_Issue_Id, Issue_Date, Return_Date and No of days Book was issued.
select Lib_Issue_Id, Issue_date, Return_Date, (NVL(Return_Date, SYSDATE)-Issue_Date) as Days_Issued
from ISSUE;

-- 16.	Find the details of the member of the Library in the order of their joining the library.
select *
from member
order by ACC_OPEN_DATE;

-- 17.	Display the count of total no of books issued to Member 101.
select count(*)
from ISSUE
where MEMBER_ID=101;

-- 18.	Display the total penalty due for all the members.
select sum(Penalty_Amount)
from member;

-- 19.	Display the total no of members 
select count(*)
from MEMBER

-- 20.	Display the total no of books issued 
select count(distinct book_no)
from issue;

-- 21.	Display the average membership fees paid by all the members
select avg(fees_paid)
from member;

-- 22.	Display no of months between issue date and return date for all issue
select Lib_Issue_Id, months_between(NVL(return_date, SYSDATE), Issue_date)
from issue;

-- 23.	Display the length of member’s name
select member_name, length(member_name)
from member;

-- 24.	Display the first 5 characters of  membership_type for all members
select member_id, substr(MEMBERSHIP_TYPE,1,5)
from member;

-- 25.	Display the last day of the month of issue date 
select member_id, substr(MEMBERSHIP_TYPE,1,5)
from member;

