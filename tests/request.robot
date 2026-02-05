*** Settings ***
Library    RequestsLibrary

*** Test Cases ***
Basic Auth test with httpbin (final)
    ${b64}=    Evaluate    __import__('base64').b64encode(b"user:passwd").decode("utf-8")
    &{headers}=    Create Dictionary    Authorization=Basic ${b64}

    Create Session    auth_sess    https://httpbin.org    headers=${headers}
    ${resp}=    GET On Session    auth_sess    /basic-auth/user/passwd

    Log    ${resp.text}
    Should Be Equal As Integers    ${resp.status_code}    200
