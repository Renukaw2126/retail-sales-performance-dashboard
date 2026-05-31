ALTER TABLE retail_clean 
RENAME COLUMN `Account Manager` TO account_manager,
RENAME COLUMN `Cost Price` TO cost_price,
RENAME COLUMN `Customer Name` TO customer_name,
RENAME COLUMN `Customer Type` TO customer_type,
RENAME COLUMN `Discount $` TO discount_amount,
RENAME COLUMN `Discount %` TO discount_percent,
RENAME COLUMN `Order Date` TO order_date,
RENAME COLUMN `Order No` TO order_no,
RENAME COLUMN `Order Priority` TO order_priority,
RENAME COLUMN `Order Quantity` TO order_quantity,
RENAME COLUMN `Order Total` TO order_total,
RENAME COLUMN `Product Category` TO product_category,
RENAME COLUMN `Product Container` TO product_container,
RENAME COLUMN `Product Name` TO product_name,
RENAME COLUMN `Profit Margin` TO profit_margin,
RENAME COLUMN `Retail Price` TO retail_price,
RENAME COLUMN `Ship Date` TO ship_date,
RENAME COLUMN `Ship Mode` TO ship_mode,
RENAME COLUMN `Shipping Cost` TO shipping_cost,
RENAME COLUMN `Sub Total` TO sub_total;

SET SQL_SAFE_UPDATES = 0;

UPDATE retail_clean
SET cost_price = REPLACE(cost_price,"$",""),
    retail_price = REPLACE(retail_price,'$',''),
    profit_margin = REPLACE(profit_margin,'$',''),
    sub_total = REPLACE(sub_total,'$',''),
    discount_amount = REPLACE(discount_amount,'$',''),
    order_total = REPLACE(order_total,'$',''),
    shipping_cost = REPLACE(shipping_cost,'$',''),
    Total = REPLACE(Total,'$','');

UPDATE retail_clean
SET order_date = STR_TO_DATE(order_date,'%d-%m-%Y'),
    ship_date = STR_TO_DATE(ship_date,'%d-%m-%Y');

ALTER TABLE retail_clean
MODIFY order_date DATE,
MODIFY ship_date DATE,

MODIFY cost_price DECIMAL(10,2),
MODIFY retail_price DECIMAL(10,2),
MODIFY profit_margin DECIMAL(10,2),

MODIFY sub_total DECIMAL(10,2),
MODIFY discount_percent DECIMAL(5,2),
MODIFY discount_amount DECIMAL(10,2),

MODIFY order_total DECIMAL(10,2),
MODIFY shipping_cost DECIMAL(10,2),

MODIFY Total DECIMAL(10,2);