CREATE TABLE fact_lineitem_dedup (
    fact_id BIGINT PRIMARY KEY,

    date_key INT,
    supplier_key INT,
    nation_key INT,

    quantity DECIMAL(15,2),
    extended_price DECIMAL(15,2),
    discount DECIMAL(5,2),
    tax DECIMAL(5,2)
    
    FOREIGN KEY (date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (supplier_key) REFERENCES dim_supplier(s_suppkey),
    FOREIGN KEY (nation_key) REFERENCES dim_nation(n_nationkey)
);

CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    lship_date DATE
);

CREATE TABLE dim_supplier (
    s_suppkey INT PRIMARY KEY,
    s_name VARCHAR(100)
);

CREATE TABLE dim_nation (
    n_nationkey INT PRIMARY KEY,
    n_name VARCHAR(100)
);

