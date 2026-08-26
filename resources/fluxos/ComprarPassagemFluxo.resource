*** Settings ***
Documentation    Fluxo de negocio completo de compra de passagem: login,
...              preenchimento dos dados de viagem e do passageiro,
...              pagamento via SafraPay e validacao do retorno para a
...              listagem de viagens.
Library          Browser
Resource         ../variables.robot
Resource         ../pages/LoginPage.resource
Resource         ../pages/ComprarPassagemPage.resource


*** Keywords ***

Fluxo Completo De Compra
    [Documentation]    Executa o fluxo ponta a ponta de compra: fecha o modal
    ...                inicial, faz login, preenche viagem (ida e volta, EFC,
    ...                tarifa normal) e dados do passageiro, paga via SafraPay
    ...                e valida o retorno para a listagem de viagens.

    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Fechar Modal Inicial
    Fazer Login
    Fechar Modal De Boas Vindas

    Preencher Campos de Viagem - Ida e Volta - EFC - Tarifa Normal
    Validar Campos Preenchidos
    Seguir Para Pagamento
    Confirmar Compra
    Preencher Dados de Pagamento
    Finalizar Pagamento
    Confirmar Pagamento Safrapay
    Validar Nova Pagina
    Continuar Na Pagina De Viagens
    Validar Proxima Pagina
    Fechar Modal PDF
