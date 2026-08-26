*** Settings ***
Documentation    Fluxo de negocio completo de remarcacao de passagem: login,
...              busca de passagem remarcavel com data disponivel, selecao de
...              data/assento, pagamento (quando aplicavel) e validacao de
...              retorno.
Library          Browser
Resource         ../pages/LoginPage.resource
Resource         ../pages/RemarcarPassagemPage.resource
Resource         ../pages/PagamentoPage.resource



*** Keywords ***

Fluxo Completo De Remarcacao
    [Documentation]    Executa o fluxo ponta a ponta de remarcacao: login,
    ...                localiza uma passagem remarcavel que tenha data
    ...                disponivel (pulando automaticamente passagens sem
    ...                data), remarca para a primeira data/assento
    ...                disponivel, paga (se a remarcacao nao for gratuita)
    ...                e valida o retorno para a listagem de viagens.

    Abrir Sistema
    Fazer Login
    Ir Para Consultar Passagens

    # "Abrir Detalhes De Passagem Remarcavel" ja deixa a remarcacao iniciada
    # (Remarcar clicado + data disponivel confirmada) na passagem retornada.
    # Nao chamar "Iniciar Remarcacao" novamente aqui.
    ${localizador}=    Abrir Detalhes De Passagem Remarcavel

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