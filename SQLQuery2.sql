CREATE TABLE Groups(
	[Id]  INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
	[Name]  nvarcahr(10)  NOT NULL  PRIMARY KEY, 
	[Rating] INT  NOT NULL  CHECK([Rating]>=0and[Rating]<=5),
	[Course] INT  NOT NULL  CHECK([Course]>=1and[Rating]<=5)
)

CREATE TABLE Departments(
	[Id] INT	IDENTITY(1,1)	NOT NULL  PRIMARY KEY,
	[Financing]  MONEY NOT NULL  DEFAULT 0  CHECK(len(Financing)>0),
	[Name]  nvarchar(100)  NOT NULL  PRIMARY KEY
)

CREATE TABLE Faculties(
	[Id]  INT  IDENTITY(1,1)  NOT NULL  PRIMARY KEY,
	[Name]  nvarchar(100)	NOT NULL  PRIMARY KEY
)

CREATE TABLE Teachers(
	[Id]  INT  IDENTITY(1,1)  NOT NULL  PRIMARY KEY,
	[EmploymentDate] date  NOT NULL  CHECK ([EmploymentDate] >= '1990-01-01'),
	[Name]  nvarchar(max)   NOT NULL,
	[Premium]  MONEY  NOT NULL  DEFAULT 0  CHECK(len([Premium])>0),
	[Salary]  MONEY  NOT NULL	CHECK([Salary]>=0and[Rating]=0),
	[Surname] nvarchar(max)  NOT NULL,

)
﻿INSERT INTO Groups ([Name], [Rating], [Year]) 
VALUES
('GroupA', 4, 2),
('GroupB', 5, 3),
('GroupC', 3, 1),
('GroupD', 2, 4),
('GroupE', 1, 5);

﻿INSERT INTO Departments([Financing], [Name])
VALUES
(1000000, N'Computer Science'),
(750000, N'Mathematics'),
(500000, N'Physics');


﻿INSERT INTO Faculties ([Name])
VALUES
('Faculty of Science'),
('Faculty of Arts'),
('Faculty of Engineering'),
('Faculty of Medicine'),
('Faculty of Business Administration');

﻿INSERT INTO Teachers ([EmploymentDate], [Name], [Premium], [Salary], [Surname])
VALUES 
('1990-01-01', N'John', 0, 50000, N'Doe');