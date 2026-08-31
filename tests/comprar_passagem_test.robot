*** Settings ***
Library     Browser
Resource    ../resources/pages/ComprarPassagemPage.resource
Resource    ../resources/base_teste_setup.robot

*** Test Cases ***
Comprar Passagem - Ida
    Fazer Login
    Preencher Campos de Viagem - Ida - EFC - Tarifa Normal
    # Validar Campos Preenchidos
    # Seguir Para Pagamento