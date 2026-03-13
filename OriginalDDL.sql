-- ==========================================
-- 1. TABLE CREATION
-- ==========================================

CREATE TABLE nation (
    n_nationkey  INTEGER NOT NULL,
    n_name       CHAR(25) NOT NULL,
    n_regionkey  INTEGER NOT NULL,
    n_comment    VARCHAR(152)
);

CREATE TABLE region (
    r_regionkey  INTEGER NOT NULL,
    r_name       CHAR(25) NOT NULL,
    r_comment    VARCHAR(152)
);

CREATE TABLE part (
    p_partkey     BIGINT NOT NULL,
    p_name        VARCHAR(55) NOT NULL,
    p_mfgr        CHAR(25) NOT NULL,
    p_brand       CHAR(10) NOT NULL,
    p_type        VARCHAR(25) NOT NULL,
    p_size        INTEGER NOT NULL,
    p_container   CHAR(10) NOT NULL,
    p_retailprice DOUBLE PRECISION NOT NULL,
    p_comment     VARCHAR(23) NOT NULL
);

CREATE TABLE supplier (
    s_suppkey     BIGINT NOT NULL,
    s_name        CHAR(25) NOT NULL,
    s_address     VARCHAR(40) NOT NULL,
    s_nationkey   INTEGER NOT NULL,
    s_phone       CHAR(15) NOT NULL,
    s_acctbal     DOUBLE PRECISION NOT NULL,
    s_comment     VARCHAR(101) NOT NULL
);

CREATE TABLE partsupp (
    ps_partkey     BIGINT NOT NULL,
    ps_suppkey     BIGINT NOT NULL,
    ps_availqty    BIGINT NOT NULL,
    ps_supplycost  DOUBLE PRECISION NOT NULL,
    ps_comment     VARCHAR(199) NOT NULL
);

CREATE TABLE customer (
    c_custkey      BIGINT NOT NULL,
    c_name         VARCHAR(25) NOT NULL,
    c_address      VARCHAR(40) NOT NULL,
    c_nationkey    INTEGER NOT NULL,
    c_phone        CHAR(15) NOT NULL,
    c_acctbal      DOUBLE PRECISION NOT NULL,
    c_mktsegment   CHAR(10) NOT NULL,
    c_comment      VARCHAR(117) NOT NULL
);

CREATE TABLE orders (
    o_orderkey       BIGINT NOT NULL,
    o_custkey        BIGINT NOT NULL,
    o_orderstatus    CHAR(1) NOT NULL,
    o_totalprice     DOUBLE PRECISION NOT NULL,
    o_orderdate      DATE NOT NULL,
    o_orderpriority  CHAR(15) NOT NULL,  
    o_clerk          CHAR(15) NOT NULL, 
    o_shippriority   INTEGER NOT NULL,
    o_comment        VARCHAR(79) NOT NULL
);

CREATE TABLE lineitem (
    l_orderkey       BIGINT NOT NULL,
    l_partkey        BIGINT NOT NULL,
    l_suppkey        BIGINT NOT NULL,
    l_linenumber     BIGINT NOT NULL,
    l_quantity       DOUBLE PRECISION NOT NULL,
    l_extendedprice  DOUBLE PRECISION NOT NULL,
    l_discount       DOUBLE PRECISION NOT NULL,
    l_tax            DOUBLE PRECISION NOT NULL,
    l_returnflag     CHAR(1) NOT NULL,
    l_linestatus     CHAR(1) NOT NULL,
    l_shipdate       DATE NOT NULL,
    l_commitdate     DATE NOT NULL,
    l_receiptdate    DATE NOT NULL,
    l_shipinstruct   CHAR(25) NOT NULL,
    l_shipmode       CHAR(10) NOT NULL,
    l_comment        VARCHAR(44) NOT NULL
);

-- ==========================================
-- 2. PRIMARY KEYS
-- ==========================================

ALTER TABLE part ADD CONSTRAINT part_pkey PRIMARY KEY (p_partkey);

ALTER TABLE supplier ADD CONSTRAINT supplier_pkey PRIMARY KEY (s_suppkey);

ALTER TABLE partsupp ADD CONSTRAINT partsupp_pkey PRIMARY KEY (ps_partkey, ps_suppkey);

ALTER TABLE customer ADD CONSTRAINT customer_pkey PRIMARY KEY (c_custkey);

ALTER TABLE orders ADD CONSTRAINT orders_pkey PRIMARY KEY (o_orderkey);

ALTER TABLE lineitem ADD CONSTRAINT lineitem_pkey PRIMARY KEY (l_orderkey, l_linenumber);

ALTER TABLE nation ADD CONSTRAINT nation_pkey PRIMARY KEY (n_nationkey);

ALTER TABLE region ADD CONSTRAINT region_pkey PRIMARY KEY (r_regionkey);

-- ==========================================
-- 3. FOREIGN KEYS
-- ==========================================

ALTER TABLE nation 
    ADD CONSTRAINT nation_region_fkey FOREIGN KEY (n_regionkey) REFERENCES region(r_regionkey);

ALTER TABLE supplier 
    ADD CONSTRAINT supplier_nation_fkey FOREIGN KEY (s_nationkey) REFERENCES nation(n_nationkey);

ALTER TABLE customer 
    ADD CONSTRAINT customer_nation_fkey FOREIGN KEY (c_nationkey) REFERENCES nation(n_nationkey);

ALTER TABLE partsupp 
    ADD CONSTRAINT partsupp_part_fkey FOREIGN KEY (ps_partkey) REFERENCES part(p_partkey);

ALTER TABLE partsupp 
    ADD CONSTRAINT partsupp_supplier_fkey FOREIGN KEY (ps_suppkey) REFERENCES supplier(s_suppkey);

ALTER TABLE orders 
    ADD CONSTRAINT orders_customer_fkey FOREIGN KEY (o_custkey) REFERENCES customer(c_custkey);

ALTER TABLE lineitem 
    ADD CONSTRAINT lineitem_orders_fkey FOREIGN KEY (l_orderkey) REFERENCES orders(o_orderkey);

ALTER TABLE lineitem 
    ADD CONSTRAINT lineitem_partsupp_fkey FOREIGN KEY (l_partkey, l_suppkey) REFERENCES partsupp(ps_partkey, ps_suppkey);
