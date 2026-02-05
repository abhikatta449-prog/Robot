*** Settings ***
Library    db_keywords.py

*** Variables ***
${DB_NAME}       mydb
${DB_USER}       root
${DB_PASSWORD}   Saikrupa@1
${DB_HOST}       localhost
${DB_PORT}       3306

*** Test Cases ***
Run Query Using Python Keyword
    # Connect
    ${conn}=    Connect Mysql    ${DB_NAME}    ${DB_USER}    ${DB_PASSWORD}    ${DB_HOST}    ${DB_PORT}

    # Run query
    ${result}=    Run Query    ${conn}    SELECT * FROM users;

    # Log each row
    FOR    ${row}    IN    @{result}
        Log    ${row}
    END

    # Disconnect
    Disconnect Mysql    ${conn}
