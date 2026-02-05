*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}      https://the-internet.herokuapp.com
${BROWSER}  chrome

*** Test Cases ***
GetAlllinksTest
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    # Get all <a> elements
    @{links}=    Get WebElements    xpath=//a
    ${count}=    Get Length    ${links}
    Log To Console    Total links found: ${count}

    # Print link text and href
    FOR    ${link}    IN    @{links}
        ${text}=    Get Text    ${link}
        ${href}=    Get Element Attribute    ${link}    href
        Log To Console    Text: ${text} | URL: ${href}
    END

    Close Browser
