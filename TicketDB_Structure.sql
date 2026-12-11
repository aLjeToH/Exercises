use TicketDB;
go

if object_id('dbo.TicketComment', 'U') is not null drop table dbo.TicketComment;
if object_id('dbo.Ticket', 'U') is not null drop table dbo.Ticket;
if object_id('dbo.Contact', 'U') is not null drop table dbo.Contact;
if object_id('dbo.Counterparty', 'U') is not null drop table dbo.Counterparty;
if object_id('dbo.Category', 'U') is not null drop table dbo.Category;
if object_id('dbo.Employee', 'U') is not null drop table dbo.Employee;
go

create table dbo.Counterparty (
    CounterpartyCode char(10) not null primary key,
    CounterpartyName nvarchar(100) not null,
    EDRPOU varchar(10) not null unique,
    Address nvarchar(255) null
);

create table dbo.Contact (
    ContactCode char(10) not null primary key,
    CounterpartyCode char(10) not null,
    FullName nvarchar(100) not null,
    Position nvarchar(50) null,
    Email varchar(100) null,
    PhoneNumber varchar(20) null,
    constraint FK_Contact_Counterparty foreign key (CounterpartyCode) references dbo.Counterparty(CounterpartyCode),
    constraint CK_Contact_EmailOrPhone check (Email is not null or PhoneNumber is not null)
);

create table dbo.Category (
    CategoryCode char(10) not null primary key,
    CategoryName nvarchar(100) not null unique
);

create table dbo.Employee (
    EmployeeCode char(10) not null primary key,
    FullName nvarchar(100) not null,
    Position nvarchar(50) not null,
    Email varchar(100) not null unique,
    PhoneNumber varchar(20) null
);

create table dbo.Ticket (
    TicketCode char(10) not null primary key,
    ContactCode char(10) not null,
    CategoryCode char(10) not null,
    EmployeeCode char(10) null,
    Priority varchar(20) not null,
    Title nvarchar(50) not null,
    TicketText nvarchar(max) not null,
    TicketStatus varchar(20) not null,
    CreatedDate datetime not null default getdate(),
    ClosedDate datetime null,
    constraint FK_Ticket_Contact foreign key (ContactCode) references dbo.Contact(ContactCode),
    constraint FK_Ticket_Category foreign key (CategoryCode) references dbo.Category(CategoryCode),
    constraint FK_Ticket_Employee foreign key (EmployeeCode) references dbo.Employee(EmployeeCode),
    constraint CK_Ticket_Priority check (Priority in ('Low', 'Medium', 'High', 'Critical')),
    constraint CK_Ticket_Status check (TicketStatus in ('Open', 'In Progress', 'Resolved', 'Closed')),
    constraint CK_Ticket_ClosedDate check (ClosedDate is null or ClosedDate >= CreatedDate)
);

create table dbo.TicketComment (
    TicketCommentCode char(10) not null primary key,
    TicketCode char(10) not null,
    EmployeeCode char(10) not null,
    CreatedDate datetime not null default getdate(),
    CommentText nvarchar(max) not null,
    constraint FK_TicketComment_Ticket foreign key (TicketCode) references dbo.Ticket(TicketCode),
    constraint FK_TicketComment_Employee foreign key (EmployeeCode) references dbo.Employee(EmployeeCode)
);
go
