*** Settings ***
Library    Browser
Library    String
Library    Collections



*** Variables ***

# --- Menu lateral ---
${BTN_MENU_LATERAL}                 xpath=//img[@alt="Abrir menu lateral"]
${OPCAO_CONSULTAR_PASSAGENS}        xpath=//span[normalize-space(.)="Consultar Passagens"]

# --- Tela "Minhas Viagens" ---
${CAMPO_LOCALIZADOR}                xpath=//input[@placeholder="Localizador ou Nº Bilhete"]
${BTN_BUSCAR}                       xpath=//button[normalize-space(.)="Buscar"]
${TITULO_MINHAS_VIAGENS}            xpath=//h1[normalize-space(.)="Minhas Viagens" or contains(normalize-space(.),"Minhas Viagens")]
${STATUS_LINHA_LISTAGEM}            xpath=(//div[contains(@class,"YIJlV")])

# --- Tela de Detalhes da Passagem ---
${BTN_REMARCAR}                     xpath=//button[.//span[normalize-space(.)="Remarcar"]]
${LOCALIZADOR_EXIBIDO}              xpath=//span[contains(@class,"sc-iYrLis") and starts-with(normalize-space(text()),"SGP")]

# --- Tela "Remarcar Passagens" (selecao de data) ---
${DROPDOWN_SELECIONE_DATA}          xpath=//span[@class="text" and normalize-space(.)="Selecione"]
${PRIMEIRA_DATA_DISPONIVEL}         xpath=(//div[contains(@class,"react-datepicker__day") and @aria-disabled="false"])[1]
${BTN_ESCOLHER_ASSENTOS}            xpath=//button[contains(normalize-space(.),"Escolher assentos")]

# --- Tela "Escolha de Assentos" ---
${PRIMEIRO_ASSENTO_DISPONIVEL}      xpath=(//span[@role="button" and @tabindex="0"])[1]
${BTN_SEGUIR_PAGAMENTO}             xpath=//button[contains(normalize-space(.),"Seguir para Pagamento")]
${BTN_FORMA_PAGAMENTO_CREDITO}      xpath=//button[normalize-space(.)="CRÉDITO"]

# --- Pos pagamento ---
${BTN_GERAR_PASSAGEM}               xpath=//button[contains(normalize-space(.),"Gerar passagem")]

${ICONE_FECHAR_MODAL}               xpath=//span[contains(@class,"material-icons") and normalize-space(.)="close"]

*** Keywords ***

# ==========================================================
# Navegacao
# ==========================================================

Abrir Menu Lateral
    Wait For Elements State    ${BTN_MENU_LATERAL}    visible    timeout=30s
    Click                      ${BTN_MENU_LATERAL}
    Sleep                      1s


Ir Para Consultar Passagens
    Abrir Menu Lateral

    Wait For Elements State    ${OPCAO_CONSULTAR_PASSAGENS}    visible    timeout=30s
    Click                      ${OPCAO_CONSULTAR_PASSAGENS}

    Wait For Elements State    ${CAMPO_LOCALIZADOR}    visible    timeout=30s
    Sleep                      2s


# ==========================================================
# Busca / Listagem de passagens
# ==========================================================

Buscar Passagem Por Localizador
    [Arguments]    ${localizador}

    Fill Text    ${CAMPO_LOCALIZADOR}    ${localizador}
    Click        ${BTN_BUSCAR}
    Sleep        2s


Abrir Detalhes Da Primeira Passagem Disponivel
    ${xpath_botao}=    Set Variable
    ...    xpath=(//button[@title="Ver detalhes" and not(@disabled)])[1]

    Wait For Elements State    ${xpath_botao}    visible    timeout=30s
    Click                      ${xpath_botao}

    Wait For Elements State    ${BTN_REMARCAR}    visible    timeout=30s


Abrir Detalhes De Passagem Remarcavel
    [Documentation]    Percorre a listagem de passagens (ate 10 tentativas) procurando
    ...                a primeira cujo status permita remarcacao (ignora "Aguardando
    ...                pagamento" e "Cancelado") e cujo botao "Remarcar" esteja habilitado.
    ...                Se a passagem atual nao puder ser remarcada, volta para a listagem
    ...                (via URL) e tenta a proxima.

    @{status_invalidos}=    Create List    Aguardando pagamento    Cancelado

    FOR    ${indice}    IN RANGE    1    11

        Wait For Elements State
        ...    xpath=(//button[@title="Ver detalhes" and not(@disabled)])[1]
        ...    visible    timeout=20s

        ${xpath_botao}=    Set Variable
        ...    xpath=(//button[@title="Ver detalhes" and not(@disabled)])[${indice}]

        ${existe}=    Get Element Count    ${xpath_botao}
        Log To Console    TENTATIVA ${indice} - Botoes disponiveis encontrados: ${existe}

        IF    ${existe} == 0
            BREAK
        END

        ${xpath_status}=    Set Variable
        ...    xpath=(//div[contains(@class,"YIJlV")])[${indice}]

        ${status_existe}=    Get Element Count    ${xpath_status}

        IF    ${status_existe} > 0
            ${status_texto}=    Get Text    ${xpath_status}
            Log To Console    TENTATIVA ${indice} - Status: ${status_texto}

            ${status_invalido}=    Evaluate    "${status_texto}" in $status_invalidos

            IF    ${status_invalido}
                Log To Console    TENTATIVA ${indice} - Status invalido para remarcacao, pulando
                Go To    https://tremdepassageiros-pv-qa.valeglobal.net/travels
                Wait For Elements State    ${CAMPO_LOCALIZADOR}    visible    timeout=15s
                Sleep    2s
                CONTINUE
            END
        END

        Click    ${xpath_botao}
        Wait For Elements State    ${BTN_REMARCAR}    visible    timeout=15s

        ${estados}=    Get Element States    ${BTN_REMARCAR}
        ${desabilitado}=    Evaluate    'disabled' in $estados

        Log To Console    TENTATIVA ${indice} - Remarcar desabilitado? ${desabilitado}

        IF    not ${desabilitado}
            RETURN
        END

        Go To    https://tremdepassageiros-pv-qa.valeglobal.net/travels
        Wait For Elements State    ${CAMPO_LOCALIZADOR}    visible    timeout=15s
        Sleep    2s

    END

    Fail    Nenhuma passagem remarcavel (status valido + botao habilitado) foi encontrada


Capturar Localizador Da Passagem
    Wait For Elements State    ${LOCALIZADOR_EXIBIDO}    visible    timeout=15s

    ${localizador}=    Get Text    ${LOCALIZADOR_EXIBIDO}

    Log To Console    LOCALIZADOR CAPTURADO: ${localizador}

    RETURN    ${localizador}


# ==========================================================
# Fluxo de Remarcacao
# ==========================================================

Iniciar Remarcacao
    Click    ${BTN_REMARCAR}
    Sleep    2s


Selecionar Primeira Data Disponivel
    Wait For Elements State    ${DROPDOWN_SELECIONE_DATA}    visible    timeout=30s
    Click                      ${DROPDOWN_SELECIONE_DATA}

    Wait For Elements State    ${PRIMEIRA_DATA_DISPONIVEL}    visible    timeout=15s
    Click                      ${PRIMEIRA_DATA_DISPONIVEL}

    Sleep    2s


Clicar Escolher Assentos
    Wait For Elements State    ${BTN_ESCOLHER_ASSENTOS}    enabled    timeout=30s
    Click                      ${BTN_ESCOLHER_ASSENTOS}
    Sleep                      2s


Selecionar Primeiro Assento Disponivel
    Wait For Elements State    ${PRIMEIRO_ASSENTO_DISPONIVEL}    visible    timeout=30s
    Click                      ${PRIMEIRO_ASSENTO_DISPONIVEL}
    Sleep    1s


Clicar Seguir Para Pagamento
    Wait For Elements State    ${BTN_SEGUIR_PAGAMENTO}    enabled    timeout=15s
    Click                      ${BTN_SEGUIR_PAGAMENTO}
    Sleep    2s


Verificar Se Remarcacao E Gratuita
    [Documentation]    Retorna ${TRUE} se a remarcacao nao exige pagamento
    ...                (botao CREDITO nao aparece em X segundos),
    ...                ${FALSE} se a tela de forma de pagamento apareceu.

    ${pagamento_apareceu}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${BTN_FORMA_PAGAMENTO_CREDITO}    visible    timeout=8s

    ${gratuita}=    Evaluate    not ${pagamento_apareceu}
    Log To Console    Remarcacao gratuita? ${gratuita}

    RETURN    ${gratuita}


Selecionar Forma De Pagamento Credito
    Wait For Elements State    ${BTN_FORMA_PAGAMENTO_CREDITO}    visible    timeout=15s
    Click                      ${BTN_FORMA_PAGAMENTO_CREDITO}
    Sleep    1s


Clicar Gerar Passagem
    Wait For Elements State    ${BTN_GERAR_PASSAGEM}    enabled    timeout=30s
    Click                      ${BTN_GERAR_PASSAGEM}
    Sleep    5s


# ==========================================================
# Validacoes
# ==========================================================

Validar Retorno Para Minhas Viagens
    Wait For Elements State    ${TITULO_MINHAS_VIAGENS}    visible    timeout=60s

    ${url}=    Get Url
    Should Contain    ${url}    /travels

Fechar Modal Pagamento Confirmado
    [Documentation]    Fecha o modal de confirmação (pago ou gratuito).
    ...                Não falha o teste se o modal não aparecer, pois o
    ...                comportamento pode variar entre remarcação paga/gratuita.

    ${modal_apareceu}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${ICONE_FECHAR_MODAL}    visible    timeout=15s

    IF    ${modal_apareceu}
        Sleep    5s
        Click    ${ICONE_FECHAR_MODAL}
        Sleep    10s
    ELSE
        Log To Console    Nenhum modal de confirmação apareceu — seguindo o fluxo
    END