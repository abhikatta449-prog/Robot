*** Settings ***
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://httpbin.org

*** Test Cases ***
Basic Auth with create list and manual header
    # Create list of username and password
    ${auth}=    Create List    user    passwd

    # Join and base64 encode the credentials (user:passwd)
    ${token}=    Evaluate    __import__('base64').b64encode(":".join(${auth}).encode()).decode()

    # Create Authorization header manually
    &{headers}=    Create Dictionary    Authorization=Basic ${token}

    # Create session with manual headers (instead of auth=)
    Create Session    mysession    ${BASE_URL}    headers=${headers}

    # Send GET request to the basic-auth endpoint with correct credentials
    ${response}=    GET On Session    mysession    /basic-auth/user/passwd

    # Verify HTTP 200 OK status code
    Should Be Equal As Integers    ${response.status_code}    200

    # Log response content for visibility
    Log    ${response.content}
