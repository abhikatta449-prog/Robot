*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}      https://httpbin.org
${OAUTH_HEADER}  OAuth oauth_consumer_key="demo", oauth_token="demo", oauth_signature="abc123", oauth_version="1.0"

*** Test Cases ***
OAuth 1.0 Demo
    &{headers}=    Create Dictionary    Authorization=${OAUTH_HEADER}
    Create Session    api    ${BASE_URL}    headers=${headers}
    ${resp}=    GET On Session    api    /get
    Should Be Equal As Integers    ${resp.status_code}    200
    Log    ${resp.json()}
