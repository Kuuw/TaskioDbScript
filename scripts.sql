CREATE DATABASE Taskio;
GO

USE Taskio;
GO
-- =========================
--  USER TABLE
-- =========================
CREATE TABLE [User] (
    UserId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(255) NOT NULL UNIQUE,
    Password NVARCHAR(255) NOT NULL,  -- bcrypt hash
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    UpdatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO
-- =========================
--  PROJECT TABLE
-- =========================
CREATE TABLE [Project] (
    ProjectId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    ProjectName NVARCHAR(255) NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    UpdatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO
-- =========================
--  PROJECT-USERS RELATION
-- =========================
CREATE TABLE [ProjectUsers] (
    ProjectId UNIQUEIDENTIFIER NOT NULL,
    UserId UNIQUEIDENTIFIER NOT NULL,
    IsAdmin BIT NOT NULL DEFAULT 0,
    PRIMARY KEY (ProjectId, UserId),
    CONSTRAINT FK_ProjectUsers_Project FOREIGN KEY (ProjectId)
        REFERENCES [Project](ProjectId)
        ON DELETE CASCADE,
    CONSTRAINT FK_ProjectUsers_User FOREIGN KEY (UserId)
        REFERENCES [User](UserId)
        ON DELETE CASCADE
);
GO
-- =========================
--  CATEGORY TABLE
-- =========================
CREATE TABLE [Category] (
    CategoryId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    ProjectId UNIQUEIDENTIFIER NOT NULL,
    CategoryName NVARCHAR(255) NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    UpdatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    SortOrder INT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Category_Project FOREIGN KEY (ProjectId)
        REFERENCES [Project](ProjectId)
        ON DELETE CASCADE
);
GO
-- =========================
--  TASK TABLE
-- =========================
CREATE TABLE [Task] (
    TaskId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    ProjectId UNIQUEIDENTIFIER NOT NULL,
    CategoryId UNIQUEIDENTIFIER NOT NULL,
    TaskName NVARCHAR(255) NOT NULL,
    TaskDesc NVARCHAR(MAX) NULL,
    DueDate DATETIME2 NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    UpdatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    SortOrder INT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Task_Project FOREIGN KEY (ProjectId)
        REFERENCES [Project](ProjectId)
        ON DELETE CASCADE,
    CONSTRAINT FK_Task_Category FOREIGN KEY (CategoryId)
        REFERENCES [Category](CategoryId)
        ON DELETE NO ACTION  -- Changed to NO ACTION to avoid cascade conflict
);
GO
-- =========================
--  TASK-USERS RELATION
-- =========================
CREATE TABLE [TaskUser] (
    TaskId UNIQUEIDENTIFIER NOT NULL,
    UserId UNIQUEIDENTIFIER NOT NULL,
    PRIMARY KEY (TaskId, UserId),
    CONSTRAINT FK_TaskUser_Task FOREIGN KEY (TaskId)
        REFERENCES [Task](TaskId)
        ON DELETE CASCADE,
    CONSTRAINT FK_TaskUser_User FOREIGN KEY (UserId)
        REFERENCES [User](UserId)
        ON DELETE CASCADE
);
GO
-- =========================
--  INDEXES
-- =========================
CREATE INDEX IX_ProjectUsers_UserId ON [ProjectUsers](UserId);
CREATE INDEX IX_Category_ProjectId ON [Category](ProjectId);
CREATE INDEX IX_Task_ProjectId ON [Task](ProjectId);
CREATE INDEX IX_Task_CategoryId ON [Task](CategoryId);
CREATE INDEX IX_TaskUser_UserId ON [TaskUser](UserId);
GO