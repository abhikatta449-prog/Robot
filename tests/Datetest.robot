*** Settings ***
Library    ../resources/keywords/DateLibrary.py

*** Test Cases ***
Future Date
    ${date}=    Get Future Date    5
    Log    ${date}

