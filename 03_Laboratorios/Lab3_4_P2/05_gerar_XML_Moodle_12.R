# ============================================================
# GERACAO DO XML PARA O MOODLE - LABORATORIO
# Derivativos e Riscos
# 12 exercicios x 20 variacoes = 240 questoes no banco
# ============================================================

library(exams)

# Execute este script com o diretorio de trabalho apontando
# para a pasta que contem os 12 arquivos .Rmd.

pasta <- "C:/Users/PICHAU/Documents/Derivativos_Riscos/03_Laboratorios/Lab3_4_P2/exercicios"

# Prefixos dos 12 exercicios, organizados por assunto.
# O padrao aceita arquivos com ou sem sufixos como "(2)".
prefixos <- c(
  "L3_01_BSM_Choque_Spot",
  "L3_02_Taylor_Delta_Gamma",
  "L3_03_Moneyness_Gregas",
  "L3_04_DeltaHedge_Rebalanceamento",
  "L3_05_DeltaGammaVega_Hedge",
  "L3_06_Sequencia_Hedge_Delta_Gamma",
  "L4_04_Swap_Conceitos_VPL",
  "L4_05_CDS_Premio_LGD",
  "L4_06_CDS_Subprime_AIG",
  "L4_07_VaR_Parametrico",
  "L4_08_VaR_ES_Empirico",
  "P2_03_Swap"
)

localizar_exercicio <- function(prefixo) {
  candidatos <- list.files(
    pasta,
    pattern = paste0("^", prefixo, ".*\\.Rmd$"),
    full.names = TRUE
  )

  if (length(candidatos) != 1) {
    stop(
      paste0(
        "Esperava encontrar exatamente um arquivo para '", prefixo,
        "', mas encontrei ", length(candidatos), ". Confira a pasta: ", pasta
      )
    )
  }

  candidatos
}

arquivos <- vapply(prefixos, localizar_exercicio, character(1))
arquivos <- unname(arquivos)

# Conferencia antes da conversao.
stopifnot(length(arquivos) == 12L)
stopifnot(all(file.exists(arquivos)))

cat("\nExercicios que serao exportados:\n")
print(basename(arquivos))

# Vinte variacoes de cada exercicio.
n_variacoes <- 20L

# Pasta de saida separada para esta aplicacao.
saida <- file.path(
  dirname(pasta),
  "XML_Moodle_Laboratorio_12_20261209"
)

dir.create(saida, recursive = TRUE, showWarnings = FALSE)

# Gera o XML para importacao no Moodle.
exams2moodle(
  file = arquivos,
  n = n_variacoes,
  dir = saida,
  name = "Derivativos_Riscos_Laboratorio_12_Questoes",
  verbose = TRUE,

  # Embaralha alternativas nas questoes de multipla escolha.
  mchoice = list(shuffle = TRUE),

  # Embaralha alternativas nas questoes de escolha simples.
  schoice = list(shuffle = TRUE),

  # Mantem a solucao nas questoes numericas.
  num = list(solution = TRUE)
)

cat("\nArquivos gerados:\n")
print(list.files(saida, full.names = TRUE))

cat(
  "\nConcluido. Importe o arquivo XML gerado na pasta acima para o Moodle.\n"
)
