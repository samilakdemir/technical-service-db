-- DATABASE CREATION
CREATE DATABASE TechnicalServiceDB;
GO
USE TechnicalServiceDB;
GO

-- =============================================
-- 1. TABLES & CONSTRAINTS (Step 3 Req: 8 Tables, Indexes, Constraints)
-- =============================================

-- Table 1: Customer [cite: 10-15, 107]
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY IDENTITY(1,1), -- Step 3: Identity
    Name NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20) NOT NULL UNIQUE,      -- Step 3: Unique Constraint
    Email NVARCHAR(100) NOT NULL UNIQUE,     -- Step 3: Unique Constraint
    Address NVARCHAR(255)
);
GO

-- Table 2: Device [cite: 37-46]
CREATE TABLE Device (
    DeviceID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    Brand NVARCHAR(50) NOT NULL,
    Model NVARCHAR(50) NOT NULL,
    SerialNumber NVARCHAR(100) NOT NULL UNIQUE,
    DeviceType NVARCHAR(50),
    PurchaseDate DATE NOT NULL,
    WarrantyPeriodMonths INT NOT NULL DEFAULT 24, -- Step 3: Default Constraint
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
GO

-- Table 3: CallRecord [cite: 16-25]
CREATE TABLE CallRecord (
    CallID INT PRIMARY KEY IDENTITY(1,1),
    Token NVARCHAR(50) NOT NULL,
    Channel NVARCHAR(50),
    CustomerID INT NOT NULL,
    Phone NVARCHAR(20),
    CreationDate DATETIME DEFAULT GETDATE(), -- Step 3: Default Constraint
    Status NVARCHAR(20),
    UpdateDate DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
GO

-- Table 4: Technician [cite: 47-52]

CREATE TABLE Technician (
    TechnicianID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20),
    Expertise NVARCHAR(100),
    AvailabilityStatus NVARCHAR(20) DEFAULT 'Available' -- Step 3: Default Constraint
);
GO

USE TechnicalServiceDB;
GO

-- Remove the Phone column from the existing Technician table
ALTER TABLE Technician
DROP COLUMN Phone;
GO

-- Table 5: ServiceRequest [cite: 26-36]
CREATE TABLE ServiceRequest (
    RequestID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    DeviceID INT NOT NULL,
    TechnicianID INT, -- Nullable if not yet assigned
    RequestDate DATETIME DEFAULT GETDATE(),
    Status NVARCHAR(20) DEFAULT 'Pending',
    Description NVARCHAR(MAX),
    IsUnderWarranty BIT DEFAULT 0, -- Boolean mapped to BIT
    WarrantyEndDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (DeviceID) REFERENCES Device(DeviceID),
    FOREIGN KEY (TechnicianID) REFERENCES Technician(TechnicianID)
);
GO

-- Table 6: SparePart [cite: 69-78, 108, 111]
CREATE TABLE SparePart (
    PartID INT PRIMARY KEY IDENTITY(1,1),
    PartName NVARCHAR(100) NOT NULL,
    PartCode NVARCHAR(50) NOT NULL UNIQUE,
    UnitCost DECIMAL(10, 2) NOT NULL,
    UnitPrice DECIMAL(10, 2) NOT NULL,
    StockQuantity INT NOT NULL,
    MinStockLevel INT NOT NULL DEFAULT 5,
    Supplier NVARCHAR(100),
    Category NVARCHAR(50),
    -- Step 3: Check Constraints (Business Rules)
    CONSTRAINT CHK_StockQuantity CHECK (StockQuantity >= 0),         -- [cite: 108]
    CONSTRAINT CHK_PriceMargin CHECK (UnitPrice >= UnitCost)         -- [cite: 111]
);
GO

-- Table 7: Repair [cite: 53-68, 109, 112, 114]
CREATE TABLE Repair (
    RepairID INT PRIMARY KEY IDENTITY(1,1),
    RequestID INT NOT NULL UNIQUE, -- One-to-One with ServiceRequest
    TechnicianID INT NOT NULL,
    StartDate DATETIME,
    EndDate DATETIME,
    RepairDetails NVARCHAR(MAX),
    LaborCost DECIMAL(10, 2) DEFAULT 0,
    PartsCost DECIMAL(10, 2) DEFAULT 0,
    -- Step 3: Computed Column (TotalCost = Labor + Parts) [cite: 112]
    TotalCost AS (LaborCost + PartsCost),
    DiscountAmount DECIMAL(10, 2) DEFAULT 0,
    FinalPrice DECIMAL(10, 2), -- Calculated in SP/App logic
    PaymentStatus NVARCHAR(20) CHECK (PaymentStatus IN ('Pending', 'Paid', 'Warranty', 'Cancelled')), -- [cite: 114]
    PaymentMethod NVARCHAR(50),
    InvoiceNumber NVARCHAR(50) UNIQUE,
    FOREIGN KEY (RequestID) REFERENCES ServiceRequest(RequestID),
    FOREIGN KEY (TechnicianID) REFERENCES Technician(TechnicianID),
    CONSTRAINT CHK_Dates CHECK (EndDate >= StartDate) -- [cite: 109]
);
GO

-- Table 8: PartsUsed [cite: 79-87]
CREATE TABLE PartsUsed (
    PartsUsedID INT PRIMARY KEY IDENTITY(1,1),
    RepairID INT NOT NULL,
    PartID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10, 2) NOT NULL,
    TotalPrice DECIMAL(10, 2),
    IsWarrantyCovered BIT DEFAULT 0,
    FOREIGN KEY (RepairID) REFERENCES Repair(RepairID),
    FOREIGN KEY (PartID) REFERENCES SparePart(PartID)
);
GO

-- =============================================
-- 2. VIEWS (Step 3 Req: At least 4 Views)
-- =============================================

-- View 1: WarrantyDevices (Devices where warranty is still active) [cite: 228-231]
CREATE VIEW vw_WarrantyDevices AS
SELECT 
    d.DeviceID, 
    d.Brand, 
    d.Model, 
    d.PurchaseDate, 
    d.WarrantyPeriodMonths,
    DATEADD(MONTH, d.WarrantyPeriodMonths, d.PurchaseDate) AS WarrantyExpirationDate
FROM Device d
WHERE DATEADD(MONTH, d.WarrantyPeriodMonths, d.PurchaseDate) >= GETDATE();
GO

-- View 2: LowStockParts (Alerts for inventory) [cite: 99, 128]
CREATE VIEW vw_LowStockAlerts AS
SELECT PartID, PartName, StockQuantity, MinStockLevel
FROM SparePart
WHERE StockQuantity <= MinStockLevel;
GO

-- View 3: TechnicianWorkload (Technician assignments) [cite: 94]
CREATE VIEW vw_TechnicianWorkload AS
SELECT 
    t.TechnicianID, 
    t.Name, 
    t.Expertise, 
    COUNT(r.RepairID) AS ActiveRepairs
FROM Technician t
LEFT JOIN Repair r ON t.TechnicianID = r.TechnicianID AND r.EndDate IS NULL
GROUP BY t.TechnicianID, t.Name, t.Expertise;
GO

-- View 4: FinancialReport (Revenue and costs) [cite: 100, 127]
CREATE VIEW vw_FinancialReport AS
SELECT 
    RepairID, 
    LaborCost, 
    PartsCost, 
    TotalCost, 
    FinalPrice, 
    PaymentStatus
FROM Repair
WHERE PaymentStatus = 'Paid';
GO

-- =============================================
-- 3. STORED PROCEDURES (Step 3 Req: At least 8 SPs)
-- =============================================

-- SP 1: Add New Customer
CREATE PROCEDURE sp_AddCustomer
    @Name NVARCHAR(100),
    @Phone NVARCHAR(20),
    @Email NVARCHAR(100),
    @Address NVARCHAR(255)
AS
BEGIN
    INSERT INTO Customer (Name, Phone, Email, Address)
    VALUES (@Name, @Phone, @Email, @Address);
END;
GO

-- SP 2: Add New Device
CREATE PROCEDURE sp_AddDevice
    @CustomerID INT,
    @Brand NVARCHAR(50),
    @Model NVARCHAR(50),
    @SerialNumber NVARCHAR(100),
    @DeviceType NVARCHAR(50),
    @PurchaseDate DATE,
    @WarrantyMonths INT
AS
BEGIN
    INSERT INTO Device (CustomerID, Brand, Model, SerialNumber,
                        DeviceType, PurchaseDate, WarrantyPeriodMonths)
    VALUES (@CustomerID, @Brand, @Model, @SerialNumber,
            @DeviceType, @PurchaseDate, @WarrantyMonths);
END;
go





-- SP 3: Create Service Request (Includes Warranty Check Logic) [cite: 91, 122]
CREATE PROCEDURE sp_CreateServiceRequest
    @CustomerID INT,
    @DeviceID INT,
    @Description NVARCHAR(MAX)
AS
BEGIN
    DECLARE @PurchaseDate DATE;
    DECLARE @WarrantyMonths INT;
    DECLARE @IsWarranty BIT;
    DECLARE @WarrantyEnd DATE;

    -- Get device info
    SELECT @PurchaseDate = PurchaseDate, @WarrantyMonths = WarrantyPeriodMonths 
    FROM Device WHERE DeviceID = @DeviceID;

    -- Calculate warranty status
    SET @WarrantyEnd = DATEADD(MONTH, @WarrantyMonths, @PurchaseDate);
    IF @WarrantyEnd >= GETDATE()
        SET @IsWarranty = 1;
    ELSE
        SET @IsWarranty = 0;

    INSERT INTO ServiceRequest (CustomerID, DeviceID, Description, RequestDate, IsUnderWarranty, WarrantyEndDate)
    VALUES (@CustomerID, @DeviceID, @Description, GETDATE(), @IsWarranty, @WarrantyEnd);
END;
GO

-- SP 4: Assign Technician [cite: 94]
CREATE PROCEDURE sp_AssignTechnician
    @RequestID INT,
    @TechnicianID INT
AS
BEGIN
    UPDATE ServiceRequest
    SET TechnicianID = @TechnicianID, Status = 'Assigned'
    WHERE RequestID = @RequestID;
END;
GO

-- SP 5: Start Repair (Creates Repair Record) [cite: 103]
CREATE PROCEDURE sp_StartRepair
    @RequestID INT,
    @TechnicianID INT
AS
BEGIN
    INSERT INTO Repair (RequestID, TechnicianID, StartDate, PaymentStatus)
    VALUES (@RequestID, @TechnicianID, GETDATE(), 'Pending');
END;
GO

-- SP 6: Add Spare Part to Inventory
CREATE PROCEDURE sp_AddSparePart
    @PartName NVARCHAR(100),
    @PartCode NVARCHAR(50),
    @UnitCost DECIMAL(10,2),
    @UnitPrice DECIMAL(10,2),
    @StockQuantity INT,
    @MinStockLevel INT,
    @Supplier NVARCHAR(100),
    @Category NVARCHAR(50)
AS
BEGIN
    INSERT INTO SparePart (PartName, PartCode, UnitCost, UnitPrice,
                          StockQuantity, MinStockLevel, Supplier, Category)
    VALUES (@PartName, @PartCode, @UnitCost, @UnitPrice,
            @StockQuantity, @MinStockLevel, @Supplier, @Category);
END;
go

-- SP 7: Add Part to Repair (Calculates Total Price) [cite: 95]
CREATE PROCEDURE sp_UsePartInRepair
    @RepairID INT,
    @PartID INT,
    @Quantity INT
AS
BEGIN
    DECLARE @Price DECIMAL(10,2);
    SELECT @Price = UnitPrice FROM SparePart WHERE PartID = @PartID;

    INSERT INTO PartsUsed (RepairID, PartID, Quantity, UnitPrice, TotalPrice)
    VALUES (@RepairID, @PartID, @Quantity, @Price, @Quantity * @Price);
    
    -- Update Repair PartsCost automatically
    UPDATE Repair
    SET PartsCost = PartsCost + (@Quantity * @Price)
    WHERE RepairID = @RepairID;
END;
GO

-- SP 8: Finalize Repair and Invoice (Calculates Final Price) [cite: 113, 97]
CREATE PROCEDURE sp_FinalizeRepair
    @RepairID INT,
    @LaborCost DECIMAL(10,2),
    @Discount DECIMAL(10,2),
    @RepairDetails NVARCHAR(MAX),
    @PaymentMethod NVARCHAR(50)
AS
BEGIN
    UPDATE Repair
    SET EndDate = GETDATE(),
        LaborCost = @LaborCost,
        DiscountAmount = @Discount,
        FinalPrice = (LaborCost + PartsCost) - @Discount,
        InvoiceNumber = 'INV-' + CAST(@RepairID AS NVARCHAR),
        PaymentStatus = 'Pending',
        RepairDetails = @RepairDetails,
        PaymentMethod = @PaymentMethod
    WHERE RepairID = @RepairID;
END;
go

-- =============================================
-- 4. TRIGGERS (Step 3 Req: At least 1 Trigger)
-- =============================================

-- Trigger: Update Stock After Usage [cite: 98, 128]
CREATE TRIGGER trg_UpdateStockAfterUsage
ON PartsUsed
AFTER INSERT
AS
BEGIN
    -- Deduct used quantity from SparePart stock
    UPDATE SparePart
    SET StockQuantity = StockQuantity - i.Quantity
    FROM SparePart sp
    INNER JOIN inserted i ON sp.PartID = i.PartID;
    
    -- Note: Check Constraint on table will error if stock goes < 0 [cite: 108]
END;
GO