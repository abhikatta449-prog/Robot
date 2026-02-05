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
# With DataDriver, test cases will be generated from Excel rows automatically
# You can remove these explicit cases if your Excel already has them

Valid Login
Invalid Password
Invalid Username
Both Invalid

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Login With Credentials
    [Arguments]    ${username}    ${password}
    Wait Until Page Contains Element    id=username

    Clear Element Text    id=username
    Input Text            id=username    ${username}
    Clear Element Text    id=password
    Input Text            id=password    ${password}
    Click Button          id=submit

    # Optional: logout only if login successful
    Run Keyword And Ignore Error    Logout

Logout
    Wait Until Page Contains Element    xpath=//a[text()='Log out']    timeout=5s
    Click Link                          xpath=//a[text()='Log out']
