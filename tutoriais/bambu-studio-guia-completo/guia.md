---
title: "Bambu Studio — Guia Completo"
subtitle: "Capítulo 1 — Começando: instalação, impressora e primeiro fatiamento"
author: "Igor Leite da Silva"
lang: pt-BR
---

# Sobre este guia

Este guia ensina o Bambu Studio do zero ao domínio das configurações. Ele
foi escrito a partir das dúvidas mais frequentes do grupo Impressão 3D
Brasil, com linguagem direta e exemplos práticos — não é cópia de nenhum
material pago.

Você não precisa ter uma impressora Bambu Lab para acompanhar: o Bambu
Studio é gratuito e também fatia para impressoras de outras marcas, como
veremos neste capítulo. O que muda é o tanto de automação disponível —
impressoras Bambu aproveitam mais recursos do programa, mas os conceitos
de fatiamento são os mesmos para todas.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi
pensada para quem está começando. Se você já imprime há um tempo, pule
direto para o capítulo do assunto que precisa. O Apêndice A explica os
176 parâmetros do programa um a um, para consulta.

**Licença:** este guia é gratuito, sob licença CC BY-NC-SA 4.0. Você pode
baixar, compartilhar e adaptar, desde que dê os créditos, não use para fins
comerciais e compartilhe adaptações sob a mesma licença.

---

# Capítulo 1 — Começando

## 1.1 O que é o Bambu Studio

O Bambu Studio é o fatiador oficial da Bambu Lab — o programa que
transforma um modelo 3D (um arquivo `.stl` ou `.3mf`, por exemplo) nas
instruções que a impressora entende, o chamado G-code. Ele decide por onde
o bico passa, quanto filamento sai, em que velocidade, com que temperatura,
onde vão os suportes e centenas de outros detalhes.

Ele nasceu do PrusaSlicer, um fatiador de código aberto muito respeitado,
e por isso quem já usou PrusaSlicer ou OrcaSlicer vai reconhecer boa parte
da interface e da lógica. A Bambu Lab adicionou por cima a integração com
suas impressoras: envio pela nuvem, câmera, controle do AMS (o sistema de
troca de filamento), calibrações automáticas e uma biblioteca de modelos
pronta para imprimir.

### O que ele faz — e o que ele não faz

O Bambu Studio **faz**:

- preparar modelos para impressão (posicionar, girar, escalar, duplicar);
- fatiar: gerar o G-code com base no perfil da impressora, do filamento
  e do processo escolhido;
- mostrar uma prévia da impressão, camada por camada, antes de imprimir;
- enviar a impressão para a impressora (pela nuvem, pela rede local ou
  por cartão microSD) e acompanhar o progresso, incluindo a câmera;
- gerenciar filamentos, incluindo o AMS e os rolos externos.

O Bambu Studio **não faz**:

- modelagem 3D — para criar peças do zero, use programas como Fusion 360,
  FreeCAD, Blender ou Tinkercad;
- conserto automático de modelos quebrados — ele avisa quando há problemas
  no arquivo, mas o conserto é feito em outro programa ou no próprio
  modelo;
- milagres com filamento ruim ou impressora desregulada — o fatiador
  executa o que você pede; a qualidade final depende também do material,
  da máquina e da calibragem.

## 1.2 Baixando e instalando

O Bambu Studio é gratuito e não tem versão paga: o que você baixa é o
programa completo.

1. Acesse o site oficial da Bambu Lab e procure a página de download do
   Bambu Studio. Baixe **sempre do site oficial** — instaladores baixados
   de outros lugares podem vir adulterados.
2. Escolha a versão do seu sistema operacional:
   - **Windows:** instalador `.exe`, Windows 10 ou superior (64 bits).
   - **macOS:** instalador `.dmg`, macOS 10.15 ou superior.
   - **Linux:** AppImage — baixe o arquivo, marque-o como executável e
     rode-o. Não há pacote oficial para todas as distribuições, e o
     AppImage é o formato distribuído pela Bambu Lab.
3. Durante a instalação, o programa pergunta qual idioma usar e quais
   impressoras você tem. Dá para mudar tudo depois — não se preocupe em
   acertar de primeira.
4. Na primeira abertura, o Bambu Studio pode pedir para instalar
   componentes extras (drivers de rede e de câmera). Aceite: eles são
   necessários para a comunicação com a impressora.

**Requisitos práticos:** qualquer computador atual roda o Bambu Studio
para fatiar. O que pesa é a prévia em 3D de modelos muito grandes e a
renderização da câmera — um computador muito antigo pode engasgar nessas
duas tarefas, mas ainda fatia normalmente. Feche outros programas pesados
na hora de fatiar peças grandes.

**Atualizações:** o Bambu Studio avisa quando há versão nova. Manter o
programa atualizado vale a pena: além de correções, as atualizações trazem
perfis novos de filamento e de impressora. Antes de atualizar no meio de
um projeto importante, anote a versão que estava usando — se algo mudar
no resultado, você saberá o que mudou.

## 1.3 Conta Bambu: nuvem ou só rede local?

Na primeira abertura, o Bambu Studio oferece login com uma conta Bambu.
Você pode criar a conta gratuitamente com um e-mail. A decisão aqui é
sobre **como a sua impressora vai se comunicar com o programa**:

### Com conta, pela nuvem (o padrão)

- Você envia a impressão de qualquer lugar, acompanha pelo celular e usa
  a câmera remotamente.
- A impressora precisa de internet, e os arquivos passam pelos servidores
  da Bambu Lab.
- É o modo mais cômodo e o que a maioria das pessoas usa.

### Sem nuvem, só pela rede local (modo LAN)

- O computador e a impressora conversam diretamente pela sua rede Wi-Fi,
  sem passar pela nuvem.
- Você perde o acompanhamento remoto e alguns recursos que dependem da
  conta, mas nada sai da sua casa.
- Para ativar, nas configurações da impressora (no painel dela ou no
  Bambu Studio), procure a opção de modo LAN e anote o código de acesso
  exibido na tela da impressora — ele será pedido no programa.

**O que recomendamos:** se a privacidade dos seus arquivos é uma
preocupação, use o modo LAN. Se você quer praticidade e imprimir de fora
de casa, use a nuvem. Dá para trocar depois, a qualquer momento. O
importante é saber que a escolha existe — muita gente usa a nuvem sem
saber que existe alternativa.

> **Atenção:** no modo nuvem, evite enviar arquivos com informações
> sensíveis (peças com dados pessoais, projetos sob sigilo). No modo LAN,
> esse risco não existe.

## 1.4 Adicionando sua impressora

### Se você tem uma Bambu Lab

1. Ligue a impressora e conecte-a ao Wi-Fi (pela tela dela, em
   *Configurações → Rede*).
2. No Bambu Studio, vá em *Configuração → Impressora* (ou use o
   assistente que aparece na primeira abertura) e escolha o modelo:
   X1, X1C, P1P, P1S, A1, A1 mini ou outro da lista.
3. Se estiver logado na conta Bambu e a impressora também estiver, ela
   aparece sozinha na lista. Se estiver no modo LAN, informe o código de
   acesso da impressora.
4. Escolha o bico instalado (0,4 mm é o padrão que vem na máquina) e, se
   tiver AMS, informe quantas unidades estão conectadas.

### Se você tem impressora de outra marca

O Bambu Studio também aceita impressoras de terceiros — Creality, Prusa,
Elegoo, Anycubic, entre outras — através de perfis genéricos:

1. No assistente de impressora, escolha a opção de impressora de outro
   fabricante (ou *Outro / Genérica*).
2. Informe o tamanho da mesa (por exemplo, 220 × 220 mm), a altura máxima
   e o diâmetro do bico.
3. O programa cria um perfil genérico. Ele funciona, mas sem os recursos
   automáticos das Bambu: o envio costuma ser por cartão microSD ou por
   rede local, e as calibrações automáticas não existem — você calibra
   manualmente, como faria em qualquer outro fatiador.

**Não encontrou o modelo exato da sua impressora?** Comece pelo perfil
genérico mais próximo (mesmo tamanho de mesa e mesmo bico) e ajuste
depois. O Capítulo 3 explica o que cada perfil controla e como criar o
seu próprio.

## 1.5 A primeira calibração

Antes da primeira impressão, vale calibrar. Nas Bambu Lab, boa parte é
automática; em outras impressoras, é manual. De um jeito ou de outro,
são três calibrações que fazem a maior diferença no resultado:

### Nivelamento da mesa

A mesa precisa estar a uma distância uniforme do bico em toda a sua
área. Se um canto está mais alto que o outro, a primeira camada fica
apertada de um lado e solta do outro.

- **Bambu Lab:** o nivelamento é automático antes de cada impressão
  (ou quando você pede, na aba *Dispositivo*).
- **Outras impressoras:** use o nivelamento da própria máquina — manual
  (parafusos e folha de papel) ou automático (sensor). Faça com a mesa e
  o bico aquecidos, na temperatura de impressão.

### Fluxo (flow rate)

É o quanto de filamento sai para cada milímetro de movimento. Filamento
demais entope os detalhes e cria bolhas; de menos, deixa falhas e peças
fracas. O Bambu Studio tem uma rotina de calibração de fluxo (no menu
*Calibração*) que imprime pequenos padrões e pede para você escolher o
melhor. Faça uma vez para cada filamento novo que comprar — marcas
diferentes variam.

### Pressão avançada (pressure advance / flow dynamics)

É a compensação do atraso entre o comando de extrusão e a saída real do
filamento. Quando está desajustada, os cantos ficam inchados e as trocas
de direção deixam falhas. Nas Bambu Lab, a calibração é automática. Em
outras, o Bambu Studio oferece a rotina de calibração com padrões de
teste — o Capítulo 8 explica o conceito em detalhe.

> **Não precisa calibrar tudo no primeiro dia.** Se você tem uma Bambu
> Lab, deixe a calibração automática ligada e imprima. Se tem outra
> impressora, faça o nivelamento com calma e deixe fluxo e pressão
> avançada para quando as primeiras peças saírem — o Capítulo 8 volta a
> elas com exemplos.

## 1.6 Conhecendo a primeira tela (visão geral)

Ao abrir o Bambu Studio, você vê quatro abas principais no topo. O
Capítulo 2 destrincha cada uma; por enquanto, basta saber para que serve
cada uma:

- **Preparar:** é onde o trabalho acontece — importar o modelo,
  posicionar na mesa, escolher perfis e fatiar. É a aba que você vai
  usar em 90% do tempo.
- **Pré-visualizar:** depois de fatiar, mostra a impressão camada por
  camada, com o caminho do bico, os suportes, as cores e o tempo
  estimado. Sempre confira aqui antes de imprimir.
- **Dispositivo:** mostra a impressora — temperatura do bico e da mesa,
  progresso da impressão em andamento, câmera, controle do AMS e dos
  ventiladores.
- **Projetos:** acesso rápido aos modelos prontos da MakerWorld, a
  biblioteca de modelos da Bambu Lab.

Na lateral da aba *Preparar* ficam os três perfis que governam tudo:
**impressora**, **filamento** e **processo**. O Capítulo 3 explica cada
um; por enquanto, saiba apenas que eles existem e que o programa já traz
valores prontos para começar.

## 1.7 Seu primeiro modelo: onde baixar e como abrir

Você não precisa modelar nada para a primeira impressão. Há bibliotecas
gratuitas enormes:

- **MakerWorld** (makerworld.com): a biblioteca oficial da Bambu Lab.
  Muitos modelos já vêm com perfil pronto para as impressoras Bambu —
  é só abrir e imprimir.
- **Printables** (printables.com): a biblioteca da Prusa, com modelos
  gratuitos de ótima qualidade e avaliações da comunidade.
- **Thingiverse** (thingiverse.com): a mais antiga, com acervo imenso —
  a qualidade varia, então leia os comentários antes de baixar.

Para a primeira impressão, escolha algo simples e pequeno: um cubo de
calibração, um suporte de celular, um chaveiro. Evite modelos com muitas
partes, suportes complicados ou peças minúsculas — eles servem para
aprender depois, não agora.

**Abrindo o modelo:**

1. Na aba *Preparar*, clique em *Adicionar* (ou arraste o arquivo para
   dentro da janela). O Bambu Studio aceita `.stl`, `.3mf`, `.obj`
   e `.step`, entre outros.
2. O modelo aparece na mesa virtual. Se ele estiver fora da mesa ou
   flutuando, clique nele e use as ferramentas de mover e girar na barra
   superior para colocá-lo sobre a mesa.
3. Arquivos `.3mf` podem trazer vários objetos e até cores. Arquivos
   `.stl` trazem um objeto só. Se o arquivo vier com vários objetos
   empilhados, use *Dividir* no menu do botão direito para separá-los.

## 1.8 Fatiar e imprimir, passo a passo

Com o modelo na mesa e a impressora adicionada, o fluxo é sempre o mesmo:

### Passo 1 — Escolher os perfis

Na lateral esquerda da aba *Preparar*, confirme os três perfis:

- **Impressora:** o modelo que você adicionou.
- **Filamento:** o material carregado (para começar, PLA).
- **Processo:** o padrão *Standard* (0,20 mm) é o ponto de partida
  ideal — bom equilíbrio entre qualidade e tempo.

### Passo 2 — Fatiar

Clique no botão *Fatiar* (ou *Fatiar a placa*). O programa calcula o
caminho do bico para cada camada. Em peças pequenas, leva segundos; em
peças grandes, pode levar minutos.

### Passo 3 — Conferir a prévia

Mude para a aba *Pré-visualizar*. Arraste o controle de camada para ver
a impressão do início ao fim. Confira três coisas:

1. **A primeira camada cobre bem a mesa?** Ela deve formar linhas
   contínuas, sem falhas nem sobreposição exagerada.
2. **Há suportes onde deveriam existir?** Partes flutuando no ar
   precisam de suporte (o Capítulo 6 explica quando).
3. **O tempo e o gasto de filamento fazem sentido?** Uma peça pequena
   não deve levar 8 horas nem gastar meio rolo.

Se algo parecer errado, volte em *Preparar*, ajuste e fatie de novo.
Fatiar é grátis — imprimir errado, não.

### Passo 4 — Enviar para a impressora

Clique em *Imprimir*. O Bambu Studio mostra um resumo e as opções de
envio:

- **Enviar e imprimir:** o arquivo vai para a impressora e a impressão
  começa.
- **Enviar apenas:** o arquivo fica na impressora, para imprimir depois.
- **Exportar G-code / cartão microSD:** para impressoras sem rede, ou
  quando você prefere levar o arquivo no cartão.

Antes de confirmar, confira se o filamento selecionado no programa é o
mesmo que está carregado na impressora. É o erro mais comum de
iniciante — e o mais fácil de evitar.

### Passo 5 — Acompanhar

Na aba *Dispositivo*, acompanhe a primeira camada com atenção: é nela
que a maioria dos problemas aparece. Se a primeira camada estiver boa,
o resto costuma ir bem. A câmera (nas impressoras que têm) ajuda a
acompanhar de longe — mas nada substitui olhar a primeira camada de
perto na primeira vez.

## 1.9 O primeiro filamento: comece pelo PLA

Se você nunca imprimiu, comece pelo **PLA**. Ele é o filamento mais
fácil de imprimir: funde em temperatura baixa (em torno de 200–220 °C
no bico e 55–60 °C na mesa), não solta cheiro forte, não empena com
facilidade e não exige mesa fechada nem ambiente controlado.

**Carregando o filamento:**

- **Com AMS:** coloque o rolo no compartimento, empurre a ponta do
  filamento até o alimentador puxar e confirme no programa qual cor e
  material está em cada posição.
- **Sem AMS (rolo externo):** aqueça o bico na temperatura do material,
  empurre o filamento pelo tubo até sair pelo bico e confirme que a
  extrusão está contínua.

**Guardando o filamento:** PLA absorve umidade do ar. Um rolo úmido
imprime com bolhas, estalos e acabamento ruim. Guarde os rolos em sacos
fechados com sílica, e se um rolo começar a estalar durante a impressão,
seque-o antes de continuar (o Capítulo 8 explica como identificar
filamento úmido).

Outros materiais — PETG, ABS, ASA, TPU — têm seus próprios cuidados e
aparecem ao longo do guia. Não comece por eles.

## 1.10 Checklist do primeiro dia

Antes de apertar *Imprimir* pela primeira vez, passe por esta lista:

- [ ] Bambu Studio instalado a partir do site oficial.
- [ ] Impressora adicionada (modelo certo, bico certo).
- [ ] Mesa limpa — sem poeira nem resíduo de impressão anterior. Uma
      mesa suja é a causa número um de peças que descolam no meio da
      impressão.
- [ ] Filamento PLA carregado, e o perfil no programa corresponde ao
      filamento real.
- [ ] Modelo simples, posicionado sobre a mesa, dentro da área de
      impressão.
- [ ] Perfil de processo *Standard* (0,20 mm).
- [ ] Prévia conferida: primeira camada, suportes, tempo e consumo.
- [ ] Primeiros minutos acompanhados de perto.

## 1.11 Erros comuns de iniciante (e como evitar)

**"Minha peça descolou da mesa no meio da impressão."**

Quase sempre é mesa suja ou primeira camada mal ajustada. Limpe a mesa
com água e detergente neutro (ou álcool isopropílico, conforme o tipo de
mesa), seque bem e refaça o nivelamento. Se persistir, o Capítulo 4
mostra os ajustes de primeira camada.

**"A impressão começou, mas nada sai do bico."**

O filamento pode não estar carregado até o fim, ou o bico pode estar
entupido. Empurre o filamento com o bico aquecido e veja se sai material.
Se não sair, faça a limpeza do bico (o Capítulo 11 cobre entupimentos).

**"Escolhi o filamento errado no programa."**

Cancele a impressão, corrija o perfil e reenvie. Imprimir PLA com perfil
de ABS (ou o contrário) dá errado em temperatura e em aderência — não
insista no arquivo errado.

**"O modelo veio gigante (ou minúsculo)."**

Alguns arquivos `.stl` vêm em unidade diferente (polegadas em vez de
milímetros, por exemplo). Na barra de ferramentas, use *Escala* e ajuste
para o tamanho desejado — ou marque a opção de converter unidades ao
importar, quando o programa perguntar.

**"Fatiei, mas o tempo estimado é absurdo."**

Confira a altura de camada e o preenchimento: um perfil de 0,08 mm com
100% de preenchimento numa peça grande leva horas. Para começar, 0,20 mm
e 15–20% de preenchimento resolvem quase tudo.

## 1.12 Avaliando sua primeira peça

Quando a impressão terminar, espere a mesa esfriar um pouco antes de
retirar a peça — em mesas flexíveis, uma leve flexão solta a peça sem
força. Depois, olhe a peça com calma antes de partir para a próxima:

- **Primeira camada:** o fundo da peça deve estar liso, com as linhas
  bem unidas. Se houver falhas ou linhas separadas, o problema está no
  nivelamento ou na altura da primeira camada (Capítulo 4).
- **Laterais:** as camadas devem estar uniformes, sem degraus
  exagerados. Degraus grandes demais indicam camada muito alta para o
  detalhe da peça.
- **Fios finos entre partes (stringing):** são aqueles fiozinhos de
  plástico ligando uma parte à outra. Um pouco é normal; muito indica
  retração desajustada (Capítulo 8).
- **Cantos levantados (warping):** se os cantos da base subiram, a mesa
  pode estar fria demais ou suja, ou o material pede mesa fechada
  (Capítulo 11).

Guarde essa primeira peça — mesmo com defeitos. Ela é a sua referência:
quando algo der errado no futuro, comparar com a primeira peça boa ajuda
a descobrir o que mudou.

## 1.13 Glossário rápido do capítulo

- **Fatiar:** transformar o modelo 3D em camadas e gerar o G-code.
- **G-code:** o arquivo de instruções que a impressora executa.
- **Perfil:** um conjunto de configurações. Há perfil de impressora,
  de filamento e de processo.
- **Processo:** o perfil que define altura de camada, velocidades,
  suportes e preenchimento.
- **AMS:** o sistema da Bambu Lab que troca filamentos automaticamente
  durante a impressão (cores e materiais).
- **Primeira camada:** a camada em contato com a mesa. Dela depende a
  aderência de toda a peça.
- **Suporte:** estrutura temporária que sustenta partes que ficariam no
  ar. É removida depois da impressão.
- **Preenchimento (infill):** a estrutura interna da peça, definida em
  porcentagem. Peças ocas por dentro são mais leves e gastam menos
  filamento.
- **STL / 3MF:** formatos de arquivo de modelo 3D. O 3MF guarda mais
  informações (cores, vários objetos, configurações); o STL guarda só a
  geometria.

## 1.14 O que vem a seguir

Você já sabe instalar o programa, adicionar a impressora, carregar o
filamento e fazer a primeira impressão. No **Capítulo 2**, vamos abrir
cada tela do Bambu Studio: os painéis da aba *Preparar*, as ferramentas
de manipulação do modelo, os atalhos que economizam tempo e as
configurações que você só precisa mexer uma vez.

---

*Grátis — CC BY-NC-SA 4.0 — impressao3dbr.com.br*
