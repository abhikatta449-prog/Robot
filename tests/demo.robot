*** Settings ***

Library    SeleniumLibrary


*** Variables ***

${URL}      https://the-internet.herokuapp.com/login
${BROWSER}   chrome

*** Test Cases ***
SampleTest
    Open Browser    ${URL}      ${BROWSER}
    Click Link    xpath://a[normalize-space()='Basic Auth']
    Maximize Browser Window

    Sleep    10


