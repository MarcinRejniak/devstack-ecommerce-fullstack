DELETE FROM `full-stack-ecommerce`.order_item WHERE order_id IN (SELECT id FROM `full-stack-ecommerce`.orders WHERE customer_id = 4);

DELETE FROM `full-stack-ecommerce`.orders WHERE customer_id = 4;

DELETE FROM `full-stack-ecommerce`.address WHERE id IN (7, 8);

DELETE FROM `full-stack-ecommerce`.customer WHERE id=4;