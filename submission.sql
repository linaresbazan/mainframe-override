-- Get all posts in April 2048 with content including "dad" and "emptystack"
SELECT * FROM forum_posts WHERE content ILIKE '%dad%' AND content ILIKE '%emptystack%' AND date BETWEEN '2048-04-01' AND '2048-05-01';

-- Get username of post above (smart-money-44)
SELECT author FROM forum_posts WHERE content ILIKE '%dad%' AND content ILIKE '%emptystack%' AND date BETWEEN '2048-04-01' AND '2048-05-01';

-- Get last name where username is 'smart-money-44' (Steele)
SELECT last_name FROM forum_accounts WHERE username = 'smart-money-44';

-- Get accounts with Steele as last name in forum_accounts
--    username     | first_name | last_name
-----------------+------------+-----------
-- sharp-engine-57 | Andrew     | Steele
-- stinky-tofu-98  | Kevin      | Steele
-- smart-money-44  | Brad       | Steele
SELECT * FROM forum_accounts WHERE last_name = 'Steele';

-- Get accounts with 'Steele' as last name in emptystack_accounts
--   username    |  password   | first_name | last_name
----------------+-------------+------------+-----------
-- triple-cart-38 | password456 | Andrew     | Steele
-- lance-main-11  | password789 | Lance      | Steele
SELECT * FROM emptystack_accounts WHERE last_name = 'Steele';

-- Get all messages containing 'taxi' (from:your-boss-99 / project: TAXI)
SELECT * FROM emptystack_messages WHERE body ILIKE '%taxi%';

-- Get password for username: 'your-boss-99' (notagaincarter)
SELECT password FROM emptystack_accounts where username = 'your-boss-99';

--Get id of project TAXI (DczE0v2b)
SELECT * FROM emptystack_projects WHERE code = 'TAXI';
