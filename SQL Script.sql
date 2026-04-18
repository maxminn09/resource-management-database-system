USE master;
go

IF EXISTS (SELECT 1 FROM sys.databases WHERE [name] = 'Assignment3')
BEGIN
	ALTER DATABASE Assignment3 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE IF EXISTS Assignment3;
	END;
go


CREATE DATABASE Assignment3;
go
USE Assignment3;



/*Drop TABLE AcquisitionRequesteeDetails 
Drop TABLE AcquisitionAcquiringItemDetails
Drop TABLE Member
Drop TABLE Resources
Drop TABLE MovableResources
Drop TABLE ImmovableResources
Drop TABLE Loan
Drop TABLE ReservationDetails
Drop TABLE ReservedItem
Drop TABLE Category
Drop TABLE Privileges
Drop TABLE CourseDetails
Drop TABLE CourseDuration
Drop TABLE CoursePrivileges
Drop TABLE StudentMember
Drop TABLE StaffMember
Drop TABLE StudentCourses
*/

Create TABLE Member(
		memberID			VARCHAR(12)		NOT NULL,
		name				VARCHAR(50)		NOT NULL,
		address				VARCHAR(30)		NOT NULL,
		phone				INT				NOT NULL,
		email				VARCHAR(60)		NOT NULL,
		status				VARCHAR(10)		DEFAULT 'Active' NOT NULL,
		comments				VARCHAR(500)	NULL,
		PRIMARY KEY (memberID),
)

go

Create TABLE AcquisitionRequesteeDetails(
		nameRequestee	VARCHAR(30) NOT NULL,
		memberID		VARCHAR(12) NOT NULL,
		itemName		VARCHAR(30) NOT NULL,
		make			VARCHAR(20) NOT NULL,
		year			DATE		NOT NULL,
		PRIMARY KEY (nameRequestee),
		FOREIGN KEY (memberID) REFERENCES Member(memberID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE AcquisitionAcquiringItemDetails(
		model				VARCHAR(30) NOT NULL,
		memberID			VARCHAR(12) NOT NULL,
		manufacturer		VARCHAR(60) NOT NULL,
		description			CHAR(300)	NOT NULL,
		PRIMARY KEY (model),
		FOREIGN KEY (memberID) REFERENCES Member(memberID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE Category(
		code				VARCHAR(50)		NOT NULL,
		name				VARCHAR(15)		NOT NULL,
		description			VARCHAR(300)	NOT NULL,
		durationDays		VARCHAR(15)		NOT NULL,
		durationHours		VARCHAR(15)		NOT NULL,
		PRIMARY KEY (code),
)

go

Create TABLE Resources(
		resourceID			VARCHAR(12)		NOT NULL,
		code				VARCHAR(50)		NOT NULL,
		description			VARCHAR(300)	NOT NULL,
		status				VARCHAR(50)		DEFAULT 'Available' NOT NULL,
		PRIMARY KEY (resourceID),
		FOREIGN KEY (code) REFERENCES Category(code) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE MovableResources(
		resourceID			VARCHAR(12)		NOT NULL,
		description			VARCHAR(300)	NOT NULL,
		status				VARCHAR(50)		DEFAULT 'Available' NOT NULL,
		name				VARCHAR(50)		NOT NULL,
		manufacturer		VARCHAR(50)		NOT NULL,
		model				VARCHAR(50)		NOT NULL,
		year				DATE			NOT NULL,
		assetValue			VARCHAR(40)		NOT NULL,
		PRIMARY KEY (resourceID),
		FOREIGN KEY (resourceID) REFERENCES Resources(resourceID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE ImmovableResources(
		resourceID			VARCHAR(12)		NOT NULL,
		description			VARCHAR(300)	NOT NULL,
		status				VARCHAR(50)		DEFAULT 'Available' NOT NULL,
		capacity			VARCHAR(30)		NOT NULL,
		room				VARCHAR(40)		NOT NULL,
		building			VARCHAR(50)		NOT NULL,
		campus				VARCHAR(40)		NOT NULL,
		PRIMARY KEY (resourceID),
		FOREIGN KEY (resourceID) REFERENCES Resources(resourceID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE Loan(
		loanID				VARCHAR(12)		NOT NULL,
		memberID			VARCHAR(12)		NOT NULL,
		resourceID			VARCHAR(12)		NOT NULL,
		dateTimeLoaned		DATE			NOT NULL,
		dateTimeReturned	DATE			NOT NULL,
		dateTimeDue			DATE			NOT NULL,
		PRIMARY KEY (loanID),
		FOREIGN KEY (resourceID) REFERENCES Resources(resourceID) ON UPDATE CASCADE ON DELETE CASCADE,
		FOREIGN KEY (memberID) REFERENCES Member(memberID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE ReservationDetails(
		reservationID		VARCHAR(12)		NOT NULL,
		memberID			VARCHAR(12)		NOT NULL,
		resourceID			VARCHAR(12)		NOT NULL,
		pickupTime			DATE			NOT NULL,
		PRIMARY KEY (reservationID),
		FOREIGN KEY (resourceID) REFERENCES Resources(resourceID) ON UPDATE CASCADE ON DELETE CASCADE,
		FOREIGN KEY (memberID) REFERENCES Member(memberID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE ReservedItem(
		reservedItemID				VARCHAR(12)		NOT NULL,		
		resourceID					VARCHAR(12)		NOT NULL,
		status						VARCHAR(50)		DEFAULT 'Available' NOT NULL,
		reserveDateTimeRequired		DATE			NOT NULL,
		reserveDateTimeDue			DATE			NOT NULL,
		PRIMARY KEY (reservedItemID),
		FOREIGN KEY (resourceID) REFERENCES Resources(resourceID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE Privileges(
		name					VARCHAR(60)		NOT NULL,
		code					VARCHAR(50)		NOT NULL,
		description				VARCHAR(300)	NOT NULL,
		category				VARCHAR(30)		NOT NULL,
		maxNumberResources		INT				NOT NULL,
		PRIMARY KEY (name),
		FOREIGN KEY (code) REFERENCES Category(code) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE CourseDuration(
		offeringID				VARCHAR(15)		NOT NULL,
		beginDateCourse			DATE			NOT NULL,
		endDateCourse			DATE			NOT NULL,
		PRIMARY KEY (offeringID),
)

go

Create TABLE CourseDetails(
		courseID					VARCHAR(12)		NOT NULL,
		offeringID					VARCHAR(15)		NOT NULL,
		courseName					VARCHAR(30)		NOT NULL,
		semesterOffered				VARCHAR(20)		NOT NULL,
		yearOffered					INT				NOT NULL,
		PRIMARY KEY (courseID),
		FOREIGN KEY (offeringID) REFERENCES CourseDuration(offeringID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE CoursePrivileges(
		areaofUse					VARCHAR(60)		NOT NULL,
		courseID					VARCHAR(12)		NOT NULL,
		name						VARCHAR(60)		NOT NULL,
		equipmentRules				VARCHAR(200)	NULL,
		PRIMARY KEY (areaofUse),
		FOREIGN KEY (courseID) REFERENCES CourseDetails(courseID) ON UPDATE CASCADE ON DELETE CASCADE,
		FOREIGN KEY (name) REFERENCES Privileges(name) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE StudentMember(
		memberID			VARCHAR(12)			NOT NULL,
		studentID			VARCHAR(12)			NOT NULL,
		pointsEarned		INT				DEFAULT '12'	NOT NULL,
		name				VARCHAR(12)			NOT NULL,
		address				VARCHAR(30)			NOT NULL,
		phone				INT					NOT NULL,
		email				VARCHAR(60)			NOT NULL,
		status				VARCHAR(10)		DEFAULT 'Active' NOT NULL,
		comments			VARCHAR(500)		NULL,
		PRIMARY KEY (memberID),
		FOREIGN KEY (memberID) REFERENCES Member(memberID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE StaffMember(
		memberID			VARCHAR(12)			NOT NULL,
		staffID				VARCHAR(12)			NOT NULL,
		name				VARCHAR(60)			NOT NULL,
		address				VARCHAR(30)			NOT NULL,
		phone				INT					NOT NULL,
		email				VARCHAR(60)			NOT NULL,
		status				VARCHAR(10)		DEFAULT 'Active' NOT NULL,
		comments			VARCHAR(500)		NULL,
		PRIMARY KEY (memberID),
		FOREIGN KEY (memberID) REFERENCES Member(memberID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

Create TABLE StudentCourses(
		studentCourseID		VARCHAR(12)			NOT NULL,
		memberID			VARCHAR(12)			NOT NULL,
		courseID			VARCHAR(12)			NOT NULL,
		studentName			VARCHAR(60)			NOT NULL,
		duration			VARCHAR(10)			NOT NULL,
		fee					VARCHAR(12)			NOT NULL,
		PRIMARY KEY (studentCourseID),
		FOREIGN KEY (memberID) REFERENCES Member(memberID) ON UPDATE CASCADE ON DELETE CASCADE,
		FOREIGN KEY (courseID) REFERENCES CourseDetails(courseID) ON UPDATE CASCADE ON DELETE CASCADE,
)

go

USE Assignment3;
go

INSERT INTO  Member  VALUES ('RN001', 'Max Johnson', 'Hamilton', '0413151340','maxminn09@gmail.com', 'Active', NULL );
INSERT INTO  Member  VALUES ('RN002', 'Emily Jayne', 'Newcastle', '0426451282', 'emilyjayne21@gmail.com', 'Active', NULL );
INSERT INTO  Member  VALUES ('RN003', 'Lynn Johnson', 'Kotara', '0416852451', 'lynn4444@gmail.com', 'Active', NULL);
INSERT INTO  Member  VALUES ('RN004', 'Gemma Chan', 'Adamstown', '0416485237', 'gemmachan94@gmail.com', 'Active', NULL);
INSERT INTO  Member  VALUES ('RN005', 'Steve Rogers', 'Wallsend', '0465131248','steverogers@gmail.com', 'Active', NULL );
INSERT INTO  Member  VALUES ('RN006', 'Timothy Shane', 'Newcastle', '0496586327', 'timothy@gmail.com', 'Active', NULL );
INSERT INTO  Member  VALUES ('RN007', 'May Gordon', 'Jesmond', '0451264528', 'mayo@gmail.com', 'Active', NULL);
INSERT INTO  Member  VALUES ('RN008', 'Geralt Rivia', 'Charlestown', '0416975348', 'geraltrivia@gmail.com', 'Active', NULL);

INSERT INTO  AcquisitionRequesteeDetails  VALUES ('Max Johnson', 'RN001', 'Nikon Camera', 'Nikon', '2018' );
INSERT INTO  AcquisitionRequesteeDetails  VALUES ('Emily Jayne', 'RN002', 'Canon Printer', 'Canon', '2012' );
INSERT INTO  AcquisitionRequesteeDetails  VALUES ('Lynn Johnson', 'RN003', 'Sony Speakers', 'Sony', '2013');
INSERT INTO  AcquisitionRequesteeDetails  VALUES ('Gemma Chan', 'RN004', 'Dell Laptop', 'Dell', '2014');

INSERT INTO  AcquisitionAcquiringItemDetails  VALUES ('5193956', 'RN001', 'Nikon', 'The Nikon Camera can take HD pictures with a very high megapixel spec.');
INSERT INTO  AcquisitionAcquiringItemDetails  VALUES ('PIXMA iP8760', 'RN002', 'Canon Inc', 'The Canon printer can print high quality photos as well as a big variety of paper in different sizes' );
INSERT INTO  AcquisitionAcquiringItemDetails  VALUES ('VPLHW45B', 'RN003', 'Sony Corporation', 'The Sony Speakers have high quality sound and supports nice bass.');
INSERT INTO  AcquisitionAcquiringItemDetails  VALUES ('Latitude 7480', 'RN004', 'Dell Inc', 'The Dell Laptop is made with top performance speculations, it perfect for any office or school tasks');

INSERT INTO  Category VALUES ('E001', 'Camera', 'This Category is for all things related to Cameras.', '7 days', '168 hours');
INSERT INTO  Category VALUES ('E002', 'Printer', 'This Category is for all things related to Printers.', '7 days', '168 hours');
INSERT INTO  Category VALUES ('E003', 'Speakers', 'This Category is for all things related to Speakers.', '7 days', '168 hours');
INSERT INTO  Category VALUES ('E004', 'Laptop', 'This Category is for all things related to Laptops.', '7 days', '168 hours');
INSERT INTO  Category VALUES ('E005', 'Theatre', 'This Category is for all things related to Theatres.', '3 days', '72 hours');
INSERT INTO  Category VALUES ('E006', 'Studio', 'This Category is for all things related to Studios.', '3 days', '72 hours');
INSERT INTO  Category VALUES ('E007', 'Gym Hall', 'This Category is for all things related to Gym Halls.', '3 days', '72 hours');
INSERT INTO  Category VALUES ('E008', 'Computer Lab', 'This Category is for all things related to Computer Labs.', '3 days', '72 hours');

INSERT INTO  Resources VALUES ('T001', 'E001', 'The Nikon Camera can take HD pictures with a very high megapixel spec.', 'Loaned');
INSERT INTO  Resources VALUES ('T002', 'E002', 'The Canon printer can print high quality photos as well as a big variety of paper in different sizes', 'Loaned');
INSERT INTO  Resources VALUES ('T003', 'E003', 'The Sony Speakers have high quality sound and supports nice bass.', 'Loaned');
INSERT INTO  Resources VALUES ('T004', 'E004', 'The Dell Laptop is made with top performance speculations, it perfect for any office or school tasks', 'Loaned');
INSERT INTO  Resources VALUES ('T005', 'E005','The Theatre is available for students and staffs to hold an event or a presentation', 'Loaned');
INSERT INTO  Resources VALUES ('T006', 'E006','The Studio is available for students to do edit their recorded media.', 'Available');
INSERT INTO  Resources VALUES ('T007', 'E007','The Gym Hall is available for students to have a friendly tournament sport events', 'Available');
INSERT INTO  Resources VALUES ('T008', 'E008','The Computer Lab is available for students to do their online assignments', 'Available');

INSERT INTO  MovableResources VALUES ('T001', 'The Nikon Camera can take HD pictures with a very high megapixel spec.', 'Loaned', 'Nikon Camera', 'Nikon', '5193956', '2018', '100$');
INSERT INTO  MovableResources VALUES ('T002', 'The Canon printer can print high quality photos as well as a big variety of paper in different sizes', 'Loaned', 'Printer', 'Canon Inc', 'PIXMA iP8760', '2012', '400$');
INSERT INTO  MovableResources VALUES ('T003', 'The Sony Speakers have high quality sound and supports nice bass.', 'Loaned', 'Speakers', 'Sony Corporation', 'VPLHW45B', '2013', '700$');
INSERT INTO  MovableResources VALUES ('T004', 'The Dell Laptop is made with top performance speculations, it perfect for any office or school tasks', 'Loaned', 'Laptop', 'Dell Inc', 'Latitude 7480', '2014', '500$');

INSERT INTO  ImmovableResources VALUES ('T005', 'The Theatre is available for students and staffs to hold an event or a presentation', 'Loaned', '100 people', 'Theatre Room', 'General Building', 'Callaghan');
INSERT INTO  ImmovableResources VALUES ('T006', 'The Studio is available for students to do edit their recorded media.', 'Available', '10 people', 'Studio Room', 'Multimedia Building', 'Callaghan');
INSERT INTO  ImmovableResources VALUES ('T007', 'The Gym Hall is available for students to have a friendly tournament sport events', 'Available', '200 people', 'Gym Room', 'General Building', 'Callaghan');
INSERT INTO  ImmovableResources VALUES ('T008', 'The Computer Lab is available for students to do their online assignments', 'Available', '20 people', 'Computer Lab', 'Engineering Building', 'Callaghan');

INSERT INTO  Loan VALUES ('L001', 'RN001', 'T001', '2022-10-01', '2022-10-06', '2022-10-08' );
INSERT INTO  Loan VALUES ('L002', 'RN002', 'T002', '2022-10-05', '2022-10-09', '2022-10-12' );
INSERT INTO  Loan VALUES ('L003', 'RN003', 'T003', '2022-10-03', '2022-10-07', '2022-10-10');
INSERT INTO  Loan VALUES ('L004', 'RN004', 'T004', '2022-10-06', '2022-10-10', '2022-10-13');
INSERT INTO  Loan VALUES ('L005', 'RN004', 'T004', '2022-10-13', '2022-10-16', '2022-10-20');

INSERT INTO  ReservationDetails VALUES ('RE001', 'RN006', 'T005', '2022-05-01' );
INSERT INTO  ReservationDetails VALUES ('RE002', 'RN006', 'T005', '2022-06-05' );
INSERT INTO  ReservationDetails VALUES ('RE003', 'RN006', 'T005', '2022-09-19');
INSERT INTO  ReservationDetails VALUES ('RE004', 'RN006', 'T005', '2022-06-05');

INSERT INTO  ReservedItem  VALUES ('REI001', 'T005', 'Booked', '2022-05-01', '2022-05-04');
INSERT INTO  ReservedItem  VALUES ('REI002', 'T005', 'Booked', '2022-06-05', '2022-06-08');
INSERT INTO  ReservedItem  VALUES ('REI003', 'T005', 'Booked', '2022-09-19', '2022-09-22');
INSERT INTO  ReservedItem  VALUES ('REI004', 'T005', 'Booked', '2022-06-05', '2022-06-08');

INSERT INTO  Privileges VALUES ('Digital Media', 'E001', 'This Privilege is for the members doing Digital Media','Camera', '2' );
INSERT INTO  Privileges VALUES ('Art', 'E002', 'This Privilege is for the members doing Art','Printer', '3' );
INSERT INTO  Privileges VALUES ('Social Science', 'E003', 'This Privilege is for the members doing Social Science', 'Laptop', '4');
INSERT INTO  Privileges VALUES ('Programming', 'E004', 'This Privilege is for the members doing Programming', 'Speakers', '5');

INSERT INTO  CourseDuration VALUES ('OF001', '2022-02-18', '2022-05-18' );
INSERT INTO  CourseDuration VALUES ('OF002', '2022-02-18', '2022-05-18' );
INSERT INTO  CourseDuration VALUES ('OF003', '2022-02-18', '2022-05-18');
INSERT INTO  CourseDuration VALUES ('OF004', '2022-02-18', '2022-05-18');

INSERT INTO  CourseDetails  VALUES ('C001', 'OF001', 'Computer Science', 'First and Second', '2022' );
INSERT INTO  CourseDetails  VALUES ('C002', 'OF002', 'Art', 'First', '2022' );
INSERT INTO  CourseDetails  VALUES ('C003', 'OF003', 'Social Science', 'First', '2022');
INSERT INTO  CourseDetails  VALUES ('C004', 'OF004', 'Digital Media', 'Second', '2022');

INSERT INTO  CoursePrivileges VALUES ('Computer and Programs', 'C001', 'Programming', NULL );
INSERT INTO  CoursePrivileges VALUES ('Painting and Drawing', 'C002', 'Art', 'Must be done indoors most of the time unless given special reason' );
INSERT INTO  CoursePrivileges VALUES ('Events and Presentations', 'C003', 'Social Science', NULL);
INSERT INTO  CoursePrivileges VALUES ('Recording and Media', 'C004', 'Digital Media', NULL);

INSERT INTO  StudentMember  VALUES ('RN001', 'S001', '12', 'Max Johnson', 'Hamilton', '0413151340', 'max.minn.09@gmail.com', 'Active', NULL);
INSERT INTO  StudentMember  VALUES ('RN002', 'S002', '12', 'Emily Jayne', 'Newcastle', '0426451282', 'emilyjayne21@gmail.com', 'Active', NULL);
INSERT INTO  StudentMember  VALUES ('RN003', 'S003', '12', 'Lynn Johnson', 'Kotara', '0416852451', 'lynn4444@gmail.com', 'Active', NULL);
INSERT INTO  StudentMember  VALUES ('RN004', 'S004', '12', 'Gemma Chan', 'Adamstown', '0416485237', 'gemmachan94@gmail.com', 'Active', NULL);

INSERT INTO  StaffMember VALUES ('RN005', 'S001', 'Steve Rogers', 'Wallsend', '0465131248', 'steverogers@gmail.com', 'Active', NULL);
INSERT INTO  StaffMember VALUES ('RN006', 'S002', 'Timothy Shane', 'Newcastle', '0496586327', 'timothy@gmail.com', 'Active', NULL);
INSERT INTO  StaffMember VALUES ('RN007', 'S003', 'May Gordon', 'Jesmond', '0451264528', 'mayo@gmail.com', 'Active', NULL );
INSERT INTO  StaffMember VALUES ('RN008', 'S004', 'Geralt Rivia', 'Charlestown', '0416975348', 'geraltrivia@gmail.com', 'Active', NULL );

INSERT INTO  StudentCourses VALUES ('SC001', 'RN001', 'C001', 'Max Johnson','3 years', '37000$' );
INSERT INTO  StudentCourses VALUES ('SC002', 'RN002', 'C002', 'Emily Jayne','3 years', '25000$');
INSERT INTO  StudentCourses VALUES ('SC003', 'RN003', 'C003', 'Lynn Johnson','3 years', '30000$');
INSERT INTO  StudentCourses VALUES ('SC004', 'RN004', 'C004', 'Gemma Chan','3 years', '32000$');

USE Assignment3;
go

SELECT studentName
FROM StudentCourses
WHERE courseID = 'C001';

SELECT maxNumberResources
FROM Privileges p, CoursePrivileges c, Member m
WHERE c.courseID = 'C001' AND m.name = 'Max Johnson' AND p.category = 'Speakers';


SELECT COUNT(r.memberID) AS totalRev, s.name, s.phone
FROM ReservationDetails r, StaffMember s
WHERE s.memberID = 'RN006'
GROUP BY r.memberID, s.name, s.phone;

SELECT s.name
FROM StudentMember s, Loan l, Category c, MovableResources m
WHERE l.resourceID = 'T001' AND s.memberID = 'RN001' AND c.name = 'Camera' AND m.model = '5193956' AND YEAR(l.dateTimeLoaned) = YEAR(GETDATE())

SELECT m.resourceID, m.name 
FROM Loan l, MovableResources m 
WHERE l.resourceID = m.resourceID AND MONTH(l.dateTimeLoaned) = MONTH(GETDATE())
GROUP BY m.resourceID, m.name
HAVING COUNT(*) >= ALL 
(SELECT COUNT(*) 
FROM Loan l, MovableResources m  
WHERE l.resourceID = m.resourceID 
GROUP BY m.resourceID) 

SELECT r.pickupTime, i.room, COUNT(r.reservationID)
FROM ReservationDetails r, ImmovableResources i
WHERE i.resourceID = 'T005' AND i.room = 'Theatre Room' AND (r.pickupTime = '2022-05-01' OR r.pickupTime = '2022-06-05' OR r.pickupTime = '2022-09-19')
GROUP BY r.pickupTime, i.room