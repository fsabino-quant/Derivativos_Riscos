# ============================================================
# BANCO DE QUESTÕES - 20 VARIAÇÕES POR EXERCÍCIO
# Derivativos e Riscos
# ============================================================

library(exams)

# Diretório dos 16 exercícios
pasta <- getwd()

# Nova pasta de saída
saida <- file.path(dirname(pasta), "XML_Moodle_20")

dir.create(saida, showWarnings = FALSE)

# Localizar os 16 exercícios
arquivos <- list.files(
  pasta,
  pattern = "\\.Rmd$",
  full.names = TRUE
)

arquivos <- sort(arquivos)

stopifnot(length(arquivos) == 16)

# Conferir os exercícios
print(basename(arquivos))

exams2moodle(
  file = arquivos,
  n = 20,
  dir = saida,
  name = "Derivativos_Riscos_20_Versoes",
  verbose = TRUE,
  
  # Múltipla escolha
  mchoice = list(shuffle = TRUE),
  
  # Escolha simples
  schoice = list(shuffle = TRUE),
  
  # Questões numéricas
  num = list(solution = TRUE)
)

# Conferir XML
list.files(saida, full.names = TRUE)