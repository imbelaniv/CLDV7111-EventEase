-- EventEase Database Script
-- Module: CLDV7111
-- Creates all tables, the booking details view, and seeds lookup data

-- Create EventType lookup table
CREATE TABLE EventTypes (
    EventTypeId INT IDENTITY(1,1) PRIMARY KEY,
    TypeName NVARCHAR(100) NOT NULL
);

-- Create Venue table
CREATE TABLE Venues (
    VenueId INT IDENTITY(1,1) PRIMARY KEY,
    VenueName NVARCHAR(200) NOT NULL,
    Location NVARCHAR(300) NOT NULL,
    Capacity INT NOT NULL,
    ImageUrl NVARCHAR(MAX) NULL,
    IsAvailable BIT NOT NULL DEFAULT 1
);

-- Create Event table
CREATE TABLE Events (
    EventId INT IDENTITY(1,1) PRIMARY KEY,
    EventName NVARCHAR(200) NOT NULL,
    EventDate DATETIME2 NOT NULL,
    Description NVARCHAR(1000) NULL,
    ImageUrl NVARCHAR(MAX) NULL,
    VenueId INT NOT NULL,
    EventTypeId INT NOT NULL,
    CONSTRAINT FK_Events_Venues FOREIGN KEY (VenueId) REFERENCES Venues(VenueId),
    CONSTRAINT FK_Events_EventTypes FOREIGN KEY (EventTypeId) REFERENCES EventTypes(EventTypeId)
);

-- Create Booking table
CREATE TABLE Bookings (
    BookingId INT IDENTITY(1,1) PRIMARY KEY,
    EventId INT NOT NULL,
    VenueId INT NOT NULL,
    BookingDate DATETIME2 NOT NULL,
    CONSTRAINT FK_Bookings_Events FOREIGN KEY (EventId) REFERENCES Events(EventId),
    CONSTRAINT FK_Bookings_Venues FOREIGN KEY (VenueId) REFERENCES Venues(VenueId)
);

-- Seed EventType data
INSERT INTO EventTypes (TypeName) VALUES
    ('Conference'),
    ('Wedding'),
    ('Concert'),
    ('Exhibition'),
    ('Other');

-- Create consolidated Booking Details View
CREATE VIEW vw_BookingDetails AS
SELECT
    b.BookingId,
    b.BookingDate,
    e.EventName,
    e.EventDate,
    e.Description AS EventDescription,
    et.TypeName AS EventTypeName,
    v.VenueName,
    v.Location,
    v.Capacity,
    v.IsAvailable
FROM Bookings b
INNER JOIN Events e ON b.EventId = e.EventId
INNER JOIN EventTypes et ON e.EventTypeId = et.EventTypeId
INNER JOIN Venues v ON b.VenueId = v.VenueId;
GO
