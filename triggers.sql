CREATE TRIGGER TR_User_UpdatedAt
ON [User]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE [User]
    SET UpdatedAt = SYSDATETIME()
    FROM [User] u
    INNER JOIN inserted i ON u.UserId = i.UserId
    WHERE u.UpdatedAt = i.UpdatedAt;
END;
GO

CREATE TRIGGER TR_Project_UpdatedAt
ON [Project]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE [Project]
    SET UpdatedAt = SYSDATETIME()
    FROM [Project] p
    INNER JOIN inserted i ON p.ProjectId = i.ProjectId
    WHERE p.UpdatedAt = i.UpdatedAt;
END;
GO

CREATE TRIGGER TR_Category_UpdatedAt
ON [Category]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE [Category]
    SET UpdatedAt = SYSDATETIME()
    FROM [Category] c
    INNER JOIN inserted i ON c.CategoryId = i.CategoryId
    WHERE c.UpdatedAt = i.UpdatedAt;
    
    UPDATE [Project]
    SET UpdatedAt = SYSDATETIME()
    FROM [Project] p
    INNER JOIN inserted i ON p.ProjectId = i.ProjectId;
END;
GO

CREATE TRIGGER TR_Category_Insert_UpdateProject
ON [Category]
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE [Project]
    SET UpdatedAt = SYSDATETIME()
    FROM [Project] p
    INNER JOIN inserted i ON p.ProjectId = i.ProjectId;
END;
GO

CREATE TRIGGER TR_Category_Delete_UpdateProject
ON [Category]
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE [Project]
    SET UpdatedAt = SYSDATETIME()
    FROM [Project] p
    INNER JOIN deleted d ON p.ProjectId = d.ProjectId;
END;
GO

CREATE TRIGGER TR_Task_UpdatedAt
ON [Task]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE [Task]
    SET UpdatedAt = SYSDATETIME()
    FROM [Task] t
    INNER JOIN inserted i ON t.TaskId = i.TaskId
    WHERE t.UpdatedAt = i.UpdatedAt;
    
    UPDATE [Project]
    SET UpdatedAt = SYSDATETIME()
    FROM [Project] p
    INNER JOIN inserted i ON p.ProjectId = i.ProjectId;
END;
GO


CREATE TRIGGER TR_Task_Insert_UpdateProject
ON [Task]
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE [Project]
    SET UpdatedAt = SYSDATETIME()
    FROM [Project] p
    INNER JOIN inserted i ON p.ProjectId = i.ProjectId;
END;
GO


CREATE TRIGGER TR_Task_Delete_UpdateProject
ON [Task]
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE [Project]
    SET UpdatedAt = SYSDATETIME()
    FROM [Project] p
    INNER JOIN deleted d ON p.ProjectId = d.ProjectId;
END;
GO