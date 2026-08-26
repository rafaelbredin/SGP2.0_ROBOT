*** Settings ***
Documentation    Keywords para o fluxo de remarcacao de passagens (remarcacao,
...              escolha de assentos, pagamento e validacoes). Navegacao e
...              busca na tela "Minhas Viagens" ficam em MinhasViagensPage.resource.
Library          Browser
Library          String
Library          Collections
Resource         ../variables.robot
Resource         MinhasViagensPage.resource



*** Variables ***

# --- Tela "Minhas Viagens" ---
${STATUS_LINHA_LISTAGEM}            xpath=(//div[contains(@class,"YIJlV")])

# --- Tela de Detalhes da Passagem ---
${BTN_REMARCAR}                     xpath=//button[.//span[normalize-space(.)="Remarcar"]]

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
# Busca / Listagem de passagens
# ==========================================================

Abrir Detalhes De Passagem Remarcavel
    [Documentation]    Percorre a listagem de passagens (ate 10 tentativas) procurando
    ...                a primeira que atenda a TODOS os criterios de elegibilidade:
    ...                (1) status valido (nao "Aguardando pagamento" nem "Cancelado"),
    ...                (2) botao "Remarcar" habilitado, e
    ...                (3) possui pelo menos uma data disponivel para remarcacao.
    ...                Passagens que falham em qualquer criterio sao descartadas e a
    ...                busca segue para a proxima da listagem.
    ...
    ...                IMPORTANTE (mudanca de contrato): esta keyword ja deixa a
    ...                remarcacao INICIADA (botao "Remarcar" clicado, tela de selecao
    ...                de datas visivel) na passagem retornada — nao chame
    ...                "Iniciar Remarcacao" novamente depois dela. Retorna o
    ...                localizador da passagem escolhida.

    @{status_invalidos}=    Create List    Aguardando pagamento    Cancelado

    FOR    ${indice}    IN RANGE    1    11

        Wait For Elements State
        ...    xpath=(//button[@title="Ver detalhes" and not(@disabled)])[1]
        ...    visible    timeout=${TIMEOUT_MEDIO}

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

            ${status_invalido}=    Evaluate    $status_texto in $status_invalidos

            IF    ${status_invalido}
                Log To Console    TENTATIVA ${indice} - Status invalido para remarcacao, pulando
                Voltar Para Listagem De Viagens
                CONTINUE
            END
        END

        Click    ${xpath_botao}
        Wait For Elements State    ${BTN_REMARCAR}    visible    timeout=${TIMEOUT_CURTO}

        ${estados}=    Get Element States    ${BTN_REMARCAR}
        ${desabilitado}=    Evaluate    'disabled' in $estados

        Log To Console    TENTATIVA ${indice} - Remarcar desabilitado? ${desabilitado}

        IF    ${desabilitado}
            Voltar Para Listagem De Viagens
            CONTINUE
        END

        ${localizador}=    Capturar Localizador Da Passagem

        Iniciar Remarcacao
        ${data_disponivel}=    Verificar Se Ha Data Disponivel Para Remarcacao

        IF    ${data_disponivel}
            RETURN    ${localizador}
        END

        Log To Console    TENTATIVA ${indice} - Sem data disponivel para remarcacao, pulando
        Voltar Para Listagem De Viagens

    END

    Fail    Nenhuma passagem remarcavel (status valido + botao habilitado + data disponivel) foi encontrada


# ==========================================================
# Fluxo de Remarcacao
# ==========================================================

Iniciar Remarcacao
    Click    ${BTN_REMARCAR}
    Sleep    ${PAUSA_PADRAO}


Verificar Se Ha Data Disponivel Para Remarcacao
    [Documentation]    Retorna ${TRUE} se, apos iniciar a remarcacao, a tela de
    ...                selecao de datas ficou visivel (ou seja, existe pelo menos
    ...                uma data disponivel para essa passagem). Retorna ${FALSE}
    ...                se o dropdown de datas nao aparecer dentro do timeout —
    ...                sinal de que a passagem nao tem data disponivel.

    ${data_disponivel}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${DROPDOWN_SELECIONE_DATA}    visible    timeout=${TIMEOUT_PADRAO}

    Log To Console    Data disponivel para remarcacao? ${data_disponivel}

    RETURN    ${data_disponivel}


Selecionar Primeira Data Disponivel
    Wait For Elements State    ${DROPDOWN_SELECIONE_DATA}    visible    timeout=${TIMEOUT_LONGO}
    Click                      ${DROPDOWN_SELECIONE_DATA}

    Wait For Elements State    ${PRIMEIRA_DATA_DISPONIVEL}    visible    timeout=${TIMEOUT_CURTO}
    Click                      ${PRIMEIRA_DATA_DISPONIVEL}

    Sleep    ${PAUSA_PADRAO}


Clicar Escolher Assentos
    Wait For Elements State    ${BTN_ESCOLHER_ASSENTOS}    enabled    timeout=${TIMEOUT_LONGO}
    Click                      ${BTN_ESCOLHER_ASSENTOS}
    Sleep                      ${PAUSA_PADRAO}


Selecionar Primeiro Assento Disponivel
    Wait For Elements State    ${PRIMEIRO_ASSENTO_DISPONIVEL}    visible    timeout=${TIMEOUT_LONGO}
    Click                      ${PRIMEIRO_ASSENTO_DISPONIVEL}
    Sleep    ${PAUSA_CURTA}


Clicar Seguir Para Pagamento
    Wait For Elements State    ${BTN_SEGUIR_PAGAMENTO}    enabled    timeout=${TIMEOUT_CURTO}
    Click                      ${BTN_SEGUIR_PAGAMENTO}
    Sleep    ${PAUSA_PADRAO}


Verificar Se Remarcacao E Gratuita
    [Documentation]    Retorna ${TRUE} se a remarcacao nao exige pagamento
    ...                (botao CREDITO nao aparece em X segundos),
    ...                ${FALSE} se a tela de forma de pagamento apareceu.

    ${pagamento_apareceu}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${BTN_FORMA_PAGAMENTO_CREDITO}    visible    timeout=${TIMEOUT_MUITO_CURTO}

    ${gratuita}=    Evaluate    not ${pagamento_apareceu}
    Log To Console    Remarcacao gratuita? ${gratuita}

    RETURN    ${gratuita}


Selecionar Forma De Pagamento Credito
    Wait For Elements State    ${BTN_FORMA_PAGAMENTO_CREDITO}    visible    timeout=${TIMEOUT_CURTO}
    Click                      ${BTN_FORMA_PAGAMENTO_CREDITO}
    Sleep    ${PAUSA_CURTA}


Clicar Gerar Passagem
    Wait For Elements State    ${BTN_GERAR_PASSAGEM}    enabled    timeout=${TIMEOUT_LONGO}
    Click                      ${BTN_GERAR_PASSAGEM}
    Sleep    ${PAUSA_LONGA}


# ==========================================================
# Validacoes
# ==========================================================

Fechar Modal Pagamento Confirmado
    [Documentation]    Fecha o modal de confirmação (pago ou gratuito).
    ...                Não falha o teste se o modal não aparecer, pois o
    ...                comportamento pode variar entre remarcação paga/gratuita.

    ${modal_apareceu}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${ICONE_FECHAR_MODAL}    visible    timeout=${TIMEOUT_CURTO}

    IF    ${modal_apareceu}
        Sleep    ${PAUSA_LONGA}
        Click    ${ICONE_FECHAR_MODAL}
        Sleep    ${PAUSA_MUITO_LONGA}
    ELSE
        Log To Console    Nenhum modal de confirmação apareceu — seguindo o fluxo
    END
