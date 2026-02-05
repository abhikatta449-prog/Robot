*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Open Login Page
    [Arguments]    ${url}=https://practicetestautomation.com/practice-test-login/
    Open Browser    ${url}    chrome
    Maximize Browser Window

Enter Credentials
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Visible    xpath=//input[@id='username']    20s
    Input Text    xpath=//input[@id='username']    ${username}
    Input Text    xpath=//input[@id='password']    ${password}

Click Submit Button
    Wait Until Element Is Visible    xpath=//*[@id="submit"]    20s
    Wait Until Element Is Enabled    xpath=//*[@id="submit"]    10s
    Click Element    xpath=//*[@id="submit"]
    Sleep    2s

Capture Login Screenshot
    [Arguments]    ${username}
    Capture Page Screenshot    ${username}_login.png

Capture Logout Screenshot
    [Arguments]    ${username}
    Capture Page Screenshot    ${username}_after_logout.png

Assert Login Title
    [Arguments]    ${username}
    ${login_success}=    Run Keyword And Return Status    Title Should Be    Logged In Successfully | Practice Test Automation
    Run Keyword If    ${login_success}    Log To Console    Login succeeded for user: ${username}
    Run Keyword Unless    ${login_success}    Log To Console    Login failed for user: ${username}
    RETURN    ${login_success}

Logout Safely
    [Arguments]    ${username}
    ${logout_exists}=    Run Keyword And Return Status    Page Should Contain Element    xpath=//a[text()='Log out']
    Run Keyword If    ${logout_exists}    Click Element    xpath=//a[text()='Log out']
    Sleep    1s
    Capture Logout Screenshot    ${username}
    Close Browser

Login With Credentials
    [Arguments]    ${username}    ${password}
    Open Login Page
    Enter Credentials    ${username}    ${password}
    Click Submit Button
    Capture Login Screenshot    ${username}
    ${login_success}=    Assert Login Title    ${username}
    Run Keyword If    ${login_success}    Logout Safely    ${username}
    Run Keyword Unless    ${login_success}    Close Browser
