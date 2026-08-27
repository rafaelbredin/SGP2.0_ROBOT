*** Variables ***

# --- Dados do passageiro (Comprar Passagem) ---
${NOME_SOCIAL}                      Teste
${DATA_NASCIMENTO}                  01/01/1970
${RG}                               15875698422
${CPF}                              59950907128
${TELEFONE}                         33984044879
${NOME_PASSAGEIRO}                  RF AUTOMAÇÃO 256465
${EMAIL_PASSAGEIRO}                 teste@gmail.com

# --- Cartão de teste - Comprar Passagem (SafraPay) ---
${CARTAO_TESTE}                     5502 0937 6992 1690
${VALIDADE_TESTE}                   12/30
${CVV_TESTE}                        123
${NOME_CARTAO_TESTE}                CLIENTE TESTE

# --- Cartão de teste - Pagamento (Remarcar / Cancelar) ---
${NUMERO_CARTAO_TESTE}              5502 0937 6992 1690
${VALIDADE_CARTAO_TESTE}            12/32
${CVV_CARTAO_TESTE}                 123

# --- Dados inválidos para testes negativos de login ---
${email_invalido}                   qualquer coisa
${email_vazio}                      ${EMPTY}
${senha_invalida}                   qualquer coisa
${senha_vazia}                      ${EMPTY}