*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}      https://the-internet.herokuapp.com/windows
${BROWSER}  chrome

*** Test Cases ***
Handle Multiple Windows
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    # Open 3 more new windows by clicking the link 3 times
    Click Link    Click Here
    Click Link    Click Here
    Click Link    Click Here

    # Get all window handles
    ${all_windows}=    Get Window Handles
    Log To Console    All windows: ${all_windows}
    Set Selenium Speed    5
    # Switch to each new window one by one using new FOR loop syntax
    FOR    ${i}    IN RANGE    1    4
        Switch Window    ${all_windows}[${i}]
        ${text}=    Get Text    xpath=//h3
        Log To Console    Text in window ${i}: ${text}
        Close Window
    END

    # Switch back to the original window
    Switch Window    ${all_windows}[0]
    ${original_text}=    Get Text    xpath=//h3
    Log To Console    Text in original window: ${original_text}

    Close Browser
