*** Settings ***
Resource    ../resources/fluxos/ComprarPassagemFluxo.resource

Suite Setup       New Browser    ${BROWSER}    headless=${HEADLESS}
Suite Teardown    Close Browser


*** Test Cases ***
Comprar Passagem
    Fluxo Completo De Compra
