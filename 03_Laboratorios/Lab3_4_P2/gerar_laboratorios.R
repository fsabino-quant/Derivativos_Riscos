# ============================================================
# R/exams - Laboratorios 3 e 4 | Derivativos e Riscos
# Execute no RStudio com o diretorio de trabalho na pasta do projeto.
# ============================================================
if (!requireNamespace("exams", quietly = TRUE)) install.packages("exams")
library(exams)

dir.create("moodle/Lab1", recursive = TRUE, showWarnings = FALSE)
dir.create("moodle/Lab2", recursive = TRUE, showWarnings = FALSE)

lab3 <- list.files("exercicios", pattern = "^L3_.*\\.Rmd$", full.names = TRUE)
lab4 <- list.files("exercicios", pattern = "^L4_.*\\.Rmd$", full.names = TRUE)

# Gera tres instancias de cada exercicio. Cada instancia recebe novos parametros.
# Moodle: em mchoice, rule="true" faz cada incorreta marcada anular uma correta.
# Deixar em branco = zero; nota minima do item = zero.
set.seed(20261206)

exams2moodle(
  file = lab3,
  n = 3,
  dir = "moodle/Lab3",
  name = "Laboratorio_3_Gregas_Hedge",
  rule = "true",
  mchoice = list(shuffle = TRUE, answernumbering = "none"),
  solution = TRUE,
  converter = "pandoc-mathjax",
  encoding = "UTF-8"
)

exams2moodle(
  file = lab4,
  n = 3,
  dir = "moodle/Lab4",
  name = "Laboratorio_4_Swap_CDS_VaR_ES",
  rule = "true",
  mchoice = list(shuffle = TRUE, answernumbering = "none"),
  solution = TRUE,
  converter = "pandoc-mathjax",
  encoding = "UTF-8"
)

message("Bancos Moodle gerados em moodle/Lab3 e moodle/Lab4.")


# Opcional: gerar provas em PDF para revisão/aplicação em papel.
# Descomente e ajuste n para gerar versões individuais:
# dir.create("pdf/Lab3", recursive = TRUE, showWarnings = FALSE)
# dir.create("pdf/Lab4", recursive = TRUE, showWarnings = FALSE)
# exams2pdf(file = lab3, n = 3, dir = "pdf/Lab1", name = "Lab3")
# exams2pdf(file = lab4, n = 3, dir = "pdf/Lab2", name = "Lab4")
