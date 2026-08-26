*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   ../massa_teste.robot

*** Variables ***
${CAMPO_NUMERO_CARTAO}      id=card_number
${CAMPO_VALIDADE}           id=card_validity
${CAMPO_CVV}                id=card_cvv
${CAMPO_NOME_CARTAO}        id=card_name
${BTN_CONTINUAR_PAGAMENTO}  xpath=//button[contains(normalize-space(.),"Continuar")]
${BTN_CONFIRMAR_PAGAMENTO}  xpath=//button[contains(@class,"confirmation-btn") and normalize-space(.)="Confirmar"]


*** Keywords ***

Preencher Dados Do Cartao De Teste
    Wait For Elements State    ${CAMPO_NUMERO_CARTAO}    visible    timeout=${TIMEOUT_LONGO}

    Fill Text    ${CAMPO_NUMERO_CARTAO}    ${NUMERO_CARTAO_TESTE}
    Fill Text    ${CAMPO_VALIDADE}         ${VALIDADE_CARTAO_TESTE}
    Fill Text    ${CAMPO_CVV}              ${CVV_CARTAO_TESTE}
    Fill Text    ${CAMPO_NOME_CARTAO}      ${NOME_CARTAO_TESTE}

    Sleep    ${PAUSA_CURTA}


Confirmar Pagamento
    Wait For Elements State    ${BTN_CONTINUAR_PAGAMENTO}    enabled    timeout=${TIMEOUT_CURTO}
    Click                      ${BTN_CONTINUAR_PAGAMENTO}
    Sleep    ${PAUSA_MEDIA}

    Wait For Elements State    ${BTN_CONFIRMAR_PAGAMENTO}    visible    timeout=${TIMEOUT_CURTO}
    Click                      ${BTN_CONFIRMAR_PAGAMENTO}
    Sleep    ${PAUSA_MUITO_LONGA}