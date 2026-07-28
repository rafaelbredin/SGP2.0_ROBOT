*** Settings ***
Resource    LoginPage.resource
Resource    RemarcarPassagemPage.resource
Resource    PagamentoPage.resource



*** Keywords ***

Fluxo Completo De Remarcacao
    Abrir Sistema
    Fazer Login
    Ir Para Consultar Passagens
    Abrir Detalhes De Passagem Remarcavel

    ${localizador}=    Capturar Localizador Da Passagem

    Iniciar Remarcacao
    Selecionar Primeira Data Disponivel
    Clicar Escolher Assentos
    Selecionar Primeiro Assento Disponivel
    Clicar Seguir Para Pagamento

    ${gratuita}=    Verificar Se Remarcacao E Gratuita

    IF    not ${gratuita}
        Selecionar Forma De Pagamento Credito
        Preencher Dados Do Cartao De Teste
        Confirmar Pagamento
    ELSE
        Log To Console    Remarcação sem custo — pulando etapa de pagamento
    END

    Clicar Gerar Passagem
    Fechar Modal Pagamento Confirmado
    Take Screenshot    EOF
    Validar Retorno Para Minhas Viagens