*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://httpbin.org
${TOKEN}       my-demo-token-123

*** Test Cases ***
Bearer Token Authentication Demo
    &{headers}=    Create Dictionary    Authorization=Bearer ${TOKEN}
    Create Session    api    ${BASE_URL}    headers=${headers}

    ${resp}=    GET On Session    api    /bearer
    Should Be Equal As Integers    ${resp.status_code}    200

    Log To Console       ${resp.json()}
    Should Be True    ${resp.json()}[authenticated]
    Should Be Equal   ${resp.json()}[token]    ${TOKEN}

