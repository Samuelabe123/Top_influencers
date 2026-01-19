/* Creating a database called Top_influencers */
--CREATE DATABASE Top_influencers
USE Top_influencers;
/*CREATING SCHEMAS CALL raw (to hold the raw table)
*/
IF NOT EXISTS (
    SELECT *
    FROM sys.schemas
    WHERE name= 'raw'
)
    BEGIN
        EXEC('CREATE SCHEMA raw')
    END

/*
CREATING A NEW SCHEMA CALLED top_influencers
--Checking if the database 'Top_influencers' exists
Creating a schema called top_Influencer
*/
-- 
IF NOT EXISTS (
    SELECT *
    FROM SYS.databases
    WHERE name = 'Top_influencers'
)
BEGIN
    CREATE DATABASE Top_influencers
    IF NOT EXISTS (
        SELECT * 
        FROM sys.schemas
        WHERE name= 'top_Influencer'
    )
    BEGIN 
        EXEC('CREATE SCHEMA top_Influencer')
    END
END

-- Getting the distinct numbers of countries
SELECT 
    COUNT(DISTINCT country)
FROM top_influencers.Top_influencers


/* DATA CLEANING */
-- Droping the catagory column
ALTER TABLE top_influencers.Top_influencers
DROP COLUMN category_name

-- Cleaning spaces in fullName
UPDATE top_influencers.Top_influencers
SET fullName = TRIM(fullName)
WHERE fullName !=TRIM(fullName)

-- Cleaning spaces in username columns the and making
UPDATE top_influencers.Top_influencers
SET username = TRIM(username)
WHERE username !=TRIM(username)

-- Changing soccer to football
UPDATE top_influencers.Top_influencers
SET main_topic= 'football'
WHERE main_topic= 'soccer'
-- Replacing fullName with username where names are not alphabet or clear
UPDATE top_influencers.Top_influencers
SET fullName= username
WHERE fullName NOT LIKE '%[A-Za-z]%' 







