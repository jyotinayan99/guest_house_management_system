# Run through build.cmd demo with 64-bit Windows PowerShell.
$ErrorActionPreference = 'Stop'
$directory = Join-Path $PSScriptRoot '..\out\x64\Debug'
[void][IO.Directory]::CreateDirectory($directory)
$target = Join-Path $directory 'GuestHouse.demo.accdb'
if (Test-Path -LiteralPath $target) {
    Write-Host "Keeping existing $target"
    exit 0
}

# Publish only after all statements succeed. File.Move refuses to overwrite.
$temp = Join-Path $directory ("demo-" + [guid]::NewGuid() + ".accdb")
$builder = New-Object System.Data.OleDb.OleDbConnectionStringBuilder
$builder.Provider = 'Microsoft.ACE.OLEDB.12.0'
$builder['Data Source'] = "$temp"
$builder['OLE DB Services'] = -2
$today = [DateTime]::Today
# Match the historical x64 .NET Framework login. For fictional data only.
$demoHash = 'Demo1234'.GetHashCode()
$arrival = $today.AddDays(-1).ToString('dd-MM-yyyy', [cultureinfo]::InvariantCulture)
$departure = $today.AddDays(2).ToString('dd-MM-yyyy', [cultureinfo]::InvariantCulture)

# Preserve SELECT * ordinals. Booking column 17 is unused, charges are at 18.
$sql = @"
CREATE TABLE [Guest_House_Info] (
    [ID] COUNTER PRIMARY KEY,
    [GH_Name] TEXT(255),
    [GH_Address] TEXT(255),
    [GH_Contact] TEXT(255),
    [GH_Email] TEXT(255)
);
INSERT INTO [Guest_House_Info] ([GH_Name],[GH_Address],[GH_Contact],[GH_Email])
VALUES ('Demo Lodge','1 Example Lane','0000000000','desk@example.invalid');
CREATE TABLE [User_Table] (
    [ID] COUNTER PRIMARY KEY,
    [Username] TEXT(255),
    [Password] TEXT(255),
    [Contact_Number] TEXT(255),
    [Approved] TEXT(255),
    [First_Name] TEXT(255),
    [Last_Name] TEXT(255),
    [Category] TEXT(255),
    [Email] TEXT(255)
);
INSERT INTO [User_Table] ([Username],[Password],[Contact_Number],[Approved],[First_Name],[Last_Name],[Category],[Email])
VALUES ('admin','$demoHash','0000000000','YES','Demo','admin','Visitor','admin@example.invalid');
INSERT INTO [User_Table] ([Username],[Password],[Contact_Number],[Approved],[First_Name],[Last_Name],[Category],[Email])
VALUES ('receptionist','$demoHash','0000000000','YES','Demo','receptionist','Visitor','receptionist@example.invalid');
INSERT INTO [User_Table] ([Username],[Password],[Contact_Number],[Approved],[First_Name],[Last_Name],[Category],[Email])
VALUES ('guest','$demoHash','0000000000','YES','Demo','guest','Visitor','guest@example.invalid');
CREATE TABLE [User_Types] (
    [ID] COUNTER PRIMARY KEY,
    [User_Type] TEXT(255)
);
INSERT INTO [User_Types] ([User_Type])
VALUES ('Visitor');
CREATE TABLE [Room_Types] (
    [ID] COUNTER PRIMARY KEY,
    [Room_Type] TEXT(255),
    [Occupancy] TEXT(255),
    [Count_Room] LONG DEFAULT 0
);
INSERT INTO [Room_Types] ([Room_Type],[Occupancy],[Count_Room])
VALUES ('Standard','2',2);
INSERT INTO [Room_Types] ([Room_Type],[Occupancy],[Count_Room])
VALUES ('Deluxe','2',1);
CREATE TABLE [Room_No] (
    [Floor] TEXT(255),
    [Room_No] TEXT(255) PRIMARY KEY,
    [Category] TEXT(255),
    [Status] TEXT(255)
);
INSERT INTO [Room_No] ([Floor],[Room_No],[Category],[Status])
VALUES ('1','101','Standard','Available');
INSERT INTO [Room_No] ([Floor],[Room_No],[Category],[Status])
VALUES ('1','102','Standard','Available');
INSERT INTO [Room_No] ([Floor],[Room_No],[Category],[Status])
VALUES ('1','103','Deluxe','Available');
CREATE TABLE [User_Room_Price] (
    [ID] COUNTER PRIMARY KEY,
    [User_Types] TEXT(255),
    [Room_Types] TEXT(255),
    [Price] TEXT(255)
);
INSERT INTO [User_Room_Price] ([User_Types],[Room_Types],[Price])
VALUES ('Visitor','Standard','1200');
INSERT INTO [User_Room_Price] ([User_Types],[Room_Types],[Price])
VALUES ('Visitor','Deluxe','1800');
CREATE TABLE [Booking_Request] (
    [ID] COUNTER PRIMARY KEY,
    [Customer_Username] TEXT(255),
    [Customer_Type] TEXT(255),
    [Customer_Name] TEXT(255),
    [Date_From] TEXT(255),
    [Date_Upto] TEXT(255),
    [Room_Type] TEXT(255),
    [Contact_Number] TEXT(255),
    [Email] TEXT(255),
    [Approved] TEXT(255),
    [Mess_Feedback] LONG DEFAULT 0,
    [Cleanliness_Feedback] LONG DEFAULT 0,
    [Service_Feedback] LONG DEFAULT 0,
    [Comments_Feedback] MEMO,
    [Room_No] TEXT(255),
    [Status_Feedback] TEXT(255),
    [Checked_Out] TEXT(10) DEFAULT 'NO',
    [ReservedField] TEXT(255),
    [Other_Charges] LONG DEFAULT 0
);
INSERT INTO [Booking_Request] ([Customer_Username],[Customer_Type],[Customer_Name],[Date_From],[Date_Upto],[Room_Type],[Contact_Number],[Email],[Approved],[Mess_Feedback],[Cleanliness_Feedback],[Service_Feedback],[Comments_Feedback],[Room_No],[Status_Feedback],[Checked_Out],[ReservedField],[Other_Charges])
VALUES ('guest','Visitor','Demo Guest','$arrival','$departure','Standard:1,','0000000000','guest@example.invalid','YES',0,0,0,'','101,','Unread','NO','',0);
CREATE TABLE [Mess_Rates] (
    [ID] COUNTER PRIMARY KEY,
    [Breakfast] LONG DEFAULT 0,
    [Lunch] LONG DEFAULT 0,
    [Dinner] LONG DEFAULT 0,
    [dhousekeeping] LONG DEFAULT 0,
    [droomservice] LONG DEFAULT 0,
    [dreceptionist] LONG DEFAULT 0,
    [dsecurity] LONG DEFAULT 0,
    [nhousekeeping] LONG DEFAULT 0,
    [nroomservice] LONG DEFAULT 0,
    [nreceptionist] LONG DEFAULT 0,
    [nsecurity] LONG DEFAULT 0
);
INSERT INTO [Mess_Rates] ([Breakfast],[Lunch],[Dinner],[dhousekeeping],[droomservice],[dreceptionist],[dsecurity],[nhousekeeping],[nroomservice],[nreceptionist],[nsecurity])
VALUES (60,120,100,1,1,1,1,1,1,1,1);
CREATE TABLE [Staff_Register] (
    [Employee_ID] COUNTER PRIMARY KEY,
    [Employee_Name] TEXT(255),
    [Designation] TEXT(255),
    [Date_of_joining] TEXT(255),
    [Gender] TEXT(255),
    [Date_of_birth] TEXT(255),
    [Identity_proof] TEXT(255),
    [Address] TEXT(255),
    [Contact_Number] TEXT(255),
    [Email] TEXT(255),
    [Date_of_resignation] TEXT(255) DEFAULT '',
    [Day_Night0] TEXT(255)
);
INSERT INTO [Staff_Register] ([Employee_Name],[Designation],[Date_of_joining],[Gender],[Date_of_birth],[Identity_proof],[Address],[Contact_Number],[Email],[Date_of_resignation],[Day_Night0])
VALUES ('Staff 1D','House Keeping','01-01-2024','Female','01-01-1995','DEMO','Example Lane','0000000000','staff1D@example.invalid','','D');
INSERT INTO [Staff_Register] ([Employee_Name],[Designation],[Date_of_joining],[Gender],[Date_of_birth],[Identity_proof],[Address],[Contact_Number],[Email],[Date_of_resignation],[Day_Night0])
VALUES ('Staff 1N','House Keeping','01-01-2024','Female','01-01-1995','DEMO','Example Lane','0000000000','staff1N@example.invalid','','N');
INSERT INTO [Staff_Register] ([Employee_Name],[Designation],[Date_of_joining],[Gender],[Date_of_birth],[Identity_proof],[Address],[Contact_Number],[Email],[Date_of_resignation],[Day_Night0])
VALUES ('Staff 2D','Room Service','01-01-2024','Female','01-01-1995','DEMO','Example Lane','0000000000','staff2D@example.invalid','','D');
INSERT INTO [Staff_Register] ([Employee_Name],[Designation],[Date_of_joining],[Gender],[Date_of_birth],[Identity_proof],[Address],[Contact_Number],[Email],[Date_of_resignation],[Day_Night0])
VALUES ('Staff 2N','Room Service','01-01-2024','Female','01-01-1995','DEMO','Example Lane','0000000000','staff2N@example.invalid','','N');
INSERT INTO [Staff_Register] ([Employee_Name],[Designation],[Date_of_joining],[Gender],[Date_of_birth],[Identity_proof],[Address],[Contact_Number],[Email],[Date_of_resignation],[Day_Night0])
VALUES ('Staff 3D','Receptionist','01-01-2024','Female','01-01-1995','DEMO','Example Lane','0000000000','staff3D@example.invalid','','D');
INSERT INTO [Staff_Register] ([Employee_Name],[Designation],[Date_of_joining],[Gender],[Date_of_birth],[Identity_proof],[Address],[Contact_Number],[Email],[Date_of_resignation],[Day_Night0])
VALUES ('Staff 3N','Receptionist','01-01-2024','Female','01-01-1995','DEMO','Example Lane','0000000000','staff3N@example.invalid','','N');
INSERT INTO [Staff_Register] ([Employee_Name],[Designation],[Date_of_joining],[Gender],[Date_of_birth],[Identity_proof],[Address],[Contact_Number],[Email],[Date_of_resignation],[Day_Night0])
VALUES ('Staff 4D','Watchman','01-01-2024','Female','01-01-1995','DEMO','Example Lane','0000000000','staff4D@example.invalid','','D');
INSERT INTO [Staff_Register] ([Employee_Name],[Designation],[Date_of_joining],[Gender],[Date_of_birth],[Identity_proof],[Address],[Contact_Number],[Email],[Date_of_resignation],[Day_Night0])
VALUES ('Staff 4N','Watchman','01-01-2024','Female','01-01-1995','DEMO','Example Lane','0000000000','staff4N@example.invalid','','N');
CREATE TABLE [Staff_Leave] (
    [ID] COUNTER PRIMARY KEY,
    [Employee_Name] TEXT(255),
    [EID] LONG,
    [Designation] TEXT(255),
    [Leave_from] TEXT(255),
    [Leave_upto] TEXT(255),
    [Total_Number_of_days] LONG,
    [Approved] TEXT(20) DEFAULT 'Pending'
);
CREATE TABLE [House_Keeping_Request] (
    [ID] COUNTER PRIMARY KEY,
    [Customer_Name] TEXT(255),
    [Room_No] TEXT(255),
    [Request_Info] TEXT(255),
    [Request_Status] TEXT(255)
);
INSERT INTO [House_Keeping_Request] ([Customer_Name],[Room_No],[Request_Info],[Request_Status])
VALUES ('Demo Guest','101','Fresh towels','NO');
CREATE TABLE [Cab_Details] (
    [ID] COUNTER PRIMARY KEY,
    [Driver_Name] TEXT(255),
    [Vehicle_Name] TEXT(255),
    [Vehicle_Details] TEXT(255),
    [Vehicle_Number] TEXT(255),
    [Driver_Contact] TEXT(255)
);
INSERT INTO [Cab_Details] ([Driver_Name],[Vehicle_Name],[Vehicle_Details],[Vehicle_Number],[Driver_Contact])
VALUES ('Demo Driver','Sedan','Four seats','DEMO-01','0000000000');
CREATE TABLE [Restaurant_Details] (
    [ID] COUNTER PRIMARY KEY,
    [Restaurant_Name] TEXT(255),
    [Restaurant_Address] TEXT(255),
    [Restaurant_Contact] TEXT(255),
    [Restaurant_Description] TEXT(255),
    [Home_Delivery] TEXT(255)
);
INSERT INTO [Restaurant_Details] ([Restaurant_Name],[Restaurant_Address],[Restaurant_Contact],[Restaurant_Description],[Home_Delivery])
VALUES ('Sample Cafe','2 Example Lane','0000000000','Vegetarian meals','YES');
CREATE TABLE [Places_To_Visit] (
    [ID] COUNTER PRIMARY KEY,
    [Place_Name] TEXT(255),
    [Place_Description] TEXT(255),
    [Place_Distance] TEXT(255),
    [Modes_Of_Transport] TEXT(255)
);
INSERT INTO [Places_To_Visit] ([Place_Name],[Place_Description],[Place_Distance],[Modes_Of_Transport])
VALUES ('Demo Park','Public garden','1 km','Walk');
"@

try {
    $engine = New-Object -ComObject DAO.DBEngine.120
    try {
        # DAO dbVersion120 creates an Access .accdb file.
        $connection = $engine.CreateDatabase([IO.Path]::GetFullPath($temp), ';LANGID=0x0409;CP=1252;COUNTRY=0', 128)
        $connection.Close()
        [void][Runtime.InteropServices.Marshal]::FinalReleaseComObject($connection)
    } finally {
        [void][Runtime.InteropServices.Marshal]::FinalReleaseComObject($engine)
    }
    $db = New-Object System.Data.OleDb.OleDbConnection($builder.ConnectionString)
    $cmd = $db.CreateCommand()
    try {
        $db.Open()
        foreach ($statement in $sql.Split(';')) {
            if ($statement.Trim()) {
                $cmd.CommandText = $statement.Trim()
                try { [void]$cmd.ExecuteNonQuery() }
                catch { throw "$($cmd.CommandText) - $_" }
            }
        }
    } finally {
        $cmd.Dispose()
        $db.Dispose()
    }
    [IO.File]::Move($temp, $target)
    Write-Host "Created $target"
} finally {
    if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp }
}
