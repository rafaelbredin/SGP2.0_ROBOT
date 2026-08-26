*** Settings ***
Resource    ../resources/fluxos/RemarcarPassagemFluxo.resource

Suite Teardown    Close Browser


*** Test Cases ***
Remarcar Passagem Com Sucesso
    Fluxo Completo De Remarcacao