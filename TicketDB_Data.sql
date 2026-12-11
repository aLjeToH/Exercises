USE TicketDB;
GO

DELETE FROM dbo.TicketComment;
DELETE FROM dbo.Ticket;
DELETE FROM dbo.Contact;
DELETE FROM dbo.Counterparty;
DELETE FROM dbo.Category;
DELETE FROM dbo.Employee;
GO

INSERT INTO dbo.Counterparty (CounterpartyCode, CounterpartyName, EDRPOU, Address) VALUES
	('CTP0000001', 'TOV Agro Trade', '31245678', 'Kyiv, Khreshchatyk 10'),
	('CTP0000002', 'PrAT Lviv Steel', '20456712', 'Lviv, Svobody Ave 5'),
	('CTP0000003', 'FOP Bondar M.', '3012456789', NULL),
	('CTP0000004', 'TOV Dnipro Logistics', '41236589', 'Dnipro, Yavornytskoho 50');

INSERT INTO dbo.Contact (ContactCode, CounterpartyCode, FullName, Position, Email, PhoneNumber) VALUES
	('CON0000001', 'CTP0000001', 'Olena Kovalenko', 'Accountant', 'o.kovalenko@agrotrade.ua', '+380501112233'),
	('CON0000002', 'CTP0000001', 'Ivan Melnyk', 'IT Manager', 'i.melnyk@agrotrade.ua', '+380933334455'),
	('CON0000003', 'CTP0000002', 'Andriy Shevchenko', 'Director', 'a.shevchenko@lvivsteel.ua', '+380672223344'),
	('CON0000004', 'CTP0000002', 'Sofia Tkachenko', 'Office Manager', 'sofia.t@lvivsteel.ua', NULL),
	('CON0000005', 'CTP0000002', 'Taras Hrytsenko', NULL, 'taras.h@lvivsteel.ua', '+380505556677'),
	('CON0000006', 'CTP0000003', 'Maria Bondar', 'Owner', 'maria.b@gmail.com', '+380504445566'),
	('CON0000007', 'CTP0000004', 'Iryna Savchenko', 'Logistics Manager', NULL, '+380976667788'),
	('CON0000008', 'CTP0000004', 'Dmytro Oliynyk', 'Chief Engineer', 'd.oliynyk@dnlog.ua', '+380631112233');

INSERT INTO dbo.Category (CategoryCode, CategoryName) VALUES
	('CAT0000001', 'Hardware'),
	('CAT0000002', 'Software'),
	('CAT0000003', 'Network'),
	('CAT0000004', 'Billing'),
	('CAT0000005', 'Account Access');

INSERT INTO dbo.Employee (EmployeeCode, FullName, Position, Email, PhoneNumber) VALUES
	('EMP0000001', 'Petro Hnatyuk', 'Support Engineer', 'p.hnatyuk@support.ua', '+380661234567'),
	('EMP0000002', 'Natalia Lysenko', 'Senior Engineer', 'n.lysenko@support.ua', '+380671234567'),
	('EMP0000003', 'Oleh Kravets', 'Network Admin', 'o.kravets@support.ua', NULL),
	('EMP0000004', 'Yulia Moroz', 'Support Manager', 'y.moroz@support.ua', '+380991234567'),
	('EMP0000005', 'Roman Ponomarenko', 'Support Engineer', 'r.ponomarenko@support.ua', '+380631234567');

INSERT INTO dbo.Ticket (TicketCode, ContactCode, CategoryCode, EmployeeCode, Priority, Title, TicketText, TicketStatus, CreatedDate, ClosedDate) VALUES
	('TCK0000001', 'CON0000003', 'CAT0000001', 'EMP0000001', 'Medium', 'Printer not detected', 'Office printer is not visible in the system.', 'Closed', '20230214 10:20', '20230215 12:00'),
	('TCK0000002', 'CON0000006', 'CAT0000003', 'EMP0000003', 'High', 'VPN disconnects', 'VPN drops every 10 minutes.', 'Closed', '20230403 09:00', '20230405 17:30'),
	('TCK0000003', 'CON0000001', 'CAT0000004', 'EMP0000004', 'Low', 'Need invoice copy', 'Please send a copy of the March invoice.', 'Closed', '20230522 15:45', '20230522 16:30'),
	('TCK0000004', 'CON0000002', 'CAT0000002', 'EMP0000002', 'High', 'Database export fails', 'Export to Excel returns timeout error.', 'Closed', '20230811 11:10', '20230814 10:00'),
	('TCK0000005', 'CON0000004', 'CAT0000005', 'EMP0000001', 'Medium', 'Account locked', 'Account locked after several login attempts.', 'Closed', '20231030 08:25', '20231030 09:10'),
	('TCK0000006', 'CON0000005', 'CAT0000001', 'EMP0000003', 'Low', 'Mouse not working', 'Wireless mouse stopped responding.', 'Closed', '20231205 14:00', '20231206 10:15'),
	('TCK0000007', 'CON0000007', 'CAT0000003', 'EMP0000003', 'High', 'Slow network', 'Internet speed dropped to 1 Mbps.', 'Closed', '20240117 09:40', '20240118 13:20'),
	('TCK0000008', 'CON0000003', 'CAT0000002', 'EMP0000005', 'Medium', 'Update installation error', 'Update stops at 45 percent.', 'Closed', '20240308 12:30', '20240309 11:00'),
	('TCK0000009', 'CON0000008', 'CAT0000004', 'EMP0000004', 'High', 'Payment not received', 'Payment made but service still suspended.', 'Closed', '20240502 10:05', '20240503 09:45'),
	('TCK0000010', 'CON0000006', 'CAT0000005', 'EMP0000001', 'Low', 'Change account email', 'Need to change email linked to account.', 'Closed', '20240619 16:10', '20240620 10:00'),
	('TCK0000011', 'CON0000001', 'CAT0000001', 'EMP0000005', 'Medium', 'Monitor flickering', 'Second monitor flickers constantly.', 'Closed', '20240912 13:15', '20240916 15:00'),
	('TCK0000012', 'CON0000005', 'CAT0000002', 'EMP0000002', 'High', 'Data sync issue', 'Data does not sync between devices.', 'Closed', '20241125 08:50', '20241127 18:00'),
	('TCK0000013', 'CON0000002', 'CAT0000003', 'EMP0000003', 'Medium', 'Wi-Fi password reset', 'Need to reset office Wi-Fi password.', 'Closed', '20250109 10:00', '20250109 11:30'),
	('TCK0000014', 'CON0000008', 'CAT0000002', 'EMP0000005', 'Low', 'Feature request: dark mode', 'Please add dark mode to the application.', 'Closed', '20250227 17:20', '20250315 12:00'),
	('TCK0000015', 'CON0000004', 'CAT0000001', 'EMP0000001', 'High', 'Hard drive failure', 'Disk makes clicking noise, files unavailable.', 'Closed', '20250414 09:05', '20250417 16:40'),
	('TCK0000016', 'CON0000007', 'CAT0000004', 'EMP0000004', 'Medium', 'Refund request', 'Requesting refund for unused subscription.', 'Closed', '20250630 11:25', '20250702 10:10'),
	('TCK0000017', 'CON0000003', 'CAT0000005', 'EMP0000005', 'High', 'Two-factor auth not working', '2FA codes are rejected.', 'Closed', '20250908 08:15', '20250908 12:45'),
	('TCK0000018', 'CON0000005', 'CAT0000003', 'EMP0000003', 'Low', 'Static IP request', 'Customer requests a static IP address.', 'Closed', '20251121 14:35', '20251125 10:00'),
	('TCK0000019', 'CON0000001', 'CAT0000001', 'EMP0000001', 'High', 'Laptop does not turn on', 'After update the laptop shows black screen.', 'Closed', '20261101 09:15', '20261102 14:30'),
	('TCK0000020', 'CON0000003', 'CAT0000002', 'EMP0000002', 'Medium', 'App crashes on start', 'Desktop app closes right after launch.', 'In Progress', '20261105 11:00', NULL),
	('TCK0000021', 'CON0000006', 'CAT0000003', 'EMP0000003', 'High', 'No internet connection', 'Router is on but there is no internet access.', 'Open', '20261120 08:45', NULL),
	('TCK0000022', 'CON0000002', 'CAT0000004', 'EMP0000004', 'Low', 'Wrong invoice amount', 'Invoice for October is charged twice.', 'Closed', '20261110 16:20', '20261111 10:00'),
	('TCK0000023', 'CON0000004', 'CAT0000005', 'EMP0000001', 'Medium', 'Cannot reset password', 'Password reset email never arrives.', 'Open', '20261201 13:05', NULL),
	('TCK0000024', 'CON0000008', 'CAT0000002', 'EMP0000005', 'Low', 'License key not accepted', 'New license key shows "invalid" error.', 'In Progress', '20261205 10:30', NULL),
	('TCK0000025', 'CON0000003', 'CAT0000002', 'EMP0000002', 'Critical', 'ERP system unavailable', 'ERP is down for all users, orders cannot be processed.', 'Closed', '20250512 08:00', '20250512 13:30'),
	('TCK0000026', 'CON0000007', 'CAT0000003', 'EMP0000003', 'Critical', 'Warehouse network down', 'No network in the warehouse, scanners do not work.', 'Resolved', '20261203 07:40', NULL),
	('TCK0000027', 'CON0000005', 'CAT0000005', 'EMP0000001', 'Medium', 'SSO login error', 'Single sign-on returns error 500.', 'Resolved', '20261204 15:10', NULL),
	('TCK0000028', 'CON0000001', 'CAT0000001', 'EMP0000005', 'Critical', 'Server overheating', 'Main server shuts down due to overheating.', 'In Progress', '20261208 09:20', NULL);

INSERT INTO dbo.TicketComment (TicketCommentCode, TicketCode, EmployeeCode, CreatedDate, CommentText) VALUES
	('TCM0000001', 'TCK0000001', 'EMP0000001', '20230214 11:00', 'Reinstalled printer driver.'),
	('TCM0000002', 'TCK0000002', 'EMP0000003', '20230403 10:15', 'Collecting VPN client logs.'),
	('TCM0000003', 'TCK0000002', 'EMP0000003', '20230405 17:20', 'Changed VPN protocol, connection stable.'),
	('TCM0000004', 'TCK0000004', 'EMP0000002', '20230811 13:00', 'Reproduced the issue on test server.'),
	('TCM0000005', 'TCK0000004', 'EMP0000002', '20230814 09:50', 'Increased query timeout, export works.'),
	('TCM0000006', 'TCK0000005', 'EMP0000001', '20231030 09:05', 'Account unlocked.'),
	('TCM0000007', 'TCK0000007', 'EMP0000003', '20240117 11:00', 'Provider confirmed line issue.'),
	('TCM0000008', 'TCK0000008', 'EMP0000005', '20240308 14:00', 'Cleared update cache.'),
	('TCM0000009', 'TCK0000009', 'EMP0000004', '20240503 09:40', 'Payment found, service restored.'),
	('TCM0000010', 'TCK0000011', 'EMP0000005', '20240913 10:00', 'Replaced HDMI cable.'),
	('TCM0000011', 'TCK0000012', 'EMP0000002', '20241126 12:30', 'Escalated to development team.'),
	('TCM0000012', 'TCK0000012', 'EMP0000004', '20241127 17:50', 'Fix deployed, customer confirmed.'),
	('TCM0000013', 'TCK0000014', 'EMP0000005', '20250315 11:55', 'Dark mode added in version 2.4.'),
	('TCM0000014', 'TCK0000015', 'EMP0000001', '20250415 09:30', 'Disk sent to data recovery.'),
	('TCM0000015', 'TCK0000015', 'EMP0000001', '20250417 16:30', 'Data recovered, new disk installed.'),
	('TCM0000016', 'TCK0000017', 'EMP0000005', '20250908 12:40', 'Phone time was out of sync.'),
	('TCM0000017', 'TCK0000018', 'EMP0000003', '20251125 09:55', 'Static IP assigned.'),
	('TCM0000018', 'TCK0000019', 'EMP0000001', '20261101 10:00', 'Asked customer to hold power button for 30 seconds.'),
	('TCM0000019', 'TCK0000019', 'EMP0000001', '20261102 14:25', 'Battery replaced, laptop works.'),
	('TCM0000020', 'TCK0000020', 'EMP0000002', '20261105 12:10', 'Requested crash logs from customer.'),
	('TCM0000021', 'TCK0000021', 'EMP0000003', '20261120 09:30', 'Checking line status with the provider.'),
	('TCM0000022', 'TCK0000022', 'EMP0000004', '20261111 09:50', 'Duplicate charge refunded.'),
	('TCM0000023', 'TCK0000025', 'EMP0000002', '20250512 08:30', 'Database service restarted, investigating root cause.'),
	('TCM0000024', 'TCK0000025', 'EMP0000002', '20250512 13:20', 'Disk space freed, ERP works.'),
	('TCM0000025', 'TCK0000026', 'EMP0000003', '20261203 10:15', 'Switch replaced, waiting for customer confirmation.'),
	('TCM0000026', 'TCK0000027', 'EMP0000001', '20261205 11:00', 'SSO certificate renewed, waiting for customer confirmation.'),
	('TCM0000027', 'TCK0000028', 'EMP0000005', '20261208 10:00', 'Engineer sent on site to check cooling.');
GO
