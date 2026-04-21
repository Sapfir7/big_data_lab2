CREATE DATABASE IF NOT EXISTS sales_products_mart;
CREATE DATABASE IF NOT EXISTS sales_customers_mart;
CREATE DATABASE IF NOT EXISTS sales_time_mart;
CREATE DATABASE IF NOT EXISTS sales_stores_mart;
CREATE DATABASE IF NOT EXISTS sales_suppliers_mart;
CREATE DATABASE IF NOT EXISTS sales_quality_mart;USE sales_products_mart;

CREATE TABLE IF NOT EXISTS most_saling_products (
    product_id UInt64,
    product_name String,
    sales_count UInt64
) ENGINE = MergeTree()
ORDER BY (sales_count);

CREATE TABLE IF NOT EXISTS total_price_by_product_categories (
    category_id UInt64,
    category_name String,
    total_price Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (category_id);

CREATE TABLE IF NOT EXISTS average_rating_and_reviews_count_by_products (
    product_id UInt64,
    product_name String,
    rating Decimal32(1),
    reviews UInt64
) ENGINE = MergeTree()
ORDER BY (product_id);
USE sales_customers_mart;

CREATE TABLE IF NOT EXISTS most_buyimg_customers (
    customer_id UInt64,
    customer_first_name String,
    customer_last_name String,
    customer_email String,
    total_price Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (total_price);

CREATE TABLE IF NOT EXISTS customers_distribution_by_countries (
    country String,
    customers_quantity UInt64,
    share Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (country);

CREATE TABLE IF NOT EXISTS average_price_by_customers (
    customer_id UInt64,
    customer_first_name String,
    customer_last_name String,
    average_price Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (customer_id);
USE sales_time_mart;

CREATE TABLE IF NOT EXISTS monthly_trends (
    month Date,
    total_price Decimal64(2),
    sales_count UInt64
) ENGINE = MergeTree()
ORDER BY (month);

CREATE TABLE IF NOT EXISTS month_over_month_price (
    month Date,
    total_price Decimal64(2),
    sales_count UInt64,
    m_o_m_change Nullable(Decimal64(2)),
    m_o_m_change_share Nullable(Decimal64(2))
) ENGINE = MergeTree()
ORDER BY (month);

CREATE TABLE IF NOT EXISTS average_sales_quantity_by_months (
    month Date,
    average_sales_quantity Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (month);
USE sales_stores_mart;

CREATE TABLE IF NOT EXISTS most_price_store (
    store_id UInt64,
    store_name String,
    total_price Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (total_price);

CREATE TABLE IF NOT EXISTS sales_distribution_by_countries (
    country String,
    sales_quantity UInt64,
    share Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (country);

CREATE TABLE IF NOT EXISTS average_price_by_shop (
    store_id UInt64,
    store_name String,
    average_price Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (store_id);
USE sales_suppliers_mart;

CREATE TABLE IF NOT EXISTS most_price_suppliers (
    supplier_id UInt64,
    supplier_name String,
    total_price Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (total_price);

CREATE TABLE IF NOT EXISTS average_product_price_by_supplier  (
    supplier_id UInt64,
    supplier_name String,
    average_product_price Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (supplier_id);

CREATE TABLE IF NOT EXISTS sales_distribution_by_suppliers_countries (
    suppliers_country String,
    sales_quantity UInt64,
    share Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (suppliers_country);
USE sales_quality_mart;

CREATE TABLE IF NOT EXISTS most_rating_products (
    product_id UInt64,
    product_name String,
    rating Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (rating);

CREATE TABLE IF NOT EXISTS least_rating_products (
    product_id UInt64,
    product_name String,
    rating Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (rating);

CREATE TABLE IF NOT EXISTS rating_sales_quantity_correlation (
    correlation Decimal64(2)
) ENGINE = MergeTree()
ORDER BY (correlation);

CREATE TABLE IF NOT EXISTS most_reviews_products (
    product_id UInt64,
    product_name String,
    reviews UInt64
) ENGINE = MergeTree()
ORDER BY (reviews);
