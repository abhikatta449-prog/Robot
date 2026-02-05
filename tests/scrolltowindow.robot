*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}      https://www.facebook.com/
${BROWSER}  chrome

*** Test Cases ***
Scroll To Bottom Using JavaScript
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    # Scroll to bottom of the page using JavaScript
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight)
    Execute JavaScript    window.scrollTo(0, -document.body.scrollHeight)

    Sleep    2s

For loop
    FOR    ${i}    IN RANGE    1    10
        Log To Console    ${i}
    END

For loop with List
    @{items}    Create List    1 3 4
    FOR    ${item}    IN    @{items}
        Log To Console    ${item}
    END
For loop with List Strings
    @{items}    Create List    A   Add Library Components
    FOR    ${item}    IN    @{items}
    Log To Console    \n${item}
    Exit For Loop If    '${item}' == 'A'

    END
 


    # Click JS Alert button after scroll


    Close Browser
