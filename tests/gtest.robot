
*** Settings ***

Library      SeleniumLibrary



*** Test Cases ***

Open Google

    Open Browser     https://www.google.com/   firefox

    Maximize Browser Window

    Input Text    name = q     bobby

    Press Keys    name = q     ENTER


    Sleep    10

    Close Browser


