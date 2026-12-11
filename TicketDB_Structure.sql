use TicketDB;
go

if object_id('TicketComment', 'U') is not null drop table TicketComment;
if object_id('Ticket', 'U') is not null drop table Ticket;
if object_id('Contact', 'U') is not null drop table Contact;
if object_id('Counterparty', 'U') is not null drop table Counterparty;
if object_id('Category', 'U') is not null drop table Category;
if object_id('Employee', 'U') is not null drop table Employee;
go

create table Counterparty (
    CounterpartyCode char(10) not null primary key,
    CounterpartyName nvarchar(100) not null,
    EDRPOU varchar(10) not null unique,
    Address nvarchar(255) null
);

create table Contact (
    ContactCode char(10) not null primary key,
    CounterpartyCode char(10) not null,
    FullName nvarchar(100) not null,
    Position nvarchar(50) null,
    Email varchar(100) null,
    PhoneNumber varchar(20) null,
    constraint FK_Contact_Counterparty foreign key (CounterpartyCode) references Counterparty(CounterpartyCode),
    constraint CK_Contact_EmailOrPhone check (Email is not null or PhoneNumber is not null)
);

create table Category (
    CategoryCode char(10) not null primary key,
    CategoryName nvarchar(100) not null unique
);

create table Employee (
    EmployeeCode char(10) not null primary key,
    FullName nvarchar(100) not null,
    Position nvarchar(50) not null,
    Email varchar(100) not null unique,
    PhoneNumber varchar(20) null
);

create table Ticket (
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
    constraint FK_Ticket_Contact foreign key (ContactCode) references Contact(ContactCode),
    constraint FK_Ticket_Category foreign key (CategoryCode) references Category(CategoryCode),
    constraint FK_Ticket_Employee foreign key (EmployeeCode) references Employee(EmployeeCode),
    constraint CK_Ticket_Priority check (Priority in ('Low', 'Medium', 'High', 'Critical')),
    constraint CK_Ticket_Status check (TicketStatus in ('Open', 'In Progress', 'Resolved', 'Closed')),
    constraint CK_Ticket_ClosedDate check (ClosedDate is null or ClosedDate >= CreatedDate)
);

create table TicketComment (
    TicketCommentCode char(10) not null primary key,
    TicketCode char(10) not null,
    EmployeeCode char(10) not null,
    CreatedDate datetime not null default getdate(),
    CommentText nvarchar(max) not null,
    constraint FK_TicketComment_Ticket foreign key (TicketCode) references Ticket(TicketCode),
    constraint FK_TicketComment_Employee foreign key (EmployeeCode) references Employee(EmployeeCode)
);
go
