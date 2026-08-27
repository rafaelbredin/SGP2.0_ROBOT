*** Settings ***
Library     Browser
Resource    variables.robot
Resource    ../pages/LoginPage.resources

*** Variables ***
${EMAIL}      %{PV_EMAIL}
${PASSWORD}   %{PV_PASSWORD}

*** Keywords ***

Fazer Login
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Click    ${BTN_OK}
    Preencher Credenciais    ${EMAIL}    ${PASSWORD}
    Wait For Load State    networkidle    timeout=${TIMEOUT}
    Get Url    ==    ${BASE_URL}/
    Get Element    ${COMPRA_HEADING}