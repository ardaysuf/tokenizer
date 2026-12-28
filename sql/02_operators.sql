CREATE TABLE JavaOperators( 
	Operator NVARCHAR(50) NOT NULL UNIQUE,
);

INSERT INTO JavaOperators (Operator)

VALUES
    ('+'),
    ('-'),
    ('*'),
    ('/'),
    ('='),
    ('%'),
    ('!'),
    ('|'),
    ('&'),
    ('^'),
    ('<'),
    ('>'),
    ('?');

INSERT INTO JavaOperators (Operator)

VALUES 
	('=='),
	('<='),
	('>='),
	('!='),
	('||'),
	('+='),
	('*='),
	('-='),
	('/='),
	('%=');
