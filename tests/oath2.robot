*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://httpbin.org
${ACCESS_TOKEN}  demo-access-token-123

*** Test Cases ***
OAuth 2.0 Bearer Token Demo
    &{headers}=    Create Dictionary    Authorization=Bearer ${ACCESS_TOKEN}
    Create Session    api    ${BASE_URL}    headers=${headers}
    ${resp}=    GET On Session    api    /bearer
    Should Be Equal As Integers    ${resp.status_code}    200
    Should Be True    ${resp.json()}[authenticated]
    Should Be Equal   ${resp.json()}[token]    ${ACCESS_TOKEN}
