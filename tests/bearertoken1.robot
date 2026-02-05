*** Settings ***
Library    RequestsLibrary
Library    BuiltIn

*** Variables ***
${BASE_URL}    https://httpbin.org
${POST_PATH}   /post

*** Test Cases ***
Simple SOAP-Like POST
    # Inline XML body
    ${xml_body}=    Catenate    SEPARATOR=\n
    ...    <?xml version="1.0" encoding="UTF-8"?>
    ...    <soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
    ...        <soap:Body>
    ...            <HealthCheck>
    ...                <System>TestSystem</System>
    ...                <User>RobotFramework</User>
    ...            </HealthCheck>
    ...        </soap:Body>
    ...    </soap:Envelope>

    # Headers
    &{headers}=    Create Dictionary
    ...    Content-Type=text/xml; charset=utf-8
    ...    SOAPAction=HealthCheck

    # Create session (no path included here)
    Create Session    soap_session    ${BASE_URL}    headers=${headers}

    # Send POST to /post explicitly
    ${response}=    POST On Session    soap_session    ${POST_PATH}    data=${xml_body}

    # Log results
    Log    Status code: ${response.status_code}
    Log    Response body: ${response.content}

    # Validate HTTP 200
    Should Be Equal As Integers    ${response.status_code}    200
    Handl
