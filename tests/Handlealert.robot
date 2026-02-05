*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}      https://the-internet.herokuapp.com/javascript_alerts
${BROWSER}  chrome

*** Test Cases ***
Handle JS Alert
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Capture Page Screenshot    C:/Users/Abhilsh/Downloads/robot_ddt_datadriver/tests/screenshots/tc.png

    # Click JS Alert button
    Click Element    xpath=//button[normalize-space()='Click for JS Alert']

    # Accept the alert and get its text
    ${alert_text}=    Handle Alert    action=accept
    Log To Console    Alert text: ${alert_text}

    Close Browser
