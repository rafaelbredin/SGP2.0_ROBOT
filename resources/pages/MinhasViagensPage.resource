*** Settings ***
Documentation    Page object compartilhado para a tela "Minhas Viagens": menu
...              lateral, busca por localizador e listagem de passagens.
...              Usado tanto pelo fluxo de cancelamento quanto pelo de
...              remarcacao, que partem do mesmo ponto de navegacao.
Library          Browser
Resource         ../variables.robot


*** Variables ***

# --- URLs ---
${URL_MINHAS_VIAGENS}               ${BASE_URL}/travels

# --- Menu lateral ---
${BTN_MENU_LATERAL}                 xpath=//img[@alt="Abrir menu lateral"]
${OPCAO_CONSULTAR_PASSAGENS}        xpath=//span[normalize-space(.)="Consultar Passagens"]

# --- Tela "Minhas Viagens" ---
${CAMPO_LOCALIZADOR}                xpath=//input[@placeholder="Localizador ou Nº Bilhete"]
${BTN_BUSCAR}                       xpath=//button[normalize-space(.)="Buscar"]
${TITULO_MINHAS_VIAGENS}            xpath=//h1[normalize-space(.)="Minhas Viagens" or contains(normalize-space(.),"Minhas Viagens")]

# --- Tela de Detalhes da Passagem ---
${LOCALIZADOR_EXIBIDO}              xpath=//span[contains(@class,"sc-iYrLis") and starts-with(normalize-space(text()),"SGP")]


*** Keywords ***

# ==========================================================
# Navegacao
# ==========================================================

Abrir Menu Lateral
    Wait For Elements State    ${BTN_MENU_LATERAL}    visible    timeout=${TIMEOUT_LONGO}
    Click                      ${BTN_MENU_LATERAL}
    Sleep                      ${PAUSA_CURTA}


Ir Para Consultar Passagens
    Abrir Menu Lateral

    Wait For Elements State    ${OPCAO_CONSULTAR_PASSAGENS}    visible    timeout=${TIMEOUT_LONGO}
    Click                      ${OPCAO_CONSULTAR_PASSAGENS}

    Wait For Elements State    ${CAMPO_LOCALIZADOR}    visible    timeout=${TIMEOUT_LONGO}
    Sleep                      ${PAUSA_PADRAO}


Voltar Para Listagem De Viagens
    [Documentation]    Navega diretamente para a tela "Minhas Viagens" via URL
    ...                e aguarda o campo de busca ficar visivel. Usado para
    ...                reiniciar a listagem durante tentativas sucessivas.
    Go To    ${URL_MINHAS_VIAGENS}
    Wait For Elements State    ${CAMPO_LOCALIZADOR}    visible    timeout=${TIMEOUT_CURTO}
    Sleep    ${PAUSA_PADRAO}


# ==========================================================
# Busca / Listagem de passagens
# ==========================================================

Buscar Passagem Por Localizador
    [Arguments]    ${localizador}

    Fill Text    ${CAMPO_LOCALIZADOR}    ${localizador}
    Click        ${BTN_BUSCAR}
    Sleep        ${PAUSA_PADRAO}


Capturar Localizador Da Passagem
    Wait For Elements State    ${LOCALIZADOR_EXIBIDO}    visible    timeout=${TIMEOUT_CURTO}

    ${localizador}=    Get Text    ${LOCALIZADOR_EXIBIDO}

    Log To Console    LOCALIZADOR CAPTURADO: ${localizador}

    RETURN    ${localizador}


# ==========================================================
# Validacoes
# ==========================================================

Validar Retorno Para Minhas Viagens
    Wait For Elements State    ${TITULO_MINHAS_VIAGENS}    visible    timeout=${TIMEOUT_MUITO_LONGO}

    ${url}=    Get Url
    Should Contain    ${url}    /travels
