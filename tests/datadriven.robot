*** Settings ***
Library    SeleniumLibrary
Library    RPA.Excel.Files
Resource    ../resources/keywords/LoginKeywords.robot

*** Variables ***
${EXCEL_PATH}    C:/Users/Abhilsh/Downloads/user_credentials.xlsx

*** Test Cases ***
Login All Users
    Open Workbook    ${EXCEL_PATH}
    ${rows}=    Read Worksheet As Table    header=True
    FOR    ${row}    IN    @{rows}
        Login With Credentials    ${row['username']}    ${row['password']}
    END
    Close Workbook
