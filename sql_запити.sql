use TicketDB

select t.Title as [Тема], c.FullName as [Контакт], t.TicketStatus as [Статус]
from dbo.Ticket t
left join dbo.Contact c on c.ContactCode = t.ContactCode
order by t.CreatedDate

select YEAR(CreatedDate) as [Рік], COUNT(TicketCode) as [К-ть звернень]
from Ticket
group by YEAR(CreatedDate)
order by [Рік] desc

select Title as [Тема], CreatedDate as [Дата створення], ClosedDate as [Дата закриття], TicketStatus as [Статус]
from Ticket
where TicketStatus = 'Closed'
order by CreatedDate desc

select c.FullName as [ПІБ], cp.CounterpartyName as [Контрагент], COUNT(t.TicketCode) as [К-ть звернень]
from dbo.Contact c
left join dbo.Counterparty cp on cp.CounterpartyCode = c.CounterpartyCode
left join dbo.Ticket t on t.ContactCode = c.ContactCode
group by c.ContactCode, c.FullName, cp.CounterpartyName
order by [К-ть звернень] desc