*** Variables ***
${BASE_URL}       https://tremdepassageiros-pv-qa.valeglobal.net
${BROWSER}        chromium
${HEADLESS}       False
${TIMEOUT}        15s

# --- Timeouts padronizados ---
${TIMEOUT_MUITO_CURTO}              8s
${TIMEOUT_PADRAO}                   10s
${TIMEOUT_CURTO}                    15s
${TIMEOUT_MEDIO}                    20s
${TIMEOUT_LONGO}                    30s
${TIMEOUT_MUITO_LONGO}              60s
${TIMEOUT_MUITO_MUITO_LONGO}        120s

# --- Pausas padronizadas ---
${PAUSA_CURTA}                      1s
${PAUSA_PADRAO}                     2s
${PAUSA_MEDIA}                      3s
${PAUSA_LONGA}                      5s
${PAUSA_MUITO_LONGA}                10s
${PAUSA_EXTRA_LONGA}                20s