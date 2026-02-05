*** Settings ***
Library    ../resources/keywords/JsonLibrary.py

*** Test Cases ***
Read JSON File
    ${name}=    Get Value From Json File    ../testdata/user.json    name
    Log    ${name}

Read Nested JSON From File
    ${city}=    Get Nested Value From Json File    ../testdata/user.json
    Log    ${city}
