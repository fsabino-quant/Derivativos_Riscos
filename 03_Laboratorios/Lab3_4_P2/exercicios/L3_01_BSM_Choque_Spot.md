---
title: "L3_01_BSM_Choque_Spot"
output: html_document
---



Considere uma opção de compra europeia com preço do ativo $S_0=\texttt{69}$, strike $K=\texttt{67}$, taxa livre de risco contínua $r=\texttt{8}\%$ a.a., volatilidade $\sigma=\texttt{30}\%$ a.a. e prazo $T=0.75$ anos. Assuma que o preço spot aumenta em R$ 1,00, mantendo os demais parâmetros constantes.

Calcule a variação do prêmio da call (usando o modelo de Black–Scholes), isto é, $C(S_0+1)-C(S_0)$. Informe a resposta com **três casas decimais**.

## Solução

O preço da call é calculado por
$$
C=S_0N(d_1)-Ke^{-rT}N(d_2),\quad
d_1=\frac{\ln(S_0/K)+(r+\sigma^2/2)T}{\sigma\sqrt T},\quad d_2=d_1-\sigma\sqrt T.
$$
Recalcule o preço substituindo $S_0$ por $S_0+1$. A variação é a diferença entre os dois preços. O efeito principal do choque de spot é capturado pelo Delta; para movimentos maiores, Gamma também importa.

Meta-information
================
exname: L3_01_BSM_Choque_Spot
extype: num
exsolution: 0.692079
expoints: 1
extol: 0.002
