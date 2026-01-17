-- 购买记录表
CREATE TABLE IF NOT EXISTS purchase_record (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    vegetable_id INT NOT NULL,
    vegetable_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES user(id),
    FOREIGN KEY (vegetable_id) REFERENCES vegetable(id)
);

-- 添加索引
CREATE INDEX idx_purchase_user_id ON purchase_record(user_id);
CREATE INDEX idx_purchase_create_time ON purchase_record(create_time);