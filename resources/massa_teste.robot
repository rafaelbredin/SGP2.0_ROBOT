*** Variables ***

# --- Dados do passageiro (Comprar Passagem) ---
${NOME_SOCIAL}                      Teste
${DATA_NASCIMENTO}                  01/01/1970
${RG}                               15875698422
${CPF}                              59950907128
${TELEFONE}                         33984044879
${NOME_PASSAGEIRO}                  RF AUTOMAÇÃO 256465
${EMAIL_PASSAGEIRO}                 teste@gmail.com

# --- Cartão de teste (SafraPay) ---
${CARTAO_MASTERCARD_TESTE}          5502 0937 6992 1690
${CARTAO_VISA_TESTE}                4444 5850 0654 3215
${VALIDADE_TESTE}                   12/30
${CVV_TESTE}                        123
${NOME_CARTAO_TESTE}                CLIENTE TESTE

# --- Dados inválidos para testes negativos de login ---
${email_invalido}                   qualquer coisa
${email_vazio}                      ${EMPTY}
${senha_invalida}                   qualquer coisa
${senha_vazia}                      ${EMPTY}