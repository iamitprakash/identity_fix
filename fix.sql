-- *********************************************


-- STEP 1

SELECT IdentityColumn, COUNT(*) 
FROM MasterTable
GROUP BY IdentityColumn
HAVING COUNT(*) > 1;

-- STEP 2
SELECT fk.name AS FKName, 
       tp.name AS ParentTable, 
       ref.name AS ReferencedTable
FROM sys.foreign_keys fk
JOIN sys.tables tp ON fk.parent_object_id = tp.object_id
JOIN sys.tables ref ON fk.referenced_object_id = ref.object_id
WHERE ref.name = 'MasterTable';



SET IDENTITY_INSERT MasterTable ON;

INSERT INTO MasterTable (IdentityColumn, OtherCol1, OtherCol2)
VALUES (<NewUniqueID>, '...', '...');

SET IDENTITY_INSERT MasterTable OFF;


ALTER TABLE MasterTable
ADD CONSTRAINT UQ_MasterTable_ID UNIQUE (IdentityColumn);


-- LAST one 
DBCC CHECKIDENT ('MasterTable', RESEED);

