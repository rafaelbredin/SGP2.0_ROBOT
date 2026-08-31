*** Settings ***
Library     Browser
Resource    ../resources/pages/CancelarPassagemPage.resource
Resource    ../resources/base_teste_setup.robot
Resource    ../resources/pages/MinhasViagensPage.resource
Resource    ../resources/pages/PagamentoPage.resource

*** Test Cases ***
Cancelar Passagem Com Sucesso
    Fazer Login
    Ir Para Consultar Passagens
    Abrir Detalhes De Passagem Cancelavel
    
    ${localizador} =    Capturar Localizador Da Passagem

    Iniciar Cancelamento
    Selecionar Justificativa - Motivos Pessoais
    Confirmar Cancelamento
    Preencher Dados Do Cartao De Teste
    Confirmar Pagamento
    # Take Screenshot    EOF
    Validar Retorno Para Minhas Viagens
    Validar Status Cancelado    ${localizador}