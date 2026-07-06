Create Table mytesttable(
mytestcolumn1 Number(4),
mytestcolumn2 CHAR(45)
);

INSERT INTO mytesttable(mytestcolumn1, mytestcolumn2)
VALUES (1001, 'Test table in Oracle accessed successfully');

COMMIT;

SELECT * FROM mystesttable;
