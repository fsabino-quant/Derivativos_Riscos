library(exams)

# Diretório onde estão os 16 exercícios
pasta <- "C:/Users/PICHAU/Documents/Derivativos_Riscos/03_Laboratorios/Lab3_4_P2/exercicios"

# Define o diretório de trabalho
setwd(pasta)

# Lista dos exercícios
arquivos <- c(
  "L3_01_BSM_Choque_Spot.Rmd",
  "L3_02_Taylor_Delta_Gamma.Rmd",
  "L3_03_Moneyness_Gregas.Rmd",
  "L3_04_DeltaHedge_Rebalanceamento.Rmd",
  "L3_05_DeltaGammaVega_Hedge.Rmd",
  "L3_06_Sequencia_Hedge_Delta_Gamma.Rmd",
  "L4_01_Swap_Ponta_Cambial.Rmd",
  "L4_02_Swap_Ponta_DI.Rmd",
  "L4_03_Calibracao_Cupom.Rmd",
  "L4_04_Swap_Conceitos_VPL.Rmd",
  "L4_05_CDS_Premio_LGD.Rmd",
  "L4_06_CDS_Subprime_AIG.Rmd",
  "L4_07_VaR_Parametrico.Rmd",
  "L4_08_VaR_ES_Empirico.Rmd",
  "L4_09_VaR_Nao_Subaditividade.Rmd",
  "L4_10_VaR_ES_Conceitos.Rmd"
)

# Confere se os 16 arquivos estão presentes
faltantes <- arquivos[!file.exists(arquivos)]

if (length(faltantes) > 0) {
  stop("Arquivos não encontrados: ",
       paste(faltantes, collapse = ", "))
}

stopifnot(length(arquivos) == 16)

# Pasta de saída
dir.create("Moodle_XML", showWarnings = FALSE)

# Gera uma matriz de sementes: 10 versões x 16 exercícios
set.seed(20261207)

sementes <- matrix(
  sample.int(.Machine$integer.max, 10 * length(arquivos)),
  nrow = 10,
  ncol = length(arquivos)
)

# Gera 10 versões de cada exercício
exams2moodle(
  file = arquivos,
  n = 10,
  dir = "Moodle_XML",
  name = "Derivativos_Riscos",
  edir = pasta,
  seed = sementes,
  iname = TRUE,
  verbose = TRUE
)