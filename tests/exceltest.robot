*** Settings ***
Library    ../resources/keywords/ExcelLibrary.py
Library    SeleniumLibrary

*** Variables ***
${EXCEL FILE}    ../testdata/Testdata.xlsx
${URL}           https://the-internet.herokuapp.com/login

*** Test Cases ***
Data Driven Login Test
    Load Excel    ${EXCEL FILE}    Sheet1
    ${test_data}=    Get All Data

    FOR    ${row}    IN    @{test_data}
        Log    \n--- Starting test for username='${row['username']}' and password='${row['password']}' ---

        Open Browser    ${URL}    chrome
        Maximize Browser Window

        Log    Inputting username and password...
        Input Text    id=username    ${row['username']}
        Input Text    id=password    ${row['password']}

        Log    Clicking login button...
        Click Button    css=button[type="submit"]

        # Small wait for page response
        Wait Until Page Contains Element    css=div.flash    timeout=5s

        ${login_success}=    Run Keyword And Return Status    Page Should Contain Element    css=.flash.success
        Log    Login success status: ${login_success}

        ${expected}=    Set Variable    ${row['Expected result']}
        
        Log    ${expected}

        Run Keyword If    '${expected}' == 'validlogin' and ${login_success}    Log    ✅ Login passed for ${row['username']}
        Run Keyword If    '${expected}' == 'validlogin' and not ${login_success}    Fail    ❌ Login failed unexpectedly for ${row['username']}
        Run Keyword If    '${expected}' == 'invalid' and not ${login_success}    Log    ✅ Invalid login correctly failed for ${row['username']}
        Run Keyword If    '${expected}' == 'invalid' and ${login_success}    Fail    ❌ Invalid login unexpectedly succeeded for ${row['username']}

   


        Log    Closing browser for this iteration...
        Close Browser
    END
