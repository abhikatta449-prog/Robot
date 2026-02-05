*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}      https://the-internet.herokuapp.com/windows
${BROWSER}  chrome

*** Test Cases ***
Handle Multiple Windows
    [Documentation]    Open a new window, switch between windows, and close them
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    # Click link to open new window
    Click Link    Click Here

    # Get all window handles
    ${all_windows}=    Get Window Handles
    Log To Console    All windows: ${all_windows}

    # Switch to the new window (second window)
    Switch Window    ${all_windows}[1]

    # Verify content in the new window
    ${text}=    Get Text    xpath=//h3
    Log To Console    Text in new window: ${text}

    # Close the new window
    Close Window

    # Switch back to the original window
    Switch Window    ${all_windows}[0]

    # Verify content in the original window
    ${original_text}=    Get Text    xpath=//h3
    Log To Console    Text in original window: ${original_text}

    Close Browser


