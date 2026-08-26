*** Settings ***
Library    Browser
Resource   ../variables.robot

*** Variables ***
${URL_LOGIN}          ${BASE_URL}/login
${CAMPO_EMAIL}        id=signInName
${CAMPO_SENHA}        id=password
${BTN_ENTRAR}         id=next
${BTN_OK}             xpath=//button[normalize-space(.)="Ok"]
${BTN_ENTRAR_INICIAL}  xpath=//button[normalize-space(.)="Entrar"]

*** Keywords ***
Abrir Sistema
    New Browser    chromium    headless=False    args=["--start-maximized"]
    New Context    viewport=${None}
    New Page       ${URL_LOGIN}
    Fechar Modal Inicial

Fechar Modal Inicial
    ${status}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${BTN_OK}    visible    timeout=${TIMEOUT_PADRAO}
    IF    ${status}
        Click    ${BTN_OK}
        Sleep    ${PAUSA_CURTA}
    END

Fazer Login
    [Arguments]    ${email}=%{PV_EMAIL}    ${senha}=%{PV_PASSWORD}
    Wait For Elements State    ${BTN_ENTRAR_INICIAL}    visible    timeout=${TIMEOUT_CURTO}
    Click                       ${BTN_ENTRAR_INICIAL}
    Sleep                       ${PAUSA_PADRAO}
    ${precisa_login}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${CAMPO_EMAIL}    visible    timeout=${TIMEOUT_MUITO_CURTO}
    IF    ${precisa_login}
        Fill Text    ${CAMPO_EMAIL}    ${email}
        Fill Text    ${CAMPO_SENHA}    ${senha}
        Click         ${BTN_ENTRAR}
        Sleep         ${PAUSA_MEDIA}
    ELSE
        Log To Console    Sessao ja autenticada - pulando formulario de login
    END