*** Settings ***
Documentation    Keywords para o fluxo de cancelamento de passagens (cancelamento,
...              justificativa, confirmacao e validacoes). Navegacao e busca na
...              tela "Minhas Viagens" ficam em MinhasViagensPage.resource.
Library    Browser
Library    String
Library    Collections
Resource   ../variables.robot
Resource   MinhasViagensPage.resource


*** Variables ***

# --- Tela de Detalhes da Passagem ---
${BTN_CANCELAR}                     xpath=//span[normalize-space(.)="Cancelar"]

# --- Tela de Cancelamento - Justificativa (react-select customizado) ---
${INPUT_JUSTIFICATIVA}              xpath=//input[@id="justificativa-cancelamento"]
${OPCAO_JUSTIFICATIVA_PESSOAL}      xpath=//*[normalize-space(text())="Desistência por motivos pessoais"]
${BTN_CONFIRMAR_CANCELAMENTO}       xpath=//button[contains(normalize-space(.),"Confirmar Cancelamento de Passagens")]
${BTN_VER_DETALHES}                 xpath=(//button[@title="Ver detalhes" and not(@disabled)])[1]
${BTN_VER_DETALHES_DINAMICO}        //button[@title="Ver detalhes" and not(@disabled)]

*** Keywords ***

# ==========================================================
# Busca / Listagem de passagens
# ==========================================================

Abrir Detalhes De Passagem Cancelavel
    [Documentation]    Percorre a listagem de passagens (até 10 tentativas) procurando
    ...                a primeira cuja tela de detalhes tenha o botão "Cancelar" habilitado.
    ...                Se a passagem atual não puder ser cancelada, volta para a listagem
    ...                (via URL) e tenta a próxima.

    FOR    ${indice}    IN RANGE    1    11

        # Garante que a listagem já carregou pelo menos um botão habilitado
        Wait For Elements State    ${BTN_VER_DETALHES}   visible    timeout=${TIMEOUT_MEDIO}

        ${botao_clicavel} =    Set Variable    xpath=(${BTN_VER_DETALHES_DINAMICO})[${indice}]

        ${existe}=    Get Element Count    ${botao_clicavel}
        Log To Console    TENTATIVA ${indice} - Botoes disponiveis encontrados: ${existe}

        IF    ${existe} == 0
            BREAK
        END

        Click    ${botao_clicavel}
        Wait For Elements State    ${BTN_CANCELAR}    visible    timeout=${TIMEOUT_CURTO}

        ${estados}=    Get Element States    ${BTN_CANCELAR}
        ${desabilitado}=    Evaluate    'disabled' in $estados

        Log To Console    TENTATIVA ${indice} - Cancelar desabilitado? ${desabilitado}

        IF    not ${desabilitado}
            RETURN
        END

        # Passagem atual não pode ser cancelada -> volta para a listagem e tenta a próxima
        Voltar Para Listagem De Viagens

    END

    Fail    Nenhuma passagem com Cancelar habilitado foi encontrada


# ==========================================================
# Fluxo de Cancelamento
# ==========================================================

Iniciar Cancelamento
    Click    ${BTN_CANCELAR}


Selecionar Justificativa - Motivos Pessoais
    Wait For Elements State    ${INPUT_JUSTIFICATIVA}    attached    timeout=${TIMEOUT_LONGO}
    Evaluate JavaScript         ${INPUT_JUSTIFICATIVA}
    ...    (element) => element.dispatchEvent(new MouseEvent('mousedown', {bubbles: true}))

    Wait For Elements State    ${OPCAO_JUSTIFICATIVA_PESSOAL}    visible    timeout=${TIMEOUT_CURTO}
    Click                      ${OPCAO_JUSTIFICATIVA_PESSOAL}

    Sleep    ${PAUSA_CURTA}


Confirmar Cancelamento
    Wait For Elements State    ${BTN_CONFIRMAR_CANCELAMENTO}    enabled    timeout=${TIMEOUT_LONGO}
    Click                      ${BTN_CONFIRMAR_CANCELAMENTO}


# ==========================================================
# Validações pós-cancelamento
# ==========================================================

Validar Status Cancelado
    [Arguments]    ${localizador}

    ${xpath_linha}=    Set Variable
    ...    xpath=(//div[normalize-space(text())="${localizador}"]/parent::div)[1]

    Wait For Elements State    ${xpath_linha}    visible    timeout=${TIMEOUT_LONGO}

    ${status}=    Get Text    ${xpath_linha}

    Log To Console    STATUS APÓS CANCELAMENTO: ${status}

    Should Contain    ${status}    Cancel
