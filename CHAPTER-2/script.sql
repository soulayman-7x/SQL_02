-- STEP 1: Count the number of items
select count(*) AS total_article from article;

-- STEP 2: Calculate the most recent date
select max(article_date_pub) AS last_pub from article;

-- STEP 3: Count the items per user
select user_id, count(*) AS nb_articles
from article
group by user_id;

-- STEP 4: Filter with HAVING
select user_id, count(*) AS nb_articles
from article
group by user_id 
having count(*) >=1;

-- STEP 5: Calculate the average of a field
-- >> add views column
alter table article add column article_views INT default 0;
-- >> insert data into table
update article set article_views = 130 where article_id = 1;
update article set article_views = 40 where article_id = 2;
update article set article_views = 300 where article_id = 3;
-- >> calculate the average
select avg(article_views) AS average_views from article;



