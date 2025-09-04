select * from Album

select * from Customer

select * from Employee

select * from InvoiceLine

select * from Invoice

select * from MediaType

select * from Track

select * from Artist



/*Total Sales*/

select SUM(Total) AS TotalSales
from Invoice

/*Top Customers sales per invoice amount*/

Select c.CustomerId , C.FirstName +' '+C.LastName AS FullName , SUM(n.Total) AS TotalSpent
from Customer c join Invoice n
on n.CustomerId = c.CustomerId
group by C.CustomerId , C.FirstName , C.LastName
order by TotalSpent DESC

/*Top Countries Sales*/
Select BillingCountry , SUM(Total) AS TotalSales
FROM Invoice
group by BillingCountry
order by TotalSales DESC

/*Top Mediatypes per sales*/
select m.Name AS MediaType , SUM(l.Quantity * l.UnitPrice) AS Revenue  
from InvoiceLine l join Track t
on t.TrackId = l.TrackId
join MediaType m 
on t.MediaTypeId = m.MediaTypeId
group by m.Name
order by Revenue DESC

/*Most Genre Listened to per #of tracks sold*/
select g.Name AS Genre , SUM(l.Quantity) AS TracksSold
from InvoiceLine l join Track t
on t.TrackId = l.TrackId 
join Genre g
on t.GenreId = g.GenreId
group by g.Name
Order by TracksSold DESC

/*Top Selling Tracks By Quantity */
select t.Name , SUM(l.Quantity) AS TotalSold
from InvoiceLine l join track t
on t.TrackId = l.TrackId
group by t.Name
order by TotalSold DESC

/* Top Selling Albums per revenue*/
select a.Title , SUM(l.Quantity * l.UnitPrice) AS Revenue
from InvoiceLine l join Track t
on t.TrackId = l.TrackId
join Album a 
on t.AlbumId = a.AlbumId
group by a.Title
order by Revenue DESC

/*Monthly Perfomance */
select YEAR(InvoiceDate) AS Year , MONTH(InvoiceDate) AS Month , SUM(Total) AS TotalSales
from Invoice
group by YEAR(InvoiceDate) , MONTH(InvoiceDate)
ORDER BY Year,Month


/*invoice by country*/
select BillingCountry , Count(InvoiceId) AS #ofInvoices
from Invoice
group by BillingCountry
order by #ofInvoices DESC


/*All Customers represented with their support agent name*/

select c.CustomerId , c.FirstName + ' '+c.LastName AS Customer ,e.FirstName+' '+e.LastName AS Agent , e.Title
from Customer c join Employee e
on e.EmployeeId = c.SupportRepId

/*Top Selling Artist*/

Select s.Name AS Artist , SUM(l.Quantity * l.UnitPrice) AS Revenue 
from InvoiceLine l join Track t 
on t.TrackId = l.TrackId
join Album a 
on t.AlbumId =a.AlbumId
join Artist s
on a.ArtistId = s.ArtistId
group by s.Name
order by Revenue DESC

/* by country*/
Select s.Name AS Artist , n.BillingCountry , SUM(n.Total) AS TotalSales
from Invoice n join InvoiceLine l
on l.InvoiceId = n.InvoiceId
join Track t 
on t.TrackId = l.TrackId
join Album a 
on t.AlbumId =a.AlbumId
join Artist s
on a.ArtistId = s.ArtistId
group by s.Name , n.BillingCountry
order by n.BillingCountry, TotalSales DESC

/*Total Sales per Support Agent*/

Select e.FirstName + ' ' + e.LastName AS Agent , SUM(i.Total) AS TotalSales
from Customer c join Employee e
on e.EmployeeId = c.SupportRepId
join Invoice i
on c.CustomerId = i.CustomerId 
group by e.FirstName , e.LastName
order by TotalSales DESC