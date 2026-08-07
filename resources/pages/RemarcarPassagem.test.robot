*** Settings ***
Documentation    Fluxo de negocio completo de cancelamento de passagem: login,
...              busca de passagem cancelavel, cancelamento com justificativa,
...              pagamento e validacao do status cancelado.
Library          Browser
Resource         LoginPage.resource
Resource         CancelarPassagemPage.resource
Resource         PagamentoPage.resource



*** Keywords ***

Fluxo Completo De Cancelamento
    [Documentation]    Executa o fluxo ponta a ponta de cancelamento: login,
    ...                localiza uma passagem cancelavel, cancela informando
    ...                a justificativa "Motivos Pessoais", confirma o
    ...                pagamento e valida que a passagem ficou com status
    ...                cancelado.

    Abrir Sistema
    Fazer Login
    Ir Para Consultar Passagens
    Abrir Detalhes De Passagem Cancelavel

    ${localizador}=    Capturar Localizador Da Passagem

    Iniciar Cancelamento
    Selecionar Justificativa - Motivos Pessoais
    Confirmar Cancelamento
    Preencher Dados Do Cartao De Teste
    Confirmar Pagamento
    Take Screenshot    EOF
    Validar Retorno Para Minhas Viagens
    Validar Status Cancelado    ${localizador}