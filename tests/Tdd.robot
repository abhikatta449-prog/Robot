*** Settings ***
Library           SeleniumLibrary
Library           DataDriver    C:/Users/Abhilsh/Downloads/login_data.xlsx
Test Template     Login With Credentials
Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser

*** Variables ***
${URL}            https://practicetestautomation.com/practice-test-login/
${BROWSER}        chrome

*** Test Cases ***
# DataDriver will generate one test per Excel row automatically
A
B
C
D


*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Login With Credentials
    [Arguments]    ${username}    ${password}
    Log To Console    Logging in with ${username} / ${password}

    Wait Until Page Contains Element    id=username
    Clear Element Text    id=username
    Input Text            id=username    ${username}
    Clear Element Text    id=password
    Input Text            id=password    ${password}
    Click Button          id=submit

    Run Keyword And Ignore Error    Logout

Logout
    Wait Until Page Contains Element    xpath=//a[text()='Log out']    timeout=5s
    Click Link                          xpath=//a[text()='Log out']
