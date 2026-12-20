SELECT
    f.SalesOrderNumber,
    f.SalesAmount,
    d.[Date],
    d.[Year],
    d.MonthNo,
    d.[Month],
    c.Full_Name,
    c.Gender,
    c.Customer_City,
    p.Product_Name,
    p.Product_Category
FROM dbo.FACT_internetsales AS f
LEFT JOIN dbo.DIM_calendar AS d
    ON f.OrderDateKey = d.DateKey
LEFT JOIN dbo.DIM_customer AS c
    ON f.CustomerKey = c.CustomerKey
LEFT JOIN dbo.DIM_product AS p
    ON f.ProductKey = p.ProductKey;