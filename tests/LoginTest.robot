*** Settings ***
Library           SeleniumLibrary
Library           DataDriver    file=C:/Users/Abhilsh/Downloads/robot_ddt_datadriver/testdata/data.csv
Resource          C:/Users/Abhilsh/Downloads/robot_ddt_datadriver/resources/keywords/LoginKeywords.robot
Test Template     Login With Credentials
Suite Setup       Setup Browser
Suite Teardown    Close Browser

*** Variables ***
${LOGIN_URL}      pip install robotframework-ride

${BROWSER}        chrome

*** Test Cases ***
Login Test
    # DataDriver will feed CSV rows automatically
