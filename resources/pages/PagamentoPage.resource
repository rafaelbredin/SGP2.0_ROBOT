*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   ../massa_teste.robot

*** Variables ***
${CAMPO_NUMERO_CARTAO}      //*[@id="_r_4_"]
${CAMPO_VALIDADE}           //*[@id="_r_6_"]
${CAMPO_CVV}                //*[@id="_r_7_"]
${CAMPO_NOME_CARTAO}        //*[@id="_r_5_"]
${BTN_CONTINUAR_PAGAMENTO}  //*[@id="root"]/div[1]/main/div/div[1]/div/section/div[2]/button/span
${BTN_CONFIRMAR_PAGAMENTO}  //*[@id="root"]/div[1]/main/div/div[1]/div/section/div[4]/button/span


*** Keywords ***

Preencher Dados Do Cartao De Teste
    Wait For Elements State    ${CAMPO_NUMERO_CARTAO}    visible    timeout=${TIMEOUT_LONGO}

    Fill Text    ${CAMPO_NUMERO_CARTAO}    ${CARTAO_VISA_TESTE}
    Fill Text    ${CAMPO_VALIDADE}         ${VALIDADE_TESTE}
    Fill Text    ${CAMPO_CVV}              ${CVV_TESTE}
    Fill Text    ${CAMPO_NOME_CARTAO}      ${NOME_CARTAO_TESTE}

Confirmar Pagamento
    Wait For Elements State    ${BTN_CONTINUAR_PAGAMENTO}    enabled    timeout=${TIMEOUT_CURTO}
    Click                      ${BTN_CONTINUAR_PAGAMENTO}

    Wait For Elements State    ${BTN_CONFIRMAR_PAGAMENTO}    visible    timeout=${TIMEOUT_CURTO}
    Click                      ${BTN_CONFIRMAR_PAGAMENTO}