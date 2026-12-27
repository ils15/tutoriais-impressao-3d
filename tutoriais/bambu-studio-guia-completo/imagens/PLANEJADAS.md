# Imagens planejadas — Bambu Studio, Guia Completo

Lista das ilustrações que o `guia.md` pede, por capítulo. Os marcadores
`[ILUSTRAÇÃO: ...]` no texto-fonte correspondem aos itens desta lista.

## Regras

- **Print** = captura REAL do Bambu Studio rodando. O Igor está capturando
  as telas numa máquina com o programa aberto. Nada de imagem gerada
  fingindo ser a interface.
- **Foto** = foto REAL de peça impressa de verdade, para comparar
  resultados (antes/depois, materiais, padrões).
- **Diagrama ilustrativo** = desenho explicativo de um conceito, que NÃO
  é a interface do programa (ex.: como o bico deposita as linhas, ou um
  gráfico de tempo). É desenho, não print — e deve ser identificado como
  tal no guia quando entrar.
- Nenhuma imagem gerada por IA deve fingir ser print do programa ou foto
  de peça impressa.
- Quando a imagem estiver pronta, salve em `imagens/` com o nome indicado
  (ex.: `cap-02-01.png`) e substitua o marcador `[ILUSTRAÇÃO: ...]`
  correspondente no `guia.md` pela referência `![](imagens/cap-02-01.png)`.

## Capítulo 2 — Interface

- [ ] **print** `cap-02-01.png` — Janela principal do Bambu Studio com as quatro abas no topo destacadas: Prepare, Preview, Device e Projects.
- [ ] **print** `cap-02-02.png` — Aba Prepare com três placas visíveis na parte inferior, cada uma com peças diferentes e nomes próprios.
- [ ] **print** `cap-02-03.png` — Aba Device durante uma impressão, com temperaturas, progresso, câmera e posições do AMS visíveis.

## Capítulo 3 — Impressora, perfis e filamento

- [ ] **print** `cap-03-01.png` — Painel de configurações do processo com os grupos Quality, Strength, Support e Speed expandidos.

## Capítulo 4 — Qualidade

- [ ] **print** `cap-04-01.png` — Aba Quality do perfil de processo, com os campos Layer height, Wall loops, Top shell layers e Bottom shell layers destacados.
- [ ] **foto** `cap-04-02.png` — Mesma esfera impressa em três alturas de camada, lado a lado, mostrando o efeito escada em 0,28 mm, 0,20 mm e 0,12 mm.
- [ ] **diagrama ilustrativo** `cap-04-03.png` — Diagrama em corte mostrando o bico de 0,4 mm depositando linhas de 0,42 mm achatadas contra a camada anterior, ao lado de linhas de 0,60 mm e de 0,30 mm para comparação.
- [ ] **print** `cap-04-04.png` — Corte transversal de uma peça na prévia do fatiador mostrando 2, 3 e 4 linhas de parede com o preenchimento ao centro, e a parede externa destacada em cor diferente.
- [ ] **foto** `cap-04-05.png` — Topo de uma caixa impressa com o padrão monotonic à esquerda e com o padrão concentric à direita, mostrando a diferença visual entre os dois acabamentos.
- [ ] **print** `cap-04-06.png` — Tabela de perfis do Bambu Studio mostrando os perfis salvos pelo usuário com nomes descritivos, como "Rascunho 0,28" e "Fino presente 0,12".

## Capítulo 5 — Resistência

- [ ] **print** `cap-05-01.png` — Corte transversal de uma peça na prévia do fatiador com preenchimento a 15%, 30% e 60%, mostrando como a estrutura interna fica mais densa.
- [ ] **foto** `cap-05-02.png` — Mesmo gancho impresso em duas orientações — em pé, com as camadas horizontais atravessando o pescoço do gancho, e deitado, com as camadas na vertical. A seta indicando a direção do esforço pode ser adicionada depois como anotação.
- [ ] **print** `cap-05-03.png` — Aba Preview mostrando um suporte com um modificador em forma de cubo sobre a base, com a região reforçada visível em cor diferente do resto da peça.

## Capítulo 6 — Suportes

- [ ] **print** `cap-06-01.png` — Aba Preview mostrando o mesmo modelo fatiado com suporte Normal, com a grade visível embaixo de uma superfície plana, e a legenda indicando a área apoiada.
- [ ] **print** `cap-06-02.png` — Aba Preview com o mesmo modelo fatiado três vezes lado a lado — suporte Normal, Tree e Organic — para comparar a quantidade de material e os pontos de contato.

## Capítulo 7 — Velocidade e aceleração

- [ ] **print** `cap-07-01.png` — Tela de configurações de Speed no Bambu Studio, com as velocidades de Outer wall, Inner wall, Infill, Top surface, Support, Travel e First layer destacadas.
- [ ] **diagrama ilustrativo** `cap-07-02.png` — Gráfico simples comparando o tempo estimado da mesma peça em quatro configurações — perfil padrão, velocidade dobrada, camada de 0,28 mm, e camada de 0,28 mm com preenchimento de 10% — mostrando que a camada e o preenchimento cortam mais tempo que a velocidade.

## Capítulo 8 — Temperatura, retração e fluxo

- [ ] **foto** `cap-08-01.png` — Torre de temperatura impressa em PLA, com os andares numerados e as temperaturas anotadas ao lado de cada um, mostrando a diferença de brilho e de fios entre o andar mais quente e o mais frio.
- [ ] **foto** `cap-08-02.png` — Peça de teste de retração com duas torres e o vão entre elas, comparando uma versão com muitos fios e uma versão limpa.
- [ ] **print** `cap-08-03.png` — Cartela de calibração de fluxo do Bambu Studio com vários quadradinhos lado a lado, um deles marcado como o mais uniforme.
- [ ] **foto** `cap-08-04.png` — Peça de teste de pressure advance com vários cantos lado a lado, mostrando um canto inchado, um canto reto e um canto com falha.
- [ ] **foto** `cap-08-05.png` — Duas versões da mesma peça lado a lado, a primeira com fios, cantos inchados e topo falhado, e a segunda limpa e uniforme, com anotações indicando qual ajuste corrigiu cada defeito.

## Capítulo 9 — Acabamento

- [ ] **foto** `cap-09-01.png` — Mesma peça cilíndrica impressa duas vezes, uma com a costura alinhada visível como linha vertical e outra com scarf joint, com a costura quase imperceptível.
- [ ] **foto** `cap-09-02.png` — Topo da mesma peça redonda impresso em três padrões — monotonic, concentric e rectilinear — lado a lado, mostrando a diferença de textura.

## Capítulo 10 — Multicolor e AMS

- [ ] **print** `cap-10-01.png` — Aba Prepare com a ferramenta Paint aberta, mostrando um chaveiro sendo pintado com o pincel em uma segunda cor.

## Capítulo 11 — 20 problemas comuns

- [ ] **foto** `cap-11-01.png` — Peça com os cantos da base visivelmente levantados, ao lado da mesma peça impressa com brim, com a base reta.
- [ ] **foto** `cap-11-02.png` — Comparação lado a lado de três primeiras camadas — linhas separadas e soltas, linhas unidas e lisas, e linhas espremidas com ondulações.
- [ ] **print** `cap-11-03.png` — Prévia no Bambu Studio mostrando os pontos de costura marcados numa peça cilíndrica, com a costura alinhada num canto.
- [ ] **foto** `cap-11-04.png` — Peça com bolhas e superfície áspera por umidade, ao lado da mesma peça impressa com o filamento seco, com superfície lisa.

## Capítulo 12 — Economia de filamento

- [ ] **print** `cap-12-01.png` — Aba Preview mostrando a mesma peça fatiada com 15% de Gyroid e com 100% de preenchimento, com o consumo de filamento de cada uma visível no painel.

## Capítulo 13 — Exemplos práticos

- [ ] **foto + print** `cap-13-01.png` — Chaveiro impresso em PLA ao lado da prévia fatiada na aba Preview, mostrando a primeira camada e o tempo estimado.
- [ ] **print** `cap-13-02.png` — Aba Preview mostrando o caminho do bico em espiral contínua num vaso, sem as interrupções de início de camada.
- [ ] **print** `cap-13-03.png` — Aba Preview mostrando a plaquinha fatiada em duas cores, com a torre de purga ao lado e a divisão de cores visível na lateral da peça.

## Capítulo 1 — Começando

Nenhuma ilustração planejada por enquanto. Quando houver, adicionar aqui
seguindo o mesmo formato (tipo, nome do arquivo, descrição).

## Resumo

- Prints (capturas reais do Bambu Studio): 18
- Fotos (peças impressas reais): 13
- Diagramas ilustrativos: 2
- **Total: 33**
