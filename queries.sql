--Welcome text for the homepage
--• List of the top level departments with fields needed for the homepage
--• List of the featured products with fields needed for the homepage
--• Given a product, list all keyword-related products
--• Given a department, list of all its products (title, short description, current retail price) with their
--  average rating
--• List of all products on sale sorted by the discount percentage (starting with the biggest discount)'

-- welcome text for the homepage 
SELECT long_description FROM department WHERE title = 'Home';

-- change parent of to child_of later TODO
select title, short_description, page_link from department where child_of = 1;
-- list all featured products
SELECT title, short_description, price_without_tax, discount
FROM product p
INNER JOIN leaf_dept_contains_product ldp
ON p.product_id = ldp.product_id where ldp.dept_id = 1;
--given a product list all keyword related products
SELECT title, short_description, price_without_tax, discount
FROM product
WHERE product_id IN (
        SELECT product_id
        FROM keywords
        WHERE keyword IN (SELECT keyword FROM keywords WHERE product_id = 1)
      )
  AND product_id <> 1;
--• Given a department, list of all its products (title, short description, current retail price) with their
--  average rating
SELECT p.title, p.short_description, p.price_without_tax, -- get product info
       AVG(ur.rating) AS avg_rating
FROM product p -- from products
INNER JOIN leaf_dept_contains_product ldp ON p.product_id = ldp.product_id -- Connect to the leaf_dept table and show Only the departments products
LEFT JOIN user_review ur ON ur.product_id = p.product_id -- LEFT JOIN to also show products without ratings
WHERE ldp.dept_id = 4 -- where department id=4
GROUP BY p.product_id, p.title, p.short_description, p.price_without_tax; -- count the avrage per product

--• List of all products on sale sorted by the discount percentage (starting with the biggest discount)'
SELECT title, short_description, price_without_tax, discount FROM product where discount > 0 ORDER BY discount DESC;

--adding indexes
CREATE INDEX PROD_DISCOUNT_INDEX ON product (discount desc)
CREATE INDEX DEPT_TITLE_INDEX ON department (title)