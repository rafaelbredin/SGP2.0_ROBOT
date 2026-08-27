*** Settings ***
Library           Browser
Resource          ../resources/variables.robot
Resource          ../resources/massa_teste.robot
Resource          ../resources/pages/LoginPage.resource

Suite Setup       New Browser    ${BROWSER}    headless=${HEADLESS}

*** Variables ***
${EMAIL}      %{PV_EMAIL}
${PASSWORD}   %{PV_PASSWORD}
${erro_email_invalido}      text=Não conseguimos encontrar sua conta.
${erro_email_vazio}         text=Por favor, insira o/a E-mail
${erro_senha_invalida}      //*[@id="localAccountForm"]/div[2]/p
${erro_senha_vazia}         text=Por favor, insira sua senha

*** Test Cases ***

Login Com Sucesso
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Click    ${BTN_OK}
    Preencher Credenciais    ${EMAIL}    ${PASSWORD}
    Wait For Load State    networkidle    timeout=${TIMEOUT}
    Get Url    ==    ${BASE_URL}/
    Get Element    ${COMPRA_HEADING}
    
Login Com Email Invalido
    New Page       ${BASE_URL}
    Click   ${BTN_OK}
    Wait For Load State    networkidle
    Preencher Credenciais    ${email_invalido}     ${PASSWORD}
    Wait For Elements State    ${erro_email_invalido}    
    
Login Com Email Vazio
    New Page       ${BASE_URL}
    Click   ${BTN_OK}
    Wait For Load State    networkidle
    Preencher Credenciais    ${email_vazio}      ""
    Wait For Elements State    ${erro_email_vazio}
    
Login Com Senha Inválida
    New Page        ${BASE_URL}
    Click   ${BTN_OK}
    Wait For Load State    networkidle
    Preencher Credenciais    ${EMAIL}    ${senha_invalida}
    Wait For Elements State    ${erro_senha_invalida}

Login Com Senha Vazia
    New Page        ${BASE_URL}
    Click   ${BTN_OK}
    Wait For Load State    networkidle
    Preencher Credenciais    ${EMAIL}    ${senha_vazia}
    Wait For Elements State    ${erro_senha_vazia}