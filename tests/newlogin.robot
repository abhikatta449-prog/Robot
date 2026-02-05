*** Settings ***
Library    ../resources/keywords/CsvLibrary.py
Library    SeleniumLibrary

*** Variables ***
${CSV_FILE}    ../testdata/data1.csv
${BROWSER}     chrome
${URL}         https://demo.nopcommerce.com/login

*** Test Cases ***
Login With CSV Data
    ${rows}=    Read CSV File    ${CSV_FILE}
    Log    Total rows read: ${rows}

    FOR    ${i}    IN RANGE    ${rows}
       ${username}=  CsvLibrary.Get Value  ${i}  username
       ${password}=  CsvLibrary.Get Value  ${i}  password


        Open Browser    ${URL}    ${BROWSER}
        Input Text      xpath://input[@id='Email']         ${username}
        Input Text      xpath://input[@id='Password']      ${password}
        Click Button    xpath://button[normalize-space()='Log in']
        Close Browser
    END
