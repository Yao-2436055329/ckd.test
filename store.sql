-- 创建 products 表
CREATE TABLE IF NOT EXISTS products (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    description VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 插入测试数据
INSERT INTO products (name, price, description) VALUES
('iPhone 15 Pro', 999.99, 'Apple flagship smartphone'),
('Samsung Galaxy S24', 899.99, 'Samsung flagship smartphone'),
('Xiaomi 14', 699.99, 'Xiaomi flagship smartphone'),
('Budget Phone', 199.99, 'Affordable smartphone option');
