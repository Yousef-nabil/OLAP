SELECT
    n.n_name AS nation_name,
    s.s_name AS supplier_name,

    SUM(f.quantity) AS sum_qty,
    SUM(f.extended_price) AS sum_base_price,
    SUM(f.extended_price * (1 - f.discount)) AS sum_disc_price,
    SUM(f.extended_price * (1 - f.discount) * (1 + f.tax)) AS sum_charge,

    AVG(f.quantity) AS avg_qty,
    AVG(f.extended_price) AS avg_price,
    AVG(f.discount) AS avg_disc,

    COUNT(*) AS count_order

FROM fact_lineitem_dedup f

JOIN dim_supplier s
    ON f.supplier_key = s.s_suppkey

JOIN dim_nation n
    ON f.nation_key = n.n_nationkey

JOIN dim_date d
    ON f.date_key = d.date_key

WHERE
    d.lship_date <= date_sub(DATE '1998-12-01', 90)

GROUP BY
    n.n_name,
    s.s_name
ORDER BY
    n.n_name,
    s.s_name;
   
