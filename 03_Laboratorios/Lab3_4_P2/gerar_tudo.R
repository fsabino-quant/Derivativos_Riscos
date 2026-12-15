# R/exams — Derivativos e Riscos
# Execute no RStudio a partir da raiz desta pasta.
if (!requireNamespace("exams", quietly = TRUE)) install.packages("exams")
library(exams)
dir.create("saida/moodle/Lab1", recursive=TRUE, showWarnings=FALSE)
dir.create("saida/moodle/Lab2", recursive=TRUE, showWarnings=FALSE)
dir.create("saida/moodle/Prova", recursive=TRUE, showWarnings=FALSE)
dir.create("saida/pdf/Lab1", recursive=TRUE, showWarnings=FALSE)
dir.create("saida/pdf/Lab2", recursive=TRUE, showWarnings=FALSE)
dir.create("saida/pdf/Prova", recursive=TRUE, showWarnings=FALSE)

lab3 <- list.files("exercicios", pattern="^L3_.*\\.Rmd$", full.names=TRUE)
lab4 <- list.files("exercicios", pattern="^L4_.*\\.Rmd$", full.names=TRUE)
prova <- list.files("prova", pattern="\\.Rmd$", full.names=TRUE)

set.seed(20261207)

# Banco dos laboratórios: XML para Moodle.
exams2moodle(lab3, n=3, dir="saida/moodle/Lab3",
  name="Laboratorio_3_Gregas_Hedge", rule="true",
  mchoice=list(shuffle=TRUE, answernumbering="none"),
  solution=TRUE, converter="pandoc-mathjax", encoding="UTF-8")
exams2moodle(lab4, n=3, dir="saida/moodle/Lab4",
  name="Laboratorio_4_Swap_CDS_VaR_ES", rule="true",
  mchoice=list(shuffle=TRUE, answernumbering="none"),
  solution=TRUE, converter="pandoc-mathjax", encoding="UTF-8")

# Prova: gera versões PDF para papel e XML caso o docente opte pelo Moodle.
exams2pdf(prova, n=3, dir="saida/pdf/Prova", name="Prova_Derivativos_Riscos",
  solution=FALSE, encoding="UTF-8")
exams2pdf(prova, n=3, dir="saida/pdf/Prova", name="Gabarito_Prova",
  solution=TRUE, encoding="UTF-8")
exams2moodle(prova, n=3, dir="saida/moodle/Prova",
  name="Prova_Derivativos_Riscos", rule="true",
  mchoice=list(shuffle=TRUE, answernumbering="none"),
  solution=TRUE, converter="pandoc-mathjax", encoding="UTF-8")

# Também é possível gerar PDFs dos laboratórios:
exams2pdf(lab3, n=3, dir="saida/pdf/Lab1", name="Lab3", solution=FALSE)
exams2pdf(lab4, n=3, dir="saida/pdf/Lab2", name="Lab4", solution=FALSE)
