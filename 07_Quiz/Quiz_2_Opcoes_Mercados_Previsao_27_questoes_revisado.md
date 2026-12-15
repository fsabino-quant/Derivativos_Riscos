# Quiz 2 - Opções e Mercados de Previsão

**Estrutura:** 27 questões em 9 blocos de 3. No Moodle: selecionar **1 questão aleatória de cada bloco**, totalizando 9 questões por aluno.

**Escopo:** árvore binomial e Black-Scholes aparecem apenas conceitualmente, em conexão com a planilha e com a lógica de não arbitragem/replicação. Não entram cálculos completos de precificação, probabilidade neutra ao risco, CRR ou d1/d2; esses conteúdos ficam para o bloco de Precificação e Greeks / Quiz 3.

## Bloco 1 - Conceitos básicos de opções

**1.1. Em uma call comprada, o titular possui o direito de:**

- a) Vender o ativo-objeto pelo strike.
- b) Comprar o ativo-objeto pelo strike.
- c) Vender a opção pelo prêmio.
- d) Receber obrigatoriamente o ativo no vencimento.

**Gabarito:** b)

**1.2. Em uma opção, o strike é:**

- a) O prêmio pago pelo comprador.
- b) A taxa livre de risco.
- c) O preço de exercício da opção.
- d) O valor de mercado do ativo no vencimento.

**Gabarito:** c)

**1.3. O vendedor (lançador) de uma opção:**

- a) Sempre possui o direito de exercer.
- b) Recebe o prêmio e assume a obrigação correspondente ao contrato.
- c) Não possui nenhuma exposição ao ativo-objeto.
- d) Recebe o strike antecipadamente.

**Gabarito:** b)

## Bloco 2 - Payoff, resultado e break-even

**2.1. O payoff de uma call comprada com strike K é:**

- a) $max(K-S_T,0)$
- b) $max(S_T-K,0)$
- c) $S_T-K$
- d) $K-S_T$

**Gabarito:** b)

**2.2. Uma call com K=100 e prêmio de 8 é comprada. Se $S_T=120$, o seu resultado líquido no vencimento é:**

- a) 12
- b) 20
- c) 28
- d) 8

**Gabarito:** a)

**2.3. Uma put comprada com strike K tem seu payoff máximo quando:**

- a) $S_T$ é muito maior que $K$.
- b) $S_T$ é igual a $K$.
- c) $S_T$ é muito menor que $K$.
- d) O prêmio da opção é zero.

**Gabarito:** c)

## Bloco 3 - ITM, ATM, OTM e exercício

**3.1. Uma call com K=100 quando $S_T=120$ está:**

- a) ITM.
- b) ATM.
- c) OTM.
- d) Sem valor temporal.

**Gabarito:** a)

**3.2. Uma put com K=100 quando $S_T=120$ está:**

- a) ITM.
- b) ATM.
- c) OTM.
- d) No break-even.

**Gabarito:** c)

**3.3. A principal diferença entre uma opção europeia e uma americana é que:**

- a) A americana sempre tem prêmio menor.
- b) A europeia só pode ser exercida no vencimento, enquanto a americana pode ser exercida antes do vencimento.
- c) A europeia é sempre uma call.
- d) A americana não possui strike.

**Gabarito:** b)

## Bloco 4 - Paridade put-call e não arbitragem

**4.1. Para opções europeias, sem dividendos, a paridade put-call estabelece:**

- a) $C_0 + K e^{-rT} = P_0 + S_0$.
- b) $C_0 + P_0 = S_0 + K$.
- c) $C_0 - P_0 = K e^{-rT}$.
- d) $C_0 + S_0 = P_0 + K e^{rT}$.

**Gabarito:** a)

**4.2. A ideia econômica central da paridade put-call é que:**

- a) Opções sempre têm o mesmo prêmio.
- b) Carteiras com o mesmo payoff futuro devem ter o mesmo valor hoje, sob não arbitragem.
- c) Calls e puts são sempre perfeitamente correlacionadas.
- d) O preço da ação não interfere no preço das opções.

**Gabarito:** b)

**4.3. Se duas carteiras têm exatamente os mesmos payoffs em todos os estados futuros, mas preços diferentes hoje, a diferença é potencialmente uma oportunidade de:**

- a) Hedge cambial.
- b) Arbitragem.
- c) Diversificação.
- d) Mark-to-market.

**Gabarito:** b)

## Bloco 5 - Árvore binomial: lógica

**5.1. Na árvore binomial apresentada na aula, a cada período o ativo pode assumir:**

- a) Um único valor determinístico.
- b) Dois valores possíveis, um de alta e um de queda.
- c) Somente valores negativos.
- d) Infinitos valores simultaneamente.

**Gabarito:** b)

**5.2. A ideia de replicação na árvore binomial consiste em:**

- a) Encontrar uma carteira que produza os mesmos payoffs da opção nos estados considerados.
- b) Escolher a opção com maior prêmio.
- c) Substituir a opção por outra opção americana.
- d) Ignorar a taxa livre de risco.

**Gabarito:** a)

**5.3. A relação entre a árvore binomial e a não arbitragem é melhor descrita por:**

- a) O preço da opção pode ser obtido a partir de uma carteira replicante, evitando oportunidades de arbitragem.
- b) A árvore elimina completamente o risco do ativo-objeto.
- c) A árvore fornece necessariamente a probabilidade estatística verdadeira dos movimentos.
- d) A árvore só pode ser usada para ações que não variam de preço.

**Gabarito:** a)

## Bloco 6 - Black-Scholes: conceito

**6.1. Na formulação introdutória da aula, Black-Scholes é apresentado como um modelo que:**

- a) Usa uma fórmula fechada para obter o preço teórico de opções europeias.
- b) Só pode ser usado para opções americanas.
- c) Não depende da volatilidade.
- d) Substitui a condição de não arbitragem por uma previsão eleitoral.

**Gabarito:** a)

**6.2. Qual conjunto contém variáveis que aparecem na formulação de Black-Scholes apresentada na aula?**

- a) $S_0$, K, T, r e volatilidade.
- b) Somente $S_0$ e K.
- c) Somente prêmio e volume negociado.
- d) Beta, dividend yield e VaR exclusivamente.

**Gabarito:** a)

**6.3. Qual afirmação está de acordo com as hipóteses básicas de Black-Scholes apresentadas na aula?**

- a) A volatilidade é considerada constante na formulação introdutória.
- b) A opção precisa ser americana.
- c) Custos de transação são obrigatórios.
- d) A taxa livre de risco precisa variar a cada instante.

**Gabarito:** a)

## Bloco 7 - Planilha de paridade put-call

**7.1. Na planilha de paridade put-call, $S_0$ representa:**

- a) O preço atual do ativo-objeto.
- b) O strike da opção.
- c) O prêmio da put.
- d) O prazo em anos.

**Gabarito:** a)

**7.2. Na planilha, a taxa livre de risco r é necessária porque:**

- a) O strike é descontado para valor presente na paridade.
- b) Ela determina diretamente o payoff da call.
- c) Ela substitui o preço do ativo.
- d) Ela elimina a necessidade de conhecer K.

**Gabarito:** a)

**7.3. Para uma aplicação da planilha com dados de mercado, uma fonte adequada para obter uma taxa de referência de juros brasileira é o mercado de DI1, observando o vencimento compatível com o horizonte da opção. Essa taxa entra no cálculo como:**

- a) Taxa livre de risco de referência.
- b) Volatilidade implícita.
- c) Strike.
- d) Preço à vista do ativo.

**Gabarito:** a)

## Bloco 8 - Mercados de previsão

**8.1. Um contrato binário de evento que paga 1 se o evento ocorrer e 0 caso contrário possui, no vencimento, um payoff que:**

- a) É contingente à ocorrência do evento.
- b) É sempre igual ao preço de mercado.
- c) É igual ao strike de uma call tradicional.
- d) Não depende do resultado do evento.

**Gabarito:** a)

**8.2. Em uma interpretação simplificada, um preço de 0,60 para um contrato que paga 1 se um evento ocorrer pode ser lido como:**

- a) Uma probabilidade implícita de mercado de aproximadamente 60%, com as devidas ressalvas.
- b) Uma probabilidade verdadeira necessariamente igual a 60%.
- c) Uma taxa de juros de 60%.
- d) Um payoff garantido de 60.

**Gabarito:** a)

**8.3. Uma pesquisa, um agregador e um mercado de previsão diferem porque:**

- a) Todos são necessariamente estimativas estatísticas da mesma natureza.
- b) A pesquisa estima a partir de uma amostra, o agregador combina/modela pesquisas e o mercado forma um preço por negociação.
- c) O mercado de previsão não depende de participantes.
- d) O agregador é sempre uma cotação de compra e venda.

**Gabarito:** b)

## Bloco 9 - Modelo, mercado e risco

**9.1. Se um modelo estatístico estima 0,58 e o mercado está em 0,47, a diferença entre os dois:**

- a) É automaticamente uma arbitragem sem risco.
- b) É uma diferença modelo–mercado que precisa ser interpretada considerando incerteza, liquidez, spread, custos e definição do contrato.
- c) Prova que o modelo está errado.
- d) Prova que o mercado está errado.

**Gabarito:** b)

**9.2. Por que o preço de um mercado de previsão não deve ser automaticamente tratado como a probabilidade verdadeira do evento?**

- a) Porque pode refletir liquidez, spread, custos, comportamento dos participantes e outras condições de mercado.
- b) Porque preços de mercado nunca contêm informação.
- c) Porque contratos binários não possuem payoff.
- d) Porque toda probabilidade deve ser igual a 50%.

**Gabarito:** a)

**9.3. Para comparar empiricamente um modelo de probabilidade com um mercado de previsão, uma abordagem adequada é:**

- a) Observar apenas uma cotação em um único dia.
- b) Comparar previsões feitas antes de vários eventos com os resultados efetivamente observados e avaliar calibração/erro.
- c) Escolher sempre a maior probabilidade.
- d) Usar apenas o preço do ativo-objeto.

**Gabarito:** b)
