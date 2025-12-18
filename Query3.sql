CREATE TRIGGER trg_after_insert_zahialgiin_burtgel
ON Zahialgiin_burtgel
AFTER INSERT
AS
BEGIN
    DECLARE @zahialga_dugaar char(4), 
            @salbar_code char(3),
            @ognoo char(10),
            @sanhuu_dugaar varchar(20);

    -- inserted мөрөөс захиалга код авах
    SELECT @zahialga_dugaar = zahialga_dugaar 
    FROM inserted;

    -- салбар ба огноо татах
    SELECT 
        @salbar_code = salbar_code,
        @ognoo = ognoo
    FROM Zahialga
    WHERE zahialga_dugaar = @zahialga_dugaar;

    -- санхүүгийн дугаар үүсгэх
    SET @sanhuu_dugaar = 'S' + CONVERT(VARCHAR(10), @ognoo) + CONVERT(VARCHAR(3), @salbar_code)

    print @ognoo
    print @salbar_code
    print @sanhuu_dugaar

    -- санхүүгийн мэдээлэл байхгүй бол шинээр нэмэх
    IF NOT EXISTS (
        SELECT 1 FROM Sanhuu_Medeelel
        WHERE sanhuu_dugaar = @sanhuu_dugaar
    )
    BEGIN
        INSERT INTO Sanhuu_Medeelel VALUES (@sanhuu_dugaar, @salbar_code, @ognoo)
    END

    -- орлого оруулах
    INSERT INTO Orlogo
    SELECT
        @sanhuu_dugaar,
        b.baraa_ner,
        b.baraa_une * i.avsan_too
    FROM inserted i
    JOIN Baraa b ON i.baraa_code = b.baraa_code;

END;

INSERT INTO Zahialgiin_burtgel values ('N101', 'S001', 2)
INSERT INTO Zahialgiin_burtgel values ('N102', 'C006', 1)
INSERT INTO Zahialgiin_burtgel values ('N103', 'T001', 3)
INSERT INTO Zahialgiin_burtgel values ('N201', 'S004', 2)
INSERT INTO Zahialgiin_burtgel values ('N102', 'C001', 4)
INSERT INTO Zahialgiin_burtgel values ('N106', 'T003', 3)
INSERT INTO Zahialgiin_burtgel values ('N203', 'S002', 2)
INSERT INTO Zahialgiin_burtgel values ('N107', 'H003', 1)
INSERT INTO Zahialgiin_burtgel values ('N101', 'W001', 1)
INSERT INTO Zahialgiin_burtgel values ('N204', 'S002', 2)
INSERT INTO Zahialgiin_burtgel values ('N205', 'T004', 4)
INSERT INTO Zahialgiin_burtgel values ('N201', 'C002', 4)
INSERT INTO Zahialgiin_burtgel values ('N102', 'S004', 3)
INSERT INTO Zahialgiin_burtgel values ('N202', 'T003', 1)
INSERT INTO Zahialgiin_burtgel values ('N103', 'C001', 2)
INSERT INTO Zahialgiin_burtgel values ('N101', 'H002', 4)
INSERT INTO Zahialgiin_burtgel values ('N102', 'T001', 2)
INSERT INTO Zahialgiin_burtgel values ('N103', 'C004', 2)
INSERT INTO Zahialgiin_burtgel values ('N106', 'W001', 1)
INSERT INTO Zahialgiin_burtgel values ('N107', 'C006', 3)
INSERT INTO Zahialgiin_burtgel values ('N108', 'S001', 2)

DROP TRIGGER trg_after_insert_zahialgiin_burtgel