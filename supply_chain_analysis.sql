CREATE DATABASE supply_chain_ops;
USE supply_chain_ops;
CREATE TABLE supply_chain_data (
    product_type VARCHAR(50),
    sku VARCHAR(30),
    price DECIMAL(10,2),
    availability INT,
    products_sold INT,
    revenue_generated DECIMAL(12,2),
    customer_demographics VARCHAR(30),
    stock_level INT,
    order_quantity INT,
    shipping_time INT,
    shipping_carrier VARCHAR(50),
    shipping_cost DECIMAL(10,2),
    supplier_name VARCHAR(100),
    location VARCHAR(50),
    lead_time INT,
    production_volume INT,
    manufacturing_lead_time INT,
    manufacturing_cost DECIMAL(12,2),
    inspection_result VARCHAR(30),
    defect_rate DECIMAL(5,2),
    transport_mode VARCHAR(30),
    route VARCHAR(50),
    total_cost DECIMAL(12,2)
);
SELECT COUNT(*) FROM supply_chain_data;
SELECT lead_time, manufacturing_lead_time
FROM supply_chain_data
LIMIT 5;

SELECT COUNT(*) AS total_rows
FROM supply_chain_data;

SELECT *
FROM supply_chain_data
LIMIT 10;

DESCRIBE supply_chain_data;

SELECT
    SUM(price IS NULL) AS missing_price,
    SUM(stock_level IS NULL) AS missing_stock,
    SUM(shipping_cost IS NULL) AS missing_shipping_cost,
    SUM(manufacturing_cost IS NULL) AS missing_manufacturing_cost,
    SUM(defect_rate IS NULL) AS missing_defect_rate
FROM supply_chain_data;

SELECT *
FROM supply_chain_data
WHERE
    price < 0
    OR shipping_cost < 0
    OR manufacturing_cost < 0
    OR defect_rate < 0
    OR defect_rate > 100;

SELECT SUM(total_cost) AS total_operational_cost
FROM supply_chain_data;

SELECT AVG(lead_time) AS avg_lead_time
FROM supply_chain_data;

SELECT
    supplier_name,
    SUM(total_cost) AS supplier_cost
FROM supply_chain_data
GROUP BY supplier_name
ORDER BY supplier_cost DESC;

SELECT
    transport_mode,
    AVG(defect_rate) AS avg_defect_rate
FROM supply_chain_data
GROUP BY transport_mode
ORDER BY avg_defect_rate DESC;

SELECT
    route,
    AVG(total_cost) AS avg_route_cost
FROM supply_chain_data
GROUP BY route
ORDER BY avg_route_cost DESC;

SELECT COUNT(*) AS total_rows
FROM supply_chain_data;

SELECT *
FROM supply_chain_data
LIMIT 10;

DESCRIBE supply_chain_data;

SELECT
    SUM(price IS NULL) AS missing_price,
    SUM(stock_level IS NULL) AS missing_stock,
    SUM(shipping_cost IS NULL) AS missing_shipping_cost,
    SUM(manufacturing_cost IS NULL) AS missing_manufacturing_cost,
    SUM(defect_rate IS NULL) AS missing_defect_rate,
    SUM(supplier_name IS NULL) AS missing_supplier
FROM supply_chain_data;

SELECT *
FROM supply_chain_data
WHERE
    price < 0
    OR shipping_cost < 0
    OR manufacturing_cost < 0
    OR defect_rate < 0
    OR defect_rate > 100
    OR stock_level < 0;

SELECT
    SUM(total_cost) AS total_operational_cost
FROM supply_chain_data;

SELECT
    SUM(manufacturing_cost) AS total_manufacturing_cost,
    SUM(shipping_cost) AS total_shipping_cost
FROM supply_chain_data;

SELECT
    supplier_name,
    SUM(total_cost) AS supplier_total_cost
FROM supply_chain_data
GROUP BY supplier_name
ORDER BY supplier_total_cost DESC;

SELECT
    location,
    AVG(lead_time) AS avg_lead_time
FROM supply_chain_data
GROUP BY location
ORDER BY avg_lead_time DESC;

SELECT
    transport_mode,
    AVG(defect_rate) AS avg_defect_rate
FROM supply_chain_data
GROUP BY transport_mode
ORDER BY avg_defect_rate DESC;

SELECT
    production_volume,
    AVG(lead_time) AS avg_lead_time
FROM supply_chain_data
GROUP BY production_volume
ORDER BY production_volume DESC;

SELECT
    manufacturing_lead_time,
    AVG(defect_rate) AS avg_defect_rate
FROM supply_chain_data
GROUP BY manufacturing_lead_time
ORDER BY manufacturing_lead_time;

SELECT
    supplier_name,
    AVG(defect_rate) AS avg_defect_rate,
    SUM(total_cost) AS total_cost
FROM supply_chain_data
GROUP BY supplier_name
ORDER BY total_cost DESC;

SELECT
    supplier_name,
    AVG(lead_time) AS avg_lead_time
FROM supply_chain_data
GROUP BY supplier_name
ORDER BY avg_lead_time DESC;

SELECT
    route,
    AVG(shipping_cost) AS avg_shipping_cost
FROM supply_chain_data
GROUP BY route
ORDER BY avg_shipping_cost DESC;

SELECT
    transport_mode,
    AVG(shipping_time) AS avg_shipping_time,
    AVG(shipping_cost) AS avg_shipping_cost
FROM supply_chain_data
GROUP BY transport_mode
ORDER BY avg_shipping_cost DESC;

SELECT
    product_type,
    stock_level,
    products_sold
FROM supply_chain_data
WHERE stock_level < products_sold
ORDER BY (products_sold - stock_level) DESC;

SELECT
    product_type,
    AVG(order_quantity) AS avg_order_qty,
    AVG(stock_level) AS avg_stock_level
FROM supply_chain_data
GROUP BY product_type;



