# Tokenizer

A lexical analyzer for Java source code, written in Java. It reads a source file, removes the comments, and sorts each lexeme into a token type with a hand-written state machine.

## Features

- State machine with separate states for identifiers, numbers, strings, characters and operators
- Recognizes keywords, identifiers, literals, operators, separators and delimiters
- Matches multi-character operators such as `==`, `<=` and `+=`
- Loads the keyword, operator and separator sets from SQL Server
- Prints each token group to the console and shows a lexeme-token table in a Swing window

## Tech stack

Java, Swing, JDBC, Microsoft SQL Server

## Project structure

```
src/org/example/Tokenizer.java   Analyzer, state machine and result table
sql/01_keywords.sql              Java keywords
sql/02_operators.sql             Operators
sql/03_separators.sql            Separators
```

## Getting started

You need JDK 15 or newer, SQL Server, and the [Microsoft JDBC Driver for SQL Server](https://learn.microsoft.com/sql/connect/jdbc/download-microsoft-jdbc-driver-for-sql-server).

1. Create a database named `JavaKeywords` and run the scripts in `sql/` in order.
2. The program connects to `localhost\SQLEXPRESS` with Windows authentication. To use another server, set the `TOKENIZER_DB_URL` environment variable to your JDBC URL.
3. Compile and run:

```bash
javac -encoding UTF-8 -d out src/org/example/Tokenizer.java
java -cp "out;path/to/mssql-jdbc.jar" org.example.Tokenizer path/to/Source.java
```

On Linux and macOS, use `:` instead of `;` in the class path.

## Limitations

- Each distinct lexeme is listed once, without its position in the file.
- Comment markers inside string literals are treated as comments.

## License

Released under the [MIT License](LICENSE).
