USE takeaway;
CREATE TABLE IF NOT EXISTS hotel_login (username VARCHAR(50) PRIMARY KEY,password VARCHAR(255) NOT NULL);
CREATE TABLE IF NOT EXISTS order_workflow (
 order_id INT PRIMARY KEY,
 status ENUM('PENDING','PREPARING','READY','ASSIGNED','OUT_FOR_DELIVERY','DELIVERED') NOT NULL DEFAULT 'PENDING',
 received_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 prep_deadline DATETIME NULL,
 delivery_id INT NULL,
 FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);
INSERT IGNORE INTO order_workflow(order_id) SELECT order_id FROM orders;
DROP TRIGGER IF EXISTS takeaway_order_workflow_insert;
CREATE TRIGGER takeaway_order_workflow_insert AFTER INSERT ON orders FOR EACH ROW
 INSERT INTO order_workflow(order_id) VALUES (NEW.order_id);
