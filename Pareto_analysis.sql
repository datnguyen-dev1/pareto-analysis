-------------- PARETO ANALYSIS --------------
with t1 as(
	select
		ps.Name as SubCategoryName,
		sum(sod.LineTotal) as Totalsales,
		sum(sod.Linetotal)*100/(select sum(Linetotal) as GrandTotalSales from Sales.SalesOrderDetail) as TotalSales_PCT
	from Sales.SalesOrderDetail sod
	left join Production.Product p
		on sod.ProductID=p.ProductID
	left join Production.ProductsubCategory ps
		on p.ProductSubcategoryID=ps.ProductsubCategoryID
	group by ps.Name
)
select *,
	round(sum(TotalSales) over (Order by Totalsales desc),3) Running_TotalSales,
	round(sum(TotalSales_PCT) over (Order by Totalsales desc),3) ACC_TotalSales_PCT
from t1