---
title: "Bambu Studio — Guia Completo"
subtitle: "Do primeiro fatiamento ao domínio das configurações"
author: "Igor Leite da Silva"
lang: pt-BR
date: 2026-12-27
---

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
parâmetros do programa um a um, para consulta.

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

# Capítulo 2 — Interface do Bambu Studio: telas, painéis e atalhos

O Capítulo 1 te ensinou a instalar o programa, adicionar a impressora e
fazer a primeira impressão. Agora é hora de conhecer a casa onde você vai
trabalhar: a interface do Bambu Studio. Este capítulo não é uma lista
seca de botões — é um passeio guiado, tela por tela, com o que cada coisa
faz na prática e o que você pode ignorar por enquanto.

> **Uma nota sobre os nomes:** neste guia, os nomes de menus, botões e
> abas do programa aparecem em inglês, como eles vêm no Bambu Studio
> (por exemplo, *Prepare*, *Preview*, *Slice*). Dependendo do idioma
> configurado no seu programa, eles podem aparecer traduzidos para o
> português — *Prepare* vira *Preparar*, *Preview* vira *Pré-visualizar*
> e assim por diante. O lugar e a função são os mesmos; só muda o rótulo.

## 2.1 As quatro abas: o mapa da interface

Tudo no Bambu Studio acontece em quatro abas, sempre visíveis no topo da
janela: *Prepare*, *Preview*, *Device* e *Projects*. Pense nelas como
quatro salas de uma mesma casa: você entra e sai delas o tempo todo, e
cada uma tem um trabalho.

- **Prepare** — é a oficina. Aqui você importa o modelo, posiciona na
  mesa, escolhe os perfis e fatia. É a aba onde você passa a maior parte
  do tempo, e é nela que este capítulo se concentra.
- **Preview** — é a sala de conferência. Depois de fatiar, ela mostra a
  impressão camada por camada, o caminho do bico, os suportes e o tempo
  estimado. Nada vai para a impressora sem passar por aqui — ou, pelo
  menos, nada deveria.
- **Device** — é a sala de controle. Mostra a impressora em tempo real:
  temperaturas, progresso da impressão, câmera, AMS e ventiladores. É
  para onde você olha enquanto a peça imprime.
- **Projects** — é a porta para a MakerWorld, a biblioteca de modelos da
  Bambu Lab. Dali você abre modelos prontos direto no programa, muitos
  já com perfil de impressão configurado.

A ordem das abas acompanha o fluxo natural do trabalho: preparar, conferir,
imprimir, buscar o próximo modelo. Você não precisa decorar isso — depois
de algumas impressões, trocar de aba vira reflexo. O que importa agora é
saber que nenhuma aba esconde nada misterioso: tudo o que o programa faz
está em uma dessas quatro salas.

[ILUSTRAÇÃO: captura da janela principal do Bambu Studio com as quatro abas no topo destacadas: Prepare, Preview, Device e Projects]

### Como a janela é organizada

Independentemente da aba, a janela tem sempre a mesma estrutura:

- **No topo:** as quatro abas e, ao lado, os botões de ação principais
  (como *Slice* e *Print* na aba *Prepare*).
- **No centro:** a área de trabalho — a mesa virtual em *Prepare*, a
  prévia em camadas em *Preview*, o painel da impressora em *Device*.
- **Nas laterais:** painéis com configurações, listas e informações.
- **Embaixo:** a barra de status, que mostra mensagens, avisos e o
  progresso de operações como o fatiamento.

Se a sua tela for pequena, os painéis laterais podem parecer apertados.
Não se preocupe: eles podem ser recolhidos, redimensionados e, em alguns
casos, destacados. A seção 2.12 volta a isso com sugestões de
organização.

## 2.2 A aba Prepare: onde o trabalho acontece

A aba *Prepare* é a primeira que aparece ao abrir o programa, e é nela
que quase tudo começa. Vamos percorrê-la da esquerda para a direita,
como quem lê uma página.

### O painel esquerdo: os três perfis

Na lateral esquerda ficam os três seletores que governam toda a
impressão: **impressora**, **filamento** e **processo**. Eles aparecem
como três caixas empilhadas, cada uma com um menu suspenso. O Capítulo 3
explica cada perfil em detalhe; aqui basta entender a lógica visual:

- O seletor de **impressora** define para qual máquina você está
  fatiando. Trocar a impressora muda a mesa virtual, o tamanho da área
  de impressão e os perfis disponíveis abaixo.
- O seletor de **filamento** define o material. Cada filamento tem sua
  cor e seu nome — e o programa mostra um quadradinho com a cor
  escolhida, para você conferir de relance.
- O seletor de **processo** define a qualidade e a velocidade: altura
  de camada, preenchimento, suportes. O padrão *Standard 0.20mm* é o
  ponto de partida para quase tudo.

Logo abaixo dos seletores ficam os parâmetros do processo — uma lista de
configurações agrupadas por tema (qualidade, paredes, preenchimento,
suportes, velocidade e assim por diante). No começo, essa lista parece
interminável. Não é preciso entender tudo agora: o programa já traz
valores sensatos, e a maioria dos parâmetros só precisa ser tocada quando
um problema específico aparece. O Apêndice A do guia explica cada um,
para consulta.

> **Dica:** clique no ícone de engrenagem (ou no botão de edição) ao
> lado de um seletor de perfil para abrir as configurações completas
> daquele perfil. É assim que se criam perfis próprios — o Capítulo 3
> mostra o passo a passo.

### A mesa virtual: o centro da tela

O centro da aba *Prepare* é a mesa virtual: uma representação em 3D da
mesa da sua impressora, com a grade, as medidas e os modelos
posicionados sobre ela. Você pode girar a vista, aproximar e afastar, e
clicar nos modelos para selecioná-los.

A mesa virtual não é só uma imagem bonita — ela é uma ferramenta de
verificação. Se o modelo está fora da área cinza da mesa, ele não cabe.
Se está flutuando acima da mesa, a impressão vai começar no ar. Se dois
modelos se sobrepõem, o fatiador vai reclamar. Antes de fatiar, olhe a
mesa: ela mostra os erros mais comuns de relance.

**Controlando a vista:**

- **Girar:** clique com o botão esquerdo e arraste (ou use o botão
  direito, dependendo da configuração) para girar a câmera ao redor da
  mesa.
- **Aproximar e afastar:** role a rodinha do mouse. Aproxime para ver
  detalhes de uma peça pequena; afaste para ver a mesa inteira.
- **Mover a vista:** arraste com o botão do meio (ou com a tecla
  *Shift* pressionada) para deslocar a câmera sem girar.
- **Voltar à vista padrão:** há um botão de vista inicial (geralmente
  um ícone de casa ou o atalho de teclado) que recentraliza a mesa.

No começo, é normal girar a câmera sem querer e se perder. Não há
problema: a vista padrão sempre traz tudo de volta.

### A barra superior: importar e fatiar

No topo da aba *Prepare* ficam os botões de ação mais usados:

- **Add** — importa um modelo para a mesa. Aceita arquivos `.stl`,
  `.3mf`, `.obj`, `.step` e outros. Também funciona arrastar o arquivo
  direto para dentro da janela.
- **Add Plate** — adiciona uma nova placa (veja a seção 2.5).
- **Slice** (ou *Slice Plate*) — fatia a placa atual. É o botão que
  transforma o modelo em G-code.
- **Print** — envia a impressão para a impressora (só fica ativo depois
  do fatiamento).
- **Export** — exporta o G-code ou o projeto para um arquivo.

A regra de ouro da aba *Prepare* é simples: importe, posicione, escolha
os perfis, fatie, confira. Todo o resto é refinamento desse fluxo.

## 2.3 Os painéis laterais: o que cada um mostra

Além do painel de perfis, a aba *Prepare* tem outros painéis que você
vai abrir e fechar conforme a necessidade. Conhecer cada um evita aquela
sensação de "onde foi parar aquela configuração?".

### O painel de objetos (Object list)

A lista de objetos mostra tudo o que está na mesa, organizado em árvore:
cada objeto, suas partes e, quando houver, as cores ou materiais
atribuídos. É aqui que você:

- **Seleciona um objeto** clicando no nome dele, sem precisar acertar o
  clique no modelo 3D — útil quando há várias peças pequenas juntas.
- **Mostra ou oculta** um objeto (o ícone de olho), para trabalhar em
  uma peça sem as outras atrapalhando a vista.
- **Renomeia** objetos, o que ajuda muito em projetos com muitas peças
  parecidas ("tampa", "base", "engrenagem").
- **Ajusta configurações por objeto**: dá para selecionar um objeto e
  mudar só dele a altura de camada, o preenchimento ou o material, sem
  afetar os outros. É um recurso avançado, mas bom saber que existe.

Quando um arquivo `.3mf` traz vários objetos, eles aparecem todos aqui.
Quando um objeto tem várias partes, você pode dividi-lo em objetos
separados (com *Split*) ou agrupá-los de novo (com *Assemble*).

### O painel de filamentos

Logo abaixo dos seletores, há a área de filamentos da placa: uma lista
dos filamentos usados na impressão atual, cada um com sua cor, material
e, quando houver AMS, a posição do rolo. É aqui que você:

- **Adiciona um filamento** à placa, escolhendo material e cor.
- **Troca a cor** de um filamento, clicando no quadradinho de cor.
- **Sincroniza com o AMS**, para o programa mostrar exatamente o que
  está carregado em cada posição da impressora.

Se você imprime com uma cor só, esse painel quase não precisa de atenção:
o filamento padrão já está lá. Ele ganha importância quando você imprime
em várias cores ou com materiais diferentes na mesma peça.

### O painel de configurações do processo

É a lista longa de parâmetros que fica abaixo dos seletores de perfil.
Ela é organizada em grupos que podem ser expandidos e recolhidos:

- **Quality** — altura de camada, largura de linha, primeira camada.
- **Strength** — paredes, preenchimento, topo e base.
- **Support** — se há suporte, de que tipo e com quais ajustes.
- **Speed** — velocidades de impressão por tipo de movimento.
- **Others** — o resto: costura, retração, resfriamento.

No modo simples, o programa mostra só os parâmetros mais usados. No modo
avançado, mostra todos — são centenas. A seção 2.11 explica como alternar
entre os modos e por que começar pelo simples é a escolha certa.

> **Não se assuste com a quantidade de parâmetros.** Você não precisa
> saber o que cada um faz para imprimir bem. Os perfis padrão da Bambu
> Lab já foram ajustados para funcionar. Aprenda os parâmetros aos
> poucos, quando um problema concreto pedir um ajuste — e o Apêndice A
> está lá para quando chegar essa hora.

Se um painel sumiu da tela, quase sempre é porque a ferramenta que o
abre foi fechada — basta clicar na ferramenta de novo.

## 2.4 A barra de ferramentas de manipulação do modelo

Na parte superior da mesa virtual (ou na lateral, dependendo da versão)
fica a barra de ferramentas que manipula o modelo selecionado. São os
botões que você mais vai usar no dia a dia. Vamos um por um.

### Move — mover

Move o modelo pela mesa. Ao clicar, aparecem setas coloridas nos três
eixos: arraste uma seta para mover só naquele eixo. Também dá para
digitar os valores exatos de posição no painel que se abre.

Na prática, você usa *Move* para centralizar uma peça, encostar duas
peças ou afastar uma peça da borda. O atalho mais útil aqui nem é o
botão: é clicar no modelo e arrastar com o mouse — o programa move a
peça pelo plano da mesa.

> **Arraste com cuidado:** mover uma peça para fora da área da mesa
> deixa ela em vermelho, e o fatiador recusa. Se a peça ficou vermelha,
> arraste de volta para dentro da área cinza.

### Rotate — girar

Gira o modelo nos três eixos. Ao clicar, aparecem anéis coloridos ao
redor da peça: arraste um anel para girar naquele eixo. O painel mostra
os ângulos exatos, e há botões para girar em 90° de uma vez.

Girar é uma das ferramentas mais importantes do fatiador, porque a
orientação da peça na mesa decide quase tudo: onde vão os suportes, qual
face fica lisa, onde fica a costura. A regra básica: a maior face plana
para baixo, e os detalhes importantes virados para cima. O Capítulo 4
volta a isso com exemplos.

### Scale — escalar

Aumenta ou diminui o modelo. Você pode escalar por porcentagem (por
exemplo, 150% do tamanho original) ou digitar uma medida exata em
milímetros (por exemplo, "quero esta peça com 80 mm de largura"). Dá
para escalar nos três eixos juntos (mantendo a proporção) ou em um eixo
só (esticando a peça).

**Cuidado com dois erros comuns:**

- Escalar sem manter a proporção deforma a peça — às vezes é o que você
  quer (um suporte mais comprido, por exemplo), mas na maioria das vezes
  não é.
- Escalar para baixo demais cria paredes mais finas que o bico consegue
  imprimir, e o fatiador simplesmente ignora esses detalhes. Se a peça
  ficou minúscula e perdeu detalhes na prévia, o problema pode ser a
  escala.

### Mirror — espelhar

Cria a versão espelhada do modelo — a peça "ao contrário", como num
espelho. É indispensável para imprimir pares: pé esquerdo e direito,
dobradiças espelhadas, peças simétricas de um conjunto. Em vez de
modelar as duas versões, você modela uma e espelha a outra.

### Cut — cortar

Divide o modelo em duas (ou mais) partes ao longo de um plano. Serve
para três situações muito comuns:

- **A peça não cabe na mesa:** corte em duas partes e imprima
  separadamente, colando depois.
- **A peça precisa de menos suporte:** cortar e imprimir as partes na
  orientação ideal pode eliminar suportes.
- **A peça é grande demais para o tempo disponível:** imprimir em partes
  permite aproveitar melhor a mesa e até imprimir em paralelo.

O painel de corte permite escolher a altura do corte, girar o plano e
adicionar pinos de encaixe (*connectors*), que ajudam a alinhar as partes
na hora de colar. Depois de cortar, cada parte vira um objeto separado na
lista de objetos.

### Clone, Add e Split

- **Clone** (*Ctrl+D* ou o botão) duplica o objeto selecionado, com as
  mesmas configurações. É o jeito rápido de imprimir várias cópias da
  mesma peça — dez chaveiros, quatro pés de mesa, um lote de peças
  pequenas.
- **Add** importa um novo modelo para a mesa, sem apagar o que já está
  lá.
- **Split** divide um objeto em partes separadas (útil quando um arquivo
  `.3mf` ou `.stl` vem com várias peças grudadas) ou separa as partes
  de um objeto em objetos independentes, cada um com suas próprias
  configurações.

### Assemble e outras ferramentas do menu de contexto

Clicando com o botão direito sobre um modelo, abre um menu com mais
ferramentas: *Assemble* (agrupa partes em um objeto só), *Split*,
*Clone*, *Delete*, *Place on Face* (coloca uma face específica do modelo
para baixo — muito útil para assentar peças tortas) e *Lay on Face*
(variação da mesma ideia). Vale a pena abrir esse menu uma vez e ler
tudo com calma: ele reúne as ferramentas que não cabem na barra
principal.

## 2.5 A mesa virtual e as placas (plates)

Uma das ideias mais úteis do Bambu Studio é a de **placas** (*plates*):
cada placa é uma mesa virtual independente, dentro do mesmo projeto.
Em vez de um projeto por peça, você pode ter um projeto com várias
placas — uma para cada peça, ou uma para cada lote de impressão.

### Para que servem as placas

Imagine que você baixou um conjunto com dez peças: base, tampa, quatro
pés, duas engrenagens e dois botões. Sem placas, todas as dez ficariam na
mesma mesa, disputando espaço, e você fatiaria tudo junto — mesmo que
quisesse imprimir só a base hoje e o resto amanhã. Com placas, você
distribui: placa 1 com a base, placa 2 com a tampa, placa 3 com os pés,
e assim por diante. Cada placa é fatiada e enviada separadamente.

As placas também servem para:

- **Separar materiais:** uma placa com peças em PLA, outra com peças em
  PETG — cada uma com seu filamento e seu perfil.
- **Separar qualidades:** uma placa com peças que precisam de camada
  fina e outra com peças que podem ir rápido.
- **Organizar lotes:** imprimir dez chaveiros por placa, repetindo o
  lote quantas vezes for preciso, sem remontar a mesa toda vez.

### Trabalhando com placas

As placas aparecem como abas na parte inferior da mesa virtual (ou como
uma lista lateral, conforme a versão). Para criar uma nova, clique em
*Add Plate*. Para trocar de placa, clique no nome dela. Para renomear,
clique com o botão direito e escolha *Rename* — dar nomes claros ("base",
"tampa", "lote 1") evita confusão quando o projeto cresce.

**Operações úteis com placas:**

- **Duplicar uma placa** (*Clone Plate*): copia a placa inteira, com
  todos os modelos e configurações. Perfeito para repetir um lote.
- **Mover objetos entre placas:** arraste o objeto na lista ou use o
  menu de contexto para enviá-lo para outra placa.
- **Fatiar uma placa só:** o botão *Slice Plate* fatia apenas a placa
  atual. O botão *Slice All* (quando disponível) fatia todas as placas
  do projeto.
- **Excluir uma placa:** clique com o botão direito e escolha *Delete*.
  Só tome cuidado: excluir a placa apaga os modelos que estavam nela.

[ILUSTRAÇÃO: captura da aba Prepare com três placas visíveis na parte inferior, cada uma com peças diferentes e nomes próprios]

### Organizando várias peças numa mesma placa

Quando várias peças dividem uma placa, a organização faz diferença no
tempo e na qualidade:

- **Espaço entre peças:** deixe pelo menos alguns milímetros entre uma
  peça e outra. Peças grudadas podem se fundir durante a impressão, e o
  fatiador pode reclamar de sobreposição.
- **Arrange (organizar automaticamente):** o botão *Arrange* distribui
  os modelos na mesa sozinho, com espaçamento adequado. É o primeiro
  recurso a usar quando a mesa está bagunçada — um clique e tudo se
  ajeita. Depois, ajuste manualmente o que precisar.
- **Peças pequenas juntas:** agrupe peças pequenas no centro da mesa,
  onde a aderência costuma ser melhor, e deixe as bordas para peças
  maiores.
- **Altura parecida:** peças com alturas muito diferentes na mesma placa
  fazem o bico viajar muito entre elas, o que aumenta o tempo e o risco
  de fios. Quando possível, agrupe peças de altura parecida.

## 2.6 A aba Preview: conferindo antes de imprimir

Depois de clicar em *Slice*, a aba *Preview* fica disponível (antes
disso, ela mostra apenas uma mensagem pedindo para fatiar). É aqui que
você vê o que a impressora realmente vai fazer — e é a etapa que separa
quem imprime bem de quem imprime no escuro.

### O que a prévia mostra

A prévia desenha o caminho do bico, camada por camada. Você pode:

- **Arrastar o controle de camadas** (uma régua vertical na lateral)
  para subir e descer pelas camadas, do início ao fim da impressão.
- **Ver o tipo de cada linha**: a prévia colore as linhas por função —
  parede externa, parede interna, preenchimento, suporte, primeira
  camada, costura. A legenda fica na lateral e muda conforme o modo de
  visualização.
- **Trocar o modo de visualização**: além do caminho (*Line Type*),
  dá para ver por *Filament* (cor do material), por *Speed* (velocidade
  de cada trecho) e por outros modos. O modo de velocidade é ótimo para
  descobrir por que uma peça está demorando tanto.
- **Ver o tempo e o consumo**: no topo ou na lateral, o programa mostra
  o tempo estimado de impressão, a quantidade de filamento (em gramas e
  em metros) e o custo estimado, quando o preço do filamento está
  configurado (veja o Capítulo 3, seção 3.8).

### O que conferir, sempre

Antes de cada impressão, passe por esta lista rápida na prévia:

1. **Primeira camada:** desça até a camada 1 e olhe. As linhas devem
   cobrir a base da peça de forma contínua, sem buracos grandes nem
   sobreposição exagerada. Se a primeira camada parece falha, o problema
   pode ser nivelamento, altura da primeira camada ou aderência — o
   Capítulo 4 trata disso.
2. **Suportes:** suba as camadas procurando partes que flutuam no ar.
   Toda parte sem nada embaixo precisa de suporte ou de uma orientação
   diferente. Se um suporte apareceu onde não devia (no meio de um
   detalhe, por exemplo), ajuste o suporte no processo.
3. **Paredes finas e detalhes:** procure detalhes muito pequenos. Se um
   detalhe sumiu na prévia, ele não vai aparecer na peça impressa —
   provavelmente é mais fino que o bico consegue imprimir.
4. **Tempo e consumo:** uma peça pequena não deve levar horas nem gastar
   meio rolo. Se o tempo parece absurdo, confira a altura de camada e o
   preenchimento.
5. **A costura (seam):** é o ponto onde cada camada começa e termina.
   Na prévia, ela aparece como uma linha de marquinhas. Se a costura
   está no meio de uma face visível, dá para mudá-la de lugar nas
   configurações — o Capítulo 5 explica como.

> **Regra de ouro: fatiar é grátis, imprimir errado não.** Cinco minutos
> olhando a prévia economizam horas de impressão e filamento. Crie o
> hábito de conferir sempre, mesmo nas peças que você já imprimiu antes
> — um perfil trocado sem querer muda tudo.

### Quando a prévia mostra um problema

A prévia não é só para olhar: ela é a ferramenta de diagnóstico. Alguns
sintomas comuns e o que eles indicam:

- **Buracos na primeira camada:** nivelamento, altura da primeira
  camada ou mesa suja.
- **Suporte dentro de um furo ou cavidade:** o suporte automático
  preencheu um lugar que devia ficar vazio — use suporte manual ou
  bloqueador de suporte.
- **Preenchimento aparecendo na superfície:** a peça pode ter poucas
  paredes ou poucas camadas de topo.
- **Tempo estimado muito maior que o esperado:** camada muito fina,
  preenchimento muito alto ou velocidade muito baixa.

Em todos os casos, o fluxo é o mesmo: volte para *Prepare*, ajuste o
parâmetro, fatie de novo e confira. Não tente "compensar" na impressora
o que está errado no fatiamento.

## 2.7 A aba Device: a impressora em tempo real

A aba *Device* é o painel de controle da impressora. Ela só mostra
informações quando há uma impressora conectada (pela nuvem ou pela rede
local); sem impressora, ela mostra a lista de impressoras disponíveis
para conectar.

### O que você vê em Device

- **Estado da impressora:** pronta, imprimindo, pausada, aquecendo ou
  com erro. O estado aparece em destaque no topo.
- **Temperaturas:** bico e mesa, com a temperatura atual e a alvo. Dá
  para ajustar a temperatura manualmente daqui, mas cuidado: mudar a
  temperatura no meio de uma impressão afeta a peça.
- **Progresso da impressão:** porcentagem, camada atual, tempo decorrido
  e tempo restante estimado. O tempo restante é uma estimativa — ele
  fica mais preciso conforme a impressão avança.
- **Câmera:** nas impressoras que têm câmera, a imagem aparece aqui, com
  opção de tirar foto e, em alguns modelos, de gravar timelapse. A câmera
  ajuda a acompanhar de longe, mas não substitui olhar a primeira camada
  de perto na primeira vez.
- **AMS:** as posições do AMS, com o material e a cor de cada rolo, e o
  filamento em uso no momento. Dá para trocar o filamento ativo daqui
  (em impressoras com AMS) e ver o nível aproximado de cada rolo.
- **Ventiladores e controles manuais:** ventilador da peça, ventilador
  auxiliar, velocidade de impressão (em porcentagem) e controles para
  mover os eixos, aquecer o bico e extrudar filamento manualmente.
- **Histórico e arquivos:** impressões anteriores e arquivos enviados
  para a impressora.

[ILUSTRAÇÃO: captura da aba Device durante uma impressão, com temperaturas, progresso, câmera e posições do AMS visíveis]

### Controles que pedem cuidado

Dois controles da aba *Device* merecem atenção redobrada:

- **Pausar e cancelar:** pausar é seguro — a impressão retoma do mesmo
  ponto. Cancelar é definitivo: a peça é perdida. Antes de cancelar,
  tenha certeza de que a impressão não tem salvação.
- **Mover os eixos manualmente:** mover o bico ou a mesa durante uma
  impressão pode estragar a peça. Use os controles manuais só com a
  impressora parada.

### Quando a impressora não aparece

Se a aba *Device* não mostra a sua impressora, as causas mais comuns
são: impressora desligada ou fora do Wi-Fi, conta Bambu diferente no
programa e na impressora, ou modo LAN sem o código de acesso correto.
O Capítulo 1, seção 1.3, explica os dois modos de conexão — volte lá se
precisar.

## 2.8 A aba Projects: a porta da MakerWorld

A aba *Projects* é a mais simples das quatro: ela abre a MakerWorld, a
biblioteca de modelos da Bambu Lab, dentro do próprio programa. Você
navega pelos modelos, abre um que gostou e ele já vem com o perfil de
impressão sugerido pelo autor — muitas vezes, é só clicar em *Print*.

Um aviso importante: nem todo modelo da MakerWorld tem um bom perfil.
Leia as avaliações e os comentários antes de imprimir — um modelo com
muitas impressões bem-sucedidas registradas é mais confiável que um
modelo novo sem nenhuma avaliação. E mesmo com perfil pronto, confira a
prévia antes de imprimir: o perfil do autor foi feito para a impressora
e o filamento dele, que podem ser diferentes dos seus.

## 2.9 A barra de status e o que significam os avisos

A barra de status, na parte inferior da janela, é discreta — e é
justamente por isso que muita gente ignora os avisos dela. Ela mostra
três tipos de informação:

- **Mensagens de operação:** "Fatiando...", "Enviando para a
  impressora...", "Modelo importado". São informativas e somem
  sozinhas.
- **Avisos (warnings):** em amarelo ou laranja, indicam algo que pode
  dar problema, mas não impede o fatiamento. Exemplos: modelo fora da
  mesa, peça flutuando, parede muito fina, filamento sem perfil
  correspondente. Avisos merecem leitura: um aviso ignorado é a causa
  mais comum de impressão que começa bem e termina mal.
- **Erros:** em vermelho, impedem o fatiamento ou o envio. Exemplos:
  modelo com geometria inválida, placa vazia, impressora sem filamento
  selecionado. Erros precisam ser resolvidos antes de continuar.

Além da barra de status, o programa mostra avisos em outros lugares:
um ícone de alerta sobre o modelo na mesa, uma mensagem ao tentar
fatiar, um triângulo amarelo no painel de objetos. Quando qualquer
sinal amarelo ou vermelho aparecer, pare e leia antes de clicar em
*Print*.

### Os avisos mais comuns e o que fazer

- **"O modelo está fora da área de impressão":** arraste o modelo para
  dentro da mesa ou diminua a escala.
- **"O modelo está flutuando":** use *Place on Face* ou arraste o modelo
  para baixo até encostar na mesa. Peças flutuando imprimem no ar.
- **"A peça tem paredes muito finas":** aumente a escala ou aceite que
  o detalhe não vai sair.
- **"O perfil de filamento não corresponde ao AMS":** confira se o
  filamento selecionado no programa é o mesmo que está carregado na
  impressora.
- **"É preciso fatiar antes de imprimir":** clique em *Slice* — o botão
  *Print* só funciona depois do fatiamento.

## 2.10 Atalhos de teclado mais úteis

Atalhos economizam mais tempo do que qualquer outra coisa neste
capítulo. Você não precisa decorar todos de uma vez — comece pelos cinco
primeiros e vá somando os outros.

| Atalho | O que faz |
|---|---|
| *Ctrl + Z* | Desfazer a última ação |
| *Ctrl + Y* (ou *Ctrl + Shift + Z*) | Refazer a ação desfeita |
| *Ctrl + A* | Selecionar todos os objetos da placa |
| *Delete* (ou *Backspace*) | Excluir o objeto selecionado |
| *Ctrl + D* | Duplicar (clonar) o objeto selecionado |
| *Ctrl + S* | Salvar o projeto |
| *Ctrl + O* | Abrir um projeto ou modelo |
| *Ctrl + R* | Fatiar (em algumas versões, é o atalho de *Slice*) |
| *Setas do teclado* | Mover o objeto selecionado em passos pequenos |
| *Shift + setas* | Mover o objeto em passos maiores |
| *Espaço* | Alternar entre as ferramentas de manipulação, em algumas versões |
| *F* | Centralizar a vista na seleção |
| *1, 2, 3...* | Trocar a vista (frontal, superior, lateral), em algumas versões |

> **Atenção:** os atalhos podem variar um pouco entre versões do programa
> e entre Windows, macOS e Linux (no macOS, *Cmd* substitui o *Ctrl* na
> maioria dos casos). Se um atalho não funcionar, confira o menu
> correspondente — o atalho certo aparece ao lado do nome do comando.

**Os três atalhos que mais valem ouro:** *Ctrl + Z* (porque todo mundo
move a peça errada alguma vez), *Ctrl + D* (porque duplicar é mais
rápido que importar de novo) e *Delete* (porque limpar a mesa rápido
evita fatiar a peça errada junto). Depois deles, *Ctrl + S* — salvar o
projeto com frequência evita perder o trabalho quando o programa fecha
inesperadamente.

## 2.11 Preferências que valem a pena ajustar uma vez

O menu *Preferences* (em *File → Preferences* ou *Configuração →
Preferências*) guarda as configurações do programa — não da impressão.
São ajustes que você faz uma vez e esquece. Estes são os que mais fazem
diferença:

### Idioma

O Bambu Studio vem em vários idiomas, incluindo português. Se o seu está
em inglês e você prefere português (ou o contrário), troque aqui. Lembre
que este guia usa os nomes em inglês, então, se trocar para português,
os rótulos mudam — a posição de cada botão continua a mesma.

### Unidade de medida

Milímetros é o padrão da impressão 3D e o que este guia usa. Se o seu
programa estiver em polegadas, troque para milímetros aqui — quase todos
os modelos da internet vêm em milímetros, e trabalhar em polegadas só
traz confusão.

### Modo simples vs. avançado

O painel de configurações do processo tem dois modos: o simples, que
mostra só os parâmetros mais usados, e o avançado, que mostra todos. No
começo, fique no modo simples — ele esconde os parâmetros que você ainda
não precisa, e a tela fica mais limpa. Quando você começar a sentir falta
de um parâmetro específico, mude para o avançado. Dá para alternar a
qualquer momento, sem perder nada.

Nas preferências, também há a opção de mostrar parâmetros em modo de
desenvolvimento, que expõe configurações internas do programa. Deixe
desligada: ela é para quem desenvolve o fatiador, não para quem imprime.

### Mostrar e ocultar parâmetros

Além do modo simples/avançado, você pode escolher quais parâmetros
aparecem no painel — há uma opção para personalizar a lista, marcando os
parâmetros que você usa sempre. Vale a pena, depois de algumas semanas:
deixe visíveis os dez ou doze parâmetros que você ajusta com frequência
(altura de camada, preenchimento, suportes, velocidade) e esconda o
resto. Menos rolagem, menos distração.

### Outras preferências úteis

- **Lembrar a última pasta de modelos:** evita navegar até a pasta de
  downloads toda vez que importar um arquivo.
- **Verificar atualizações automaticamente:** deixe ligado — as
  atualizações trazem perfis novos e correções.
- **Modo de envio padrão:** se você sempre envia pela nuvem ou sempre
  usa o cartão, dá para deixar o padrão escolhido.
- **Avisos de modelo fora da mesa e de sobreposição:** deixe ligados.
  São os avisos que mais salvam impressões.

> **Não mexa em tudo de uma vez.** Ajuste idioma, unidade e modo
> simples/avançado agora. O resto, ajuste quando sentir falta. Preferência
> é para facilitar o seu trabalho — se você não sabe para que serve uma
> opção, deixe como está.

## 2.12 Como organizar o espaço de trabalho

Depois de conhecer cada parte, falta juntar tudo num fluxo de trabalho
que funcione para você. Não existe uma organização certa — existe a que
te faz errar menos. Estas sugestões vêm da prática:

### Um fluxo padrão para cada impressão

1. **Abra o projeto ou importe o modelo** na aba *Prepare*.
2. **Posicione e organize** as peças na placa (gire, escale, use o
   *Arrange* se precisar).
3. **Confira os três perfis** — impressora, filamento e processo certos.
4. **Fatie** e vá para *Preview*.
5. **Confira a prévia** (primeira camada, suportes, tempo).
6. **Imprima** e acompanhe a primeira camada em *Device*.
7. **Salve o projeto** (*Ctrl + S*) com um nome claro, para reutilizar
   depois.

Seguir sempre a mesma ordem evita os dois erros mais comuns: imprimir
com o perfil errado e esquecer de conferir a prévia.

### Organizando os projetos no computador

O Bambu Studio salva projetos em arquivos `.3mf`, que guardam os modelos,
as placas, os perfis e as configurações — tudo junto. Crie uma pasta
só para projetos e use nomes claros: `suporte-celular-pla-0.2mm.3mf`
diz muito mais que `projeto-final-2.3mf`. Se você imprime o mesmo modelo
com variações (cores diferentes, tamanhos diferentes), salve cada
variação como um projeto separado — é mais rápido reabrir do que
remontar.

### Um lugar para cada coisa

Com o tempo, você vai criar seus próprios hábitos: um perfil de processo
favorito para peças funcionais, outro para peças decorativas; uma pasta
de modelos testados; um caderno (ou arquivo) com os ajustes que
funcionaram para cada filamento. O guia volta a isso no Capítulo 3, com
os perfis próprios — mas o princípio já vale aqui: organize uma vez,
reaproveite sempre.

## 2.13 Resumo: o que você deve conseguir fazer

Se você leu este capítulo com atenção (e, melhor ainda, com o programa
aberto ao lado), agora deve conseguir:

- **Navegar entre as quatro abas** e dizer para que serve cada uma:
  *Prepare* para preparar e fatiar, *Preview* para conferir,
  *Device* para acompanhar a impressora, *Projects* para buscar
  modelos.
- **Usar os painéis da aba *Prepare***: escolher os três perfis,
  encontrar um objeto na lista, trocar a cor de um filamento e abrir as
  configurações do processo sem se perder.
- **Manipular modelos** com as ferramentas *Move*, *Rotate*, *Scale*,
  *Mirror* e *Cut*, além de clonar, dividir e agrupar peças pelo menu
  de contexto.
- **Trabalhar com placas**: criar, renomear, duplicar e organizar várias
  peças, usando o *Arrange* para distribuir tudo na mesa.
- **Conferir a prévia** antes de imprimir: primeira camada, suportes,
  detalhes finos, tempo e consumo — e saber o que cada problema na
  prévia indica.
- **Acompanhar a impressora** na aba *Device*: temperaturas, progresso,
  câmera e AMS, sabendo o que pode e o que não pode ser mexido durante
  uma impressão.
- **Ler a barra de status** e reagir aos avisos antes de imprimir, em
  vez de descobri-los no meio da peça.
- **Usar os atalhos essenciais** (*Ctrl + Z*, *Ctrl + D*, *Delete*,
  *Ctrl + S*) e encontrar os outros nos menus.
- **Ajustar as preferências uma vez** — idioma, unidade, modo
  simples/avançado — e organizar o espaço de trabalho num fluxo fixo.

No próximo capítulo, vamos abrir a caixa-preta dos três perfis:
impressora, filamento e processo. Você vai entender o que cada um
controla, como eles se combinam, quando criar um perfil próprio e como
guardar seus filamentos com marca, cor e preço — para o programa
estimar até o custo de cada impressão.

---

# Capítulo 3 — Impressora, perfis e filamento: o que cada perfil controla

No Capítulo 2 você aprendeu a navegar na interface. Agora vamos abrir a
caixa-preta que governa tudo o que o Bambu Studio faz: os **perfis**.
Toda impressão é o resultado da combinação de três perfis — impressora,
filamento e processo — e entender o que cada um controla é o que separa
quem apenas aperta *Print* de quem consegue resolver um problema quando
a peça sai errada.

> **Uma nota sobre os nomes:** como no Capítulo 2, os nomes de menus,
> botões e abas aparecem aqui em inglês, como eles vêm no Bambu Studio
> (por exemplo, *Printer*, *Filament*, *Process*, *Save*). Dependendo do
> idioma configurado no seu programa, eles podem aparecer traduzidos
> para o português. O lugar e a função são os mesmos; só muda o rótulo.

## 3.1 Os três perfis e como eles se combinam

Toda vez que você fatia, o Bambu Studio combina três conjuntos de
configurações:

1. **Perfil de impressora** (*Printer*): o que a máquina é e o que ela
   consegue fazer — tamanho da mesa, bico, limites de temperatura e
   velocidade.
2. **Perfil de filamento** (*Filament*): o que o material precisa —
   temperaturas, resfriamento, retração e fluxo.
3. **Perfil de processo** (*Process*): como a peça será construída —
   altura de camada, velocidades, paredes, preenchimento e suportes.

Pense nos três perfis como três pessoas decidindo juntas como vai ser a
impressão: a impressora diz o que é possível, o filamento diz o que o
material precisa, e o processo diz como a peça será feita. Se os três
estiverem de acordo, a impressão sai bem. Se um deles estiver errado —
um filamento de ABS com perfil de PLA, por exemplo — nenhum ajuste nos
outros dois salva a peça.

### A ordem de decisão

Na prática, a escolha segue sempre esta ordem:

1. **Primeiro, a impressora.** Você só tem uma (ou algumas) máquinas, e
   é ela que define a mesa, o bico e os limites. Tudo o resto depende
   dela.
2. **Depois, o filamento.** É o material que está carregado na máquina
   — ou o que você vai carregar. O perfil de filamento precisa
   corresponder ao rolo real, não ao que você gostaria que estivesse lá.
3. **Por último, o processo.** É a escolha de qualidade e velocidade
   para esta peça específica: camada fina para uma peça decorativa,
   camada grossa para um protótipo rápido.

Trocar a impressora pode mudar os filamentos e processos disponíveis —
cada impressora tem seus próprios perfis. Trocar o filamento não muda a
impressora, mas pode mudar o processo recomendado. É uma hierarquia, e
respeitá-la evita a maior parte das confusões.

### Onde os perfis aparecem

Os três perfis ficam nos seletores da lateral esquerda da aba *Prepare*,
empilhados nessa mesma ordem: impressora em cima, filamento no meio,
processo embaixo. Cada seletor é um menu suspenso: clique e escolha.
Ao lado de cada seletor há um botão de edição (o ícone de engrenagem ou
de lápis) que abre as configurações completas daquele perfil — é por ali
que se criam perfis próprios, como veremos na seção 3.5.

> **O erro mais comum de iniciante:** fatiar com o filamento errado
> selecionado. O programa não sabe o que está carregado na impressora —
> ele só sabe o que você selecionou. Antes de cada impressão, confira:
> o filamento do seletor é o mesmo que está no rolo? Se não for,
> troque o seletor ou troque o rolo. Imprimir PLA com perfil de ABS (ou
> o contrário) dá errado em temperatura, em aderência e em retração.

## 3.2 O perfil de impressora: o que a máquina é

O perfil de impressora descreve a sua máquina para o fatiador. Ele é
criado quando você adiciona a impressora (Capítulo 1, seção 1.4) e, na
maioria dos casos, você nunca precisa editá-lo. Mas entender o que ele
controla ajuda a diagnosticar problemas — e é indispensável se você usa
uma impressora de outra marca, cujo perfil foi montado à mão.

### Área de impressão e altura máxima

O perfil define o tamanho da mesa (por exemplo, em torno de 250 × 250 mm
numa X1 ou P1, ou 180 × 180 mm numa A1 mini) e a altura máxima que a
máquina imprime. É por isso que a mesa virtual tem o tamanho certo e que
o programa avisa quando o modelo não cabe: ele está comparando o modelo
com esses números.

Se você tem uma impressora de outra marca e o perfil genérico veio com a
mesa errada, este é o primeiro lugar a corrigir — um erro aqui faz o
programa aceitar peças que não cabem ou recusar peças que caberiam.

### O bico (nozzle)

O perfil registra o diâmetro do bico instalado — 0,4 mm é o padrão que
vem na maioria das máquinas, mas existem bicos de 0,2 mm (para detalhes
finos), 0,6 mm e 0,8 mm (para impressões rápidas e peças grandes). O
diâmetro do bico limita a altura de camada máxima (em geral, até cerca
de 75–80% do diâmetro do bico) e a largura mínima das paredes.

**Troque o bico no perfil sempre que trocar o bico na máquina.** Fatiar
para 0,4 mm com um bico de 0,6 mm instalado (ou o contrário) bagunça
todas as medidas: a altura de camada, a largura de linha e a quantidade
de filamento saem erradas. O programa pergunta o bico ao adicionar a
impressora, e dá para trocar depois nas configurações da impressora.

### Retração da máquina e limites

Algumas características de retração e de movimento pertencem à máquina,
não ao filamento — por exemplo, a capacidade do extrusor e os limites de
aceleração. O perfil de impressora guarda esses limites, e o fatiador
não deixa o processo pedir mais do que a máquina consegue entregar.
Na prática, você raramente mexe nesses valores: eles vêm certos nos
perfis da Bambu Lab e nos perfis genéricos bem feitos.

### Outras informações do perfil de impressora

O perfil também guarda: se a impressora tem AMS e quantas unidades, o
tipo de mesa, a presença de câmera e de sensores, e os comandos de
início e fim de impressão (o chamado G-code personalizado, que aquece a
mesa, faz o nivelamento e limpa o bico antes de começar). O G-code de
início e fim é poderoso e perigoso ao mesmo tempo — um comando errado
ali pode mandar o bico para o lugar errado. **Não edite o G-code de
início e fim sem saber exatamente o que cada linha faz.** Nos perfis da
Bambu Lab, ele já vem certo.

## 3.3 O perfil de filamento: o que o material precisa

Se o perfil de impressora diz o que a máquina é, o perfil de filamento
diz o que o material precisa para imprimir bem. Cada material — PLA,
PETG, ABS, ASA, TPU — tem seu próprio perfil, e dentro de cada material
há variações por marca. É o perfil que você mais vai trocar no dia a dia,
porque ele muda a cada rolo.

### Temperaturas: bico e mesa

Os dois valores mais importantes do perfil de filamento são as
temperaturas:

- **Temperatura do bico:** a temperatura em que o material funde e
  extruda bem. O PLA trabalha em torno de 200–220 °C; o PETG, em torno
  de 230–250 °C; o ABS e o ASA, em torno de 240–260 °C; o TPU, em torno
  de 210–230 °C. Cada marca tem sua faixa ideal — o rótulo do rolo
  geralmente informa, e o perfil padrão já vem dentro dela.
- **Temperatura da mesa:** a temperatura que mantém a primeira camada
  grudada. O PLA usa em torno de 55–60 °C; o PETG, em torno de 70–80 °C;
  o ABS e o ASA, em torno de 90–100 °C ou mais. Mesa fria demais é uma
  das causas mais comuns de peça que descola.

O perfil também define a temperatura da primeira camada, que pode ser um
pouco maior que a das outras — uma primeira camada mais quente gruda
melhor na mesa. E define o que acontece com a temperatura ao longo da
impressão: alguns materiais pedem a mesa mais quente no início e mais
fria depois.

> **Nunca invente uma temperatura fora da faixa do fabricante.** Se o
> rótulo do rolo diz 200–220 °C e você imprimir a 260 °C, o material
> degrada, solta fumaça e pode entupir o bico. Se imprimir a 180 °C, o
> filamento não funde direito e a peça fica fraca. A faixa do rótulo é
> o ponto de partida; o ajuste fino vem da calibração (Capítulo 8).

### Resfriamento (cooling)

O perfil de filamento define quanto o ventilador da peça trabalha — e
quando. O PLA gosta de bastante resfriamento (o ventilador em torno de
80–100% depois das primeiras camadas), porque ele solidifica rápido e o
resfriamento melhora os detalhes e as pontes. O ABS e o ASA preferem
pouco resfriamento (em torno de 0–30%), porque resfriar rápido demais
faz a peça contrair e empenar. O PETG fica no meio do caminho.

O perfil também define as exceções: as primeiras camadas quase sempre
vão sem ventilador, para a peça grudar bem na mesa, e o ventilador só
entra depois da terceira ou quarta camada. E há o resfriamento mínimo
por camada: se uma camada é muito rápida, o programa desacelera a
impressão para dar tempo do material esfriar — é o que evita que peças
pequenas derretam.

### Retração (retraction)

A retração é o movimento do extrusor puxando o filamento para trás
quando o bico viaja de um ponto a outro sem imprimir — é ela que evita
aqueles fiozinhos de plástico (*stringing*) entre as partes da peça. O
perfil de filamento define a distância e a velocidade da retração, e os
valores dependem do tipo de extrusor e do material:

- Em impressoras de extrusão direta (como as Bambu Lab), a retração é
  curta — em torno de 0,5–1,5 mm — porque o filamento está perto do
  bico.
- Em impressoras Bowden (com tubo longo entre o extrusor e o bico), a
  retração é bem maior — em torno de 4–6 mm.
- Materiais flexíveis como o TPU pedem retração menor e mais lenta, para
  não engasgar no extrusor.

Se a sua peça sai cheia de fiozinhos, a retração é o primeiro lugar a
olhar — mas não o único: temperatura alta demais também causa
*stringing*, porque o material fica fluido demais. O Capítulo 8 volta a
isso com o passo a passo de ajuste.

### Fluxo (flow ratio) e velocidade volumétrica máxima

Dois parâmetros do perfil de filamento que parecem técnicos, mas fazem
muita diferença:

- **Fluxo (*flow ratio*):** é o multiplicador da quantidade de
  filamento extrudado. O valor padrão fica em torno de 1,0 (ou 0,95–1,05,
  conforme o material). Se as paredes da peça saem com falhas ou com
  excesso de material, o fluxo é um dos culpados — e a calibração de
  fluxo do Capítulo 1, seção 1.5, existe para ajustar exatamente isso,
  rolo por rolo.
- **Velocidade volumétrica máxima:** é o quanto de filamento (em mm³
  por segundo) o material consegue fundir sem falhar. O PLA comum fica
  em torno de 15–20 mm³/s; filamentos de alta velocidade chegam a
  25–30 mm³/s ou mais. Se o processo pede mais do que o filamento
  entrega, a extrusão falha no meio da peça. É por isso que trocar de
  marca de PLA pode mudar o resultado mesmo com o mesmo perfil de
  processo: o limite está no filamento, não no processo.

## 3.4 O perfil de processo: todo o resto

O perfil de processo — chamado simplesmente de *Process* no programa —
é o maior dos três: ele define como a peça será construída, camada por
camada. É também o perfil que você mais vai ajustar, porque ele muda
conforme a peça: uma miniatura pede camada fina, um protótipo pede
rapidez, uma peça funcional pede paredes grossas.

### Altura de camada (layer height)

É o parâmetro mais famoso do fatiamento: a espessura de cada camada. Os
perfis padrão da Bambu Lab oferecem, em geral, quatro alturas para o
bico de 0,4 mm:

- **0,08 mm (*Fine*):** detalhe máximo, tempo máximo. Para miniaturas
  e peças decorativas com muito detalhe.
- **0,12 mm (*Extra Fine* ou *High Quality*):** muito detalhe, ainda
  lento. Para peças que serão vistas de perto.
- **0,20 mm (*Standard*):** o equilíbrio. Bom para quase tudo — é o
  ponto de partida recomendado neste guia.
- **0,28 mm (*Draft* ou *Fast*):** rápido, com camadas visíveis. Para
  protótipos e peças funcionais onde o acabamento não importa.

A regra prática: quanto menor a camada, mais lisa a peça e mais tempo a
impressão. Uma peça com 0,08 mm leva cerca de duas vezes e meia o tempo
da mesma peça com 0,20 mm. Antes de escolher camada fina, pergunte se o
detalhe justifica o tempo.

### Velocidades

O perfil de processo define a velocidade de cada tipo de movimento:
paredes externas, paredes internas, preenchimento, suportes, primeira
camada, viagens. A parede externa é a mais lenta — é ela que define o
acabamento visível — e o preenchimento é o mais rápido, porque ninguém
vê o interior da peça.

As velocidades padrão ficam em torno de 100–300 mm/s nas Bambu Lab,
conforme o tipo de movimento e o material. Mas velocidade no papel não é
velocidade real: o limite prático é a velocidade volumétrica do
filamento (seção 3.3). Se o filamento não funde rápido o bastante, o
bico pode se mover a 300 mm/s que a extrusão não acompanha. É por isso
que aumentar a velocidade no processo, sozinho, nem sempre deixa a
impressão mais rápida — e às vezes só piora a qualidade.

### Paredes, topo, base e preenchimento (strength)

O grupo de resistência define a estrutura da peça:

- **Paredes (*walls*):** quantas linhas formam a casca da peça. Duas
  ou três paredes resolvem a maioria dos casos; peças funcionais que
  sofrem esforço pedem quatro ou mais. Mais paredes = peça mais forte e
  mais lenta.
- **Topo e base (*top/bottom layers*):** quantas camadas fecham a peça
  em cima e embaixo. Poucas camadas de topo deixam o preenchimento
  aparecer na superfície — o famoso "teto furado".
- **Preenchimento (*infill*):** a estrutura interna, em porcentagem e
  em padrão. 15–20% com padrão *gyroid* ou *grid* resolve quase tudo;
  100% só faz sentido em peças pequenas que precisam de peso ou de
  resistência máxima — e custa muito tempo e filamento. O padrão do
  preenchimento importa: o *gyroid* é forte em todas as direções, o
  *grid* é rápido, o *honeycomb* é bonito mas lento.

### Suportes (support)

O perfil de processo define se há suporte, de que tipo e com quais
ajustes — assunto que o Capítulo 6 destrincha. Por enquanto, saiba que
o processo guarda: suporte ligado ou desligado, o tipo (*normal* ou
*tree*, em árvore), o ângulo a partir do qual o suporte aparece (em
geral, em torno de 30–45°) e a distância entre o suporte e a peça.
Trocar o processo muda os suportes — e é por isso que uma peça que
imprimiu bem com um perfil pode sair com suportes impossíveis de tirar
com outro.

### Costura, primeira camada e o resto

O processo ainda guarda dezenas de outros ajustes: a posição da costura
(*seam*), a altura e a velocidade da primeira camada, a ordem das paredes
e do preenchimento, a compensação de retração, o *ironing* (alisamento
da camada superior) e por aí vai. Você não precisa conhecer todos agora
— o Apêndice A explica cada um. O importante é entender o princípio:
**o processo é onde mora o "como" da impressão**, e é nele que você vai
mexer quando quiser mudar o resultado sem trocar de material ou de
máquina.

[ILUSTRAÇÃO: captura do painel de configurações do processo com os grupos Quality, Strength, Support e Speed expandidos]

## 3.5 Como criar, duplicar, renomear e exportar/importar perfis

Os perfis padrão já resolvem a maioria das impressões. Mas chega uma
hora em que você quer guardar um ajuste que funcionou — uma altura de
camada diferente para um filamento específico, uma velocidade menor para
peças delicadas, um suporte que finalmente saiu certo. É aí que entram
os perfis próprios.

### Criar um perfil a partir de um existente

O jeito certo de criar um perfil é **duplicar um perfil que já funciona**
e ajustar a cópia — nunca editar o perfil padrão diretamente. O passo a
passo é o mesmo para os três tipos de perfil:

1. No seletor do perfil (impressora, filamento ou processo), clique no
   botão de edição ao lado do nome.
2. Na janela que abre, procure a opção de duplicar ou salvar como novo
   (*Duplicate* ou *Save as New*).
3. Dê um nome claro ao novo perfil (veja as sugestões abaixo).
4. Ajuste os parâmetros que quiser e clique em *Save*.

O perfil original continua intacto — e é isso que importa. Se o seu
perfil novo der errado, você volta ao original e tenta de novo. Se você
editar o perfil padrão, perde a referência do que funcionava.

### Duplicar, renomear e excluir

- **Duplicar (*Duplicate*):** cria uma cópia exata do perfil, com outro
  nome. É o ponto de partida para qualquer perfil próprio.
- **Renomear (*Rename*):** muda o nome de um perfil que você criou.
  Perfis padrão da Bambu Lab e perfis do sistema geralmente não podem
  ser renomeados — só os seus.
- **Excluir (*Delete*):** apaga um perfil que você criou. Perfis do
  sistema não podem ser apagados. Antes de excluir, confira se nenhum
  projeto importante depende dele — um projeto salvo com um perfil
  excluído perde as configurações e volta para o padrão.

### Como dar bons nomes aos perfis

Um nome bom diz o que o perfil é e para que serve, sem precisar abrir:

- **Filamento:** marca + material + cor, por exemplo, "PLA Preto —
  Marca X" ou "PETG Transparente — Marca Y". Se dois rolos da mesma
  marca e cor têm comportamento diferente (acontece), acrescente o
  lote: "PLA Preto — Marca X — lote 2".
- **Processo:** qualidade + uso, por exemplo, "0.12mm — Miniaturas",
  "0.20mm — Peças funcionais", "0.28mm — Protótipos rápidos".
- **Impressora:** modelo + bico + particularidade, por exemplo,
  "P1S — bico 0.6mm" ou "A1 mini — sem AMS".

Evite nomes como "teste 1", "novo perfil" ou "final-final-2": daqui a
um mês, você não vai lembrar o que cada um era — e vai acabar usando o
errado.

### Exportar e importar perfis

Perfis podem ser exportados para arquivos e importados em outro
computador — ou compartilhados com alguém do grupo:

- **Exportar:** na janela de edição do perfil, use a opção de exportar
  (*Export*). O programa gera um arquivo com todas as configurações
  daquele perfil. Guarde-o com os seus projetos.
- **Importar:** no mesmo lugar, use *Import* e escolha o arquivo. O
  perfil aparece na sua lista, pronto para usar.

Isso é útil em três situações: quando você troca de computador, quando
quer mandar um perfil que funcionou para um amigo, e como backup — se
você tem perfis próprios que demoraram para ajustar, exporte-os de vez
em quando e guarde numa pasta segura. Perder um perfil bem calibrado
porque o computador foi formatado é uma dor evitável.

> **Cuidado com perfis baixados da internet.** Um perfil que funciona
> na impressora de outra pessoa pode não funcionar na sua — mesmo que o
> modelo seja o mesmo, o filamento, o ambiente e o estado da máquina
> são diferentes. Use perfis de terceiros como ponto de partida, nunca
> como verdade absoluta: importe, confira os valores principais
> (temperaturas, velocidades, retração) e faça uma peça de teste antes
> de confiar.

## 3.6 Perfis genéricos vs. perfis da Bambu

Nem todos os perfis são iguais. O Bambu Studio traz dois grandes
grupos, e entender a diferença evita expectativas erradas.

### Perfis da Bambu Lab

São os perfis feitos pela Bambu Lab para as suas impressoras e para os
filamentos da sua marca (e de marcas parceiras). Eles vêm com tudo
ajustado: temperaturas testadas, retrações calibradas, velocidades
compatíveis com a máquina, G-code de início e fim correto. Quando você
usa uma impressora Bambu com filamento Bambu, esses perfis são o melhor
ponto de partida que existe — foram testados pela fabricante naquela
combinação exata.

Os perfis da Bambu também são atualizados junto com o programa: quando
sai uma versão nova do Bambu Studio, novos perfis de filamento chegam
junto. Manter o programa atualizado é, também, manter os perfis
atualizados.

### Perfis genéricos

São os perfis para materiais e impressoras sem perfil específico — por
exemplo, "Generic PLA", "Generic PETG" ou o perfil genérico de uma
impressora de outra marca. Eles trazem valores médios, seguros para a
maioria dos casos, mas não otimizados para nenhum rolo específico.

O perfil genérico é o ponto de partida certo quando:

- Você comprou um filamento de uma marca que não tem perfil próprio.
- Você usa uma impressora de outra marca.
- Você está testando um material novo e ainda não sabe como ele se
  comporta.

A partir do genérico, você calibra e cria o seu próprio perfil — é o
caminho normal. Ninguém imprime para sempre no genérico: com o tempo,
cada rolo ganha seu perfil ajustado.

### Perfis de terceiros e da comunidade

Além dos perfis da Bambu e dos genéricos, há perfis criados por
fabricantes de filamento e pela comunidade (em fóruns, grupos e
repositórios). Alguns fabricantes publicam perfis oficiais para os seus
rolos — esses valem a pena testar, porque o fabricante conhece o
material. Perfis da comunidade variam em qualidade: use-os como
referência, confira os valores e teste antes de confiar, como diz o
aviso da seção anterior.

## 3.7 Quando criar um perfil próprio e quando usar o padrão

Esta é a pergunta que resume o capítulo — e a resposta é mais simples
do que parece.

### Use o padrão quando...

- Você está começando e ainda não sabe o que cada parâmetro faz.
- O material é da Bambu Lab (ou tem perfil oficial) e a peça é comum.
- Você está imprimindo um modelo da MakerWorld com o perfil sugerido
  pelo autor.
- A impressão anterior com o mesmo perfil saiu boa e nada mudou.

O perfil padrão não é um ponto de partida medíocre — é o resultado do
trabalho da fabricante, testado em milhares de impressões. Desconfie da
vontade de ajustar tudo logo no início: a maioria dos problemas de
iniciante não está no perfil, e sim na mesa suja, no nivelamento, no
filamento úmido ou na orientação da peça.

### Crie um perfil próprio quando...

- **Um ajuste funcionou e você quer repeti-lo.** Você baixou a
  temperatura em 5 °C e o *stringing* sumiu? Salve isso num perfil com
  o nome do filamento — senão, daqui a duas semanas você não lembra o
  que mudou.
- **Um material se comporta diferente do padrão.** Um PLA de uma marca
  específica que pede mais temperatura, um PETG que só imprime bem com
  menos resfriamento, um TPU que engasga com a retração padrão.
- **Uma peça pede uma combinação fixa.** Miniaturas sempre em 0,12 mm
  com paredes extras, protótipos sempre em 0,28 mm com preenchimento
  baixo, peças funcionais sempre com quatro paredes. Guardar essas
  combinações como perfis economiza tempo e evita esquecimento.
- **Você calibrou o filamento.** Depois da calibração de fluxo e de
  pressão avançada (Capítulo 8), os valores calibrados pertencem ao
  perfil daquele rolo — crie o perfil e guarde os números nele.

### A regra dos pequenos passos

Quando for criar ou ajustar um perfil, mude **uma coisa de cada vez** e
teste. Se você mudar temperatura, velocidade, retração e preenchimento
ao mesmo tempo e a peça melhorar (ou piorar), não vai saber o que fez a
diferença. Um ajuste por vez, uma peça de teste por ajuste, e anote o
que mudou — no nome do perfil, nas notas do projeto ou num caderno.
Parece lento, mas é o caminho mais rápido para chegar num perfil
confiável.

## 3.8 Como salvar filamentos personalizados: marca, cor e preço

O Bambu Studio permite criar filamentos personalizados na lista de
filamentos — e vale a pena fazer isso para cada rolo que você usa com
frequência. Não é só organização: o programa usa essas informações para
estimar o custo de cada impressão.

### Criando um filamento personalizado

Na área de filamentos (na aba *Prepare*, abaixo dos seletores, ou no
gerenciador de filamentos), procure a opção de adicionar um filamento
personalizado (*Add Custom Filament* ou similar). O formulário pede:

- **Material:** PLA, PETG, ABS, ASA, TPU ou outro.
- **Marca (*brand*):** o fabricante do rolo.
- **Cor:** escolha a cor exata (ou a mais próxima) no seletor de cores.
  A cor aparece na prévia e na lista — e é ela que permite imprimir em
  várias cores com o AMS.
- **Diâmetro:** 1,75 mm é o padrão dos rolos comuns; confira no rótulo.
- **Preço por kg:** quanto custou o rolo, dividido pelo peso. É este
  valor que alimenta a estimativa de custo.

Depois de criar, o programa pergunta de qual perfil existente você quer
partir — escolha o genérico do mesmo material (por exemplo, *Generic
PLA* para um PLA novo). A partir daí, ajuste as temperaturas e os demais
valores conforme o rótulo do rolo e os seus testes, e salve.

### O preço por kg e a estimativa de custo

Com o preço por kg preenchido, o Bambu Studio mostra, na prévia de cada
impressão, o custo estimado de filamento daquela peça. É uma estimativa
— ela não inclui energia elétrica, desgaste da máquina nem o seu tempo
— mas já resolve as perguntas mais comuns: quanto custa imprimir este
chaveiro? Vale a pena imprimir esta peça em 100% de preenchimento? Qual
das duas versões do modelo gasta menos material?

Para o preço ficar certo, lembre de atualizar o valor quando comprar um
novo rolo da mesma marca: o preço muda, e um valor antigo desatualiza
todas as estimativas. Se você vende peças impressas, a estimativa de
custo é o ponto de partida do preço de venda — some a ela a energia, o
tempo e a sua margem.

### Organizando a lista de filamentos

Com o tempo, a lista de filamentos cresce. Algumas práticas ajudam:

- **Um registro por rolo (ou por marca + cor):** não crie dez registros
  iguais para dez rolos idênticos — um por combinação marca + material
  + cor basta, a menos que os rolos se comportem diferente.
- **Exclua os que você não usa mais:** filamentos de marcas que você
  não compra mais só poluem a lista e aumentam o risco de escolher o
  errado.
- **Sincronize com o AMS:** se você tem AMS, confira no programa qual
  rolo está em cada posição — o programa usa essa informação para
  escolher o filamento certo na impressão multicolorida.

## 3.9 Sincronização de perfis e o que acontece ao trocar de impressora

### Onde os perfis ficam guardados

Os perfis que você cria ficam guardados no seu computador, na pasta de
configuração do Bambu Studio — e, se você usa conta Bambu, parte deles
também é sincronizada pela nuvem. Isso significa que:

- **No mesmo computador,** seus perfis estão sempre lá, mesmo que você
  feche e reabra o programa.
- **Em outro computador,** com a mesma conta Bambu logada, os perfis
  sincronizados aparecem — mas nem tudo sincroniza: perfis muito
  personalizados e filamentos criados localmente podem ficar só na
  máquina onde foram criados. Por isso o backup por exportação (seção
  3.5) continua valendo.
- **No modo LAN (sem conta),** não há sincronização pela nuvem: os
  perfis vivem só no computador. Trocar de máquina sem exportar é
  perder os perfis.

> **Faça backup dos seus perfis.** Exporte os perfis próprios de vez em
> quando e guarde os arquivos numa pasta de backup (ou na nuvem, num
> serviço de arquivos comum). É um arquivo pequeno, leva segundos para
> exportar, e evita refazer semanas de calibração depois de uma
> formatação.

### O que acontece ao trocar de impressora

Trocar a impressora no seletor muda mais coisa do que parece:

- **A mesa virtual muda** para o tamanho da nova máquina.
- **Os perfis de filamento e processo disponíveis mudam:** cada
  impressora tem seus próprios perfis, porque os limites e as
  características são diferentes. Um perfil de processo criado para a
  P1S não aparece (ou não funciona igual) na A1 mini.
- **Os projetos salvos guardam a impressora original:** se você abrir um
  projeto feito para uma impressora e trocar para outra, o programa
  adapta o que consegue — mas confira os três perfis antes de fatiar,
  porque nem tudo é transferido automaticamente.

Na prática: se você tem duas impressoras, trate os perfis de cada uma
como conjuntos separados. Um perfil bom para uma máquina não é
automaticamente bom para a outra, mesmo que o modelo seja parecido —
as velocidades máximas, o resfriamento e o comportamento do extrusor
mudam.

### Perfis e o arquivo .3mf

Quando você salva um projeto em `.3mf`, os perfis usados vão junto com
o arquivo — é por isso que dá para abrir um projeto em outro computador
e fatiar igual. Mas atenção: o `.3mf` guarda uma cópia dos perfis
naquele momento. Se você depois mudar o perfil no programa, o projeto
salvo continua com a versão antiga, até você salvar de novo. É um
detalhe pequeno, mas explica aquela situação em que "eu mudei o perfil e
o projeto não mudou": o projeto guarda a sua própria cópia.

### Quando o programa atualiza e os perfis mudam

Atualizações do Bambu Studio podem trazer perfis novos e, às vezes,
mudar valores de perfis existentes — geralmente para melhor, com base em
testes da fabricante. Se uma peça que sempre saiu bem mudar de
resultado depois de uma atualização, confira se o perfil mudou: compare
com o seu perfil próprio salvo (mais um motivo para ter perfis próprios
e backup). E, como diz o Capítulo 1: antes de atualizar no meio de um
projeto importante, anote a versão que estava usando.

## 3.10 Resumo: o que você deve conseguir fazer

Se este capítulo fez sentido, agora você deve conseguir:

- **Explicar os três perfis** e o que cada um controla: a impressora
  define a máquina e seus limites; o filamento define o que o material
  precisa; o processo define como a peça é construída.
- **Escolher os perfis na ordem certa** — impressora, filamento,
  processo — e conferir se o filamento selecionado é o mesmo que está
  carregado na máquina.
- **Dizer o que o perfil de impressora controla**: área e altura de
  impressão, bico, limites da máquina, AMS e G-code de início e fim.
- **Dizer o que o perfil de filamento controla**: temperaturas do bico
  e da mesa, resfriamento, retração, fluxo e velocidade volumétrica
  máxima — e por que cada material tem sua faixa.
- **Dizer o que o perfil de processo controla**: altura de camada,
  velocidades, paredes, preenchimento, suportes, costura e primeira
  camada.
- **Criar um perfil próprio** duplicando um perfil que funciona,
  ajustando uma coisa de cada vez, dando um nome claro e guardando um
  backup por exportação.
- **Distinguir perfis da Bambu, genéricos e de terceiros**, sabendo
  quando usar cada um e por que o genérico é um ponto de partida, não
  um destino.
- **Salvar filamentos personalizados** com marca, cor e preço por kg, e
  usar a estimativa de custo da prévia para decidir sobre uma impressão.
- **Prever o que acontece ao trocar de impressora** — mesa, perfis
  disponíveis e projetos salvos — e manter seus perfis a salvo com
  backup.

No próximo capítulo, vamos usar tudo isso na prática: primeira camada,
aderência à mesa e os ajustes que fazem uma impressão começar bem — ou
que explicam por que ela descolou no meio.

---

# Capítulo 4 — Qualidade: altura de camada, paredes, topo e base

> **Sobre os nomes dos menus:** neste guia, os nomes de menus, botões e
> abas do programa aparecem em inglês, como eles vêm no Bambu Studio
> original — *Prepare*, *Preview*, *Slice*, *Quality*, *Strength* e
> assim por diante. Dependendo do idioma configurado no seu programa,
> eles podem aparecer traduzidos para o português. O lugar de cada
> configuração é o mesmo; só o rótulo muda.

Se o Capítulo 1 ensinou a tirar a primeira peça da impressora, este
capítulo ensina a fazer a peça sair do jeito que você imaginou. A
qualidade de uma impressão não depende de um único ajuste mágico: ela é
a soma de quatro decisões que você toma no fatiador — a altura de cada
camada, a largura das linhas, quantas paredes a peça tem e quantas
camadas sólidas fecham o topo e a base. Entender o que cada uma faz é o
que separa quem "mexe nos números até dar certo" de quem sabe exatamente
qual botão girar quando a peça sai com defeito.

A boa notícia é que qualidade, no Bambu Studio, é um assunto prático.
Você não precisa decorar fórmulas: precisa saber o que cada parâmetro
muda na peça, quanto ele custa em tempo e em filamento, e em que ordem
testar quando algo sai errado. É isso que este capítulo faz, um
parâmetro por vez, com exemplos de peças reais.

Todos os ajustes deste capítulo ficam na aba *Quality* do perfil de
processo, na lateral da aba *Prepare*. Se você ainda não sabe onde fica
o perfil de processo, volte ao Capítulo 1, seção 1.8: é o terceiro perfil
da lateral esquerda, o que define altura de camada, velocidades e
preenchimento. Os perfis prontos do programa — *Standard*, *Fine*,
*Extra Fine* e os demais — já são combinações prontas desses mesmos
parâmetros. Depois deste capítulo, você vai entender o que cada perfil
pronto faz por baixo do pano — e vai saber montar o seu.

## 4.1 O que "qualidade" quer dizer na impressão 3D

Quando alguém diz que uma peça "saiu com qualidade", geralmente está
falando de três coisas ao mesmo tempo — e vale separá-las, porque cada
uma é resolvida por um ajuste diferente:

- **Acabamento da superfície:** dá para ver as camadas? A lateral está
  lisa ou parece uma escada? O topo está fechado, sem furinhos?
- **Fidelidade ao modelo:** os detalhes pequenos apareceram? Os cantos
  estão afiados ou arredondados? Os furos ficaram no tamanho certo?
- **Integridade da peça:** as camadas grudaram bem umas nas outras? A
  peça quebrou ao tirar da mesa ou ao apertar um parafuso?

A altura de camada manda principalmente no acabamento e na fidelidade.
As paredes e o topo/base mandam na integridade e também no acabamento
das laterais e do topo. A largura de linha afeta os três ao mesmo tempo.
Nenhum desses parâmetros trabalha sozinho: uma camada fina com paredes
finas demais, por exemplo, dá uma peça bonita por fora e frágil por
dentro — e o inverso também acontece.

Há ainda uma regra que vale para o capítulo inteiro: **qualidade custa
tempo**. Quase todo ganho de qualidade significa mais camadas, mais
linhas ou movimentos mais lentos — e, portanto, mais minutos (ou horas)
de impressão. Não existe configuração "melhor" em abstrato: existe a
configuração certa para cada peça. Um suporte de celular que fica
escondido atrás da mesa não precisa do mesmo acabamento de uma miniatura
que vai para a prateleira. Aprender a escolher é o objetivo deste
capítulo — e a seção 4.8 traz uma tabela pronta para você consultar
antes de cada impressão.

Um último aviso antes de começar: todos os valores deste capítulo são
**faixas aproximadas**, para bico de 0,4 mm e filamentos comuns como PLA
e PETG. O valor exato que funciona na sua impressora, com o seu
filamento, pode variar um pouco — e tudo bem. Use as faixas como ponto
de partida, imprima uma peça de teste e ajuste a partir do que você vir.
Nenhum número deste guia substitui olhar a peça impressa.

[ILUSTRAÇÃO: captura da aba Quality do perfil de processo no Bambu Studio, com os campos Layer height, Wall loops, Top shell layers e Bottom shell layers destacados]

## 4.2 Altura de camada: o ajuste que mais muda a peça

A altura de camada — *Layer height* — é a espessura de cada fatia que a
impressora deposita. É o parâmetro de qualidade mais famoso, e com
razão: ele é o que mais muda a aparência da peça e o tempo de impressão,
ao mesmo tempo. Com bico de 0,4 mm, o Bambu Studio trabalha
normalmente entre 0,08 mm e 0,28 mm. Entender o que acontece em cada
ponta dessa faixa é o coração deste capítulo.

### O que a altura de camada muda na prática

Imagine uma peça de 20 mm de altura. Com camada de 0,20 mm, ela tem
100 camadas. Com camada de 0,10 mm, tem 200 — e o tempo cresce em
torno de 70% a 100%. Com camada de 0,28 mm, são só cerca de 71
camadas, e a impressão fica visivelmente mais rápida.

Mas o tempo é só metade da história. A outra metade é o **efeito
escada**: como a impressora empilha fatias retangulares para construir
formas curvas, qualquer superfície inclinada ou arredondada sai com
degraus. Quanto mais alta a camada, maiores os degraus — e mais visível
fica a escada. É por isso que uma esfera impressa a 0,28 mm parece
feita de anéis empilhados, enquanto a mesma esfera a 0,12 mm parece
quase lisa ao toque. Em superfícies verticais, por outro lado, a altura
de camada quase não aparece: uma parede reta é uma parede reta, com
camada de 0,08 ou de 0,28 mm.

Há também um efeito menos comentado: **camadas mais finas grudam melhor
umas nas outras**, porque cada camada é "amassada" contra a anterior
com mais área de contato proporcional. Na prática, uma peça a 0,12 mm
costuma resistir melhor a esforço entre camadas do que a mesma peça a
0,28 mm — diferença pequena, mas real.

### A faixa útil, de ponta a ponta

- **0,08 mm — ultra fino.** É o menor valor prático para bico de 0,4
  mm. Use para miniaturas, peças com detalhes muito pequenos (textos em
  relevo, rostos, engrenagens minúsculas) e peças de exposição. O custo
  é alto: uma peça que levaria 2 horas a 0,20 mm pode levar de 4 a 5
  horas a 0,08 mm. Abaixo disso, o ganho visual some e o risco de
  falha cresce. Para quase todo mundo, 0,08 mm é o piso.
- **0,12 mm — fino.** O ponto doce para peças de exposição e presentes.
  O acabamento já é muito bom, os degraus somem na maior parte das
  curvas, e o tempo fica em torno de 50% a 70% maior que o padrão. É a
  escolha certa quando a peça vai ser vista de perto.
- **0,20 mm — o padrão.** O perfil *Standard* do Bambu Studio. É o
  equilíbrio entre tempo e acabamento para a imensa maioria das peças:
  utilitários, suportes, caixas, peças funcionais, brinquedos. Se você
  não sabe qual altura usar, use 0,20 mm. É o valor em que os perfis de
  filamento e de velocidade do programa foram calibrados com mais
  cuidado.
- **0,24 mm — grosso-médio.** Para peças grandes e simples, em que o
  acabamento fino não importa: um organizador de gaveta, uma base de
  vaso, um protótipo rápido. Economiza em torno de 15% a 25% de tempo
  em relação a 0,20 mm.
- **0,28 mm — o teto prático.** O maior valor recomendado para bico de
  0,4 mm. Use para rascunhos, protótipos e peças grandes e simples. Os
  degraus ficam bem visíveis em curvas, e detalhes menores que 0,28 mm
  de altura podem sumir ou sair deformados.

### A regra dos 75% do diâmetro do bico

Existe uma regra prática que explica esses limites: a altura de camada
não deve passar de cerca de 75% do diâmetro do bico. Para o bico de
0,4 mm, isso dá 0,30 mm — por isso 0,28 mm é o teto recomendado.
Acima disso, o filamento sai quase redondo em vez de achatado em fita:
a adesão entre camadas cai e a peça fica fraca. Com bico de 0,6 mm, o
teto sobe para cerca de 0,45 mm; com bico de 0,8 mm, para cerca de
0,60 mm. Do outro lado, camadas abaixo de 25% do diâmetro do bico
(0,10 mm no bico de 0,4 mm) trazem mais risco do que benefício — por
isso 0,08 mm é um valor de exceção, não de rotina.

> **Na prática:** se a sua peça tem curvas suaves e vai ficar à vista,
> baixe a camada. Se a peça é reta, grande e funcional, suba a camada
> sem medo. A altura de camada aparece nas curvas; nas paredes verticais
> ela é quase invisível.

[ILUSTRAÇÃO: mesma esfera impressa em três alturas de camada, lado a lado, mostrando o efeito escada em 0,28 mm, 0,20 mm e 0,12 mm]

## 4.3 Altura da primeira camada: por que ela é diferente

A primeira camada — *Initial layer height* — é a camada em contato com
a mesa, e ela tem um trabalho diferente de todas as outras: segurar a
peça inteira no lugar durante horas de impressão. Por isso o Bambu
Studio trata ela separadamente, com sua própria altura, sua própria
velocidade e sua própria largura de linha.

O valor padrão costuma ser **0,20 mm** mesmo quando o resto da peça usa
0,12 mm ou 0,08 mm, e isso é proposital. Uma primeira camada mais
grossa é mais tolerante a pequenas imperfeições do nivelamento: uma
variação de 0,05 mm na mesa é um quarto de uma camada de 0,20 mm,
mas mais da metade de uma camada de 0,08 mm. A primeira camada grossa
"absorve" essas diferenças e dá uma base estável para o resto da peça.

Há outro motivo: a primeira camada é impressa devagar, com o bico bem
perto da mesa, e o filamento precisa ser achatado contra a superfície
para grudar. Com camada muito fina, a janela de acerto fica estreita
demais — um nivelamento um pouco alto demais e o filamento não gruda;
um pouco baixo demais e o bico raspa. Com 0,20 mm, há folga para os dois
lados.

### Quando mexer na primeira camada

Na imensa maioria dos casos, **não mexa**: deixe 0,20 mm. Mexa só
nestes três casos:

- **Peça com base muito pequena ou detalhes finos no fundo.** Se a
  primeira camada é a própria base visível da peça — por exemplo, um
  chaveiro com texto em relevo no verso — uma primeira camada de 0,16
  mm ou 0,12 mm deixa o texto mais nítido. Mas só faça isso com a mesa
  bem nivelada e limpa.
- **Peça grande com risco de descolar (warping).** Uma primeira camada
  um pouco mais alta, em torno de 0,24 mm, com largura de linha maior,
  aumenta a área de contato com a mesa e ajuda a segurar as bordas.
  Isso é um paliativo — o Capítulo 11 trata do warping a fundo — mas
  ajuda em peças grandes de PETG e ABS.
> **Erro comum:** baixar a primeira camada para 0,08 mm ou 0,10 mm
> achando que a base vai ficar "mais lisa". O que acontece, na prática,
> é o oposto: a camada fica tão sensível ao nivelamento que qualquer
> variação vira falha de aderência, e a peça descola no meio da
> impressão. Base lisa se consegue com mesa limpa, nivelamento certo e
> camada de 0,20 mm — não com camada fina.

## 4.4 Largura de linha: o filamento achatado

Cada camada é feita de linhas de filamento depositadas lado a lado. A
largura de linha — *Line width* — é a largura de cada uma dessas
linhas depois de achatada contra a camada anterior. Para o bico de 0,4
mm, o valor padrão do Bambu Studio é **0,42 mm** para a maioria das
linhas — um pouco acima do diâmetro do bico, porque o filamento sai
redondo e é pressionado até virar uma fita levemente mais larga que o
orifício.

A largura de linha aparece em vários lugares do perfil: há largura para
a parede externa, para as paredes internas, para o topo, para a base,
para o preenchimento e para a primeira camada — cada uma com seu campo
na aba *Quality*. Na maioria dos casos, elas já vêm com valores
sensatos, e a regra é simples: **mude todas juntas, ou não mude
nenhuma**. Desequilíbrio entre larguras (por exemplo, parede externa
fina e preenchimento grosso) cria falhas de encaixe entre as regiões da
peça.

### Largura maior ou menor: o que muda

- **Largura maior (em torno de 0,50 a 0,60 mm no bico de 0,4 mm):**
  menos linhas por camada, então a impressão fica mais rápida — cada
  passada cobre mais área. A adesão entre camadas também melhora, porque
  cada linha tem mais área de contato com a de baixo. O preço é a perda
  de detalhe: letras pequenas, paredes finas e detalhes menores que a
  largura da linha saem borrados ou somem. É uma boa escolha para peças
  grandes, funcionais e sem detalhes — e é a mesma lógica do perfil
  *0,28 mm Extra Draft* do programa.
- **Largura menor (em torno de 0,30 a 0,38 mm):** mais linhas por
  camada, mais tempo, mas detalhes mais nítidos. Textos pequenos,
  logotipos em relevo e paredes finas saem melhor. O risco é a
  fragilidade: linhas muito finas têm menos contato entre si, e a peça
  pode ficar mais fraca. Também há um limite físico — abaixo de cerca de
  0,30 mm no bico de 0,4 mm, o filamento já não é bem achatado e a
  extrusão fica instável.

### A relação com o diâmetro do bico

A faixa útil da largura de linha gira em torno de **75% a 150% do
diâmetro do bico** — de 0,30 mm a 0,60 mm no bico de 0,4 mm. Fora
dessa faixa, o fatiador até aceita o número, mas a impressora não
entrega o que foi pedido: linha fina demais vira fio solto, linha
grossa demais entope o bico e transborda.

### Largura de linha e paredes finas

Aqui está o uso mais prático da largura de linha: ela decide a
espessura mínima que uma parede pode ter. Uma parede de 0,8 mm, com
linha de 0,42 mm, cabe em duas linhas. Com linha de 0,60 mm, a mesma
parede não cabe em uma linha só (0,60 mm) nem em duas (1,20 mm), e o
fatiador improvisa — ou deixa a parede mais fina que o modelo, ou
ignora o detalhe. Quando paredes finas somem na prévia, teste baixar a
largura de linha — ou ativar o *Arachne* (seção 4.5).

[ILUSTRAÇÃO: diagrama em corte mostrando o bico de 0,4 mm depositando linhas de 0,42 mm achatadas contra a camada anterior, ao lado de linhas de 0,60 mm e de 0,30 mm para comparação]

## 4.5 Paredes: o contorno que sustenta a peça

Se a altura de camada é o ajuste mais famoso, o número de paredes é o
mais subestimado — e, para peças funcionais, o mais importante. As
paredes são os contornos sólidos que o fatiador desenha ao redor de
cada camada: a casca da peça. Por dentro dessa casca fica o
preenchimento (o assunto do Capítulo 5); por fora, fica a superfície
que você vê e toca.

O parâmetro que controla isso é o *Wall loops* — o número de linhas de
parede. O padrão do Bambu Studio é **2 paredes** no perfil *Standard*,
o que dá uma espessura total em torno de 0,84 mm (duas linhas de
0,42 mm). Parece pouco, e é: duas paredes são suficientes para peças
decorativas e utilitários leves, mas são a primeira coisa a aumentar
quando a peça precisa aguentar esforço.

### Quantas paredes usar

- **2 paredes (padrão):** peças decorativas, miniaturas, organizadores
  leves, protótipos. É o equilíbrio de fábrica entre tempo, gasto de
  filamento e resistência.
- **3 paredes:** o ponto doce para peças de uso diário — suportes,
  ganchos leves, caixas, peças que vão ser manuseadas com frequência.
  O custo em tempo e filamento é moderado, e o ganho de resistência é
  grande: a terceira parede quase dobra a rigidez da casca em relação
  a duas.
- **4 a 5 paredes:** peças funcionais que sofrem esforço — suportes de
  monitor, peças de reposição, engrenagens, conectores. A partir de 4
  paredes, a casca passa a ser a principal estrutura da peça, e o
  preenchimento vira coadjuvante (o Capítulo 5 explica por quê).
- **6 ou mais paredes:** peças pequenas e muito solicitadas, ou peças
  em que a parede *é* a peça — por exemplo, um tubo, um gancho fino, um
  encaixe. Nesses casos, a peça pode ficar praticamente sólida só de
  paredes, e o preenchimento nem chega a aparecer.

Uma forma prática de pensar: cada parede a mais custa em torno de 10%
a 20% de tempo e filamento numa peça média — mas o ganho de resistência
não é linear. Passar de 2 para 3 paredes dá um salto grande; de 5 para
6, um salto bem menor. Por isso, para a maioria das peças funcionais, 3
ou 4 paredes é o ponto em que o custo-benefício para de melhorar.

### Parede externa vs. paredes internas

Nem todas as paredes são iguais. A **parede externa** (*Outer wall*) é
a linha mais de fora — a superfície visível da peça. As **paredes
internas** (*Inner walls*) ficam entre a externa e o preenchimento.
O Bambu Studio permite larguras e velocidades diferentes para cada uma,
e isso é uma das ferramentas de qualidade mais úteis do programa:

- A parede externa é impressa **mais devagar** que as internas. É ela
  que define o acabamento: devagar, o filamento deposita com mais
  precisão, os cantos ficam mais afiados e a superfície fica mais lisa.
  Se a sua peça está saindo com a lateral áspera, a primeira suspeita
  é a velocidade da parede externa — não a altura de camada.
- As paredes internas são impressas **mais rápido**, porque ninguém vê
  elas. É aí que o programa ganha tempo sem perder qualidade visível.
- A largura da parede externa também pode ser um pouco menor que a das
  internas (por exemplo, 0,40 mm fora e 0,45 mm dentro), para ganhar
  detalhe na superfície sem perder velocidade no miolo.

Na prática, você raramente vai mexer nessas larguras separadamente —
os perfis prontos já fazem isso bem. O que vale saber é *por que* a
parede externa é mais lenta, para não cair na tentação de acelerar
tudo igual "para imprimir mais rápido" e depois estranhar o acabamento.

### A ordem de impressão das paredes

O campo *Order of walls* — ou *Wall printing order*, conforme a versão
— decide em que sequência as paredes de cada camada são impressas.
As opções são:

- **Inner/Outer (interna, depois externa):** o padrão e o recomendado
  na maioria dos casos. As paredes internas são impressas primeiro e
  servem de apoio para a externa, que sai mais precisa — principalmente
  em balanços (overhangs) e cantos. É a ordem mais segura.
- **Outer/Inner (externa, depois interna):** a externa sai primeiro,
  sem nada para apoiá-la por dentro. O acabamento pode ficar levemente
  melhor em superfícies verticais simples, porque a parede externa não
  sofre a vibração das internas já impressas — mas em balanços e
  detalhes a qualidade cai, e há mais risco de a parede externa
  descolar da interna. Use só em peças simples, verticais, sem
  balanços.
- **Inner/Outer/Inner:** um meio-termo — uma interna, depois a
  externa, depois as demais internas. Ajuda em peças com balanços
  moderados, quando a ordem padrão deixa os balanços ruins.

Para quem está começando: **deixe em Inner/Outer**. Só experimente as
outras ordens quando tiver um problema concreto de qualidade para
resolver — e teste numa peça pequena antes de comprometer uma impressão
longa.

### Classic vs. Arachne: como as paredes são geradas

O campo *Wall generator* escolhe o algoritmo que transforma o modelo
em linhas de parede. São dois:

- **Classic:** cada parede tem largura fixa (0,42 mm, por exemplo). É
  previsível, mas em paredes finas demais para caber um número inteiro
  de linhas sobra vazio — uma parede de 1,0 mm cabe em duas linhas
  (0,84 mm) e sobram 0,16 mm. O resultado são paredes ocas por dentro
  ou detalhes que somem.
- **Arachne:** o gerador moderno, padrão nas versões recentes do Bambu
  Studio. Ele varia a largura de cada linha conforme o espaço
  disponível, apertando e alargando as linhas para preencher
  exatamente a espessura da parede. Uma parede de 1,0 mm vira duas
  linhas de 0,50 mm — sem vazio. É ele que faz paredes finas, textos
  em relevo e detalhes pequenos saírem corretamente.

**Deixe o Arachne ligado.** Ele só perde para o Classic em um caso:
quando você precisa de largura de linha *exatamente* constante, por
exemplo em peças de precisão dimensional extrema — e mesmo assim a
diferença é pequena. Se um modelo antigo estiver com paredes finas
sumindo na prévia, confira se o gerador está em Arachne antes de mexer
em qualquer outra coisa.

[ILUSTRAÇÃO: corte transversal de uma peça na prévia do fatiador mostrando 2, 3 e 4 linhas de parede com o preenchimento ao centro, e a parede externa destacada em cor diferente]

## 4.6 Topo e base: fechando a peça

Toda peça impressa tem um "chão" e um "teto": as camadas sólidas da
base (*Bottom shell layers*) e do topo (*Top shell layers*). Elas são
as camadas em que o fatiador ignora o preenchimento e deposita
filamento em toda a área — formando superfícies fechadas, lisas e
resistentes. O padrão do Bambu Studio é em torno de **3 a 5 camadas**
para o topo e **3 a 4 camadas** para a base, dependendo do perfil.
Parece detalhe, mas é aqui que nascem dois dos defeitos mais comuns
de quem está começando: o topo com furinhos (o famoso "efeito
travesseiro") e a base que afunda sobre o preenchimento.

### Quantas camadas sólidas usar

A regra prática é pensar em **espessura**, não em número de camadas.
O topo precisa de em torno de **0,8 mm a 1,2 mm** de material sólido
para ficar bem fechado — com camada de 0,20 mm, isso significa de 4 a
6 camadas de topo. Com camada de 0,12 mm, o mesmo 1,0 mm exige de 8 a
9 camadas. O Bambu Studio já ajusta os perfis prontos nessa lógica,
mas se você mudar a altura de camada manualmente e deixar o número de
camadas de topo fixo, pode acabar com um topo fino demais sem perceber.

- **3 camadas de topo (em torno de 0,6 mm a 0,20 mm):** o mínimo
  aceitável para peças decorativas e protótipos. Em superfícies
  planas e grandes, pode deixar o preenchimento "marcado" por baixo —
  pequenos relevos do padrão de infill aparecendo no topo.
- **4 a 5 camadas:** o padrão recomendado para a maioria das peças.
  Fecha bem o topo na maioria dos casos, sem custo exagerado de tempo.
- **6 a 8 camadas:** peças com topo grande e plano (tampas, caixas,
  bases) ou com preenchimento muito baixo (abaixo de 10%), em que o
  topo precisa "fazer ponte" sobre vazios grandes. Também é a escolha
  para peças que vão receber peso ou pressão sobre o topo.
- **Base — 3 a 4 camadas:** a base sofre menos que o topo, porque a
  primeira camada já está apoiada na mesa e as camadas seguintes têm
  apoio total. De 3 a 4 camadas bastam na maioria dos casos. Aumente
  para 5 ou 6 quando a base é a parte que recebe esforço — por
  exemplo, a base de um suporte que será parafusada na parede.

### O "efeito travesseiro" e como resolver

O defeito mais típico de topo fino se chama *pillowing*, o "efeito
travesseiro": o topo da peça sai com pequenas ondulações e furinhos,
como se o filamento tivesse afundado entre as linhas do preenchimento.
Ele acontece porque as primeiras camadas sólidas do topo são
depositadas sobre o preenchimento oco — e, sem apoio suficiente, elas
afundam nos vazios e esfriam deformadas. Cada camada sólida seguinte
copia um pouco da deformação da anterior, e o resultado é um topo
ondulado.

A correção é quase sempre a mesma, nesta ordem:

1. **Aumente o número de camadas de topo** — de 3 para 5 ou 6. Mais
   camadas sólidas significam que as últimas já estão apoiadas sobre
   uma superfície firme.
2. **Aumente a densidade do preenchimento** — de 15% para 20% ou 25%.
   Com menos vazios por baixo, o topo tem mais apoio desde a primeira
   camada sólida.
3. **Confira o resfriamento.** Com ventilação fraca, o filamento fica
   mole por mais tempo e afunda mais. Em PLA, o ventilador deve estar
   ligado nas camadas de topo — o Capítulo 8 explica o controle de
   ventiladores.
4. **Baixe um pouco a velocidade das camadas de topo.** Camadas mais
   lentas depositam com mais precisão sobre os vazios.

> **Atenção:** aumentar as camadas de topo sem aumentar o
> preenchimento resolve o sintoma, mas a peça continua oca por dentro.
> Se o topo vai receber peso, aumente os dois — topo e preenchimento
> trabalham juntos.

### Padrões de topo e base: quando cada um ajuda

O Bambu Studio oferece vários padrões para as camadas sólidas — *Top
surface pattern* e *Bottom surface pattern*. Os mais usados são:

- **Monotonic (padrão):** as linhas são depositadas sempre na mesma
  direção, sem alternar o sentido. É o padrão mais uniforme e o
  recomendado na maioria dos casos: a superfície fica lisa e sem
  marcas de mudança de direção. Use como padrão.
- **Monotonic line:** parecido com o monotonic, mas com as linhas
  organizadas de forma a evitar pequenos deslocamentos. Na prática, o
  resultado visual é quase igual ao monotonic, com um acabamento
  levemente mais regular em superfícies grandes.
- **Concentric:** as linhas seguem o contorno da peça, em anéis
  concêntricos do lado de fora para dentro. Fica bonito em peças
  redondas — um botão, uma tampa circular, uma base de vaso — porque
  o padrão acompanha a forma. Em peças retangulares, o centro pode
  ficar com um pequeno vazio ou sobreposição.
- **Hilbert curve, Archimedean chords e Octagram spiral:** padrões
  decorativos — curvas contínuas, espirais como os sulcos de um disco
  de vinil, ou efeito de estrela. Deixam o topo bonito e escondem
  pequenas imperfeições, mas são mais lentos que o monotonic. Use
  quando o topo é parte do visual da peça (porta-copos, peças de
  exposição), não como padrão de trabalho.

A regra é simples: **monotonic para tudo, concentric para peças
redondas, e os padrões decorativos quando o topo é vitrine**. Nenhum
deles muda a resistência de forma relevante — a escolha é estética e
de tempo. Um detalhe útil: o padrão da **base** quase nunca é visto
(é o fundo da peça), então deixe o padrão da base no monotonic e
gaste sua atenção no topo.

[ILUSTRAÇÃO: topo de uma caixa impressa com o padrão monotonic à esquerda e com o padrão concentric à direita, mostrando a diferença visual entre os dois acabamentos]

## 4.7 Camadas adaptativas: fino onde precisa, grosso onde dá

Até aqui, tratamos a altura de camada como um valor único para a peça
inteira. Mas nem toda parte da peça precisa da mesma resolução: as
curvas suaves de uma miniatura pedem camada fina, enquanto as paredes
verticais e retas da mesma peça aceitam camada grossa sem nenhuma perda
visível. É para isso que existe a altura de camada adaptativa —
*Adaptive layer height*.

A ideia é simples: o fatiador analisa a geometria da peça e usa
camadas finas onde a superfície é inclinada ou curva, e camadas
grossas onde a superfície é vertical ou plana. O resultado é uma peça
com acabamento próximo ao de uma impressão toda em camada fina, mas
com um tempo bem mais próximo ao de uma impressão em camada grossa.
Em peças com muita curva e muita parte reta misturadas, a economia de
tempo fica em torno de 20% a 40% em relação a imprimir tudo fino — e
o acabamento nas curvas é praticamente o mesmo.

### Como ativar no Bambu Studio

Diferente dos outros ajustes deste capítulo, a altura adaptativa não é
um campo do perfil de processo — ela é aplicada **depois do
fatiamento**, na aba *Preview*:

1. Fatie a peça normalmente, com a altura de camada base que você
   usaria (por exemplo, 0,20 mm).
2. Vá para a aba *Preview* e procure o botão *Adaptive layer height*.
3. O programa mostra um gráfico da altura de cada camada ao longo da
   peça. Você pode ajustar a força da adaptação — o quanto a altura
   varia entre o mínimo e o máximo — e suavizar as transições.
4. Clique para aplicar e fatie novamente. A prévia passa a mostrar
   camadas de alturas diferentes ao longo da peça.

Há dois controles principais: a **altura mínima** (o quão fina a camada
fica nas curvas — em torno de 0,08 mm a 0,12 mm, tipicamente) e a
**altura máxima** (o quão grossa ela fica nas partes retas — em torno
de 0,24 mm a 0,28 mm). A altura base que você escolheu antes do
fatiamento vira o meio-termo. O controle de suavização (*smoothing*)
evita saltos bruscos entre uma camada e a seguinte — sem ele, a
transição de 0,12 mm para 0,28 mm de uma camada para outra pode deixar
uma marca visível na lateral.

### Quando usar — e quando não usar

**Use camadas adaptativas quando:**

- A peça mistura curvas suaves e partes retas — o caso clássico é uma
  miniatura, um busto, um vaso ou qualquer modelo orgânico. É onde a
  economia de tempo é maior.
- Você quer acabamento fino, mas não pode pagar o tempo de imprimir
  tudo a 0,12 mm. Uma peça que levaria 6 horas em camada fina pode
  cair para 4 horas com adaptação, com acabamento quase igual.
- A peça tem detalhes inclinados em ângulos suaves, como textos em
  superfícies curvas ou filetes decorativos.

**Não use quando:**

- A peça é toda reta e vertical — uma caixa, um suporte, uma prateleira.
  Não há curvas para refinar, e a adaptação só acrescenta variação sem
  benefício.
- A peça é pequena e a impressão já é rápida. A economia de minutos
  não compensa a complicação.
- A peça é funcional e precisa de resistência uniforme entre camadas.
  Camadas de alturas diferentes têm adesão ligeiramente diferente, e
  numa peça que vai sofrer esforço mecânico, a uniformidade vale mais
  que o acabamento.
- Você está calibrando a impressora ou testando um filamento novo. Na
  calibração, elimine variáveis: camada fixa, sempre.

> **Na prática:** camadas adaptativas são uma ferramenta de acabamento,
> não de resistência. Use em peças de exposição; deixe desligada em
> peças funcionais e em protótipos rápidos.

## 4.8 Qualidade vs. tempo: tabela prática de combinações

Chegou a hora de juntar tudo. A tabela abaixo resume as combinações
recomendadas para os quatro cenários mais comuns. Os valores são pontos
de partida para bico de 0,4 mm, PLA e PETG — ajuste conforme a sua peça
e o seu filamento. O tempo relativo usa o perfil padrão (0,20 mm, 2
paredes, 15% de preenchimento) como referência: 100%.

| Perfil | Camada | Paredes | Topo / Base | Linha | Tempo rel. | Use para |
|---|---|---|---|---|---|---|
| Rascunho | 0,28 mm | 2 | 3 / 3 | 0,50 mm | ~65–75% | Protótipos, testes de encaixe, peças grandes e simples |
| Padrão | 0,20 mm | 2–3 | 4 / 3 | 0,42 mm | 100% | Uso geral: utilitários, suportes, caixas, brinquedos |
| Fino | 0,12–0,16 mm | 3 | 5 / 4 | 0,42 mm | ~140–170% | Peças à vista, presentes, miniaturas simples |
| Ultra | 0,08–0,12 mm | 3 | 6 / 4 | 0,38–0,40 mm | ~200–280% | Miniaturas detalhadas, peças de exposição, textos pequenos |

Algumas observações sobre a tabela:

- **Rascunho não é "qualidade ruim".** É qualidade *suficiente* para o
  objetivo: testar se uma peça encaixa, se o tamanho está certo, se o
  modelo tem erro. Imprimir um protótipo a 0,12 mm é jogar tempo fora —
  você vai descartar a peça em dez minutos. Rascunho existe para você
  errar barato.
- **O perfil padrão resolve 80% dos casos.** Se você está em dúvida
  entre dois perfis, escolha o padrão. A diferença de acabamento entre
  0,20 mm e 0,16 mm só aparece olhando de perto — e o padrão imprime
  mais rápido.
- **O perfil ultra é exceção, não rotina.** Reserve para peças em que
  o detalhe é o produto — miniaturas de coleção, peças com texto
  pequeno, modelos de exposição. Imprimir tudo em ultra é o caminho
  mais rápido para a impressora ficar ocupada o dia inteiro com peças
  que ninguém olharia de perto.

### Como montar o seu próprio perfil

Depois de entender a tabela, o próximo passo é criar seus próprios
perfis de processo — o Bambu Studio permite salvar qualquer combinação
com um nome seu. O fluxo é:

1. Escolha um perfil pronto próximo do que você quer e clique no ícone
   de edição ao lado do nome do perfil de processo.
2. Ajuste os valores na aba *Quality*.
3. Clique em *Save* e dê um nome descritivo — por exemplo, "0,16 mm —
   3 paredes — uso diário".
4. O perfil salvo aparece na lista de processos e pode ser reutilizado
   em qualquer peça.

Dê nomes que digam o que o perfil faz, não nomes genéricos como
"Meu perfil 1" — daqui a três meses, você não vai lembrar o que ele
significa. E anote qual perfil usou em cada peça importante: quando
uma peça sair perfeita, você vai querer repetir a combinação exata.

[ILUSTRAÇÃO: tabela de perfis do Bambu Studio mostrando os perfis salvos pelo usuário com nomes descritivos, como "Rascunho 0,28" e "Fino presente 0,12"]

## 4.9 Defeitos típicos de qualidade — e qual parâmetro ajustar primeiro

Quando uma peça sai com defeito, a tentação é mexer em tudo ao mesmo
tempo. Não faça isso: mude **um parâmetro por vez**, imprima uma peça
de teste pequena, e só então decida o próximo passo. A tabela abaixo
diz por onde começar para cada defeito — o ajuste listado primeiro é
o que resolve o problema na maioria dos casos.

### Degraus visíveis nas curvas (efeito escada)

**O que você vê:** superfícies inclinadas ou arredondadas com degraus
marcados, como uma escada em miniatura.

**Ajuste primeiro:** baixe a altura de camada (de 0,20 mm para 0,12 mm
ou 0,16 mm) ou ative as camadas adaptativas (seção 4.7). Se a peça é
toda curva, a camada fina resolve. Se só parte dela é curva, a
adaptação resolve com menos tempo.

**Se não resolver:** confira a orientação da peça na mesa — às vezes,
girar o modelo de forma que a curva fique mais vertical reduz o efeito
escada sem mudar nenhum parâmetro. O Capítulo 5, seção 5.4, explica
como a orientação muda o resultado.

### Linhas visíveis na lateral (banding)

**O que você vê:** listras horizontais regulares ao longo das paredes
verticais, como anéis num tronco de árvore.

**Ajuste primeiro:** confira se o problema é de fatiamento ou de
mecânica. Se as linhas aparecem em intervalos regulares e em todas as
peças, pode ser problema mecânico (fuso sujo, correia frouxa) — e
nenhum parâmetro do fatiador resolve. Se aparecem só em algumas peças,
teste baixar a altura de camada e reduzir a velocidade da parede
externa. Não confunda com o efeito escada: banding é em parede
vertical e regular; efeito escada é em curva.

### Topo com furinhos ou ondulado (pillowing)

**O que você vê:** o topo da peça com pequenos buracos e ondulações,
como um travesseiro mal costurado.

**Ajuste primeiro:** aumente as camadas de topo (de 3 para 5 ou 6) —
seção 4.6. **Depois:** suba o preenchimento (de 15% para 20% ou 25%)
para dar mais apoio ao topo. **Por último:** confira o resfriamento
das camadas de topo.

### Paredes finas sumindo ou ocas por dentro

**O que você vê:** na prévia, uma parede do modelo aparece vazia, com
uma única linha, ou simplesmente não aparece. Na peça pronta, a parede
é frágil ou tem buracos.

**Ajuste primeiro:** confira se o gerador de paredes está em *Arachne*
(seção 4.5). **Depois:** baixe a largura de linha (de 0,42 mm para
0,36 mm ou 0,38 mm) para caber mais linhas na espessura da parede.
**Se nada resolver:** o problema está no modelo — a parede é fina
demais para o bico de 0,4 mm. Engrosse a parede na modelagem ou escale
a peça.

### Superfície do topo áspera ou com marcas de bico

**O que você vê:** o topo com riscos, marcas de arraste do bico ou
textura áspera, mesmo com camadas suficientes.

**Ajuste primeiro:** troque o padrão de topo para *Monotonic* (seção
4.6) — padrões como *Concentric* e *Hilbert* deixam marcas de mudança
de direção mais visíveis. **Depois:** baixe a velocidade das camadas
de topo e confira se a opção de passar o bico sobre o topo sem
extrudir (*ironing*, ou "alisamento") está disponível no seu perfil —
ela passa o bico quente sobre o topo já impresso, alisando a
superfície. O alisamento custa tempo, mas deixa o topo visivelmente
mais liso; use em peças de exposição.

### Costura visível (seam)

**O que você vê:** uma linha vertical de pequenas marcas ao longo da
lateral da peça, onde cada camada começa e termina.

**Ajuste primeiro:** a costura é inevitável — toda camada começa em
algum lugar — mas dá para escondê-la. O campo *Seam position*
controla onde ela fica: *Aligned* (num só lugar, formando uma linha
reta), *Rear* (atrás da peça) ou *Random* (espalhada pela peça).
Para peças de exposição, *Rear* ou *Aligned* num canto escondido é o
melhor. Para peças funcionais, *Random* distribui o defeito e evita
um ponto fraco alinhado.

> **Regra de ouro da correção de defeitos:** um parâmetro por vez,
> uma peça de teste pequena por vez. Quem muda cinco coisas de uma
> vez nunca sabe qual delas resolveu — e quando o defeito volta,
> não sabe o que desfazer.

## 4.10 Checklist de qualidade antes de imprimir

Antes de apertar *Slice* e enviar uma peça importante, passe por esta
lista — ela resume o capítulo inteiro em dez perguntas:

- [ ] A altura de camada combina com a peça? Curvas e exposição pedem
      camada fina; peças retas e funcionais aceitam camada grossa.
- [ ] A primeira camada está em 0,20 mm (ou no valor que você testou
      e aprovou)?
- [ ] O número de paredes combina com o uso? 2 para decorativo, 3 para
      uso diário, 4 ou mais para esforço.
- [ ] O gerador de paredes está em *Arachne*?
- [ ] A ordem das paredes está em *Inner/Outer* (o padrão)?
- [ ] As camadas de topo são suficientes para a espessura de topo que
      você quer (em torno de 0,8 mm a 1,0 mm de material sólido)?
- [ ] O padrão de topo é *Monotonic* — ou outro, por decisão
      consciente?
- [ ] A posição da costura (*Seam position*) está num lugar escondido?
- [ ] A prévia na aba *Preview* foi conferida — primeira camada,
      paredes finas, topo fechado?
- [ ] Se a peça mistura curvas e retas e vai ficar à vista, as camadas
      adaptativas foram consideradas?

Se todas as respostas forem "sim", fatie com confiança. Se alguma for
"não", volte na seção correspondente antes de imprimir — é mais barato
que reimprimir.

## 4.11 Erros comuns (e como evitar)

**"Baixei a camada para 0,08 mm e a peça ficou igual."**

Em paredes verticais e superfícies planas, a diferença entre 0,20 mm
e 0,08 mm é quase invisível — a camada fina só aparece nas curvas.
Se a sua peça é reta, você pagou o tempo extra sem ganhar nada.

**"Aumentei as paredes para 6 e a peça continua quebrando."**

Paredes resolvem fragilidade de casca, não fragilidade entre camadas.
Se a peça quebra sempre no mesmo lugar, entre duas camadas, o problema
é adesão entre camadas — ou orientação (Capítulo 5, seção 5.4). Mais
paredes não colam camadas.

**"Copiei os parâmetros de um vídeo e ficou pior."**

Os parâmetros de outra pessoa foram calibrados para a impressora, o
filamento e a peça dela. Use-os como ponto de partida, nunca como
verdade final.

**"Mudei cinco coisas e agora não sei o que deu certo."**

Volte ao perfil *Standard*, imprima uma peça de teste e recomece os
ajustes um a um (seção 4.9).

## 4.12 Glossário rápido do capítulo

- **Altura de camada (Layer height):** espessura de cada fatia da
  impressão. Controla acabamento e tempo.
- **Primeira camada (Initial layer height):** a camada em contato com
  a mesa. Mais grossa que as demais, para tolerar o nivelamento.
- **Largura de linha (Line width):** largura de cada linha de
  filamento depositada. Em torno de 0,42 mm para bico de 0,4 mm.
- **Parede (Wall loop):** cada contorno sólido ao redor da camada. O
  número de paredes define a espessura da casca.
- **Parede externa (Outer wall):** a linha mais de fora, a superfície
  visível. É impressa mais devagar.
- **Arachne:** gerador de paredes que varia a largura da linha para
  preencher exatamente a espessura da parede.
- **Topo e base (Top/Bottom shell):** as camadas sólidas que fecham a
  peça por cima e por baixo.
- **Pillowing:** defeito do topo fino — ondulações e furinhos porque
  o topo afundou sobre o preenchimento.
- **Monotonic:** padrão de topo/base em que as linhas seguem sempre a
  mesma direção. O mais uniforme.
- **Camadas adaptativas (Adaptive layer height):** altura de camada
  que varia ao longo da peça — fina nas curvas, grossa nas retas.
- **Costura (Seam):** o ponto onde cada camada começa e termina, que
  deixa uma pequena marca na lateral.
- **Efeito escada:** degraus visíveis em superfícies curvas, causados
  pelo empilhamento de camadas.

## 4.13 O que vem a seguir

Você já sabe controlar o acabamento: altura de camada, paredes, topo e
base. Mas uma peça bonita por fora pode ser fraca por dentro — e é
disso que trata o **Capítulo 5**: preenchimento, paredes como estrutura
e, principalmente, a orientação da peça na mesa — o ajuste que mais
muda a resistência de uma peça funcional, e que não custa um minuto a
mais de impressão.

---

# Capítulo 5 — Resistência: preenchimento, paredes e orientação da peça

> **Sobre os nomes dos menus:** como no capítulo anterior, os nomes de
> menus, botões e abas do programa aparecem em inglês, como eles vêm
> no Bambu Studio original — *Prepare*, *Preview*, *Slice*, *Strength*,
> *Quality* e assim por diante. Dependendo do idioma configurado no
> seu programa, eles podem aparecer traduzidos para o português. O
> lugar de cada configuração é o mesmo; só o rótulo muda.

No Capítulo 4, você aprendeu a deixar a peça bonita por fora. Neste
capítulo, o assunto é deixá-la forte por dentro — ou melhor, forte
onde precisa ser. Resistência em impressão 3D não é uma questão de
"encher tudo de filamento": é uma questão de colocar o material certo
no lugar certo. Uma peça com 100% de preenchimento e 2 paredes pode ser
mais fraca que a mesma peça com 20% de preenchimento e 5 paredes. E a
mesma peça, impressa deitada ou em pé, pode aguentar o dobro — ou a
metade — do esforço, sem mudar um grama de filamento.

Os três fatores que decidem a resistência de uma peça impressa são:
**o preenchimento** (a estrutura interna), **as paredes** (a casca) e
**a orientação** (a direção em que as camadas ficam em relação ao
esforço). Destes três, a orientação é o mais poderoso e o mais barato —
não custa tempo nem filamento, só um giro do modelo na mesa. O
preenchimento é o mais famoso e o mais superestimado. As paredes são
as mais subestimadas. Este capítulo coloca cada um no seu lugar.

Todos os ajustes deste capítulo ficam na aba *Strength* do perfil de
processo, na lateral da aba *Prepare* — com exceção da orientação, que
é feita nas ferramentas de mover e girar o modelo na mesa. Se você
ainda não sabe onde fica o perfil de processo, volte ao Capítulo 1,
seção 1.8. E, como no capítulo anterior, todos os valores aqui são
**faixas aproximadas**, para bico de 0,4 mm e filamentos comuns como
PLA e PETG. O valor exato que funciona na sua impressora, com o seu
filamento, pode variar um pouco — use as faixas como ponto de partida
e teste com peças reais.

## 5.1 Preenchimento: o que é, e o que a densidade muda

O preenchimento — *infill*, ou *sparse infill* no Bambu Studio — é a
estrutura interna da peça: o padrão geométrico que o fatiador desenha
dentro da casca de paredes, para sustentar o topo e dar corpo à peça
sem enchê-la de filamento. A densidade (*Infill density*) é a
porcentagem do volume interno ocupada por material: 0% significa peça
oca (só paredes, topo e base), 100% significa peça maciça.

O valor padrão do Bambu Studio é **15%**, e ele existe por um motivo:
para a imensa maioria das peças — decorativas, utilitários leves,
protótipos — 15% basta. O preenchimento, nessa faixa, serve
principalmente para sustentar o topo: sem ele, as camadas de topo
afundam nos vazios (o *pillowing* do Capítulo 4, seção 4.6). A
resistência que 15% acrescenta é modesta, mas suficiente para peças
que não sofrem esforço.

### O que muda quando a densidade sobe

A relação entre densidade e resistência **não é linear** — e esse é o
primeiro erro de quem está começando. Passar de 0% para 15% de
preenchimento dá um salto grande de rigidez: a peça deixa de ser uma
casca oca e ganha uma estrutura interna. Passar de 15% para 30% dá um
ganho visível, mas menor. Passar de 50% para 100% quase dobra o gasto
de filamento e o tempo, por um ganho de resistência pequeno — na
maioria dos casos, em torno de 10% a 20% a mais, e às vezes nada, porque
o ponto fraco da peça já não é o miolo, e sim a adesão entre as
camadas.

A regra prática é: **o preenchimento sustenta; as paredes resistem**.
O preenchimento distribui o esforço pelo volume da peça e impede que
as paredes afundem para dentro. As paredes, por serem linhas contínuas
de filamento, são o que realmente aguenta tração e flexão. Por isso,
quando uma peça precisa ser mais forte, o primeiro ajuste é quase
sempre aumentar as paredes (Capítulo 4, seção 4.5; e seção 5.3 deste
capítulo) — e só depois aumentar o preenchimento.

### Densidade recomendada por uso

- **0% — peça oca.** Só faz sentido em peças que são pura casca: um
  vaso, um tubo, uma peça decorativa. Atenção: com 0%, o topo precisa
  de mais camadas sólidas para não afundar — e peças ocas são frágeis
  a impacto, porque não há nada por dentro para absorver o choque.
- **10% a 15% — o padrão.** Peças decorativas, organizadores,
  protótipos, brinquedos. É onde o custo-benefício é melhor: pouco
  filamento, pouco tempo, resistência suficiente para o uso cotidiano.
- **20% a 30% — uso diário com esforço moderado.** Suportes,
  ganchos, peças manuseadas com frequência, caixas que levam peso.
  O ganho em relação a 15% é visível sem pesar muito no tempo.
- **40% a 60% — peças funcionais.** Peças que sofrem esforço real:
  suportes de monitor, peças de reposição, conectores, engrenagens
  sob carga. Nessa faixa, o preenchimento começa a ser parte
  importante da estrutura — e o padrão escolhido (seção 5.2) passa
  a fazer diferença.
- **80% a 100% — casos especiais.** Quase nunca é a resposta certa
  (seção 5.7 explica por quê). Reserve para peças muito pequenas e
  muito solicitadas, sem espaço para paredes suficientes, ou para
  peças que serão furadas ou rosqueadas depois de impressas.

> **Na prática:** se você está em dúvida entre 15% e 30%, escolha
> 20% e aumente uma parede. Na maioria das peças, essa combinação
> entrega mais resistência que 30% com 2 paredes — e gasta menos
> filamento.

[ILUSTRAÇÃO: corte transversal de uma peça na prévia do fatiador com preenchimento a 15%, 30% e 60%, mostrando como a estrutura interna fica mais densa]

## 5.2 Padrões de preenchimento: quando cada um é o certo

A densidade diz *quanto* material há por dentro; o padrão (*Infill
pattern*) diz *como* esse material está organizado. E a organização
importa: dois preenchimentos com a mesma densidade podem se comportar
de forma bem diferente, dependendo da direção do esforço. O Bambu
Studio oferece mais de uma dezena de padrões — mas na prática você vai
usar quatro ou cinco. Os demais são variações para casos específicos.

### Grid — o padrão de trabalho

O *Grid* (grade) é o padrão padrão do Bambu Studio: linhas retas
cruzadas em duas direções, formando quadrados. É rápido de imprimir,
porque o bico faz trajetos longos e retos, e é forte em compressão
vertical — o esforço "de cima para baixo", que é o mais comum em peças
apoiadas na mesa. Seu ponto fraco é a flexão lateral: como as linhas
se cruzam sempre nos mesmos ângulos, a peça resiste bem num sentido e
menos no outro. **Use grid como padrão para quase tudo.** Se você não
tem um motivo específico para outro padrão, fique no grid.

### Gyroid — o mais resistente em todas as direções

O *Gyroid* é um padrão de curvas contínuas e onduladas, sem linhas
retas. Ele é o mais isotrópico dos padrões comuns — isto é, resiste
quase igual em todas as direções — e o mais resistente a impactos,
porque as curvas distribuem o esforço em vez de concentrá-lo nos
cruzamentos. É o padrão recomendado para peças funcionais que sofrem
esforço em direções variadas: um suporte que é puxado, torcido e
apertado ao mesmo tempo. O preço é o tempo: o bico faz curvas o tempo
todo, mais devagar que as retas do grid, e a impressão fica em torno
de 10% a 20% mais lenta no preenchimento. **Use gyroid quando a peça
vai sofrer esforço real e você não sabe de que direção ele vem.**

### Honeycomb — forte, bonito e lento

O *Honeycomb* (colmeia) é o padrão de hexágonos inspirado nas
abelhas: muito resistente para o peso, especialmente em compressão, e
bonito quando a peça é translúcida. O problema é a velocidade — o bico
faz hexágonos pequenos o tempo todo, e a impressão fica visivelmente
mais lenta. Na prática, ele raramente entrega mais resistência que o
gyroid pelo mesmo tempo. **Use quando quiser o visual de colmeia; para
resistência, o gyroid costuma ser melhor.**

### Lightning — o mínimo para sustentar o topo

O *Lightning* (relâmpago) é um padrão diferente de todos os outros:
em vez de preencher o volume inteiro, ele desenha apenas as ramificações
necessárias para sustentar o topo da peça — como os galhos de uma
árvore crescendo para cima. O resultado é um preenchimento que usa
muito pouco filamento (o equivalente a 5% a 10% de densidade, mesmo
com a densidade configurada mais alta) e imprime muito rápido. A peça
fica leve e o topo sai bem sustentado — mas a resistência lateral é
quase nula. **Use lightning em peças decorativas grandes, em que o
único trabalho do preenchimento é segurar o topo.** Nunca use em peças
funcionais: por dentro, a peça é praticamente oca.

### Cubic, Triangles e os demais

- **Cubic:** cubos empilhados em três dimensões. Resiste bem em
  compressão e melhor que o grid em esforços laterais. É um bom
  meio-termo entre grid e gyroid, e imprime mais rápido que o gyroid.
- **Triangles:** triângulos que se repetem. Forte em compressão e em
  cisalhamento (esforço de "tesoura"), porque os triângulos não se
  deformam facilmente. Um pouco mais lento que o grid.
- **Concentric e Rectilinear:** linhas paralelas ou concêntricas.
  Rápidos, mas fracos — as linhas não se cruzam, então a estrutura
  não se sustenta sozinha. Servem para rascunhos rápidos.
- **Support cubic e Adaptive cubic:** variações do cubic em que a
  densidade varia ao longo da altura — mais densa onde há mais
  esforço (perto da base ou sob o topo) e mais leve no meio. Vale
  testar em peças grandes e altas.

### Tabela rápida de padrões

| Padrão | Velocidade | Resistência | Melhor uso |
|---|---|---|---|
| Grid | Rápido | Boa (vertical) | Padrão para quase tudo |
| Gyroid | Médio | Melhor (todas as direções) | Peças funcionais sob esforço |
| Honeycomb | Lento | Boa (compressão) | Visual de colmeia, compressão |
| Lightning | Muito rápido | Mínima | Peças decorativas grandes |
| Cubic | Médio | Boa | Meio-termo entre grid e gyroid |
| Triangles | Médio | Boa (cisalhamento) | Esforço lateral e de tesoura |
| Adaptive cubic | Médio | Boa onde importa | Peças grandes e altas |

> **Atenção:** nenhum padrão de preenchimento compensa uma orientação
> ruim (seção 5.4). Um gyroid a 40% numa peça impressa na direção
> errada continua mais fraco que um grid a 15% na direção certa.
> Escolha a orientação primeiro; o padrão vem depois.

## 5.3 Paredes: a principal fonte de resistência

O Capítulo 4 apresentou as paredes como questão de acabamento. Aqui,
elas aparecem no papel que realmente importa para peças funcionais:
**as paredes são a estrutura principal da peça**. Isso acontece por
um motivo físico simples: cada parede é uma linha contínua de
filamento, depositada sem interrupção ao redor da peça. O
preenchimento, por outro lado, é uma rede de linhas curtas que se
cruzam — e cada cruzamento é um ponto de fraqueza. Quando você dobra
uma peça impressa, o que resiste à dobra são as paredes externas
trabalhando em tração de um lado e compressão do outro, como as faces
de uma viga. O preenchimento só impede que essas faces afundem uma em
direção à outra.

Os números confirmam a intuição: numa peça típica, passar de 2 para
4 paredes aumenta a resistência à flexão em torno de 50% a 80%,
enquanto dobrar o preenchimento de 15% para 30% aumenta em torno de
10% a 20%. E o custo é parecido — as paredes extras gastam menos
filamento que o preenchimento extra numa peça grande, porque as
paredes só existem no contorno, e o preenchimento ocupa o volume
inteiro.

### A regra de ouro: paredes primeiro, preenchimento depois

Quando uma peça funcional quebra ou flexiona demais, a sequência de
ajustes é sempre esta:

1. **Aumente as paredes** — de 2 para 3, de 3 para 4, de 4 para 5.
   Cada parede a mais é o ajuste de resistência com melhor
   custo-benefício que existe no fatiador.
2. **Só então aumente o preenchimento** — de 15% para 25% ou 30%,
   de preferência com gyroid ou cubic.
3. **Se ainda não bastar, mude a orientação** (seção 5.4) ou o
   material (o Capítulo 7 trata dos filamentos) — ou redesenhe a
   peça com mais espessura.

Inverter a ordem — subir o preenchimento para 60% mantendo 2 paredes —
é o erro mais comum de quem está começando: a peça fica pesada, cara
e lenta, e continua quebrando no mesmo lugar, porque o ponto fraco era
a casca fina, não o miolo oco.

### Quantas paredes para cada uso

- **2 paredes:** decorativo e protótipos. Não é configuração de peça
  funcional — é configuração de peça que ninguém vai forçar.
- **3 paredes:** o mínimo para peças de uso diário que são manuseadas,
  encaixadas e desencaixadas com frequência.
- **4 paredes:** o ponto de partida para peças funcionais que sofrem
  esforço: suportes, ganchos, dobradiças, peças de reposição.
- **5 a 6 paredes:** peças pequenas e muito solicitadas, ou peças em
  que a parede é quase toda a peça — um tubo fino, um gancho, um
  encaixe de precisão. Nessa faixa, a peça pode ficar praticamente
  sólida só de paredes.
- **Acima de 6 paredes:** raramente vale a pena. O ganho por parede
  adicional fica pequeno, e o tempo cresce. Se 6 paredes não bastam,
  o problema provavelmente é a orientação ou o projeto da peça — não
  o número de paredes.

### Paredes e a espessura da peça

Com bico de 0,4 mm, cada parede tem em torno de 0,42 mm. Uma peça
com 4 paredes tem uma casca de em torno de 1,7 mm de cada lado. Se a
peça inteira tem só 3 mm de espessura, as paredes dos dois lados se
encontram no meio — e a peça sai praticamente sólida, não importa o
preenchimento configurado. Em peças finas, aumentar o preenchimento
não muda nada: não há volume interno para preencher. É por isso que
ganchos, presilhas e suportes finos respondem tão bem a mais paredes
e tão mal a mais preenchimento.

## 5.4 Orientação da peça e anisotropia: o ajuste grátis mais poderoso

Aqui está o conceito mais importante deste capítulo — e o que mais
economiza filamento, tempo e frustração. Uma peça impressa em 3D
**não tem a mesma resistência em todas as direções**. Ela é forte ao
longo das camadas e fraca entre as camadas. Esse comportamento tem
nome: **anisotropia**.

O motivo é físico: dentro de uma camada, o filamento é uma linha
contínua e fundida. Entre duas camadas, há apenas uma interface — uma
"cola" entre o filamento quente que acabou de sair do bico e a camada
já fria de baixo. Essa interface é sempre o ponto mais fraco da peça.
Na prática, uma peça de PLA pode ser de 30% a 50% mais fraca quando
puxada perpendicularmente às camadas do que quando puxada ao longo
delas. Em materiais como ABS e PETG, a diferença pode ser maior.

### O que isso significa na prática

Pegue um gancho impresso em pé: as camadas são horizontais, empilhadas
uma sobre a outra, e o esforço de puxar o gancho para baixo age
exatamente na direção que separa as camadas — a direção fraca. O mesmo
gancho impresso deitado tem as camadas na vertical, e o esforço age ao
longo das linhas de filamento — a direção forte. A diferença pode ser
o gancho quebrar com 5 kg ou aguentar 15 kg, com o mesmo filamento, o
mesmo preenchimento e as mesmas paredes. Só mudou a orientação.

A regra é simples de enunciar e exige prática para aplicar: **o
esforço principal deve agir ao longo das camadas, nunca atravessando
elas**. Ou, dito de outra forma: imagine a peça quebrando — ela vai
quebrar entre duas camadas. Oriente a peça de forma que a linha de
quebra não seja a linha do esforço.

### Como decidir a orientação

Antes de fatiar uma peça funcional, faça três perguntas:

1. **De onde vem o esforço?** Um gancho é puxado para baixo. Um
   suporte de prateleira é empurrado para baixo e para fora. Uma
   dobradiça é torcida. Identifique a direção principal do esforço.
2. **Onde a peça pode quebrar?** Procure a seção mais fina, o
   "pescoço" da peça — é ali que ela vai falhar. A linha de quebra
   passa entre duas camadas? Se sim, gire a peça.
3. **O que a orientação custa?** Girar a peça pode exigir suportes
   (Capítulo 6), aumentar o tempo ou piorar o acabamento de uma face
   visível. Pese o ganho de resistência contra esses custos — mas
   lembre-se de que, em peças funcionais, a resistência geralmente
   vale mais que o acabamento.

### Casos típicos

- **Peças longas e finas (barras, hastes, alavancas):** imprima
  deitadas, com o comprimento na horizontal. Em pé, a peça é uma
  pilha de camadas finas esperando para ser partida ao meio.
- **Peças com furo para parafuso:** o furo deve ficar com o eixo na
  horizontal (o parafuso entra de lado), para que o esforço do
  parafuso não separe as camadas ao redor do furo. Furo vertical —
  parafuso entrando de cima — concentra o esforço entre camadas.
- **Peças que vão ser apertadas (porcas, braçadeiras):** a força de
  aperto comprime as camadas umas contra as outras — e compressão
  entre camadas é o esforço que a impressão 3D aguenta melhor.
  Peças de aperto funcionam bem em quase qualquer orientação.
- **Peças com dobradiça:** o eixo da dobradiça deve ficar paralelo
  às camadas, nunca perpendicular a elas. Com o pino na vertical, as
  camadas atravessam o pino — e ele parte no primeiro uso.

> **Na prática:** antes de imprimir uma peça funcional, segure o
> modelo na tela e pergunte: "se eu puxar aqui, onde ela quebra?"
> Se a resposta for "entre duas camadas", gire o modelo. Esse teste
> de cinco segundos vale mais que qualquer tabela de preenchimento.

[ILUSTRAÇÃO: mesmo gancho impresso em duas orientações — em pé, com as camadas horizontais atravessando o pescoço do gancho, e deitado, com as camadas na vertical — e uma seta indicando a direção do esforço em cada caso]

## 5.5 Como orientar peças com esforço mecânico

A seção anterior deu a regra geral. Esta seção aplica a regra aos
quatro casos que mais aparecem no grupo Impressão 3D Brasil: parafusos,
ganchos, dobradiças e peças que sofrem flexão repetida. Em todos eles,
o princípio é o mesmo — o esforço ao longo das camadas — mas cada tipo
de peça tem suas armadilhas.

### Parafusos e furações

Um furo impresso para parafuso é um dos pontos mais delicados de uma
peça funcional, por dois motivos: o furo concentra o esforço ao redor
dele, e o parafuso, ao ser apertado, empurra as paredes do furo para
fora. As recomendações:

- **Imprima o furo com o eixo na horizontal** sempre que possível.
  O esforço do parafuso passa a agir ao longo das camadas, e as
  paredes ao redor do furo trabalham em conjunto.
- **Deixe material ao redor do furo.** A parede do furo deve ter pelo
  menos em torno de 3 mm a 4 mm de material sólido ao redor — menos
  que isso, e o parafuso rasga a peça ao ser apertado. Se o modelo
  não tem essa espessura, aumente as paredes na região (seção 5.8)
  ou redesenhe o modelo.
- **Furos pequenos saem menores que o modelo.** Um furo de 3 mm no
  modelo pode sair com 2,7 mm a 2,8 mm na peça, porque o filamento
  contrai e o bico arredonda as bordas. Para parafusos, modele o furo
  em torno de 0,2 mm a 0,3 mm maior que o parafuso — ou fure a peça
  depois, com uma broca, o que dá um acabamento mais preciso.
- **Roscas impressas funcionam — com limites.** Roscas grandes
  (acima de M8, mais ou menos) imprimem bem e aguentam uso leve.
  Roscas pequenas (M3, M4) saem frágeis e com folga. Para uso sério,
  a solução é o inserto metálico: um cilindro de latão com rosca
  interna, instalado a quente no furo impresso. É barato, fácil de
  instalar com um ferro de solda, e transforma uma peça impressa
  numa peça que aceita parafuso de verdade, apertado e desapertado
  muitas vezes.

### Ganchos

O gancho é o exemplo clássico de peça que quebra por orientação
errada — e também o mais fácil de corrigir. Imprima o gancho
**deitado**, com a abertura do gancho para cima e as camadas na
vertical. Assim, o peso pendurado puxa ao longo das linhas de
filamento, e o pescoço do gancho — a parte mais fina — trabalha em
tração ao longo da camada, não entre camadas. Use 4 a 5 paredes e
preenchimento em torno de 30% a 40% com gyroid. Um gancho impresso
assim, em PLA, aguenta tranquilamente alguns quilos. O mesmo gancho
em pé, com 2 paredes, quebra com menos de 1 kg.

Se o gancho precisa ser impresso em pé — porque faz parte de uma peça
maior que não pode ser girada — reforce o pescoço no modelo ou com um
modificador (seção 5.8).

### Dobradiças

A dobradiça impressa é uma peça de dois corpos ligados por um pino —
e o pino é o ponto crítico. As regras:

- **O eixo do pino deve ficar paralelo às camadas.** Se o pino fica
  na horizontal e as camadas são horizontais, o pino é uma pilha de
  discos empilhados — e parte no primeiro movimento. Gire a peça
  para que o pino fique na vertical (paralelo à direção de
  empilhamento das camadas) ou imprima o pino separado, deitado, e
  monte depois.
- **Deixe folga.** Uma dobradiça impressa precisa de folga entre o
  pino e o furo — em torno de 0,2 mm a 0,3 mm de cada lado — ou ela
  sai grudada e não gira.
- **Para uso frequente, prefira pino metálico.** Um pedaço de arame
  ou um parafuso no lugar do pino impresso dura muito mais.

### Peças que flexionam repetidamente (presilhas, travas, clips)

Presilhas e clips são peças que flexionam toda vez que são usadas —
e a flexão repetida é o pior inimigo da impressão 3D, porque cada
flexão abre um pouquinho a interface entre as camadas. As regras:

- **A direção da flexão deve ser paralela às camadas.** Uma presilha
  que flexiona para os lados deve ser impressa com as camadas na
  vertical, para que a flexão dobre as linhas de filamento em vez de
  separar as camadas.
- **Use material tenaz.** PLA é rígido e quebra com flexão repetida.
  PETG flexiona mais antes de quebrar e é a escolha usual para
  presilhas. TPU, quando a peça pode ser flexível, é ainda melhor.
- **Modele a presilha mais grossa na base e mais fina na ponta.**
  A flexão se concentra na base; é ali que precisa de material. Uma
  presilha com espessura uniforme quebra na base — uma com a base
  reforçada dura muito mais.

## 5.6 Espessura mínima para peças funcionais

Uma peça funcional precisa de uma espessura mínima para ter onde
colocar paredes e preenchimento. Abaixo dessa espessura, não há
ajuste de fatiador que salve — o problema está no modelo.

A conta é simples: com bico de 0,4 mm, cada parede tem em torno de
0,42 mm. Uma parede de peça com 2 paredes de cada lado tem em torno
de 1,7 mm de material sólido (0,84 mm de cada lado) e o resto é
preenchimento. As espessuras mínimas práticas são:

| Parte da peça | Espessura mínima | Recomendado |
|---|---|---|
| Parede de peça decorativa | ~0,8 mm (2 linhas) | 1,2 mm |
| Parede de peça de uso diário | ~1,2 mm | 1,6–2,0 mm |
| Parede de peça funcional | ~2,0 mm | 2,4–3,2 mm |
| Base que recebe parafuso | ~3,0 mm | 4,0–5,0 mm |
| Pescoço de gancho ou presilha | ~3,0 mm | 4,0–6,0 mm |
| Pino de dobradiça | ~4,0 mm de diâmetro | 5,0–6,0 mm |

Se você modela suas próprias peças, desenhe já com essas espessuras —
é mais fácil engrossar no modelo do que tentar compensar no fatiador.
Se baixou um modelo com paredes finas demais, as opções são: escalar
a peça (o que engrossa tudo proporcionalmente), engrossar a parede na
modelagem, ou aceitar que a peça é decorativa e não funcional.

> **Atenção:** espessura mínima não é espessura ideal. Uma parede de
> 2,0 mm aguenta uso funcional — mas uma parede de 3,2 mm aguenta o
> mesmo uso com uma margem de segurança muito maior, por um custo
> pequeno de filamento. Em peças funcionais, prefira sobrar a faltar.

## 5.7 Quando usar 100% de preenchimento — e quando é desperdício

A intuição diz que uma peça maciça é a peça mais forte possível. A
intuição está quase certa — e o "quase" custa caro. Uma peça com 100%
de preenchimento é, de fato, mais resistente que a mesma peça com 30%
ou 50%. Mas o ganho é pequeno comparado ao custo: 100% de
preenchimento usa em torno de 3 a 5 vezes mais filamento que 20%,
leva muito mais tempo, e o ganho de resistência fica em torno de 10%
a 30% — porque, como vimos na seção 5.3, o que limita a resistência
geralmente não é o miolo, e sim as paredes e a adesão entre camadas.
Uma peça maciça com 2 paredes continua quebrando na casca.

Há um segundo problema, menos conhecido: peças com 100% de
preenchimento **sofrem mais com empenamento e tensões internas**. Cada
camada maciça contrai ao esfriar e puxa as camadas de baixo — e, com
muito material, essa força acumulada empena a peça, levanta os cantos
da mesa e pode até trincar a peça depois de pronta. É por isso que
peças grandes com 100% de preenchimento às vezes saem piores que as
mesmas peças com 40%.

### Quando 100% vale a pena

- **Peças muito pequenas e muito solicitadas.** Um conector, um
  encaixe de precisão, uma pecinha que vai ser apertada com força —
  peças em que não há espaço físico para 4 ou 5 paredes, e o
  preenchimento é a única estrutura que cabe.
- **Peças que serão furadas ou rosqueadas depois.** A broca ou o
  macho de rosca precisa de material maciço onde vai passar — com
  preenchimento parcial, a ferramenta encontra vazios.
- **Peças que precisam de peso.** Um peso de porta ou um contrapeso:
  aqui o objetivo nem é resistência — é massa.
- **Peças que vão ser lixadas ou cortadas.** O acabamento remove
  material da superfície; com preenchimento parcial, o lixamento pode
  abrir os vazios internos.

### Quando 100% é desperdício

- **Peças grandes.** O custo de filamento e tempo explode, e o ganho
  é mínimo. Uma peça grande com 40% de gyroid e 4 paredes é mais
  resistente, na prática, que a mesma peça com 100% e 2 paredes — e
  usa menos da metade do filamento.
- **Peças decorativas.** Não há esforço para resistir; 100% só gasta
  filamento.
- **Peças que quebram entre camadas.** Se o modo de falha é a
  separação entre camadas, mais preenchimento não ajuda em nada — o
  que ajuda é a orientação (seção 5.4) e, em menor grau, a temperatura
  e a altura de camada (Capítulo 4).

> **Regra prática:** antes de subir para 100%, pergunte: "o que vai
> falhar primeiro nesta peça — o miolo ou a casca?" Se a resposta for
> a casca (o que acontece na maioria dos casos), aumente as paredes
> e deixe o preenchimento em 30% a 40%. Só vá para 100% quando a
> resposta for claramente o miolo.

## 5.8 Reforços localizados: mais paredes só onde precisa

Nem toda a peça precisa da mesma resistência. Um suporte de monitor,
por exemplo, precisa ser forte na base (onde é parafusado) e no braço
(onde sustenta o peso), mas a parte decorativa do meio pode ser leve.
Imprimir a peça inteira com 5 paredes e 40% de preenchimento resolve
a resistência — e desperdiça filamento e tempo nas partes que não
precisam.

A solução são os **reforços localizados**: dizer ao fatiador que só
uma parte da peça recebe mais paredes ou mais preenchimento. O Bambu
Studio oferece duas ferramentas para isso.

### Modificadores (Modifier)

Um modificador é um volume — um cubo, um cilindro ou qualquer forma —
que você coloca sobre a peça, e tudo o que estiver dentro desse volume
usa configurações diferentes do resto. O fluxo é:

1. Clique com o botão direito sobre o modelo e escolha *Add Modifier*
   (ou use o menu de modificadores na barra de ferramentas).
2. Escolha a forma — *Cube*, *Cylinder* ou outra — e posicione o
   volume sobre a região que precisa de reforço, ajustando o tamanho
   com as ferramentas de mover e escalar.
3. Com o modificador selecionado, mude os parâmetros dele: mais
   paredes (*Wall loops*), mais preenchimento (*Infill density*), ou
   outro padrão de preenchimento.
4. Fatie e confira na aba *Preview*: a região do modificador deve
   aparecer com a estrutura reforçada, e o resto da peça, normal.

O caso clássico é a base de um suporte que será parafusada: um
modificador em forma de cubo cobrindo só a base, com 5 paredes e 40%
de preenchimento, enquanto o resto da peça fica com 3 paredes e 15%.
O resultado é uma peça forte onde importa, leve onde não importa — e
com um tempo de impressão bem menor que o da peça toda reforçada.

### Altura de camada e paredes por faixa de altura (Height range modifier)

Uma variação do mesmo conceito é o modificador por faixa de altura:
em vez de um volume 3D, você define uma faixa de altura (por exemplo,
de 0 mm a 10 mm) e aplica configurações diferentes só naquela faixa.
É útil quando o reforço é uma camada horizontal da peça — a base, por
exemplo, ou a região onde um furo atravessa a peça. A lógica é a
mesma do modificador comum; muda só a forma de selecionar a região.

### Quando o reforço localizado não basta

Os modificadores resolvem a resistência local, mas não um projeto
fraco. Se a peça quebra sempre no mesmo lugar mesmo com o reforço, o
problema pode ser o projeto: a seção é fina demais, o esforço está na
direção errada, ou o material não é o adequado. A solução é redesenhar
— engrossar a seção crítica, mudar a orientação ou adicionar um filete
(um arredondamento) no canto onde a trinca começa. Um filete de 1 mm
a 2 mm num canto interno distribui o esforço e pode dobrar a vida útil
da peça: cantos vivos concentram o esforço e são onde as trincas nascem.

[ILUSTRAÇÃO: captura da aba Preview mostrando um suporte com um modificador em forma de cubo sobre a base, com a região reforçada visível em cor diferente do resto da peça]

## 5.9 Exemplos comparativos: a mesma peça, três configurações

Para fechar o capítulo, vamos comparar a mesma peça — um suporte de
prateleira em L, com cerca de 80 mm de altura, impresso em PLA, bico
de 0,4 mm e camada de 0,20 mm — em três configurações diferentes. Os
números de tempo e peso são aproximados e servem para comparação: o
que importa é a ordem de grandeza e a direção das diferenças, não o
valor exato, que varia com o modelo e a impressora.

### Configuração A — leve e rápida (padrão)

- **Paredes:** 2 · **Preenchimento:** 15% grid · **Topo/base:** 4/3
- **Orientação:** em pé, como o modelo veio
- **Tempo:** em torno de 1 h 30 min · **Peso:** em torno de 35 g
- **Comportamento:** aguenta livros leves e objetos decorativos.
  Flexiona com carga moderada e quebra com facilidade se puxado para
  fora — a casca fina e as camadas atravessando o braço do L são o
  ponto fraco.
- **Use para:** protótipo, teste de encaixe, prateleira decorativa
  com carga leve.

### Configuração B — uso diário (recomendada)

- **Paredes:** 4 · **Preenchimento:** 25% gyroid · **Topo/base:** 5/4
- **Orientação:** deitado, com o braço do L na horizontal
- **Tempo:** em torno de 2 h 15 min · **Peso:** em torno de 55 g
- **Comportamento:** aguenta livros e objetos de uso diário sem
  flexionar. A orientação deitada coloca o esforço ao longo das
  camadas, as 4 paredes dão rigidez ao braço, e o gyroid distribui o
  esforço. É o melhor custo-benefício: em torno de 50% mais tempo
  que a configuração A, para uma resistência várias vezes maior.
- **Use para:** prateleira de uso real, suporte de objetos do dia a
  dia, peças funcionais em geral.

### Configuração C — máxima resistência (força bruta)

- **Paredes:** 5 · **Preenchimento:** 60% gyroid · **Topo/base:** 6/5
- **Orientação:** deitado, com o braço do L na horizontal
- **Tempo:** em torno de 3 h 30 min · **Peso:** em torno de 95 g
- **Comportamento:** aguenta cargas pesadas e impactos moderados. A
  diferença em relação à configuração B é real, mas modesta — em
  torno de 20% a 30% a mais de resistência, por mais que o dobro do
  tempo e quase o dobro do peso.
- **Use para:** peças que sustentam peso de verdade, suportes de
  equipamentos, peças de reposição sob carga.

### O que os três exemplos ensinam

- **A orientação vale mais que o preenchimento.** A diferença entre
  A e B vem tanto da orientação quanto das paredes — e a orientação
  não custou um minuto a mais. Se a configuração B fosse impressa em
  pé, como a A, ela seria bem mais fraca, mesmo com 4 paredes e
  gyroid.
- **O salto de A para B é maior que o salto de B para C.** Dobrar o
  preenchimento de 25% para 60% e subir uma parede dá um ganho
  pequeno, por um custo grande. É a lei dos retornos decrescentes
  da seção 5.1, na prática.
- **A configuração certa depende do uso, não da peça.** O mesmo
  suporte, para três usos diferentes, pede três configurações
  diferentes. Pergunte sempre: o que essa peça vai aguentar, e por
  quanto tempo?

## 5.10 Checklist de resistência antes de imprimir

Antes de fatiar uma peça funcional, passe por esta lista:

- [ ] Qual é o esforço principal — e em que direção ele age?
- [ ] A orientação coloca o esforço ao longo das camadas, não
      atravessando elas?
- [ ] A peça tem paredes suficientes para o uso — 3 para uso diário,
      4 ou mais para esforço real?
- [ ] O preenchimento combina com o uso — 15% decorativo, 20% a 30%
      uso diário, 40% a 60% funcional?
- [ ] O padrão de preenchimento é o certo — grid para o geral, gyroid
      para esforço em várias direções, lightning só para decorativo?
- [ ] As regiões críticas (furos, pescoços, bases) têm material
      suficiente ao redor — em torno de 3 mm a 4 mm no mínimo?
- [ ] Se só uma parte precisa de reforço, um modificador foi usado
      em vez de reforçar a peça inteira?
- [ ] A prévia na aba *Preview* foi conferida — paredes, furos e
      regiões de reforço?
- [ ] O material é o adequado para o esforço — PLA para peças rígidas
      e sem impacto, PETG para flexão e uso externo (Capítulo 7)?

Se todas as respostas forem "sim", fatie com confiança. Se alguma
for "não", volte na seção correspondente — é mais barato que
reimprimir uma peça quebrada.

## 5.11 Erros comuns (e como evitar)

**"Subi o preenchimento para 80% e a peça continua quebrando."**

O ponto fraco quase nunca é o miolo. Volte à sequência da seção 5.3:
paredes primeiro, preenchimento depois, orientação sempre. Uma peça
com 80% de preenchimento e 2 paredes quebra na casca — e a casca
continua com 2 paredes.

**"Imprimi o gancho em pé porque era mais rápido, e ele quebrou."**

Em pé, o esforço atravessa as camadas — a direção fraca. O tempo
economizado na impressão foi pago com a peça quebrada. Gire o modelo
(seção 5.4): a orientação é grátis, e a resistência que ela dá não
se compra com filamento.

**"A presilha quebrou na base depois de uma semana de uso."**

Flexão repetida é o pior esforço para a impressão 3D. Confira a
orientação (a flexão deve ser paralela às camadas), o material (PLA
quebra com flexão repetida; PETG aguenta mais) e o projeto (a base
da presilha precisa ser mais grossa que a ponta).

**"O parafuso rasgou o furo ao apertar."**

Faltou material ao redor do furo (seção 5.5): menos de 3 mm a 4 mm
não segura o aperto. Reforce a região com um modificador ou
redesenhe o modelo — e considere um inserto metálico.

## 5.12 Glossário rápido do capítulo

- **Preenchimento (Infill / Sparse infill):** a estrutura interna da
  peça, definida em densidade (porcentagem) e padrão.
- **Densidade (Infill density):** a porcentagem do volume interno
  ocupada por material. Padrão: 15%.
- **Grid:** padrão de preenchimento em grade de linhas cruzadas.
  Rápido e forte em compressão vertical.
- **Gyroid:** padrão de curvas contínuas, resistente quase igual em
  todas as direções. O melhor para peças funcionais.
- **Honeycomb:** padrão de hexágonos (colmeia). Forte em compressão,
  lento de imprimir.
- **Lightning:** padrão que só sustenta o topo, com o mínimo de
  material. Só para peças decorativas.
- **Anisotropia:** a peça é mais forte ao longo das camadas e mais
  fraca entre elas.
- **Modificador (Modifier):** um volume colocado sobre a peça para
  aplicar configurações diferentes só naquela região.
- **Inserto metálico:** cilindro de latão com rosca interna,
  instalado a quente, para parafusos em peças impressas.
- **Filete:** arredondamento num canto interno, que distribui o
  esforço e evita trincas.

## 5.13 O que vem a seguir

Você já sabe deixar a peça bonita (Capítulo 4) e forte (este
capítulo). Mas há peças que não podem ser impressas de uma vez: partes
que ficam no ar, balanços e detalhes que desafiam a gravidade. É disso
que trata o **Capítulo 6**: suportes — quando usar, qual tipo escolher
e como remover sem estragar a peça.

---

# Capítulo 6 — Suportes: normal, árvore e orgânico — quando usar cada um

> **Uma nota sobre os nomes:** neste capítulo, os menus, botões e abas do
> programa aparecem em inglês, exatamente como vêm no Bambu Studio
> (*Support*, *Tree*, *Normal*, *Organic*, *Speed* e assim por diante).
> Se o seu Bambu Studio estiver configurado em português, esses nomes
> podem aparecer traduzidos — a posição na tela e o funcionamento são os
> mesmos.

Toda peça impressa em 3D é construída camada por camada, de baixo para
cima. Isso cria uma limitação física que nenhum fatiador consegue
ignorar: o plástico derretido precisa de alguma coisa embaixo dele para
se apoiar enquanto esfria. Quando uma parte da peça avança para o lado
sem nada embaixo — um braço estendido, o teto de uma cavidade, a barriga
de uma esfera — o filamento é depositado no ar. E filamento no ar cai,
deforma ou vira uma bagunça de fios soltos.

É para isso que existem os suportes: estruturas temporárias, impressas
junto com a peça, que sustentam essas partes durante a impressão e são
removidas depois. Eles são o recurso mais mal compreendido do Bambu
Studio — e também um dos que mais fazem diferença entre uma peça bonita
e uma peça cheia de marcas, com tempo e filamento desperdiçados.

## 6.1 Por que suportes existem: o ângulo de balanço

Imagine empilhar tijolos. Se cada tijolo fica exatamente sobre o de
baixo, a parede sobe reta. Se cada tijolo avança um pouquinho para o
lado, a parede inclina — e até certo ponto isso funciona, porque cada
tijolo ainda está apoiado em boa parte sobre o anterior. Mas se o avanço
for grande demais, o tijolo cai.

Com filamento derretido acontece a mesma coisa, em escala milimétrica.
Cada camada nova precisa estar apoiada em pelo menos parte da camada de
baixo. Quando a parede da peça inclina para fora, cada camada avança um
pouco em relação à anterior — e isso tem limite.

### A regra dos 45° (mais ou menos)

A regra prática mais conhecida da impressão 3D é a do ângulo de 45°:
paredes inclinadas até cerca de 45° em relação à vertical costumam
imprimir bem sem suporte, porque cada camada ainda se apoia em mais da
metade da camada anterior. Acima disso, o balanço — em inglês,
*overhang* — fica grande demais e o filamento começa a ceder.

Na prática, o limite real varia entre 45° e 60°, dependendo de
vários fatores: com camadas finas (em torno de 0,12 mm), cada avanço
lateral é menor, então a peça aguenta inclinações maiores; o PLA
esfria rápido e segura bem o balanço, enquanto o PETG fica mole por
mais tempo e cede mais; e ventilação forte ajuda o filamento a
endurecer antes de ceder.

Ou seja: 45° não é uma lei da física, é uma referência segura. Entre
45° e 60°, vale testar com a sua impressora e o seu filamento — muita
gente imprime paredes a 55° sem suporte nenhum e sem problema. Acima de
60°, quase sempre é preciso suporte, a não ser em balanços muito curtos.

### O que é um balanço, na prática

Nem todo avanço lateral é um problema. Há três situações bem diferentes:

- **Parede inclinada:** a superfície avança aos poucos, camada por
  camada. Até o limite do ângulo, imprime sem suporte.
- **Ponte (bridge):** o filamento atravessa um vão entre dois pontos
  de apoio, como uma ponte. Pontes curtas — até cerca de 10 a 20 mm,
  dependendo do material — imprimem bem sem suporte, porque o filamento
  é esticado entre os dois apoios e esfria no ar. Pontes longas caem no
  meio e precisam de suporte embaixo.
- **Ilha flutuante:** uma parte da peça que começa no ar, sem nenhuma
  ligação com o resto nas camadas de baixo. É o caso mais grave: sem
  suporte, o filamento é depositado sobre o nada e a impressão falha
  logo no começo. O teto de uma cavidade fechada, o queixo de uma
  miniatura, a ponta de um braço estendido — tudo isso é ilha
  flutuante.

O Bambu Studio detecta essas situações quando você ativa o suporte e
mostra, na prévia, exatamente onde ele vai colocar material de apoio.
A aba *Preview* é a sua melhor amiga aqui: antes de imprimir, olhe as
camadas e procure partes da peça flutuando sem nada embaixo.

> **Dica:** nem toda marca de suporte é defeito de configuração. Uma
> superfície que ficou apoiada sobre suporte nunca fica tão lisa quanto
> uma superfície impressa sobre a mesa ou sobre a própria peça. Aceitar
> isso muda a estratégia: às vezes vale girar a peça para que a face
> mais visível fique para cima (sem suporte) e a face escondida fique
> para baixo (com suporte).

## 6.2 Suporte normal: o clássico, para bases planas

O suporte *Normal* — chamado de *Grid* em alguns fatiadores e
identificado no Bambu Studio pela opção *Normal (auto)* ou *Normal
(manual)* — é o tipo mais antigo e mais previsível. Ele constrói uma
espécie de andaime: colunas verticais com um padrão interno em grade
(*grid*) ou em linhas (*lines*), subindo da mesa (ou da própria peça)
até a superfície que precisa de apoio.

### Quando usar

O suporte normal brilha quando a área a sustentar é grande e plana,
como:

- o teto de uma caixa ou de um compartimento interno;
- a base plana de uma peça que foi girada e ficou flutuando;
- superfícies horizontais extensas que precisam de apoio uniforme;
- peças técnicas, onde a precisão do apoio importa mais que o
  acabamento — porque o suporte normal sustenta a superfície inteira,
  sem deixar pontos sem apoio.

Ele também é a escolha certa quando a peça é pesada ou alta: como as
colunas são retas e o padrão interno é denso e regular, o suporte
normal aguenta peso sem entortar — coisa que um suporte fino em árvore
pode não conseguir.

### Prós

- **Apoio uniforme:** a grade cobre toda a área sustentada, então a
  superfície apoiada sai mais plana e regular.
- **Estabilidade:** colunas retas e padrão em grade aguentam peças
  altas e pesadas sem balançar durante a impressão.
- **Previsível:** o que você vê na prévia é o que vai sair.

### Contras

- **Marca na peça:** o suporte normal deixa a marca mais visível dos
  três tipos — a superfície apoiada fica rugosa, com o desenho da
  grade impresso nela.
- **Gasto de material e tempo:** como ele preenche a área inteira com
  colunas e grade, consome mais filamento que o suporte em árvore na
  maioria dos casos.
- **Remoção trabalhosa:** em áreas grandes, o suporte gruda em muitos
  pontos ao mesmo tempo, e o risco de arrancar um pedaço da peça
  junto é maior.

### O padrão da grade (Support pattern)

Para a maioria das peças, *Grid* com densidade moderada resolve. Mude
para *Snug* quando o suporte estiver marcando áreas vizinhas à
superfície apoiada, e para *Lines* quando a prioridade for remover o
suporte com facilidade e a área não for muito grande.

[ILUSTRAÇÃO: captura da aba Preview mostrando o mesmo modelo fatiado com suporte Normal, com a grade visível embaixo de uma superfície plana, e a legenda indicando a área apoiada]

## 6.3 Suporte em árvore: menos material, remoção fácil

O suporte em árvore — *Tree* no Bambu Studio — é o tipo que mais
mudou a vida de quem imprime miniaturas, estátuas e peças orgânicas.
Em vez de construir um andaime que preenche toda a área, ele ergue um
tronco fino a partir da mesa (ou da peça) e vai ramificando até tocar a
superfície a sustentar em poucos pontos, como os galhos de uma árvore.

### Quando é melhor que o normal

O suporte em árvore é a melhor escolha quando:

- **a peça é orgânica ou arredondada:** miniaturas, bustos, estátuas,
  personagens, peças com curvas — superfícies que não são planas e
  onde o suporte normal marcaria uma área enorme;
- **o apoio é pontual:** um queixo, a ponta de um braço, a orelha de
  um animal — pontos pequenos que precisam de apoio, mas não de uma
  grade inteira embaixo;
- **a remoção precisa ser fácil:** os galhos tocam a peça em poucos
  pontos, então o suporte costuma sair com um puxão, quase sem
  ferramenta;
- **o suporte precisa contornar a peça:** os galhos podem se curvar
  e passar por fora de partes da peça que já foram impressas, sem
  tocar nelas — algo que o suporte normal, sempre vertical, não faz.

Na prática, para a maioria das peças decorativas e miniaturas, o
suporte em árvore é o ponto de partida. Para peças técnicas com bases
planas grandes, o normal ainda ganha.

### Como ele economiza material

A economia vem da geometria. O suporte normal preenche o volume inteiro
embaixo da área sustentada; o suporte em árvore preenche só o caminho
do tronco até os pontos de contato. Em peças com balanços pequenos e
espalhados, a diferença de filamento pode passar de 50% — e o tempo de
impressão acompanha, porque há menos material para depositar.

Há um porém: se a área a sustentar for muito grande e plana, os galhos
precisam se multiplicar tanto que a economia some — e a superfície
apoiada fica com pontos sem apoio entre um galho e outro, o que deixa
a face ondulada. É por isso que o suporte em árvore não substitui o
normal em tudo: ele é ótimo para pontos, ruim para lajes.

### Prós e contras

**Prós:** gasta menos filamento e imprime mais rápido na maioria das
peças orgânicas; sai com muito mais facilidade, porque os pontos de
contato são poucos e pequenos; deixa menos marca na peça; e contorna
partes da peça sem encostar nelas.

**Contras:** sustenta mal superfícies planas e grandes — a face
apoiada pode ficar ondulada entre os galhos; troncos muito altos e
finos podem balançar ou vibrar durante a impressão; e em peças
pesadas, um único tronco pode não aguentar o peso e entortar — nesse
caso, aumente a espessura do tronco ou volte ao suporte normal.

### Ajustes que importam no suporte em árvore

Dois ajustes fazem a maior diferença: o diâmetro do tronco (troncos
mais grossos são mais estáveis, mas gastam mais material) e o ângulo
dos galhos (o padrão do Bambu Studio, em torno de 40° a 50°, funciona
para a maioria dos casos). Para peças pequenas, o valor padrão de
tronco (em torno de 2 a 3 mm de diâmetro) costuma bastar; para peças
altas, aumente um pouco.

> **Cuidado com tronco na peça:** por padrão, o suporte em árvore
> pode nascer sobre a própria peça, não só sobre a mesa. Isso é útil
> quando não há mesa embaixo do ponto de apoio, mas deixa marca no
> lugar onde o tronco nasceu. Se a peça tem uma face bonita que seria
> atingida, ative a opção de suportes só a partir da mesa (*Support
> on build plate only*) e confira na prévia se todos os pontos
> continuam apoiados — se algum ficar sem apoio, é melhor aceitar o
> tronco na peça do que imprimir no ar.

## 6.4 Suporte orgânico: o árvore mais fino e preciso

O suporte *Organic* — também chamado de *Tree Slim* em outros
fatiadores — é uma evolução do suporte em árvore. A ideia é a mesma
(tronco que ramifica até os pontos de apoio), mas a execução é
diferente: os galhos são mais finos, mais numerosos e se ramificam mais
perto da superfície, tocando a peça em pontos ainda menores e mais
distribuídos.

### Diferenças para o suporte em árvore

- **Pontos de contato menores:** onde o *Tree* toca a peça com um
  galho de alguns milímetros, o *Organic* toca com pontas finas, quase
  como agulhas. A marca deixada na peça é menor e mais fácil de
  lixar.
- **Mais ramificações:** em vez de poucos galhos grossos, o orgânico
  cria muitos galhinhos finos. Isso distribui o apoio por mais pontos
  da superfície — a face apoiada fica menos ondulada que no *Tree*
  comum.
- **Menos material ainda:** galhos finos significam menos filamento.
  Em miniaturas, a economia em relação ao *Tree* pode ser visível no
  tempo estimado.
- **Remoção ainda mais fácil:** os pontos de contato finos se rompem
  com pouca força. Em muitos casos, o suporte orgânico sai com os
  dedos, sem ferramenta.

### Quando usar cada um

Pense assim:

- **Normal:** base plana e grande, peça técnica, peso alto.
- **Tree:** peça orgânica de tamanho médio, pontos de apoio
  espaçados, quando você quer equilíbrio entre estabilidade e
  remoção fácil.
- **Organic:** miniaturas, detalhes pequenos, peças onde o acabamento
  da superfície apoiada é o mais importante e a remoção precisa ser a
  mais suave possível.

Na dúvida entre *Tree* e *Organic*, comece pelo *Organic* em peças
pequenas e detalhadas — é o padrão recomendado pela Bambu Lab para
miniaturas — e use o *Tree* quando a peça for maior ou mais pesada e
você desconfiar que os galhos finos não vão aguentar.

### Limites do orgânico

O suporte orgânico tem dois limites que vale conhecer. Primeiro,
galhos muito finos são frágeis: em peças altas, eles podem vibrar e
até quebrar no meio da impressão — e aí o ponto que eles sustentavam
fica sem apoio. Se isso acontecer, aumente a espessura dos galhos ou
troque para o *Tree*. Segundo, ele não foi feito para superfícies
planas grandes: assim como o *Tree*, ele deixa a face apoiada
ondulada quando a área é extensa.

[ILUSTRAÇÃO: captura da aba Preview com o mesmo modelo fatiado três vezes lado a lado — suporte Normal, Tree e Organic — para comparar a quantidade de material e os pontos de contato]

## 6.5 Distância Z e densidade: o equilíbrio entre sustentar e soltar

De todos os ajustes de suporte, dois decidem se a sua experiência vai
ser "saiu com um puxão" ou "tive que lixar por meia hora": a distância
Z do suporte (*Support Z distance*) e a densidade do suporte
(*Support density*).

### Distância Z: o vão entre o suporte e a peça

A distância Z é o espaço vazio deixado entre o topo do suporte e a
primeira camada da peça que ele sustenta. Esse vão existe por um motivo
simples: se o suporte grudasse totalmente na peça, viraria parte dela
— seria impossível remover sem cortar. O vão permite que a camada da
peça se apoie sobre o suporte sem se fundir com ele.

- **Vão pequeno demais (em torno de 0,05 a 0,1 mm):** a peça gruda
  no suporte. A superfície apoiada fica mais lisa e mais bem
  sustentada, mas a remoção vira luta — e o risco de arrancar pedaços
  da peça junto é alto. Vale a pena só quando o acabamento da face
  apoiada é crítico e você aceita trabalhar na remoção.
- **Vão padrão (em torno de 0,15 a 0,2 mm):** o equilíbrio usual. A
  camada da peça se apoia bem, com uma leve cedência, e o suporte
  sai com força moderada. É o ponto de partida para quase tudo.
- **Vão grande demais (em torno de 0,3 mm ou mais):** o suporte sai
  com muita facilidade — mas a camada da peça praticamente não tem
  apoio: ela cede no vão, fica flácida e a superfície apoiada sai
  ondulada, com fios soltos. É o clássico "o suporte não serviu para
  nada".

O valor ideal depende da altura de camada: em geral, a distância Z
fica em torno de uma altura de camada (por exemplo, cerca de 0,2 mm
quando se imprime com camada de 0,2 mm). Com camadas mais finas, o vão
pode ser um pouco menor; com camadas grossas, um pouco maior.

> **Regra de bolso:** se o suporte está saindo fácil demais e a
> superfície apoiada está feia, diminua a distância Z. Se a superfície
> está bonita mas o suporte não sai nem com alicate, aumente a
> distância Z. Mude de 0,05 mm por vez — é um ajuste sensível.

### Densidade do suporte: quanto material de apoio

A densidade (*Support density*) é a porcentagem de preenchimento do
suporte — quanto material existe dentro da estrutura de apoio. Ela
funciona como o preenchimento da peça, mas para o suporte:

- **Densidade baixa (em torno de 10% a 15%):** menos material, menos
  tempo, remoção mais fácil. Funciona bem para balanços leves e peças
  pequenas.
- **Densidade média (em torno de 15% a 25%):** o padrão para a
  maioria das peças. Sustenta bem sem gastar material demais.
- **Densidade alta (em torno de 30% ou mais):** apoio firme para
  superfícies pesadas ou planas, onde qualquer cedência aparece no
  acabamento. Custa mais material e mais tempo, e a remoção fica mais
  difícil.

Na prática, aumentar a densidade além de cerca de 25% raramente melhora
o acabamento — o que melhora é a interface do suporte, assunto da
próxima seção. Se a superfície apoiada está ruim, antes de subir a
densidade, confira a distância Z e a interface.

## 6.6 Interface do suporte: o que define a qualidade da superfície

Se a distância Z é o vão, a interface do suporte (*Support interface*)
é o teto: as últimas camadas do suporte, imediatamente abaixo da peça,
impressas com um padrão mais fechado e denso que o resto da estrutura.
É ela — não a grade interna — que a peça realmente "sente" embaixo de
si. Por isso, a interface é o ajuste que mais influencia a qualidade
da superfície apoiada.

### Como funciona

Pense no suporte como uma casa em construção: a grade interna é a
estrutura, e a interface é o telhado. Sem telhado, a camada da peça é
depositada sobre os vãos da grade — ela cede nos buracos e fica com o
desenho da grade marcado. Com uma interface bem feita, a camada da peça
encontra uma superfície quase contínua para se apoiar, e o acabamento
melhora muito.

Os ajustes principais da interface são:

- **Espessura da interface:** quantas camadas fechadas existem no
  topo do suporte. Em geral, entre 2 e 4 camadas (em torno de 0,4 a
  0,8 mm de espessura total) já fazem diferença visível. Mais que
  isso, o ganho é pequeno e a remoção fica mais difícil.
- **Densidade da interface:** a interface é impressa com densidade
  alta — em torno de 80% a 100% — justamente para formar uma
  superfície quase sólida.

### O equilíbrio certo

A interface é um compromisso. Uma interface grossa e densa sustenta
melhor e deixa a superfície mais lisa — mas gruda mais e é mais
difícil de remover. Uma interface fina e aberta sai fácil — mas deixa
a superfície ondulada.

Um ponto de partida que funciona para a maioria das peças em PLA:

- interface com 2 a 3 camadas;
- densidade da interface em torno de 90% a 100%;
- distância Z em torno de 0,15 a 0,2 mm.

Se a face apoiada é a parte mais visível da peça, aumente a interface
para 3 ou 4 camadas e diminua a distância Z um pouco. Se a face vai
ficar escondida, diminua a interface e aumente a distância Z — o
suporte vai sair mais fácil e ninguém vai ver a diferença.

## 6.7 Suportes manuais: pintar onde precisa, bloquear onde não precisa

O suporte automático do Bambu Studio é bom, mas ele não sabe o que é
importante na sua peça. Ele coloca suporte em todo balanço acima do
ângulo limite — inclusive em lugares onde o suporte vai marcar uma face
bonita, ou onde um balanço pequeno imprimiria bem sem ajuda. É aí que
entram os suportes manuais: você decide exatamente onde há suporte e
onde não há.

### Support painting: pintar as áreas com suporte

A ferramenta de pintura de suporte (*Support painting*, na barra de
ferramentas da aba *Prepare*, ícone de pincel) permite pintar
diretamente sobre o modelo as regiões que devem ter suporte. O fluxo é:

1. Selecione o modelo e clique na ferramenta de pintura de suporte.
2. Escolha o tamanho do pincel e pinte as áreas que precisam de apoio.
3. Nas configurações de suporte, escolha o tipo *Manual* (ou
   *Normal (manual)* / *Tree (manual)*) em vez de *Auto*.
4. Fatie e confira na prévia: o suporte aparece só onde você pintou.

A pintura é ideal quando o suporte automático está exagerando — por
exemplo, colocando suporte dentro de um detalhe que imprimiria bem
sozinho, ou marcando uma face visível que você prefere deixar com um
pequeno defeito de balanço a ter marca de suporte. Também é útil quando
você conhece a peça: um balanço curto de 50° numa parede grossa
imprime sem suporte, e pintar só os pontos realmente críticos economiza
material e tempo.

### Support blocker: bloquear o suporte onde não precisa

O bloqueador de suporte (*Support blocker*) faz o contrário: você
coloca um volume — um cubo, um cilindro ou uma esfera — sobre a região
onde não quer suporte, e o fatiador ignora aquela área ao gerar os
suportes. Para usar:

1. Clique com o botão direito no modelo e escolha *Adicionar
   bloqueador de suporte* (ou a opção equivalente no menu).
2. Posicione e dimensione o volume sobre a área a proteger.
3. Fatie e confira na prévia: o suporte some de dentro do volume.

O bloqueador é mais rápido que a pintura quando a área a proteger é
grande e bem delimitada — por exemplo, a parte de dentro de uma peça
onde o suporte ficaria preso para sempre e seria impossível remover.
Também serve para proteger um detalhe delicado que o suporte
automático insiste em tocar.

## 6.8 Material de suporte dedicado e interface solúvel

Até aqui, falamos de suporte feito com o mesmo filamento da peça. Mas
há casos em que isso não basta — e é aí que entram os materiais de
suporte dedicados.

### PLA para PETG (e vice-versa): o truque da não-aderência

PLA e PETG quase não grudam um no outro. Essa característica, que é
um problema quando você quer unir os dois materiais numa peça, vira
uma vantagem no suporte: se a peça é de PETG e a interface do suporte
é de PLA (ou o contrário), a interface se apoia na peça sem se fundir
com ela. O resultado é uma superfície apoiada muito mais lisa, com
distância Z praticamente zero — porque não há risco de grudar — e uma
remoção que muitas vezes é só puxar o suporte com os dedos.

Para usar, você precisa de uma impressora com troca de filamento
(como o AMS) ou de troca manual no meio da impressão. No Bambu Studio,
a configuração fica em *Support / raft interface* ou *Support
interface filament*: escolha o filamento da interface — PLA se a peça
for PETG, PETG se a peça for PLA. O resto do suporte continua com o
filamento da peça (para não gastar o filamento de interface à toa);
só as camadas de interface usam o material diferente.

**Quando vale a pena:** peças onde a face apoiada é visível e precisa
ficar bonita — por exemplo, a parte de baixo de uma peça decorativa
em PETG, ou um encaixe técnico em PLA cuja face apoiada precisa ficar
lisa para encaixar direito. **Quando não vale:** peças simples, onde
a face apoiada fica escondida, ou quando você não tem AMS — a troca
manual de filamento no meio da impressão para poucas camadas de
interface é trabalhosa e sujeita a erro.

### Interface solúvel: o suporte que some na água

O passo seguinte é o material de suporte solúvel — filamentos como
PVA (solúvel em água) e BVOH (também solúvel em água), feitos para
serem impressos como interface do suporte e depois dissolvidos. O
fluxo é: imprime-se a peça com a interface em PVA, depois mergulha-se
a peça em água (morna, em torno de 40° a 50° C, acelera o processo) e
o suporte se dissolve, deixando a superfície apoiada praticamente
perfeita — sem marca, sem lixa, sem risco de quebrar a peça na remoção.

É a melhor qualidade de superfície apoiada que existe. Também é a
opção mais cara e mais trabalhosa: o filamento solúvel custa bem mais
que PLA ou PETG; o PVA absorve umidade do ar muito rápido e precisa
ser guardado seco; a dissolução leva de dezenas de minutos a algumas
horas; e nem toda impressora com AMS aceita PVA sem ajustes, porque
ele é mais frágil e pode quebrar no tubo.

**Quando vale a pena:** peças complexas com cavidades internas onde o
suporte ficaria preso para sempre, peças com muitos detalhes em que
qualquer marca de suporte estragaria o resultado, ou peças técnicas
com tolerâncias apertadas na face apoiada. Para o dia a dia, o truque
PLA/PETG resolve a maioria dos casos com muito menos custo e trabalho.

> **Detalhe prático:** use o material diferente só nas camadas de
> interface — não no suporte inteiro — e evite combinar materiais com
> temperaturas muito distantes (como PLA com ABS) para essa função.

## 6.9 Como orientar a peça para precisar de menos suporte

O melhor suporte é o que você não precisa imprimir. Antes de mexer
em qualquer ajuste de suporte, gaste dois minutos girando a peça na
mesa: a orientação certa pode eliminar o suporte por completo — ou
reduzir drasticamente a área que precisa dele.

### As três perguntas antes de fatiar

1. **Qual face vai ficar visível?** Essa face deve ficar para cima
   ou para o lado, sem suporte embaixo. Faces apoiadas sobre suporte
   nunca ficam tão lisas quanto faces impressas no ar livre ou sobre
   a mesa.
2. **Qual é a maior face plana?** Colocar a maior face plana sobre a
   mesa dá aderência, estabilidade e elimina o suporte daquela área
   inteira. Uma peça deitada sobre a maior face quase sempre imprime
   melhor que a mesma peça em pé.
3. **Onde estão os balanços?** Gire a peça de modo que os balanços
   fiquem dentro do limite de 45° a 60°, ou que sumam. Um balanço de
   70° numa orientação vira uma parede de 20° na outra — sem suporte
   nenhum.

### Exemplos que aparecem toda hora

- **Uma peça com um braço para o lado:** deitada, o braço vira uma
  ponte curta ou some; em pé, o braço precisa de suporte do início
  ao fim.
- **Uma tampa ou caixa aberta:** com a abertura para cima, o interior
  não precisa de suporte; com a abertura para baixo, o teto interno
  precisa de suporte em toda a área.
- **Uma miniatura em pé:** o queixo, o nariz e os braços precisam de
  suporte; deitada de costas, quase tudo some — mas as costas ficam
  com marca de suporte. Se a miniatura vai ficar exposta de frente,
  deitar de costas é a escolha certa.

### Dividir a peça em partes

Quando nenhuma orientação resolve — porque a peça tem balanços para
todos os lados — considere dividir o modelo em duas ou mais partes,
imprimir cada uma na sua melhor orientação e colar depois. Muitos
modelos já vêm divididos pelos próprios autores, justamente por isso.
A cola para PLA (cianoacrilato, a famosa supercola) faz uniões fortes,
e a linha da junção pode ser lixada e disfarçada.

> **Cuidado com a resistência:** uma peça impressa em pé é mais fraca
> na direção das camadas — ela quebra mais fácil entre uma camada e
> outra. Se a peça vai sofrer esforço (um gancho, um suporte de peso,
> uma peça funcional), a orientação também precisa levar em conta a
> direção do esforço: as camadas devem ficar perpendiculares à força,
> não paralelas a ela. O Capítulo 5 fala de resistência e orientação;
> aqui, basta lembrar que "menos suporte" e "mais resistente" nem
> sempre apontam para a mesma orientação — e que a resistência vem
> primeiro quando a peça é funcional.

## 6.10 Remoção e acabamento depois de tirar o suporte

O suporte saiu — e agora? A remoção é metade do trabalho: feita com
pressa ou com a ferramenta errada, ela estraga uma impressão que estava
perfeita. Feita com calma, deixa no máximo uma marquinha que some com
um pouco de lixa.

### Remoção passo a passo

1. **Espere a peça esfriar.** Suporte removido com a peça ainda quente
   é mais difícil de soltar com limpeza, porque o plástico ainda está
   mole e deforma. Espere a mesa esfriar até a peça soltar sozinha.
2. **Comece pelas bordas.** Procure a ponta do suporte mais afastada
   da peça e puxe devagar, em direção à peça, não para longe dela.
   Puxar para longe arranca lascas; puxar em direção à peça descola a
   interface aos poucos.
3. **Use as mãos primeiro.** Suporte em árvore e orgânico, com
   distância Z adequada, costumam sair com os dedos. Só passe para
   as ferramentas quando as mãos não resolverem.
4. **Alicate de bico fino** para puxar pedaços teimosos em cantos
   apertados — segure o suporte, não a peça, e torça devagar em vez
   de puxar com força.
5. **Espátula ou estilete** para descolar a interface que ficou grudada
   na superfície: enfie a lâmina rente à peça, paralela à superfície,
   e faça movimentos curtos. Nunca empurre a lâmina em direção aos
   dedos.
6. **Suporte preso em cavidade:** quebre-o em pedaços com o alicate e
   tire pedaço por pedaço. Na próxima vez, considere o suporte
   solúvel ou dividir a peça (seções 6.8 e 6.9).

### Acabamento da superfície apoiada

Depois de remover o suporte, a superfície apoiada quase sempre tem
alguma marca: pontinhos onde os galhos tocaram, uma leve rugosidade
onde estava a interface, ou uma linha onde a grade encostou. O
acabamento segue esta ordem, do mais suave para o mais agressivo:

- **Lixa fina (em torno de 220 a 400):** resolve a maioria das marcas
  leves. Lixe com movimentos circulares e pouca pressão, e limpe o pó
  com um pano seco.
- **Lixa mais grossa (em torno de 120 a 180):** só para marcas
  profundas ou restos de interface grudados. Depois, volte para a
  lixa fina para uniformizar.
- **Estilete ou lâmina:** para aparar rebarbas e pontinhos altos
  antes de lixar — raspe de leve, sempre afastando a lâmina de você.
- **Massa de acabamento:** para peças que vão ser pintadas, uma
  camada fina de massa para modelagem cobre as marcas restantes.
  Lixe depois de seca.

> **Não lixe PLA com a peça quente:** o atrito da lixa esquenta o
> plástico e ele amolece, grudando na lixa e piorando o acabamento.
> Lixe devagar, com pausas, e se a lixa começar a grudar, pare e deixe
> a peça esfriar.

### O que fazer quando a remoção danificou a peça

Acontece com todo mundo: um pedaço da peça sai junto com o suporte,
ou a superfície fica com um buraco. Lascas pequenas se resolvem com
cola de cianoacrilato — cole o pedaço de volta, lixe a junção e, se
for pintar, a marca some. Buracos podem ser preenchidos com massa de
acabamento, lixada depois de seca. Se a peça rachou de forma
estrutural, imprima de novo com distância Z maior ou com material de
interface diferente — forçar uma peça rachada a funcionar é pedir
para ela quebrar no uso.

## 6.11 Checklist de suportes

Antes de enviar a impressão, passe por esta lista:

- [ ] Olhei a prévia camada por camada e confirmei onde vai ter
      suporte — e onde não vai.
- [ ] A orientação da peça é a melhor possível? A face visível está
      livre de suporte?
- [ ] O tipo de suporte combina com a peça: *Normal* para base plana
      e grande, *Tree* para peça orgânica média, *Organic* para
      miniatura e detalhe.
- [ ] A distância Z está no ponto de partida (em torno de 0,15 a
      0,2 mm) — ou ajustada com base no último teste.
- [ ] A interface tem 2 a 3 camadas, com densidade alta.
- [ ] Se a face apoiada é visível e crítica, considerei interface de
      material diferente (PLA para PETG ou vice-versa).
- [ ] Bloqueei ou pintei manualmente as áreas que o automático
      tratou errado.
- [ ] O suporte nasce só da mesa, se a peça tem face bonita que o
      tronco marcaria — e conferi que nenhum ponto ficou sem apoio.

## 6.12 Erros comuns (e como evitar)

**"O suporte não sai nem com alicate."**

Distância Z pequena demais, ou interface grossa demais. Aumente a
distância Z em 0,05 mm e diminua a interface para 2 camadas. Se
persistir, troque a interface para material diferente (seção 6.8).

**"O suporte sai fácil, mas a superfície apoiada fica horrível."**

Distância Z grande demais ou interface fina demais. Diminua a
distância Z e aumente a interface para 3 ou 4 camadas. Confira também
a densidade do suporte: abaixo de 10%, a interface pode não ter apoio
suficiente por baixo.

**"O suporte em árvore quebrou no meio da impressão."**

Tronco fino demais para a altura, ou peça alta demais para galhos
finos. Aumente a espessura do tronco, ou troque para *Tree* comum se
estava usando *Organic*, ou para *Normal* se a peça for pesada.

**"O suporte nasceu no meio da peça e marcou uma face bonita."**

Ative a opção de suportes só a partir da mesa (*Support on build
plate only*) — e confira na prévia se todos os pontos críticos
continuam apoiados. Se algum ficar sem apoio, pinte suporte manual
só naquele ponto.

**"Imprimi sem suporte e a peça falhou no balanço."**

O ângulo estava acima do limite do seu material e da sua altura de
camada. Ative o suporte automático e olhe a prévia — ou gire a peça
para uma orientação com balanços menores (seção 6.9).

## 6.13 Glossário rápido do capítulo

- **Suporte:** estrutura temporária que sustenta partes da peça
  durante a impressão; é removida depois.
- **Balanço (overhang):** parte da peça que avança para o lado sem
  apoio embaixo; acima de certo ângulo, precisa de suporte.
- **Ponte (bridge):** trecho de filamento esticado entre dois pontos
  de apoio, sem suporte embaixo.
- **Suporte normal:** suporte em forma de andaime, com colunas e
  grade; melhor para bases planas e grandes.
- **Suporte em árvore (Tree):** suporte com tronco e galhos que tocam
  a peça em poucos pontos; melhor para peças orgânicas.
- **Suporte orgânico (Organic):** versão mais fina e ramificada do
  suporte em árvore, com pontos de contato menores.
- **Distância Z (Support Z distance):** o vão entre o topo do suporte
  e a peça; decide se o suporte gruda ou solta fácil.
- **Interface do suporte (Support interface):** as camadas densas no
  topo do suporte, logo abaixo da peça; definem a qualidade da
  superfície apoiada.
- **Support painting:** ferramenta para pintar sobre o modelo as
  áreas que devem ter suporte.
- **Support blocker:** volume que impede a geração de suporte dentro
  dele.
- **AMS:** o sistema da Bambu Lab que troca filamentos
  automaticamente durante a impressão.

## 6.14 O que vem a seguir

Você já sabe quando o suporte é necessário, como escolher entre
*Normal*, *Tree* e *Organic*, e como ajustar distância Z, densidade e
interface para equilibrar sustentação e remoção. No **Capítulo 7**,
vamos falar de velocidade e aceleração: onde dá para ganhar tempo sem
perder qualidade — e por que dobrar a velocidade quase nunca corta o
tempo da impressão pela metade.

---

# Capítulo 7 — Velocidade e aceleração: onde ganhar tempo sem perder qualidade

> **Uma nota sobre os nomes:** neste capítulo, os menus, botões e abas do
> programa aparecem em inglês, exatamente como vêm no Bambu Studio
> (*Speed*, *Outer wall*, *Infill*, *Travel*, *Silent*, *Ludicrous* e
> assim por diante). Se o seu Bambu Studio estiver configurado em
> português, esses nomes podem aparecer traduzidos — a posição na tela
> e o funcionamento são os mesmos.

Todo mundo que imprime em 3D já fez a mesma pergunta: dá para imprimir
mais rápido sem estragar a peça? A resposta curta é sim — mas não do
jeito que a maioria imagina. Aumentar o número da velocidade no perfil
não faz a impressora andar o tempo todo naquela velocidade, e dobrar a
velocidade não corta o tempo da impressão pela metade. Velocidade de
impressão é um sistema: envolve a velocidade de cada parte da peça, a
aceleração, o quanto de plástico o bico consegue derreter por segundo
e até a vibração da máquina.

Neste capítulo você vai aprender quais velocidades realmente importam,
o que a aceleração muda no tempo real, por que existe um limite físico
para a velocidade (a velocidade volumétrica máxima) e onde vale a pena
acelerar — e onde acelerar só traz defeito. No fim, você vai saber
medir o ganho real de qualquer mudança, em vez de confiar no número
que aparece na tela.

## 7.1 As velocidades que importam

No Bambu Studio, não existe uma velocidade só: há uma velocidade para
cada tipo de movimento, nas configurações de processo (*Process →
Speed*). Cada uma protege uma parte diferente da peça. As principais
são:

### Outer wall (perímetro externo)

É a velocidade da parede mais externa da peça — a face que você vê.
É a velocidade mais importante para a qualidade visual: perímetro
externo rápido demais deixa a superfície com ondulações, falhas nos
cantos e brilho irregular. Os perfis padrão usam em torno de 100 a
200 mm/s para o perímetro externo em PLA. Se a peça é decorativa ou
vai ficar exposta, mantenha esse valor baixo; é aqui que a pressa
mais aparece.

### Inner wall (perímetro interno)

São as paredes internas, escondidas entre o perímetro externo e o
preenchimento. Como ninguém vê, elas podem ser mais rápidas — em
torno de 200 a 300 mm/s nos perfis padrão. Acelerar o perímetro
interno é um dos ganhos mais seguros de tempo: ele não afeta o
acabamento visível.

### Infill (preenchimento)

É a estrutura interna da peça. Como fica escondida, o preenchimento
aceita as velocidades mais altas do perfil — em torno de 250 a 400
mm/s em muitas impressoras Bambu. Subir a velocidade do preenchimento
é um ganho real em peças grandes, onde ele representa boa parte do
tempo — mas atenção: o preenchimento é feito de muitos trechos curtos
com mudanças de direção, então a impressora raramente chega à
velocidade máxima nele (ver seção 7.2).

### Top surface (topo)

É a velocidade da última camada — a face de cima da peça. Assim como
o perímetro externo, o topo é visível e merece velocidade moderada
(em torno de 100 a 200 mm/s). Topo rápido demais deixa falhas,
linhas separadas e uma superfície áspera.

### Support (suporte)

É a velocidade de impressão do suporte. O suporte não precisa de
acabamento, então pode ser rápido — em torno de 200 a 300 mm/s. Mas
atenção: suporte rápido demais vibra e pode balançar, principalmente
o suporte em árvore com tronco fino (Capítulo 6).

### Travel (deslocamento)

É a velocidade com que o bico se move sem extrudar — entre uma parte
da peça e outra. O deslocamento não deposita plástico, então pode ser
bem rápido (em torno de 400 a 500 mm/s nos perfis padrão).
Deslocamento rápido economiza tempo sem afetar a qualidade da peça.

### First layer (primeira camada)

É a velocidade da primeira camada, a mais importante para a aderência.
Os perfis padrão usam em torno de 20 a 50 mm/s — bem devagar, de
propósito. Acelerar a primeira camada é o jeito mais rápido de ter
uma peça que descola no meio da impressão. Não mexa nela para ganhar
tempo: o ganho é de segundos, e o prejuízo é a impressão inteira.

### A hierarquia em resumo

Pense assim: o que é visível (perímetro externo, topo) vai devagar; o
que é interno (perímetro interno, preenchimento, suporte) pode ir
rápido; o que não deposita plástico (deslocamento) pode ir mais rápido
ainda; e a primeira camada vai devagar sempre.

[ILUSTRAÇÃO: captura da tela de configurações de Speed no Bambu Studio, com as velocidades de Outer wall, Inner wall, Infill, Top surface, Support, Travel e First layer destacadas]

## 7.2 Aceleração: o que ela muda no tempo real

Se a velocidade é o teto, a aceleração é o quanto a impressora demora
para chegar lá. Nenhuma impressora vai de zero a 300 mm/s num instante:
ela acelera aos poucos, mantém a velocidade por um trecho e freia antes
da próxima mudança de direção. Em peças com muitos trechos curtos — e
a maioria das peças é feita de trechos curtos — a impressora passa mais
tempo acelerando e freando do que andando na velocidade máxima.

### Por que o tempo estimado nem sempre cai quando você sobe a velocidade

Imagine um trajeto de 10 mm com velocidade máxima de 300 mm/s e
aceleração de 5.000 mm/s². A impressora leva um tempo para acelerar
até 300 mm/s, e nesse tempo ela já percorreu boa parte dos 10 mm —
então ela mal chega à velocidade máxima antes de precisar frear. Com
aceleração de 10.000 mm/s², ela chega à velocidade máxima mais cedo
e passa mais tempo nela — a velocidade média sobe, e o tempo cai.

É por isso que, em peças pequenas e detalhadas, aumentar a aceleração
muitas vezes economiza mais tempo que aumentar a velocidade. A
velocidade só aparece de verdade em trechos longos e retos, onde a
impressora tem espaço para acelerar, manter e frear.

### Os valores de aceleração no Bambu Studio

A aceleração aparece nas configurações de processo, em *Acceleration*,
separada por tipo de movimento — parecido com as velocidades. Os
perfis padrão das impressoras Bambu usam acelerações em torno de
5.000 a 10.000 mm/s² para perímetros e preenchimento, e valores
menores para o perímetro externo, justamente para proteger o
acabamento.

### Aceleração alta demais tem preço

Acelerar e frear com força sacode a máquina. Acima de certo ponto,
aparecem dois problemas: vibração (a impressora treme e o acabamento
piora) e *ringing* (ondulações na superfície perto de cantos e
detalhes — ver seção 7.8). A regra prática é: suba a aceleração em
peças grandes e simples, onde os trechos são longos e o acabamento
não é crítico; mantenha os valores padrão (ou até baixe) em peças
pequenas, detalhadas ou decorativas.

> **Um teste simples:** fatie a mesma peça com a aceleração padrão e
> com o dobro dela, e compare o tempo estimado. Se a diferença for de
> poucos por cento, a peça é feita de trechos curtos e a aceleração
> não é o gargalo — o ganho está em outro lugar. Se a diferença for
> grande, a peça tem trechos longos e a aceleração estava limitando
> o tempo.

## 7.3 Velocidade volumétrica máxima: o limite que manda em tudo

Existe um limite que pouca gente conhece e que manda mais na
velocidade real da impressão que qualquer número da tela de *Speed*:
a velocidade volumétrica máxima (*Max volumetric speed*), medida em
mm³/s. Ela diz quanto plástico derretido o bico consegue entregar por
segundo.

### O que ela significa na prática

O bico derrete o filamento com um aquecedor de potência limitada. Se
você pede plástico mais rápido do que o aquecedor consegue derreter,
o filamento sai frio, mal fundido — e a peça fica fraca, com falhas
de adesão entre camadas. A velocidade volumétrica máxima é o teto
disso: acima dela, o Bambu Studio reduz a velocidade de impressão
automaticamente, não importa o que você colocou em *Speed*.

Um exemplo concreto: com bico de 0,4 mm, camada de 0,2 mm e largura
de linha de 0,45 mm, cada milímetro de movimento deposita cerca de
0,09 mm³ de plástico. Se a velocidade volumétrica máxima do seu PLA
é de 20 mm³/s, a velocidade máxima real é de cerca de 220 mm/s —
mesmo que o perfil diga 300 mm/s. O fatiador corta a velocidade
sozinho, e você nem percebe — só vê que subir a velocidade não
mudou o tempo estimado.

### Os valores por material

Cada material tem sua velocidade volumétrica máxima, e ela está no
perfil do filamento (*Filament → Max volumetric speed*):

- **PLA:** em torno de 15 a 25 mm³/s, dependendo da marca. É o
  material mais permissivo para velocidade.
- **PETG:** em torno de 10 a 18 mm³/s. Derrete mais devagar que o
  PLA e pede mais calma.
- **ABS/ASA:** em torno de 12 a 20 mm³/s.
- **TPU:** em torno de 3 a 8 mm³/s — bem mais devagar, porque o
  filamento flexível é difícil de empurrar rápido.

Esses valores variam com a marca do filamento e com o bico: bicos
de alto fluxo (*high flow*) e bicos maiores (0,6 mm, 0,8 mm)
derretem mais plástico por segundo e aceitam valores maiores.

### Como saber se é ela que está limitando

No Bambu Studio, depois de fatiar, a aba *Preview* mostra a
velocidade real de cada trecho (na visualização por *Speed*). Se
você colocou 300 mm/s no preenchimento e a prévia mostra que ele
está sendo impresso a 200 mm/s, o limite volumétrico está atuando.
Nesse caso, subir a velocidade em *Speed* não adianta nada — o
gargalo é o quanto o bico derrete. As saídas são: aceitar o limite,
usar um filamento com limite maior, ou usar um bico de alto fluxo.

## 7.4 Quando acelerar — e quando não acelerar

Acelerar é uma decisão por peça, não uma configuração para deixar
ligada sempre. O mesmo perfil que imprime um suporte de parede em
tempo recorde pode estragar uma miniatura cheia de detalhes.

### Quando acelerar

- **Peças grandes e simples:** caixas, suportes, peças funcionais
  com paredes retas e poucos detalhes. Os trechos são longos, a
  impressora chega à velocidade máxima e o ganho é real.
- **Rascunhos e protótipos:** a primeira versão de uma peça, para
  testar encaixe e tamanho, não precisa de acabamento perfeito.
- **Preenchimento e suporte:** são invisíveis. Subir a velocidade
  deles quase nunca aparece no acabamento — e é onde está a maior
  parte do tempo em peças grandes.

### Quando não acelerar

- **Detalhes pequenos:** texto em relevo, miniaturas, engrenagens
  pequenas, peças com paredes finas. Em velocidades altas, os
  detalhes arredondam e o texto fica ilegível.
- **Primeira camada:** nunca, por nenhum motivo. A primeira camada
  devagar é o que garante a aderência (ver seção 7.1).
- **Perímetro externo e topo:** são as faces visíveis. Subir a
  velocidade deles aparece na hora na superfície — ondulações,
  brilho irregular, falhas no topo.
- **Peças altas e finas:** torres, vasos, peças esbeltas vibram mais
  em velocidade alta, e a vibração se acumula com a altura.
- **Materiais difíceis:** TPU e filamentos com limite volumétrico
  baixo não aceitam pressa — acelerar TPU é o jeito mais rápido de
  entupir o bico.

### A regra de ouro

Acelere o que é invisível e estrutural; preserve o que é visível e
detalhado. Se você só lembrar de uma frase deste capítulo, que seja
essa: o tempo está no preenchimento e no perímetro interno, e a
qualidade está no perímetro externo e no topo.

## 7.5 O mito da "impressora rápida"

Toda impressora nova promete ser mais rápida que a anterior — 500
mm/s, 600 mm/s, até mais. Mas esses números são velocidades máximas
teóricas, medidas em condições ideais, em trechos longos e retos.
Na impressão real, a velocidade média é bem menor. Entender por quê
evita frustração — e evita gastar dinheiro esperando um ganho que não
vem.

### Por que dobrar a velocidade não corta o tempo pela metade

O tempo de uma impressão tem três partes:

1. **Tempo extrudando:** o bico depositando plástico. Esse tempo cai
   quando a velocidade sobe — mas só até o limite volumétrico (seção
   7.3).
2. **Tempo acelerando e freando:** em peças com muitos trechos
   curtos, essa parte domina — e ela cai com a aceleração, não com
   a velocidade máxima.
3. **Tempo parado ou quase parado:** deslocamentos, retrações,
   trocas de camada (*Z hop*), mudanças de filamento, aquecimento.
   Esse tempo não cai quando você sobe a velocidade de impressão —
   ele só cai se você mexer nessas configurações.

Em uma peça típica, o tempo extrudando é só parte do total. Se ele
representa, por exemplo, metade do tempo, dobrar a velocidade de
extrusão corta essa metade pela metade — e o tempo total cai só
25%. E isso no melhor cenário, sem limite volumétrico e com trechos
longos o bastante para a impressora chegar à velocidade máxima.

Na prática, subir a velocidade de 200 para 400 mm/s numa peça comum
costuma cortar o tempo em torno de 15% a 30% — nunca 50%. Em peças
pequenas e detalhadas, o ganho pode ser de menos de 10%.

### O que realmente corta o tempo

Se o objetivo é imprimir mais rápido de verdade, as medidas com
maior retorno são, em ordem:

1. **Aumentar a altura de camada:** imprimir com 0,28 mm em vez de
   0,20 mm reduz o número de camadas em cerca de 30% — e o tempo
   acompanha, quase na mesma proporção. É o maior ganho de tempo
   que existe, e o custo é uma superfície com degraus mais visíveis.
2. **Reduzir o preenchimento:** passar de 20% para 10% de
   preenchimento corta o tempo do interior da peça quase pela
   metade — e em muitas peças funcionais, 10% a 15% já basta.
3. **Aumentar a largura de linha:** linhas mais largas depositam mais
   plástico por passada. Com bico de 0,4 mm, dá para usar largura de
   linha em torno de 0,5 a 0,6 mm em paredes internas e
   preenchimento.
4. **Acelerar preenchimento e perímetro interno:** o tempo grátis da
   seção 7.1.
5. **Só então, subir a velocidade máxima:** depois que todo o resto
   já foi otimizado.

[ILUSTRAÇÃO: gráfico simples comparando o tempo estimado da mesma peça em quatro configurações — perfil padrão, velocidade dobrada, camada de 0,28 mm, e camada de 0,28 mm com preenchimento de 10% — mostrando que a camada e o preenchimento cortam mais tempo que a velocidade]

## 7.6 Modo Silent e Ludicrous — e os perfis de velocidade prontos

As impressoras Bambu Lab têm um recurso que pouca gente usa com
consciência: os modos de velocidade na tela da impressora e na aba
*Device* — *Silent*, *Standard*, *Sport* e *Ludicrous*. Eles
multiplicam as velocidades do perfil durante a impressão, sem
precisar fatiar de novo.

### O que cada modo faz

- **Silent (silencioso):** reduz as velocidades para cerca de metade
  do perfil. A impressora fica mais silenciosa, vibra menos e o
  acabamento melhora — ideal para imprimir à noite ou para peças
  delicadas. O preço é o tempo: a impressão pode levar quase o dobro.
- **Standard (padrão):** usa as velocidades do perfil, sem mudança.
  É o modo do dia a dia.
- **Sport (esporte):** aumenta as velocidades em torno de 20% a
  30%. Um ganho moderado, com pouco risco para a qualidade em peças
  simples.
- **Ludicrous (absurdo):** aumenta as velocidades em torno de 60% a
  70% — o máximo que a impressora aceita. O nome já avisa: é para
  rascunhos e peças simples, onde a qualidade pode cair sem problema.

A vantagem desses modos é a flexibilidade: você pode começar a
impressão em *Standard* e mudar para *Silent* na hora de dormir, ou
para *Sport* quando percebe que a peça é simples e está indo bem.
A desvantagem é que eles multiplicam tudo junto — inclusive o
perímetro externo e o topo, que você talvez quisesse preservar.

### Perfis de velocidade prontos

O Bambu Studio já traz perfis de processo prontos que variam
principalmente a velocidade e a altura de camada. Os mais úteis para
ganhar tempo são:

- **Standard (0,20 mm):** o equilíbrio padrão entre qualidade e
  tempo. É o ponto de partida.
- **0,28 mm (Extra Draft / Rascunho):** camadas grossas, impressão
  bem mais rápida, acabamento com degraus visíveis. Para peças
  funcionais e rascunhos.
- **0,12 mm ou 0,16 mm (Fine / Fino):** camadas finas, impressão
  mais lenta, acabamento suave. Para peças decorativas e miniaturas.
- **0,08 mm (Extra Fine):** o máximo de detalhe, o máximo de tempo.
  Só para peças muito pequenas e detalhadas.

Na dúvida, comece pelo *Standard* e mude só a altura de camada: é o
ajuste de velocidade com melhor retorno (seção 7.5).

## 7.7 Como medir o ganho real

Ajustar velocidade sem medir é como fazer dieta sem pesar: você acha
que está progredindo, mas não sabe. O Bambu Studio dá o número que
você precisa — o tempo estimado — mas é preciso compará-lo do jeito
certo.

### O método: compare antes e depois, no mesmo arquivo

1. **Fatie a peça com o perfil atual** e anote o tempo estimado e o
   consumo de filamento que aparecem na aba *Preview*.
2. **Faça uma mudança por vez:** suba só a velocidade do
   preenchimento, ou só a altura de camada, ou só a aceleração.
   Nunca mude três coisas juntas — se o tempo cair, você não vai
   saber qual mudança causou o ganho, e se a qualidade piorar, não
   vai saber qual causou o defeito.
3. **Fatie de novo** e anote o novo tempo estimado.
4. **Compare:** a diferença é o ganho real daquela mudança, naquela
   peça.

### O tempo estimado é confiável?

O tempo estimado do Bambu Studio é bem preciso para impressoras
Bambu Lab — em geral, o tempo real fica dentro de poucos por cento
do estimado. Para comparar duas configurações, o estimado basta: o
erro é o mesmo nos dois lados, então a diferença entre eles é real.

### Quanto ganho vale a pena?

Nem todo ganho vale o risco. Como referência: ganho acima de 20%
vale quase sempre, se a qualidade não piorar visivelmente — é o caso
de subir a altura de camada ou reduzir o preenchimento. Ganho entre
5% e 20% vale quando a peça é simples e o acabamento não é crítico.
Ganho abaixo de 5% raramente vale mexer na qualidade por isso — é o
caso típico de subir a velocidade máxima numa peça pequena e
detalhada, onde o número na tela sobe, o tempo quase não muda e o
acabamento piora.

Anote os seus ganhos num caderninho ou numa planilha simples, por
peça e por ajuste. Em poucas semanas você tem um mapa pessoal do que
funciona na sua impressora.

## 7.8 Vibração e ringing em velocidades altas

O limite final da velocidade não é o bico nem o filamento: é a
estrutura da impressora. Quando o cabeçote muda de direção rápido
demais, a máquina vibra — e a vibração aparece na peça.

### Ringing (ondulação fantasma)

O defeito mais característico da velocidade alta é o *ringing*
(também chamado de *ghosting*): ondulações na superfície da peça,
logo depois de um canto ou de um detalhe, como as ondas que se
espalham na água depois que você joga uma pedra. Elas aparecem
porque, ao frear bruscamente num canto, a estrutura da impressora
continua vibrando por alguns milímetros — e o bico deposita o
filamento acompanhando essa vibração.

O *ringing* é mais visível em superfícies lisas e brilhantes, e
pior em peças altas, onde a vibração se acumula. Para identificar:
imprima um cubo de calibração e olhe as faces — se há ondulações
regulares saindo dos cantos, é *ringing*.

### Como reduzir

- **Baixe a aceleração do perímetro externo:** é o ajuste com maior
  efeito sobre o *ringing*, porque é a aceleração que provoca a
  vibração. Baixar a aceleração do perímetro externo para em torno
  de 2.000 a 3.000 mm/s² já suaviza muito as ondulações.
- **Baixe a velocidade do perímetro externo:** menos velocidade
  significa menos energia na mudança de direção.
- **Aperte a estrutura:** uma impressora sobre uma mesa bamba vibra
  mais que a mesma impressora sobre uma base firme. Uma base pesada
  e estável — uma pedra de granito ou uma tábua grossa, por exemplo —
  absorve parte da vibração.
- **Evite cantos vivos em velocidade alta:** cantos de 90° exigem
  frenagem brusca. Em peças decorativas, um pequeno arredondamento
  nos cantos reduz o *ringing* sem mudar a função da peça.
- **Use o modo Silent em peças críticas:** a redução de velocidade
  corta a vibração na raiz.

### Vibração geral e barulho

Além do *ringing*, velocidade alta significa mais barulho e mais
desgaste: a impressora treme, os parafusos afrouxam com o tempo e as
correias esticam mais rápido. Não é motivo para nunca imprimir
rápido — as impressoras Bambu foram projetadas para isso — mas é
motivo para não deixar o modo *Ludicrous* ligado sempre. Velocidade
máxima é ferramenta de rascunho, não configuração do dia a dia.

## 7.9 Checklist de velocidade

Antes de enviar uma impressão rápida, passe por esta lista:

- [ ] A altura de camada e o preenchimento já foram otimizados?
      (São os maiores ganhos — seção 7.5.)
- [ ] O perímetro externo e o topo estão em velocidade moderada?
- [ ] A primeira camada continua devagar (em torno de 20 a 50 mm/s)?
- [ ] A velocidade volumétrica máxima do filamento permite a
      velocidade que eu pedi? (Confira a prévia por *Speed*.)
- [ ] A aceleração do perímetro externo está moderada, para não
      gerar *ringing*?
- [ ] A peça é grande e simples (pode acelerar) ou pequena e
      detalhada (melhor ir devagar)?
- [ ] Anotei o tempo estimado antes e depois da mudança?

## 7.10 Erros comuns (e como evitar)

**"Dobrei a velocidade e o tempo quase não mudou."**

O gargalo não é a velocidade máxima: é a aceleração, o limite
volumétrico ou os trechos curtos da peça. Confira a prévia por
*Speed* para ver a velocidade real, e otimize altura de camada e
preenchimento antes de subir a velocidade (seção 7.5).

**"A peça saiu com ondulações depois dos cantos."**

É *ringing* (seção 7.8). Baixe a aceleração e a velocidade do
perímetro externo, e confira se a impressora está sobre uma base
firme.

**"A peça ficou fraca e separa fácil entre as camadas."**

Você passou do limite volumétrico do filamento — o plástico saiu
frio e mal fundido. Baixe a velocidade volumétrica máxima no perfil
do filamento para o valor recomendado, ou reduza as velocidades de
impressão.

**"A primeira camada descolou no meio da impressão."**

A primeira camada estava rápida demais, ou a mesa estava suja.
Volte a primeira camada para em torno de 20 a 50 mm/s, limpe a mesa
e refaça o nivelamento (Capítulo 4).

## 7.11 Glossário rápido do capítulo

- **Outer wall (perímetro externo):** a parede mais externa da peça,
  a face visível. Vai devagar para proteger o acabamento.
- **Inner wall (perímetro interno):** as paredes internas, escondidas;
  podem ser mais rápidas.
- **Infill (preenchimento):** a estrutura interna da peça, definida
  em porcentagem.
- **Top surface (topo):** a última camada da peça, a face de cima.
- **Travel (deslocamento):** o movimento do bico sem extrudar.
- **First layer (primeira camada):** a camada em contato com a mesa;
  vai devagar para garantir a aderência.
- **Aceleração:** o quanto a impressora demora para chegar à
  velocidade máxima — e para frear.
- **Velocidade volumétrica máxima (Max volumetric speed):** quanto
  plástico derretido o bico consegue entregar por segundo, em mm³/s.
- **Ringing (ghosting):** ondulações na superfície da peça depois de
  cantos e detalhes, causadas pela vibração da impressora.
- **Silent / Sport / Ludicrous:** modos de velocidade da impressora,
  que multiplicam as velocidades do perfil durante a impressão.
- **Z hop:** a elevação do bico ao se deslocar, para não bater na peça.

## 7.12 O que vem a seguir

Você já sabe quais velocidades importam, por que a aceleração e o
limite volumétrico mandam mais no tempo real que o número da tela, e
onde acelerar sem perder qualidade. No **Capítulo 8**, vamos falar de
calibração: fluxo, pressão avançada e os testes que deixam a sua
impressora entregando o melhor que ela pode — com qualquer filamento.

---

# Capítulo 8 — Temperatura, retração e fluxo: o trio do acabamento

> **Nota sobre os nomes:** neste capítulo, os nomes de menus, botões e
> abas do programa aparecem em inglês, como aparecem no Bambu Studio
> original — por exemplo, *Retraction*, *Flow Dynamics* e
> *Calibration*. Dependendo do idioma configurado no seu programa, eles
> podem aparecer traduzidos. O conteúdo é o mesmo; só muda o rótulo.

Se os capítulos anteriores ensinaram a montar a peça — camada, parede,
preenchimento, suporte —, este capítulo ensina a fazer a peça sair
**bonita**. Temperatura, retração e fluxo são os três ajustes que mais
afetam o acabamento: são eles que decidem se a superfície fica lisa ou
cheia de falhas, se aparecem fios entre as partes, se os cantos ficam
certos ou inchados. Nenhum dos três trabalha sozinho: mudar a
temperatura muda o comportamento da retração, e mudar o fluxo muda o
efeito da pressão avançada. Por isso este capítulo termina com um
diagnóstico completo, mostrando como os três se combinam na prática.

A boa notícia é que você não precisa acertar tudo de primeira. Os
perfis prontos do Bambu Studio já trazem valores razoáveis para os
filamentos mais comuns, e a maioria das peças sai bem com eles. O que
este capítulo ensina é o que fazer quando a peça **não** sai bem — como
ler o defeito, descobrir qual dos três ajustes está errado e corrigir
sem sair mudando tudo ao mesmo tempo.

A regra de ouro deste capítulo: **mude uma coisa por vez**. Se você
mudar temperatura, retração e fluxo juntos e a peça melhorar, não vai
saber o que resolveu — e na próxima peça o problema volta. Um ajuste
por vez, uma peça de teste por ajuste, e anote o que mudou.

## 8.1 Temperatura do bico: cada material tem a sua faixa

A temperatura do bico é o ajuste mais básico do acabamento — e o mais
fácil de errar. Quente demais, o filamento sai líquido demais: escorre,
cria fios, perde detalhe e os cantos arredondam. Frio demais, o
filamento não funde direito: as camadas não grudam umas nas outras, a
peça fica fraca e o bico pode até entupir. Entre um extremo e outro há
uma faixa, e dentro dessa faixa há um ponto ideal que depende do
filamento, da marca e até do lote.

### As faixas típicas por material

Estes são valores aproximados, que servem como ponto de partida. O
rótulo do rolo quase sempre traz a faixa recomendada pelo fabricante —
comece pelo meio dela e ajuste a partir daí.

- **PLA:** em torno de 190 a 220 °C. É o material mais tolerante: uma
  faixa larga, com bons resultados na maior parte dela. PLA de cores
  diferentes pode pedir temperaturas levemente diferentes — branco e
  preto costumam pedir um pouco mais de calor do que cores claras, e
  PLA com brilho (silk) geralmente gosta de ficar na parte mais quente
  da faixa. Se você imprime PLA em torno de 200–210 °C e a peça sai
  boa, não há motivo para mudar.
- **PETG:** em torno de 230 a 250 °C. Precisa de mais calor que o PLA
  para fundir bem e grudar as camadas. PETG frio demais delamina — as
  camadas se separam com facilidade, e a peça quebra na mão. PETG quente
  demais vira um pesadelo de fios: ele é naturalmente mais "grudento"
  que o PLA e escorre com facilidade.
- **ABS e ASA:** em torno de 240 a 260 °C. São materiais que pedem
  temperatura alta e ambiente quente — funcionam melhor em impressora
  fechada. ABS frio demais empena e racha entre camadas; quente demais,
  solta mais cheiro e pode amarelar levemente. ASA se comporta de forma
  parecida com o ABS, com um pouco mais de resistência ao sol e à
  chuva.
- **TPU (flexível):** em torno de 210 a 230 °C. O TPU funde numa faixa
  parecida com a do PLA, mas o desafio dele não é a temperatura e sim a
  alimentação: como é flexível, ele dobra dentro do tubo se for empurrado
  rápido demais. A temperatura certa ajuda, mas o que manda no TPU é a
  velocidade baixa — o Capítulo 11 volta a ele.

> **Atenção:** nunca confie só na memória para a temperatura de um
> filamento novo. Rótulos mudam entre marcas, e um PLA de uma marca pode
> pedir 190 °C enquanto o de outra pede 220 °C. Leia o rótulo, comece
> pelo meio da faixa e faça o teste da torre, abaixo.

### A torre de temperatura: o teste que escolhe por você

Em vez de adivinhar, imprima uma **torre de temperatura**. É uma peça
de teste pequena — geralmente uma torre com vários andares — em que
cada andar é impresso numa temperatura diferente, descendo de alguns
graus em alguns graus. No final, você olha a torre e escolhe o andar
mais bonito: o que tem a superfície mais lisa, as pontes mais firmes,
os cantos mais definidos e nenhum fio.

Como fazer:

1. Baixe um modelo de torre de temperatura de uma biblioteca gratuita
   (MakerWorld e Printables têm vários, já com as instruções).
2. No Bambu Studio, fatie a torre com a temperatura inicial no topo da
   faixa do material — por exemplo, em torno de 220 °C para um PLA.
3. Use a função de mudança de temperatura por altura (o recurso de
   *Change temperature* por camada, ou os modelos de torre que já trazem
   o G-code com as trocas) para que cada andar baixe alguns graus — por
   exemplo, 5 °C por andar.
4. Imprima e compare os andares com calma, com boa luz. Olhe:
   - **stringing:** andares quentes costumam ter mais fios;
   - **brilho:** andares mais quentes tendem a ficar mais brilhantes;
     andares frios, mais foscos;
   - **pontes (bridges):** o andar que faz as pontes mais retas, sem
     cair, está na temperatura certa;
   - **aderência entre camadas:** tente quebrar um andar frio com a
     mão — se separar fácil, está frio demais.

[ILUSTRAÇÃO: torre de temperatura impressa em PLA, com os andares numerados e as temperaturas anotadas ao lado de cada um, mostrando a diferença de brilho e de fios entre o andar mais quente e o mais frio]

Escolha a temperatura do andar mais bonito e use-a como base para
aquele rolo. Guarde a torre — ela é a referência daquele filamento.
Quando comprar outro rolo da mesma marca e cor, a temperatura deve ser
parecida, mas não idêntica: lotes variam, e vale repetir o teste quando
o resultado começar a piorar sem motivo aparente.

**Velocidade e temperatura andam juntas.** Imprimir mais rápido exige
mais calor, porque o filamento passa menos tempo dentro do bico. Se
você aumentar muito a velocidade e mantiver a mesma temperatura, o
filamento sai "meio cru" — é o que chamam de *under-extrusion* por
falta de fusão. Por isso, quando mudar a velocidade de forma
significativa, revise a temperatura também. Os perfis prontos já
equilibram as duas coisas; num perfil próprio, teste velocidade e
temperatura juntas.

## 8.2 Temperatura da mesa e aderência

A mesa aquecida tem um trabalho só: segurar a primeira camada no lugar
enquanto a peça é impressa. Se a mesa está fria demais, a peça descola
no meio da impressão. Se está quente demais, a base da peça fica
"mole" — as primeiras camadas escorrem para os lados, um defeito
conhecido como *elephant's foot* (pé de elefante), em que a base fica
mais larga que o resto da peça.

### As faixas típicas por material

- **PLA:** em torno de 55 a 65 °C. PLA gruda bem em mesa nessa faixa,
  e muitos perfis usam por volta de 55–60 °C. Acima disso, o ganho em
  aderência é pequeno e o risco de pé de elefante aumenta.
- **PETG:** em torno de 70 a 85 °C. O PETG precisa de mesa mais quente
  que o PLA para grudar bem — e gruda até demais: em mesa lisa, ele
  pode grudar tanto que arranca pedaços do revestimento ao soltar a
  peça. Por isso, com PETG, prefira a mesa texturizada ou use uma fina
  camada de cola bastão como separador — o Capítulo 9 fala das
  texturas de mesa.
- **ABS e ASA:** em torno de 90 a 110 °C. Sem mesa bem quente, o ABS
  empena: os cantos da base sobem e a peça descola. É o material que
  mais depende da mesa quente — e de impressora fechada, para o ar em
  volta não esfriar a peça.
- **TPU:** em torno de 50 a 60 °C. O TPU gruda bem sem muito calor, e
  mesa quente demais pode deixá-lo grudado demais. Fique na parte baixa
  da faixa.

### Quando a peça descola: o que verificar, em ordem

1. **Mesa limpa?** Poeira, gordura dos dedos e resíduo de impressão
   anterior são a causa número um de descolamento. Lave a mesa com água
   e detergente neutro, enxágue bem e seque — ou limpe com álcool
   isopropílico, conforme o tipo de mesa. Não toque na área de
   impressão com os dedos depois de limpar.
2. **Primeira camada certa?** Se o bico está longe demais da mesa, o
   filamento não é "apertado" contra ela e não gruda. Se está perto
   demais, o filamento é esmagado e a primeira camada fica falhada. O
   Capítulo 4 explica o ajuste da primeira camada em detalhe.
3. **Temperatura da mesa na faixa?** Confira se o perfil do filamento
   está certo — imprimir ABS com perfil de PLA deixa a mesa em torno de
   55 °C, e o ABS descola com certeza.
4. **Corrente de ar?** Uma janela aberta ou um ventilador apontado
   para a impressora esfria a peça e provoca descolamento, principalmente
   em ABS e ASA. Impressora fechada resolve a maior parte desses casos.

Se tudo isso estiver certo e a peça ainda descolar, aí sim vale usar
reforços de aderência: *brim* (uma aba fina em volta da base) ou *raft*
(uma base completa sob a peça). Mas trate esses recursos como remédio,
não como rotina — se toda peça precisa de brim, alguma coisa na base
está errada.

### Pé de elefante: mesa quente demais

Se a base da peça sai mais larga que o resto, com uma "saia" de
plástico escorrido, a mesa está quente demais para aquele material —
ou a primeira camada está apertada demais. Baixe a temperatura da mesa
em torno de 5 °C e veja se melhora. O Bambu Studio também tem o ajuste
*Elephant foot compensation*, que recua levemente as primeiras camadas
para compensar o efeito; ele ajuda, mas não substitui a temperatura
certa.

## 8.3 Resfriamento (cooling): vento na medida certa

O ventilador da peça — o *part cooling fan* — sopra ar sobre o
filamento recém-depositado para endurecê-lo rápido. É ele que permite
imprimir pontes, balanços (*overhangs*) e detalhes pequenos sem que o
plástico mole escorra. Mas vento demais também atrapalha: esfria a
peça rápido demais, enfraquece a aderência entre camadas e, em alguns
materiais, provoca empenamento.

A lógica geral é simples: **materiais que precisam de detalhe e
resfriamento rápido gostam de vento; materiais que precisam de
aderência entre camadas e ambiente quente odeiam vento.**

### Por material

- **PLA:** ventilador forte, em torno de 80 a 100% na maior parte da
  peça. O PLA endurece rápido e fica bonito com bastante vento — é o
  que permite pontes longas e balanços acentuados. Só a primeira camada
  foge à regra: nas primeiras camadas o ventilador fica desligado ou
  bem baixo, para a peça grudar na mesa. O perfil padrão já faz isso
  sozinho.
- **PETG:** ventilador moderado, em torno de 30 a 60%. O PETG precisa
  de algum vento para os detalhes não escorrerem, mas vento demais
  deixa as camadas fracas e a peça quebra fácil. Se a sua peça de PETG
  está quebrando entre camadas, experimente baixar o ventilador antes
  de mexer em qualquer outra coisa.
- **ABS e ASA:** quase sem vento — em torno de 0 a 20%, e muitas vezes
  desligado. O ABS precisa esfriar devagar, junto com o ambiente
  quente da impressora fechada. Ventilador forte no ABS é receita para
  rachadura entre camadas e empenamento. Use vento só em detalhes
  muito pequenos, onde o plástico precisa endurecer antes da próxima
  camada passar por cima.
- **TPU:** ventilador moderado, em torno de 50 a 80%. O TPU é flexível
  e demora a endurecer; um vento moderado ajuda os detalhes sem
  prejudicar a aderência.

### Onde o resfriamento mora no programa

No Bambu Studio, o resfriamento fica nas configurações de filamento
(aba *Filament*, seção de *Cooling*) e nas configurações de processo.
Os ajustes mais úteis são a velocidade do ventilador em cada fase, o
número de camadas iniciais sem vento (para garantir a aderência) e a
redução de velocidade em camadas rápidas (*Slow down for better layer
cooling*): quando uma camada é muito rápida (peças pequenas, por
exemplo), o programa reduz a velocidade para dar tempo do plástico
esfriar antes da próxima camada.

> **Peças pequenas derretem:** se você imprime uma peça minúscula e
> ela sai deformada, torta ou com a ponta derretida, o problema quase
> sempre é falta de tempo de resfriamento, não temperatura. O bico
> volta para a mesma região antes do plástico endurecer. A solução é
> imprimir duas peças iguais ao mesmo tempo (o bico alterna entre
> elas, dando tempo de esfriar), ou ativar a redução de velocidade por
> camada. Não baixe a temperatura do bico para resolver isso — o
> defeito é de tempo, não de calor.

### O ventilador auxiliar e a câmara

Nas impressoras Bambu fechadas (como a X1C e a P1S), há ainda o
ventilador auxiliar e o controle da temperatura da câmara. Para PLA,
uma câmara muito quente é ruim — o PLA precisa esfriar, e a câmara
fechada e quente deixa os balanços moles. Muita gente imprime PLA com
a porta ou a tampa entreaberta. Para ABS e ASA, é o contrário: a
câmara precisa ficar quente, em torno de 40 a 50 °C, e a porta
fechada.

## 8.4 Retração (retraction): o fim dos fios

*Stringing* é o nome daqueles fiozinhos finos de plástico que ligam
uma parte da peça à outra — como teias de aranha entre duas torres.
Eles aparecem quando o bico se move de um ponto a outro sem imprimir:
um pouco de filamento derretido continua escorrendo pela ponta durante
o deslocamento. A **retração** resolve isso: antes do deslocamento, o
extrusor puxa o filamento um pouco para trás, tirando a pressão de
dentro do bico; ao chegar no destino, ele empurra o filamento de volta
e a impressão continua.

### Distância e velocidade

A retração tem dois ajustes principais:

- **Retraction length (distância):** o quanto o filamento é puxado
  para trás. Pouco, e o fio continua escorrendo; demais, e o filamento
  demora a voltar, deixando falhas no ponto onde a impressão recomeça
  — além de aumentar o risco de entupimento, porque o filamento
  derretido é puxado para uma região mais fria do bico.
- **Retraction speed (velocidade):** a rapidez do puxão. Rápida demais,
  pode triturar o filamento ou puxar ar para dentro; devagar demais, o
  filamento continua escorrendo antes de ser puxado.

Nas impressoras Bambu, que usam extrusão direta (o extrusor fica logo
acima do bico, sem tubo longo), as distâncias de retração são curtas:
em torno de 0,5 a 1,0 mm para PLA e PETG. Em impressoras com tubo
Bowden (o extrusor fica longe do bico), as distâncias são bem maiores,
em torno de 4 a 6 mm — porque há muito mais filamento "elástico"
dentro do tubo. Se você usa uma impressora de outra marca no Bambu
Studio, não copie os valores de uma Bambu: use os valores do perfil
da sua impressora.

A velocidade de retração fica, em geral, em torno de 30 a 45 mm/s.
Mudanças pequenas aqui fazem menos diferença do que na distância — se
o stringing persistir, mexa na distância primeiro.

### Por material

- **PLA:** retrai bem e perdoa erros. Se um PLA está com muito
  stringing, o culpado geralmente é temperatura alta demais ou
  filamento úmido, não a retração em si.
- **PETG:** o campeão do stringing. É grudento por natureza, e mesmo
  com a retração certa pode deixar alguns fios finos. A combinação que
  mais ajuda é temperatura na parte baixa da faixa + retração um pouco
  maior + velocidade de deslocamento alta.
- **ABS e ASA:** retraem bem, com pouco stringing. Como quase não usam
  ventilador, o filamento fica mole por mais tempo — mas o ABS escorre
  menos que o PETG.
- **TPU:** o mais difícil de retrair. Por ser flexível, o filamento
  comprime em vez de recuar quando é puxado — a retração quase não
  funciona. A solução é imprimir devagar, com deslocamentos rápidos e,
  se preciso, remover os fios depois com lixa fina.

### O teste de retração

Como a torre de temperatura, existe uma peça de teste para retração:
geralmente duas torres pequenas separadas por um vão, impressas várias
vezes com distâncias de retração diferentes. O procedimento é o mesmo:
imprima, compare e escolha o valor com menos fios e sem falhas no
recomeço da extrusão.

[ILUSTRAÇÃO: peça de teste de retração com duas torres e o vão entre elas, comparando uma versão com muitos fios e uma versão limpa]

Antes de culpar a retração, verifique duas coisas:

1. **Temperatura:** filamento quente demais escorre mesmo com a
   retração perfeita. Baixe alguns graus e teste de novo.
2. **Filamento úmido:** filamento com umidade estala e cria fios e
   bolhas que nenhuma retração resolve (veja a seção 8.7).

### Outros ajustes que ajudam contra o stringing

- **Z-hop:** o bico levanta um pouco (em torno de 0,2 a 0,4 mm) durante
  os deslocamentos, para não arrastar sobre a peça. Ajuda contra fios,
  mas aumenta o tempo de impressão.
- **Wipe:** ao terminar um perímetro, o bico faz um pequeno movimento
  de "limpeza" sobre a peça já impressa, tirando o resto de filamento
  da ponta. Ajuda bastante em PETG.
- **Travel speed (velocidade de deslocamento):** quanto mais rápido o
  bico cruza o vão, menos tempo o filamento tem para escorrer. Valores
  em torno de 150 a 250 mm/s são comuns nas Bambu.

## 8.5 Fluxo (flow rate): nem demais, nem de menos

O **fluxo** — *flow rate* ou *extrusion multiplier* — é o ajuste que
diz quanto filamento deve sair para cada milímetro de movimento do
bico. O valor padrão é 1,0 (ou 100%): o programa calcula a quantidade
teórica certa e o extrusor entrega exatamente isso. Na prática, cada
filamento é um pouco diferente — o diâmetro real varia, a densidade
varia, a forma como ele derrete varia — e o fluxo real fica um pouco
acima ou abaixo do ideal. Calibrar o fluxo é corrigir essa diferença.

### Sinais de fluxo alto (extrusão demais)

- Superfície áspera, com excesso de material acumulado, principalmente
  nas camadas superiores.
- Cantos e detalhes "estufados", com rebarbas nas bordas.
- Paredes mais grossas do que o modelo pedia — uma parede de 0,8 mm
  sai com 0,9 mm, por exemplo.
- O bico arrasta sobre o excesso de material nas camadas seguintes,
  deixando marcas e, às vezes, derrubando a peça.

### Sinais de fluxo baixo (extrusão de menos)

- Falhas e buracos na superfície, principalmente no topo da peça.
- Linhas da primeira camada separadas, com vãos entre elas.
- Paredes fracas, que se separam com a unha.
- Peça leve demais e quebradiça, com preenchimento falhado por dentro.

### Calibração por medição: o método do cubo de parede única

O método mais direto é medir. Imprima um cubo pequeno com uma única
parede, sem topo e sem preenchimento — o famoso *vase mode* desligado,
ou um cubo em modo de parede única. Depois meça a espessura da parede
com um paquímetro e compare com o valor que o fatiador pediu:

- Se o fatiador pediu 0,42 mm (bico de 0,4 mm) e a parede mediu
  0,46 mm, o fluxo está alto: reduza para cerca de 0,91 (0,42 ÷ 0,46).
- Se mediu 0,38 mm, o fluxo está baixo: aumente para cerca de 1,10
  (0,42 ÷ 0,38).

Faça a conta, ajuste no perfil do filamento, imprima de novo e
confirme. Duas rodadas costumam bastar.

### Calibração pelo teste do programa

O Bambu Studio tem uma rotina própria de calibração de fluxo, no menu
*Calibration*: ele imprime uma série de pequenos padrões com fluxos
diferentes — por exemplo, de 0,90 a 1,10 — e pede para você escolher o
padrão mais uniforme, sem falhas e sem excesso. É o método mais
prático para quem não tem paquímetro, e o resultado costuma ser muito
bom.

[ILUSTRAÇÃO: cartela de calibração de fluxo do Bambu Studio com vários quadradinhos lado a lado, um deles marcado como o mais uniforme]

Nas impressoras Bambu, a calibração pode ser automática: a máquina
mede o fluxo sozinha, antes da impressão, usando o sensor de fluxo
(nas X1C, por exemplo). Deixe a calibração automática ligada quando
ela existir — ela resolve a maior parte dos casos. A calibração manual
vale para impressoras sem esse recurso, ou quando você quer afinar um
filamento específico.

**Fluxo é por filamento, não por impressora.** Cada rolo — ou pelo
menos cada marca e tipo — tem seu fluxo ideal. Guarde o valor no perfil
do filamento, não no perfil de processo. Assim, trocar de PLA para
PETG troca o fluxo junto, automaticamente.

## 8.6 Pressure advance / flow dynamics: o atraso invisível

Este é o ajuste mais sutil do capítulo — e o que mais confunde quem
está começando. Para entender, pense no filamento derretido dentro do
bico como uma mola: quando o extrusor empurra, a pressão sobe, mas o
filamento não sai na hora — há um pequeno atraso. Quando o extrusor
para, a pressão continua empurrando filamento para fora por um
instante. Esse atraso é pequeno, mas em impressões rápidas ele aparece
como defeito visível.

O **pressure advance** (no Bambu Studio, *Flow Dynamics*) compensa
esse atraso: o programa adianta ou atrasa a extrusão conforme a
velocidade muda. Com o valor certo, a quantidade de filamento que sai
é a mesma em qualquer velocidade. Com o valor errado, aparecem dois
defeitos clássicos:

### Cantos inchados

Quando o bico desacelera para fazer um canto, a pressão acumulada
continua empurrando filamento — e o canto sai com um "caroço", mais
grosso que o resto da parede. É o defeito mais comum de pressure
advance baixo demais. A peça fica com os cantos arredondados e
estufados, e as dimensões externas saem maiores que o modelo.

### Falhas no início e no fim das linhas

Quando o bico acelera depois de um canto ou no início de uma linha, o
filamento demora a chegar — e o começo da linha sai falhado, fino ou
até ausente. Com pressure advance alto demais, o efeito inverte: o
programa "puxa" filamento demais nas desacelerações, e aparecem falhas
e buracos nos cantos. Ou seja: pouco pressure advance incha os cantos;
demais, fura os cantos. O ponto certo fica no meio.

### Calibração automática (Bambu)

Nas impressoras Bambu Lab, a calibração de *Flow Dynamics* é
automática: na aba *Calibration* (ou antes da impressão, se você
marcar a opção), a máquina imprime um padrão de teste, mede o
resultado com o sensor e grava o valor no perfil do filamento. É
rápido, e o valor costuma ser muito bom. Se a sua impressora tem esse
recurso, use-o — não há motivo para calibrar na mão.

### Calibração manual

Em impressoras sem calibração automática, o Bambu Studio oferece a
rotina manual: ele imprime uma peça de teste com vários segmentos, cada
um com um valor de pressure advance diferente, e você escolhe o
segmento com os cantos mais retos e uniformes. O procedimento é
parecido com o da torre de temperatura: imprima, compare, escolha.

[ILUSTRAÇÃO: peça de teste de pressure advance com vários cantos lado a lado, mostrando um canto inchado, um canto reto e um canto com falha]

Os valores típicos ficam em torno de 0,02 a 0,05 para filamentos
rígidos em extrusão direta — mas não decore números: o valor certo
depende do filamento, da temperatura e até do bico. O que importa é o
método: teste, compare, anote.

### Quando mexer — e quando não mexer

- **Mexa** quando os cantos estão visivelmente inchados ou falhados e
  o fluxo já está calibrado. Pressure advance errado imita defeito de
  fluxo — por isso calibre o fluxo primeiro.
- **Não mexa** só porque leu um número na internet. O valor de outra
  pessoa, com outro filamento e outra impressora, não é o seu valor.
- **Repita a calibração** quando trocar de filamento, de marca ou de
  bico. Um bico de 0,6 mm tem um comportamento de pressão diferente de
  um bico de 0,4 mm.

## 8.7 Filamento úmido: o vilão silencioso

Quase todo filamento absorve umidade do ar — uns mais, outros menos.
O PLA absorve devagar; o PETG, o Nylon e o TPU absorvem rápido. Um
rolo deixado aberto por semanas, principalmente em lugar úmido, vira
um rolo problemático — e os sintomas aparecem na peça antes de você
perceber a causa.

### Como identificar

- **Estalos durante a impressão:** o sintoma mais característico. A
  água dentro do filamento vira vapor dentro do bico quente e explode
  em microbolhas — você ouve pequenos estalos e estalinhos enquanto a
  peça imprime. Se a sua impressão estala, o filamento está úmido.
  Não é defeito da impressora.
- **Bolhas e crateras na superfície:** a peça sai com pequenos
  furinhos e bolhas, como se o plástico tivesse fervido. É o vapor
  escapando.
- **Acabamento fosco e áspero:** filamento úmido perde o brilho. Um
  PLA que sempre saiu brilhante e de repente sai fosco e áspero
  provavelmente pegou umidade.
- **Stringing que não some:** filamento úmido cria fios que nenhuma
  retração resolve, porque o vapor empurra o plástico para fora do
  bico durante os deslocamentos.
- **Filamento quebradiço:** rolos muito úmidos — principalmente PLA
  velho — ficam quebradiços e partem com facilidade ao desenrolar.

### Como secar

Secar filamento é devolver calor baixo e constante por horas, para a
água evaporar sem derreter o plástico:

- **Secador de filamento:** o método mais prático. São caixas com
  aquecedor e ventilador, feitas para isso. Coloque o rolo, ajuste a
  temperatura do material (em torno de 45–50 °C para PLA, 60–65 °C
  para PETG) e deixe por 4 a 6 horas. Alguns secadores permitem
  imprimir direto da caixa, o que mantém o filamento seco durante a
  impressão.
- **Forno elétrico comum:** funciona, mas exige cuidado — a
  temperatura precisa ser baixa e estável, e muitos fornos passam do
  ponto no ajuste mínimo. Use um termômetro separado e nunca deixe sem
  supervisão. Forno a gás não serve: a chama gera umidade.

> **Atenção:** secar demais também faz mal. Temperaturas altas demais
> deformam o rolo e grudam as voltas umas nas outras. Respeite a
> temperatura de cada material.

### Como guardar

Depois de seco, o filamento precisa ficar seco. Guarde os rolos em
sacos plásticos bem fechados, com saquinhos de sílica dentro — aqueles
saquinhos que vêm dentro das caixas de eletrônico. Troque a sílica
quando ela mudar de cor (a sílica que indica umidade muda de cor quando
satura). Rolos abertos sobre a mesa, em ambiente úmido, duram semanas
antes de começar a estalar.

## 8.8 O trio trabalhando junto: um diagnóstico completo

Para fechar o capítulo, um exemplo que junta tudo. Imagine a seguinte
peça: um suporte de celular em PETG, impresso com o perfil padrão. O
resultado sai ruim de três jeitos ao mesmo tempo — fios entre as
partes, cantos inchados e a superfície do topo cheia de falhas. Três
defeitos, três causas prováveis, e a tentação é mexer em tudo ao mesmo
tempo. Não faça isso. O diagnóstico segue uma ordem:

### Passo 1 — Olhe a superfície e pergunte pelo fluxo

As falhas no topo são o sintoma mais "estrutural" — elas indicam que
não está saindo filamento suficiente, ou que o filamento está saindo
com bolhas. Antes de mexer em fluxo, verifique o filamento: ele
estala durante a impressão? A superfície está fosca e com furinhos?
Se sim, o primeiro passo é secar o rolo — nenhum ajuste de fluxo
resolve filamento úmido. Depois de seco, imprima o teste de fluxo do
menu *Calibration* e ajuste o valor no perfil do filamento. Só passe
ao próximo passo com o fluxo certo e o filamento seco.

### Passo 2 — Olhe os fios e pergunte pela temperatura e pela retração

Com o fluxo resolvido, os fios que sobrarem são problema de
temperatura e retração. Imprima a torre de temperatura para esse PETG
e escolha a temperatura do andar mais limpo — provavelmente na parte
baixa da faixa, em torno de 230–235 °C. Depois, faça o teste de
retração e suba a distância um pouco, se preciso. Lembre-se: PETG
sempre deixa alguns fios. O objetivo não é zero fio — é poucos fios,
finos e fáceis de remover.

### Passo 3 — Olhe os cantos e pergunte pelo pressure advance

Com fluxo, temperatura e retração resolvidos, os cantos inchados que
sobrarem são problema de *Flow Dynamics*. Rode a calibração — automática,
se a impressora tiver; manual, se não tiver — e guarde o valor no
perfil do filamento. Imprima a peça de novo e compare os cantos com a
primeira versão: eles devem estar retos, sem caroço e sem falha.

### Passo 4 — Imprima a peça final e compare

Guarde a primeira peça ruim e coloque ao lado da peça final. A
diferença deve ser visível: superfície lisa, poucos fios, cantos
retos. Anote os valores que funcionaram — temperatura do bico, da
mesa, retração, fluxo e *Flow Dynamics* — no perfil do filamento, com
o nome da marca. Da próxima vez que usar esse rolo, esses valores já
estarão lá.

[ILUSTRAÇÃO: duas versões da mesma peça lado a lado, a primeira com fios, cantos inchados e topo falhado, e a segunda limpa e uniforme, com anotações indicando qual ajuste corrigiu cada defeito]

## 8.9 Checklist do capítulo

- [ ] Sei a faixa de temperatura do bico do meu material e já testei
      a torre de temperatura pelo menos uma vez.
- [ ] Sei a temperatura da mesa do meu material e sei limpar a mesa
      antes de imprimir.
- [ ] Sei quando usar ventilador forte (PLA) e quando desligar
      (ABS/ASA).
- [ ] Sei o que é retração e já fiz um teste para o meu PETG (ou
      outro material que dá fio).
- [ ] Calibrei o fluxo de pelo menos um filamento — por medição ou
      pelo teste do programa.
- [ ] Sei o que é *Flow Dynamics* e quando calibrar (cantos inchados
      ou falhados, com o fluxo já certo).
- [ ] Sei identificar filamento úmido (estalos, bolhas, fosco) e sei
      como secar e guardar.
- [ ] Anoto os valores que funcionam, por filamento, em vez de
      confiar na memória.

## 8.10 Glossário rápido do capítulo

- **Stringing:** fios finos de plástico entre partes da peça,
  causados por filamento escorrendo durante deslocamentos.
- **Retração (retraction):** o movimento de puxar o filamento para
  trás antes de um deslocamento, para tirar a pressão do bico.
- **Fluxo (flow rate / extrusion multiplier):** o quanto de filamento
  sai por milímetro de movimento; 1,0 é o valor teórico ideal.
- **Pressure advance / Flow Dynamics:** a compensação do atraso entre
  o comando de extrusão e a saída real do filamento.
- **Torre de temperatura:** peça de teste com cada andar impresso numa
  temperatura diferente, para escolher a melhor.
- **Warping:** quando os cantos da base da peça sobem e descolam da
  mesa.
- **Elephant's foot:** base da peça mais larga que o resto, por mesa
  quente demais ou primeira camada apertada demais.
- **Overhang:** parte da peça que avança sobre o vazio, sem apoio
  embaixo.
- **Bridge (ponte):** trecho de filamento impresso no ar, ligando dois
  pontos de apoio.
- **Z-hop:** levantamento do bico durante deslocamentos, para não
  arrastar sobre a peça.

## 8.11 O que vem a seguir

Com temperatura, retração e fluxo dominados, a peça já sai estruturalmente
boa. Falta o acabamento fino: a linha da costura, o topo liso, as
paredes externas sem marcas. É disso que trata o **Capítulo 9** —
costura, *ironing* e superfícies.

---

# Capítulo 9 — Acabamento: costura, ironing e superfícies

> **Nota sobre os nomes:** neste capítulo, os nomes de menus, botões e
> abas do programa aparecem em inglês, como aparecem no Bambu Studio
> original — por exemplo, *Seam*, *Ironing* e *Top surface pattern*.
> Dependendo do idioma configurado no seu programa, eles podem aparecer
> traduzidos. O conteúdo é o mesmo; só muda o rótulo.

No capítulo anterior, a peça saiu estruturalmente boa: temperatura,
retração e fluxo no lugar. Agora falta o acabamento fino — aquela
diferença entre uma peça que "funciona" e uma peça que parece comprada
pronta. A maior parte do acabamento se decide em poucos ajustes do
fatiador: onde fica a costura, se o topo é alisado com ferro quente
(*ironing*), em que ordem as superfícies são impressas e como as
paredes externas são feitas.

Nada aqui é obrigatório. Uma peça funcional — um suporte, uma
engrenagem, um organizador — não precisa de topo espelhado. Mas quando
a peça vai ficar à vista, ou quando você vai presentear alguém, estes
ajustes valem o tempo extra. E o melhor: quase todos são gratuitos em
tempo ou custam poucos minutos. O único caro é o *ironing*, e este
capítulo explica quando ele vale a pena.

## 9.1 Costura (seam): a cicatriz que toda impressão tem

Toda camada de uma impressão tem um começo e um fim. O bico chega num
ponto, começa a depositar o perímetro, dá a volta completa e volta ao
ponto de partida — e ali, onde o perímetro fecha, fica uma pequena
marca: um pontinho de excesso, uma leve falha, ou uma mudança sutil de
textura. Essa marca é a **costura** (*seam*). Ela existe em toda
impressão FDM, em qualquer impressora, e não há como eliminá-la por
completo. O que dá para fazer é **escolher onde ela fica** — e, com
alguns truques, deixá-la quase invisível.

### Por que a costura aparece

Quando o perímetro termina, acontecem duas coisas ao mesmo tempo: o
extrusor para de empurrar filamento (e a pressão residual empurra um
pouquinho a mais) e o bico faz a retração para se deslocar. No ponto
onde o perímetro recomeça na camada seguinte, o filamento demora um
instante para voltar à pressão ideal. O resultado é uma pequena
irregularidade — às vezes um caroço, às vezes um buraquinho — que se
repete camada após camada, sempre no mesmo lugar, formando uma linha
vertical na lateral da peça. É essa linha que você vê quando passa o
dedo na lateral de uma peça impressa e sente um "risco" vertical.

A costura fica mais visível em três situações: peças cilíndricas (não
há canto para escondê-la), filamentos brilhantes (o *silk* mostra cada
defeito) e paredes externas finas (não há material para disfarçar).
Em peças com muitos cantos e detalhes, ela quase some sozinha.

### As posições da costura

No Bambu Studio, a posição da costura é escolhida na configuração
*Seam position*, nas opções de processo. Cada opção tem um uso:

- **Aligned (alinhada):** todos os começos e fins de perímetro ficam
  no mesmo lugar, formando uma única linha vertical. É a opção mais
  comum e a mais recomendada para a maioria das peças: uma linha só,
  num lugar que você escolhe, é muito mais fácil de esconder do que
  marcas espalhadas. Se a peça tem um canto, a costura alinhada vai
  para o canto mais próximo — e ali ela some.
- **Rear (atrás):** a costura vai para o fundo da peça, do ponto de
  vista da posição dela na mesa. É a opção ideal para peças que têm
  uma "frente" óbvia — um vaso, uma miniatura, um objeto decorativo:
  a costura fica atrás, onde ninguém olha. Combine com a orientação
  da peça na mesa: gire o modelo até a parte de trás ficar para o
  fundo.
- **Random (aleatória):** cada camada começa num ponto diferente, e a
  costura vira dezenas de pontinhos espalhados por toda a superfície.
  Parece uma boa ideia — sem linha visível —, mas na prática costuma
  ser pior: a peça inteira fica com textura de "pele", cheia de
  marquinhas. Use só quando a peça for ser lixada e pintada depois,
  ou quando nenhuma posição alinhada funciona.
- **Nearest (mais próxima):** a costura fica no ponto mais próximo do
  fim do deslocamento anterior — ou seja, onde o bico já estava. É a
  opção mais rápida (menos deslocamento), mas a costura fica num lugar
  imprevisível, mudando conforme a geometria. Vale para peças
  funcionais, onde a aparência não importa e o tempo sim.

**Para começar, use *Aligned*.** Ela resolve a maioria dos casos, e
quando não resolve, a solução é girar a peça na mesa ou escolher
outra estratégia de esconderijo — não trocar para aleatório.

### Como esconder a costura

Esconder a costura é um trabalho de posicionamento, não de ajuste fino:

1. **Atrás da peça:** gire o modelo na mesa até o lado menos visível
   ficar para trás, e use *Rear* ou *Aligned* com o ponto de costura
   manual. É a solução mais simples e a mais usada.
2. **Em quinas e cantos:** se a peça tem um canto vivo — a aresta de
   uma caixa, a quina de um suporte —, coloque a costura ali. O canto
   já é uma descontinuidade natural, e a costura some nele. No Bambu
   Studio, a opção *Aligned* já faz isso sozinha na maioria dos casos:
   ela procura o canto mais próximo.
3. **Embaixo ou em superfícies que serão lixadas:** peças que vão
   apoiar na mesa, ou que serão lixadas, podem receber a costura na
   parte de baixo.
4. **Com *Scarf joint* (junta em bisel):** nas versões mais recentes
   do Bambu Studio, existe a opção *Scarf joint seam*, que faz o
   começo e o fim do perímetro se sobreporem em diagonal, como uma
   junta em bisel de marcenaria, em vez de terminarem no mesmo ponto.
   O resultado é uma costura bem mais suave, quase sem caroço. Ela
   custa um pouco de tempo e nem sempre está disponível para todos os
   perfis, mas quando está, vale testar — principalmente em peças
   cilíndricas e em filamento brilhante, onde a costura normal é mais
   visível.

[ILUSTRAÇÃO: a mesma peça cilíndrica impressa duas vezes, uma com a costura alinhada visível como linha vertical e outra com scarf joint, com a costura quase imperceptível]

### A costura e a prévia

Antes de imprimir, confira a costura na aba *Preview*: ative a
visualização da costura (o marcador de *Seam* na prévia) e veja onde
a linha vai cair. Se ela cair bem no meio da frente da peça, gire o
modelo alguns graus e fatie de novo. São trinta segundos que evitam
uma peça marcada. Muita gente só percebe a costura quando a peça já
está pronta — e aí a única solução é reimprimir ou lixar.

> **A costura não é defeito de calibração.** Se a sua costura está
> muito marcada — com caroço grande ou buraco visível —, aí sim pode
> ser retração ou *Flow Dynamics* desajustados (Capítulo 8). Mas uma
> costura discreta, uma linha fina, é normal: é a assinatura do
> processo FDM. Não persiga a costura zero; persiga a costura no lugar
> certo.

## 9.2 Ironing: o topo liso como vidro

*Ironing* é um recurso do fatiador que alisa a camada superior da
peça: depois de imprimir o topo normalmente, o bico passa de novo por
cima dele, bem devagar e bem quente, com uma quantidade mínima de
filamento — como um ferro de passar roupa alisando um tecido. O
resultado é um topo muito mais liso e uniforme, com as linhas entre os
traços quase desaparecendo. Em peças com topo plano e grande, a
diferença é impressionante: de uma superfície com linhas visíveis para
uma superfície quase lisa ao toque.

### Quando vale a pena

- **Topos planos e grandes:** tampas, bases, placas, porta-copos,
  peças decorativas com a face para cima. Quanto maior e mais plano o
  topo, maior o efeito.
- **Peças que vão ficar à vista:** o topo é a face que mais aparece
  numa peça sobre a mesa. Se a peça vai ser exposta, o *ironing* é o
  ajuste de acabamento com melhor custo-benefício.
- **Texto em relevo no topo:** letras e números no topo da peça ficam
  muito mais legíveis depois do *ironing*, porque as linhas internas
  não competem com o relevo.

### Quando não vale a pena

- **Peças funcionais escondidas:** se o topo não aparece, não gaste
  tempo alisando-o.
- **Topos pequenos ou irregulares:** em superfícies pequenas, o ganho
  é mínimo; em superfícies curvas ou cheias de detalhes, o bico passa
  por cima de geometria complicada e o resultado pode ficar pior que
  o topo normal.
- **Peças com pressa:** o *ironing* é o ajuste deste capítulo que mais
  custa tempo (veja abaixo). Se o prazo aperta, desligue.

### O custo em tempo

O *ironing* adiciona uma passada extra sobre toda a superfície do
topo, em velocidade baixa. Numa peça com topo grande, isso pode
adicionar de 10 a 30% ao tempo total de impressão — numa peça de 2
horas, são 15 a 30 minutos a mais. O programa mostra o tempo estimado
na prévia: fatie com e sem *ironing* e compare. Se o aumento for
aceitável para você, deixe ligado; se não, desligue e guarde o recurso
para as peças que merecem.

### Os ajustes principais

No Bambu Studio, o *Ironing* fica nas configurações de processo, com
algumas opções:

- **Ironing type:** escolha quais superfícies são alisadas — só o topo
  (*Top surfaces*), todas as superfícies planas, ou outras combinações.
  Para começar, use só o topo: é onde o efeito aparece e onde o custo
  é menor.
- **Ironing speed (velocidade):** o bico passa devagar, em torno de
  15 a 30 mm/s. Mais devagar alisa melhor, mas demora mais. Não suba
  muito essa velocidade — o alisamento depende do bico passar com
  calma, derretendo levemente a superfície.
- **Ironing flow (fluxo):** a quantidade de filamento depositada
  durante a passada — bem pouca, em torno de 10 a 20% do fluxo normal.
  É só o suficiente para preencher os vãos entre as linhas. Fluxo alto
  demais cria excesso e deixa o topo pior, com rebarbas; fluxo baixo
  demais não preenche nada e o efeito some.
- **Ironing spacing (espaçamento):** a distância entre as passadas do
  bico durante o alisamento, em torno de 0,1 mm. Espaçamento menor
  alisa mais, mas demora mais.

**Comece com os valores padrão do programa.** Eles são conservadores
e funcionam bem na maioria dos casos. Só ajuste se o resultado não
agradar: topo ainda com linhas visíveis, experimente baixar um pouco a
velocidade; topo com excesso e rebarba, baixe o fluxo.

### Ironing e filamento

O *ironing* funciona melhor em PLA, que funde e realisa com facilidade.
Em PETG, o resultado também é bom, mas o material grudento pode deixar
o bico arrastando um pouco de material — observe a primeira peça. Em
ABS e ASA, o *ironing* ajuda menos, porque o material esfria devagar e
a passada do bico pode marcar em vez de alisar. Em TPU, não use: o
material flexível não responde bem ao alisamento e o bico pode
arrastar a superfície.

> **Cuidado com o topo e o preenchimento:** o *ironing* alisa o topo,
> mas não corrige um topo mal impresso. Se o topo tem falhas, buracos
> ou linhas separadas (fluxo baixo, poucas camadas de topo), o ferro
> vai passar por cima do problema sem resolvê-lo. Antes de ligar o
> *ironing*, garanta que o topo já sai bom sem ele — com fluxo certo e
> camadas de topo suficientes (em geral, 4 a 6 camadas). O *ironing* é
> acabamento, não conserto.

## 9.3 Superfícies: a ordem dos traços no topo

Olhe o topo de uma peça impressa e você verá linhas — os traços do
bico, lado a lado. A forma como esses traços são organizados muda
completamente a aparência do topo: linhas retas e paralelas, linhas
concêntricas seguindo o contorno, ou espirais. No Bambu Studio, essa
escolha é o *Top surface pattern*, nas configurações de processo.

### Monotonic: o padrão recomendado

*Monotonic* é o padrão em que todos os traços do topo vão na mesma
direção, sem alternar. Em padrões comuns, o bico vai numa direção numa
faixa e volta na direção oposta na faixa seguinte — e a pequena
diferença entre os dois sentidos cria uma textura sutil de listras,
visível principalmente em filamento brilhante. No *monotonic*, todos
os traços seguem o mesmo sentido, e o topo fica uniforme, sem listras.
É o padrão recomendado para quase tudo — deixe-o como padrão e só mude
quando tiver um motivo.

### Concentric: o topo que segue o contorno

*Concentric* desenha os traços seguindo o contorno da peça, como os
anéis de uma árvore. Em peças redondas — vasos, tampas, bases
circulares —, o resultado é bonito e natural: os anéis acompanham a
forma. Em peças retangulares ou irregulares, os anéis criam cantos
estranhos e o acabamento fica pior que o *monotonic*. Use *concentric*
quando a peça for redonda e o topo for a estrela da peça.

### Outros padrões

- **Rectilinear:** linhas retas que alternam de direção a cada camada.
  É o padrão clássico, rápido e resistente. A aparência é boa, mas
  pode mostrar listras sutis em filamento brilhante — é o que o
  *monotonic* veio corrigir.
- **Archimedean chords:** uma espiral contínua, do centro para fora.
  Bonito em peças redondas, mas pode deixar uma marquinha no centro
  onde a espiral começa.
- **Hilbert curve e outros:** padrões decorativos, mais lentos, usados
  quando a textura do topo é parte do desenho. São curiosos, mas
  raramente valem o tempo extra.

[ILUSTRAÇÃO: o topo da mesma peça redonda impresso em três padrões — monotonic, concentric e rectilinear — lado a lado, mostrando a diferença de textura]

### Linhas visíveis e como suavizar

Mesmo com o melhor padrão, as linhas do topo continuam existindo — são
a natureza do processo. Para suavizá-las sem *ironing*:

- **Use camada mais fina no topo:** uma altura de camada menor (em
  torno de 0,12 a 0,16 mm) deixa as linhas menos marcadas. Custa
  tempo, mas é o ajuste mais eficaz depois do *ironing*.
- **Aumente levemente o fluxo do topo:** algumas configurações permitem
  um fluxo um pouco maior só nas camadas superiores, para as linhas se
  fundirem melhor. Pouco — em torno de 2 a 5% a mais — já ajuda; demais
  cria excesso.
- **Evite filamento brilhante em topos grandes:** o *silk* mostra cada
  linha. Se o topo precisa ficar perfeito e o filamento é brilhante,
  o *ironing* passa de opcional a quase obrigatório.

## 9.4 Paredes externas: a ordem importa

As paredes de uma peça são impressas em voltas — geralmente 2 a 4
voltas, uma dentro da outra. A ordem em que essas voltas são impressas
muda o acabamento da superfície externa, que é a face mais visível da
peça.

### A ordem padrão: de dentro para fora

O padrão do Bambu Studio imprime primeiro as paredes internas e por
último a parede externa. A lógica é estrutural: as paredes internas
servem de apoio, e a parede externa, impressa por último, fica
perfeita, sem nada encostando nela depois. Para a maioria das peças,
esta é a ordem certa — deixe como está.

### External perimeter first: quando inverter

A opção *External perimeter first* (ou *External perimeters first*)
inverte a ordem: a parede externa é impressa primeiro, e as internas
depois. Quando isso ajuda?

- **Detalhes pequenos e textos em relevo:** quando a parede externa
  tem detalhes finos, imprimi-la primeiro — com o bico frio e a
  superfície limpa — preserva o detalhe. Se as paredes internas forem
  impressas antes, o calor e a vibração podem deformar levemente a
  região.
- **Peças com balanços na parede externa:** a parede externa impressa
  primeiro tem o apoio da camada de baixo, sem o peso das paredes
  internas empurrando.

O preço da inversão é a precisão dimensional: a parede externa,
impressa sem o apoio das internas, pode sair levemente mais larga ou
com mais variação. Para peças funcionais com medidas críticas, não
inverta. Para peças decorativas com detalhes finos, teste e compare.

### Overhangs e velocidade da parede externa

A parede externa é impressa mais devagar que o resto da peça — é o
ajuste *Outer wall speed*. Devagar, o bico deposita o filamento com
mais precisão e a superfície fica mais lisa. Os perfis padrão já
deixam a parede externa mais lenta que o preenchimento; se a sua peça
tem a lateral áspera, experimente baixar a velocidade da parede
externa em torno de 20 a 30% antes de mexer em qualquer outra coisa.
É um dos ajustes com melhor retorno em acabamento por minuto de tempo
adicionado.

## 9.5 Furos e detalhes pequenos: devagar e sempre

Furos, textos pequenos e detalhes finos são os pontos fracos da
impressão FDM: o bico precisa desacelerar, mudar de direção várias
vezes num espaço minúsculo, e qualquer excesso de velocidade ou de
fluxo deforma o detalhe. Três ajustes ajudam:

### Slow down for holes: devagar nos furos

A opção *Slow down for holes* (ou equivalente no perfil de processo)
reduz a velocidade do bico quando ele está imprimindo o contorno de um
furo. Furos impressos em velocidade normal tendem a sair menores que o
modelo — o filamento é puxado para dentro da curva — e com a borda
irregular. Devagar, o furo sai redondo e no tamanho certo. Deixe essa
opção ligada sempre que a peça tiver furos funcionais — parafusos,
encaixes, eixos. O custo em tempo é mínimo, porque só os furos ficam
mais lentos.

### Small perimeters: devagar nos detalhes

O ajuste de *small perimeters speed* faz o mesmo para detalhes
pequenos em geral: perímetros curtos — textos, relevos, saliências —
são impressos mais devagar. É o ajuste que salva letras em relevo de
virarem borrões. Se o texto da sua peça sai ilegível, baixe a
velocidade de perímetros pequenos antes de aumentar o tamanho da fonte.

### Furos que precisam de precisão: o truque da folga

Mesmo com tudo certo, furos impressos em FDM costumam sair um pouco
menores que o modelo — em torno de 0,1 a 0,3 mm a menos, dependendo do
material e do tamanho do furo. Para peças funcionais, a solução é
projetar o furo um pouco maior que a medida final, ou usar a
compensação de furos do fatiador (*Hole compensation* / *XY hole
compensation*), que aumenta os furos automaticamente. Se você modela
as próprias peças, deixe uma folga de pelo menos 0,2 mm em furos para
parafusos — e teste com uma peça pequena antes de imprimir o projeto
inteiro.

## 9.6 Textura da mesa: o fundo da peça também é acabamento

O fundo da peça — a face que fica em contato com a mesa — copia a
textura da mesa. É um detalhe que muita gente esquece, mas que define
a aparência da base da peça:

- **Mesa texturizada (textured PEI):** deixa o fundo da peça com uma
  textura granulada, fosca, que disfarça marcas e esconde pequenas
  imperfeições da primeira camada. É a mesa mais tolerante: gruda bem,
  solta fácil depois de fria, e o fundo fica com aspecto profissional.
  É a melhor escolha para a maioria das peças.
- **Mesa lisa (smooth PEI):** deixa o fundo da peça liso e brilhante,
  quase espelhado. É lindo em peças decorativas — o fundo vira uma
  face de vitrine. Mas a mesa lisa mostra cada defeito da primeira
  camada, e alguns materiais (PETG, principalmente) grudam nela com
  tanta força que podem danificar o revestimento ao soltar. Use com
  PETG só com uma fina camada de cola bastão como separador.

A escolha da mesa também afeta a aderência (Capítulo 8): a mesa
texturizada gruda bem com PLA e PETG, e a lisa gruda ainda mais — às
vezes demais. Se você tem as duas, use a texturizada no dia a dia e a
lisa quando o fundo da peça for aparecer.

**Primeira camada e textura:** na mesa texturizada, a primeira camada
pode ser um pouco mais "apertada" sem prejuízo, porque a textura
esconde o excesso. Na mesa lisa, a primeira camada precisa estar
perfeita — qualquer excesso ou falha fica visível no fundo espelhado.
Se trocar de mesa, revise a primeira camada nas primeiras impressões.

## 9.7 Pós-processamento rápido: os últimos 10%

Nenhuma peça sai perfeita da impressora. O pós-processamento é o
trabalho manual de minutos que transforma uma peça boa numa peça
ótima — e a maioria dos passos abaixo leva menos de cinco minutos por
peça.

### Remover os suportes

Retire os suportes com calma, puxando na direção certa — geralmente
para fora, nunca torcendo. Use um alicate de corte pequeno para os
pontos de contato mais teimosos, e uma espátula fina para levantar a
borda do suporte. As marquinhas que ficam no ponto de contato são
normais; elas saem na lixa. Se os suportes estão grudados demais,
reveja a distância entre suporte e peça no fatiador (o Capítulo 6
explica) — suporte que não sai é problema de configuração, não de
força.

### Lixa: pouco e na ordem certa

Lixar é o pós-processamento mais útil e o mais fácil de exagerar.
Regras práticas:

- Comece com lixa grossa (em torno de 120 a 180) só nas marcas de
  suporte e na costura — nunca na peça inteira.
- Passe para lixa fina (em torno de 220 a 400) para uniformizar.
- Lixe com a peça seca e, se possível, com lixa d'água — ela entope
  menos e deixa a superfície mais uniforme.
- Lixe sempre em movimentos leves e constantes, sem pressionar num
  ponto só: o PLA amolece com o calor do atrito, e lixar com força
  num ponto só cria um buraco.
- Depois de lixar, limpe a peça com um pano úmido para tirar o pó.

Não lixe peças funcionais com medidas críticas: a lixa remove
material, e 0,2 mm de lixa já estragam um encaixe justo. Lixe só onde
a aparência importa.

### Removedor de suporte e acabamento

Para as marquinhas teimosas de suporte, um estilete afiado ou uma
lima fina resolve melhor que a lixa. Para fios de *stringing* que
sobraram, passe rapidamente a chama de um isqueiro a alguns
centímetros da peça — os fios encolhem e somem. Faça isso com a peça
longe de material inflamável, em passes rápidos, sem deixar a chama
parada: o objetivo é queimar o fio, não a peça.

### Primer: a base para pintura

Se a peça vai ser pintada, o **primer** é o passo que faz a diferença
entre uma pintura que descasca e uma que dura. O primer é uma tinta de
fundo, em spray, que preenche as microfalhas das camadas e dá
aderência para a tinta final. Aplique em camadas finas, a uns 20 cm de
distância, deixe secar entre as demãos e lixe levemente com lixa fina
entre elas. Duas demãos de primer + lixa fina deixam a peça com
aparência de injetada. Sem primer, a tinta destaca as linhas das
camadas em vez de escondê-las.

## 9.8 Checklist do capítulo

- [ ] Sei onde está a costura das minhas peças e já conferi na prévia
      antes de imprimir.
- [ ] Uso *Aligned* como padrão e sei quando trocar para *Rear* ou
      testar o *Scarf joint*.
- [ ] Sei quando o *ironing* vale a pena e quanto tempo ele custa.
- [ ] Uso *monotonic* no topo e sei quando o *concentric* fica melhor.
- [ ] Sei que a parede externa é impressa mais devagar — e por quê.
- [ ] Deixo o *slow down for holes* ligado em peças com furos.
- [ ] Sei a diferença de acabamento entre mesa texturizada e mesa lisa.
- [ ] Tenho lixa fina, alicate e estilete por perto para o
      pós-processamento.

## 9.9 Glossário rápido do capítulo

- **Costura (seam):** a marca vertical onde cada perímetro começa e
  termina, repetida camada após camada.
- **Scarf joint:** junta em bisel no começo e fim do perímetro, que
  deixa a costura mais suave.
- **Ironing:** passada extra do bico quente sobre o topo, com pouco
  filamento, para alisar a superfície.
- **Monotonic:** padrão de topo em que todos os traços seguem a mesma
  direção, sem listras.
- **Concentric:** padrão de topo em que os traços seguem o contorno da
  peça, em anéis.
- **External perimeter first:** imprimir a parede externa antes das
  internas.
- **Slow down for holes:** redução de velocidade ao imprimir o contorno
  de furos.
- **Textured / smooth:** mesa texturizada (fundo fosco e granulado) e
  mesa lisa (fundo liso e brilhante).
- **Primer:** tinta de fundo em spray, que prepara a peça para a
  pintura final.

## 9.10 O que vem a seguir

Acabamento dominado: costura escondida, topo liso, paredes limpas,
furos redondos e um pós-processamento rápido. No **Capítulo 10**,
vamos falar de impressão com várias cores e materiais — o AMS, a
troca de filamento, a torre de purga e como evitar o desperdício que
acompanha as peças coloridas.

---

# Capítulo 10 — Multicolor e AMS: cores, trocas e desperdício

> **Sobre os nomes em inglês:** neste capítulo (e em todo o guia), os menus, botões e abas do Bambu Studio aparecem em inglês, como são exibidos no programa — por exemplo, *AMS*, *Flush*, *Prime Tower* e *Paint*. Dependendo do idioma configurado no seu Bambu Studio, esses nomes podem aparecer traduzidos para o português. O conteúdo é o mesmo; só a etiqueta muda.

Imprimir em várias cores é o recurso que mais chama a atenção de quem vê uma Bambu Lab trabalhando: a impressora troca de filamento sozinha, no meio da impressão, e a peça sai colorida da mesa. Parece mágica, mas por trás há um sistema mecânico bem concreto — o AMS — e um custo real: cada troca de cor desperdiça um pouco de filamento. Este capítulo explica como o sistema funciona, como pintar o modelo, onde o desperdício acontece e como reduzi-lo sem abrir mão das cores.

## 10.1 O que é o AMS e como ele funciona

AMS é a sigla de *Automatic Material System* — o sistema de troca automática de filamento da Bambu Lab. Em vez de um único rolo alimentando o bico, o AMS guarda vários rolos e empurra um deles por vez para dentro da impressora, conforme o fatiador pede. Quando a impressão precisa de outra cor (ou outro material), o AMS recolhe o filamento atual, carrega o próximo e a impressão continua.

Cada unidade do AMS comporta **até 4 rolos**. E dá para ligar **até 4 unidades** de AMS na mesma impressora — ou seja, até 16 filamentos diferentes disponíveis numa única impressão, nas impressoras compatíveis. Na prática, a imensa maioria das pessoas usa uma única unidade, com 4 cores, e já é mais do que suficiente para a maior parte dos projetos.

Dentro do AMS há um motor e um conjunto de roletes para cada posição. Quando o fatiador pede uma troca, o AMS:

1. recolhe o filamento atual de volta para o rolo;
2. gira o rolo da próxima cor até a ponta do filamento chegar ao bico;
3. empurra o novo filamento até sair material pelo bico;
4. descarta o resto do filamento antigo que estava dentro do bico — é a purga, que veremos na seção 10.4.

Tudo isso é automático. O seu trabalho é carregar os rolos corretamente, dizer ao programa qual cor e material está em cada posição e configurar a pintura e a purga no fatiador. O resto a máquina faz.

### O que o AMS não faz

Vale alinhar as expectativas. O AMS **não mistura cores**: ele não cria um tom novo combinando dois filamentos, como uma impressora jato de tinta. Cada camada (ou cada parte da camada) sai numa única cor, e a troca acontece entre uma cor e outra. Degradês suaves e misturas não existem — o que existe é a troca de cores em blocos, camada por camada ou região por região.

Ele também não transforma qualquer filamento em filamento multicolor: materiais muito flexíveis (como TPU macio) ou muito abrasivos e frágeis não passam bem pelo sistema, e o próprio Bambu Studio avisa quando um material não é recomendado para o AMS. Na dúvida, use o rolo externo para esses materiais.

## 10.2 Carregando os rolos e configurando as cores

Antes de fatiar, o AMS precisa saber o que está em cada posição. O fluxo é o seguinte:

1. Abra a tampa do AMS e coloque o rolo no compartimento, com o filamento saindo por baixo, no sentido do alimentador.
2. Empurre a ponta do filamento pelo tubo até o alimentador puxar sozinho. Você vai sentir o motor agarrar o filamento — é o sinal de que ele foi aceito.
3. Na aba *Device* do Bambu Studio, ou na tela da impressora, confira cada posição: o programa tenta identificar o filamento pela etiqueta RFID dos rolos originais Bambu Lab. Rolos de outras marcas aparecem como desconhecidos, e aí você informa manualmente o material (PLA, PETG e assim por diante) e a cor.
4. Na aba *Prepare*, os filamentos carregados aparecem na lista de filamentos da placa. É ali que você escolhe qual cor vai para qual parte do modelo.

**A cor que você informa importa.** O Bambu Studio usa a cor configurada para mostrar a prévia colorida da peça e para calcular as trocas. Se você disser que o rolo é vermelho e ele é azul, a prévia vai mostrar vermelho, o fatiador vai trocar na hora certa, mas a peça sairá azul — e você só vai descobrir no fim. Confira as cores antes de imprimir, principalmente quando trocar os rolos entre uma impressão e outra.

### A ponta do filamento

A ponta do filamento é o detalhe que mais causa falha de carregamento no AMS. A ponta deve estar **cortada reta, sem dobra e sem rebarba**. Uma ponta torta ou amassada enrosca no tubo, o alimentador não consegue puxar e a impressora para com erro de carregamento.

O hábito certo é: sempre que for guardar um rolo ou trocar de cor, corte a ponta com um alicate de corte, em ângulo reto, e só então empurre no alimentador. Parece exagero, mas esse corte de dois segundos evita a maior parte dos erros de AMS. O Capítulo 11 volta a esse assunto na parte de entupimentos e falhas de alimentação.

## 10.3 Pintando o modelo: Color Painting

Depois de carregar as cores, o passo seguinte é dizer ao fatiador **onde vai cada cor**. Isso é feito com a ferramenta de pintura de cores, o *Color Painting*, na barra de ferramentas da aba *Prepare* (o ícone de pincel, ou o botão *Paint* na barra lateral quando o objeto está selecionado).

O Bambu Studio oferece três ferramentas principais de pintura:

### Pincel (Brush)

O pincel pinta a superfície do modelo onde você clica e arrasta. Você escolhe a cor na paleta, ajusta o tamanho do pincel e pinta direto sobre o modelo em 3D. É a ferramenta mais livre — boa para letras em relevo, olhos de um boneco, detalhes de uma peça decorativa.

Dica prática: gire o modelo enquanto pinta. O pincel só alcança a superfície visível; o outro lado da peça continua com a cor original. Pinte, gire, confira e repita.

### Balde (Fill / Bucket)

O balde preenche uma região inteira de uma só vez. Clique numa face e o programa preenche toda a área conectada com a cor escolhida — por exemplo, toda a base de um chaveiro, ou toda a lateral de uma caixa. É a ferramenta mais rápida quando as cores seguem a geometria da peça (cada face, uma cor).

Cuidado com o balde em modelos com muitas faces pequenas: ele preenche por face conectada, então um detalhe que parece uma coisa só pode exigir vários cliques. Nesse caso, o pincel costuma ser mais rápido.

### Pintura por altura (Height Range)

A pintura por altura colore o modelo em faixas horizontais: tudo abaixo de certa altura numa cor, tudo acima noutra. É a forma mais simples de fazer peças em duas cores — por exemplo, uma plaquinha com a base de uma cor e o texto em relevo de outra, ou um vaso com a base escura e o corpo claro.

Para usar, defina a faixa de altura (em milímetros) e a cor. O programa mostra a divisão na prévia. É a ferramenta mais previsível das três: não depende de você acertar o traço do mouse, e o resultado é sempre uma linha reta na altura escolhida.

### Pintar por objeto: dividir para colorir

Nem sempre é preciso pintar. Quando o modelo é formado por **várias partes separadas** — por exemplo, um boneco com corpo, cabeça e acessórios em arquivos diferentes, ou um conjunto de peças numa mesma mesa — você pode atribuir uma cor a cada objeto inteiro, sem pintar nada.

Para isso, selecione o objeto na lista de objetos (ou clique nele na mesa) e escolha o filamento dele no painel de filamentos. Cada objeto sai numa cor, e o fatiador faz as trocas entre objetos automaticamente.

[ILUSTRAÇÃO: captura da aba Prepare com a ferramenta Paint aberta, mostrando um chaveiro sendo pintado com o pincel em uma segunda cor]

## 10.4 A troca de filamento: Prime Tower e o "poop" de purga

Toda vez que o AMS troca de cor, o filamento novo precisa empurrar o resto do filamento antigo para fora do bico. Se isso acontecesse em cima da peça, a cor antiga contaminaria a cor nova — um fio vermelho no meio de uma área branca. Por isso o Bambu Studio purga o filamento antigo **fora da peça**, de duas formas:

### A torre de purga (Prime Tower)

A *Prime Tower* é uma pequena torre impressa ao lado da peça, na mesma mesa. Sempre que há uma troca de cor, o bico vai até a torre e deposita ali o filamento de transição, até a cor nova sair limpa. Só depois ele volta para a peça.

A torre é ativada automaticamente quando a impressão usa mais de uma cor — você a vê na prévia, ao lado do modelo. Ela ocupa espaço na mesa e consome filamento, mas é ela que garante que a troca de cor aconteça fora da peça. Sem a torre, a contaminação de cor apareceria na peça.

Nas configurações de processo, na seção de multicolor, dá para ajustar o tamanho da torre. Uma torre maior é mais segura (mais material para limpar o bico), mas gasta mais. Para a maioria das peças, o tamanho padrão funciona bem.

### O "poop" de purga

Além da torre, a impressora expele um pequeno monte de filamento purgado na parte de trás da mesa — o famoso *poop* (a comunidade chama assim, sem cerimônia). É o filamento antigo sendo empurrado para fora do bico antes da torre, uma purga rápida que limpa o grosso da cor anterior.

O *poop* cai na bandeja de coleta atrás da mesa. Esvazie a bandeja de tempos em tempos — se ela encher, os montes de filamento podem atrapalhar o movimento da mesa. É só resíduo: não tem reaproveitamento prático, vai para o lixo (ou para a caixa de sobras, se você guarda filamento para testes — veja o Capítulo 12).

### Quantas trocas, afinal?

Cada troca de cor custa tempo e filamento. Uma peça com duas cores trocando a cada camada tem dezenas de trocas; a mesma peça com as cores divididas por altura (base de uma cor, topo de outra) tem **uma única troca**. Essa é a diferença mais importante deste capítulo: **o número de trocas depende de como as cores estão distribuídas no modelo**, não só de quantas cores existem.

Antes de imprimir, olhe na prévia quantas trocas o fatiador previu e quanto filamento de purga será gasto. Se o número assustar, reorganize as cores — a seção 10.5 mostra como.

## 10.5 O desperdício: por que multicolor gasta tanto (e como reduzir)

Impressão multicolor gasta mais filamento do que impressão de uma cor só, e o motivo é simples: a cada troca, o bico precisa ser limpo, e essa limpeza é filamento jogado fora. Em peças com muitas trocas, o filamento de purga pode passar do filamento da própria peça. Isso não é defeito da impressora — é o preço da troca de cor num sistema de bico único. Mas dá para reduzir muito com as técnicas certas.

### Volumes de purga (Flush Volumes)

O *Flush Volume* é a quantidade de filamento purgada em cada troca, em milímetros cúbicos. O Bambu Studio calcula um valor padrão para cada par de cores — trocar de preto para branco exige mais purga do que trocar de branco para amarelo, porque o preto contamina mais.

Você pode ajustar esses volumes na janela de configurações de purga (o botão *Flushing Volumes* na aba *Prepare*, ao lado da lista de filamentos). A regra é: **reduza com cuidado e teste**. Diminuir demais a purga deixa a cor antiga aparecendo na cor nova — um branco levemente cinza, um amarelo esverdeado. Aumentar demais é jogar filamento fora.

### Purgar no preenchimento (Flush into Infill / Flush into Object)

Aqui está a técnica que mais economiza filamento em impressão multicolor. Em vez de purgar tudo na torre, o fatiador pode purgar **dentro da peça**, no preenchimento (*infill*) ou em partes internas que não aparecem.

- *Flush into Infill*: o filamento de transição é depositado dentro da peça, como parte do preenchimento. O interior da peça fica com cores misturadas, mas ninguém vê o interior.
- *Flush into Object*: o filamento de transição vai para dentro de outro objeto da mesma impressão — por exemplo, uma peça de teste ou um objeto que será impresso de qualquer forma.

Essas duas opções ficam nas configurações de processo, na seção de multicolor. Ative *Flush into Infill* sempre que a peça tiver preenchimento suficiente para absorver a purga — em peças com 15% a 20% de preenchimento, boa parte da purga some para dentro da peça e a torre encolhe. Em peças ocas ou com preenchimento muito baixo, há pouco espaço interno, e a torre continua fazendo a maior parte do trabalho.

### Outras formas de reduzir o desperdício

- **Menos trocas por camada:** prefira dividir as cores por altura ou por objeto, em vez de misturar cores na mesma camada. Cada camada com duas cores é uma troca; uma peça com as cores empilhadas verticalmente troca uma vez só.
- **Imprima várias peças iguais de uma vez:** as trocas acontecem por camada, não por peça. Imprimir quatro chaveiros iguais na mesma mesa custa praticamente as mesmas trocas que imprimir um só — o custo de purga se divide entre as peças.

> **Regra de bolso:** antes de imprimir uma peça multicolor, confira na prévia quanto do filamento total é purga. Se a purga passar de metade do total, vale repensar a pintura — quase sempre há uma forma de cortar as trocas pela metade sem mudar o visual da peça.

## 10.6 Usando o AMS com material de suporte

O AMS não serve só para cores — ele também troca **materiais**. E a aplicação mais útil disso é o material de suporte: imprimir a peça num material e os suportes noutro, que se solta com facilidade ou dissolve em água.

Os dois casos mais comuns:

- **Suporte em PETG para peça em PLA (ou o contrário):** PLA e PETG não grudam bem um no outro. Imprimindo os suportes em PETG sob uma peça de PLA, o suporte se solta com muito menos esforço do que um suporte do mesmo material — e a superfície da peça fica mais limpa. O Capítulo 6 explica os suportes em detalhe; aqui o ponto é que o AMS torna essa combinação automática.
- **Filamento de suporte solúvel:** existem filamentos próprios para suporte que dissolvem em água. A peça vai para um recipiente com água depois de impressa, o suporte some e sobra só a peça, com a superfície inferior perfeita. É mais caro e mais lento, mas é a melhor solução para peças com geometrias internas complicadas.

Para configurar, atribua o material de suporte na seção de suportes do perfil de processo (a opção de material de suporte) e carregue o rolo correspondente numa posição do AMS. O fatiador faz as trocas sozinho — e sim, cada troca de material também tem purga, então o custo de desperdício se aplica aqui também. Vale a pena quando a peça tem suportes difíceis de remover à mão.

### Filamento de suporte e filamento de purga: não confunda

Dois materiais que aparecem nas conversas sobre AMS e que não são a mesma coisa:

- **Filamento de suporte** é o material usado para imprimir os suportes — pode ser um material comum (PETG) ou um material solúvel feito para isso.
- **Filamento de purga** não é um produto: é só o nome que se dá ao filamento descartado durante a purga (o *poop* e a torre). Não existe um rolo de "filamento de purga" para comprar — a purga usa os próprios filamentos da impressão.

## 10.7 AMS lite vs. AMS: as diferenças práticas

Quem tem uma impressora da linha A1 encontra o **AMS lite**, uma versão mais simples e aberta do sistema. Quem tem X1 ou P1 encontra o **AMS** fechado, em forma de caixa. Os dois fazem a mesma coisa — trocar filamentos automaticamente — mas com diferenças práticas importantes:

| | AMS | AMS lite |
|---|---|---|
| Formato | Caixa fechada | Aberto, rolos expostos |
| Posições | 4 por unidade, até 4 unidades | 4 rolos |
| Proteção contra umidade | A caixa fechada protege mais; aceita sílica dentro | Rolos expostos ao ar do ambiente |
| Filamentos flexíveis | Não recomendado | Aceita melhor o TPU, por ter caminho mais curto e menos curvas |
| Troca de rolo | Abrir a tampa, encaixar o rolo | Encaixar o rolo no suporte, bem visível |
| Custo | Mais caro | Mais barato |

Na prática: o AMS fechado é melhor para quem imprime materiais que sofrem com umidade e para quem quer empilhar várias unidades. O AMS lite é mais simples de carregar, mais barato e lida melhor com TPU — mas deixa os rolos expostos ao ar, então num ambiente úmido os rolos absorvem umidade mais rápido.

O que não muda: a pintura, a purga, a torre e as técnicas de economia deste capítulo valem exatamente iguais para os dois. O fatiador não distingue um do outro na hora de fatiar — a diferença está no hardware, não no programa.

## 10.8 Dicas para o AMS não travar

A maior parte dos problemas de AMS não é defeito — é manejo. Quatro cuidados resolvem quase tudo:

### Rolo mal enrolado

Um rolo com o filamento enrolado de forma frouxa, com voltas cruzadas ou com a ponta solta por baixo das outras voltas, trava dentro do AMS: o filamento prende, o motor força e a impressora para com erro de alimentação. Ao abrir um rolo novo, confira o enrolamento — as voltas devem estar paralelas e firmes. E **nunca solte a ponta do filamento** sem segurar o rolo: se a ponta escapar e se enfiar por baixo das voltas, o rolo está praticamente perdido para o AMS (dá para desenrolar à mão e reenrolar, mas dá trabalho).

### Ponta do filamento

Como já dito na seção 10.2: ponta cortada reta, sem dobra e sem rebarba, sempre. Uma ponta torta é a causa número um de falha de carregamento. Corte antes de carregar e corte de novo antes de guardar o rolo.

### Umidade

Filamento úmido fica quebradiço — e filamento quebradiço quebra dentro do tubo do AMS, no meio da impressão. O pedaço quebrado entope o caminho e a troca falha. Se o filamento estala durante a impressão ou quebra ao dobrar, seque o rolo antes de usar no AMS. No AMS fechado, mantenha sílica dentro da caixa e troque-a quando ela saturar (ela muda de cor). No AMS lite, guarde os rolos que não estão em uso em sacos fechados com sílica.

### Rolos de outras marcas e rolos quase vazios

Rolos de outras marcas funcionam no AMS, mas atenção a dois detalhes: o diâmetro do carretel e o peso. Carretéis muito largos ou muito estreitos podem não girar bem dentro da caixa do AMS; carretéis de papelão podem soltar fibras e deformar com a umidade.

Rolo quase vazio também é fonte de problema: quando sobra pouco filamento, ele tende a enrolar mais frouxo e a ponta final vem curvada, seguindo o formato do carretel. Se a impressão precisa de mais filamento do que resta no rolo, o AMS não completa sozinho com outro rolo igual, a menos que você configure a função de *auto-refill*. Para peças grandes, comece com rolo cheio.

## 10.9 Checklist: antes de imprimir em multicolor

- [ ] Rolos carregados nas posições certas, com material e cor conferidos no programa.
- [ ] Pontas dos filamentos cortadas retas.
- [ ] Modelo pintado — confira a prévia colorida, girando o modelo para ver todos os lados.
- [ ] *Prime Tower* ativada e posicionada sem invadir a área da peça.
- [ ] *Flush into Infill* ativado, se a peça tem preenchimento suficiente.
- [ ] Volumes de purga conferidos — reduza só o que você testou antes.
- [ ] Tempo e consumo conferidos na prévia — incluindo o filamento de purga.
- [ ] Bandeja de coleta do *poop* esvaziada.
- [ ] Sílica do AMS em dia (no AMS fechado).

## 10.10 O que vem a seguir

Você já sabe como o AMS funciona, como pintar um modelo e onde o desperdício se esconde. No **Capítulo 11**, vamos para o outro lado da moeda: quando a impressão dá errado — entupimentos, falhas de aderência, *stringing*, *warping* — como identificar a causa e como resolver, problema por problema.

---

# Capítulo 11 — 20 problemas comuns, com causa e solução

## Introdução: como diagnosticar antes de consertar

Quase todo defeito de impressão tem mais de uma causa possível. A
tentação é mexer em cinco parâmetros de uma vez e torcer para que um
deles resolva — e quando a peça sai boa, você não sabe o que funcionou.
Na semana seguinte, o problema volta e você começa do zero de novo.

O método deste capítulo é simples e vale para os 20 problemas abaixo:

1. **Olhe a peça com calma.** Anote o que você vê: onde o defeito
   aparece (só na base? só no topo? em toda a peça?), quando ele
   começa (primeira camada? no meio?) e se acontece sempre ou só às
   vezes. O sintoma é a sua pista mais valiosa.
2. **Suspeite da causa mais comum primeiro.** Cada problema deste
   capítulo lista as causas da mais comum para a menos comum. Comece
   pela primeira da lista — na maioria das vezes, é ela.
3. **Mude UMA coisa por vez.** Ajuste um parâmetro, imprima uma peça
   pequena de teste (um cubo de calibração, por exemplo) e compare.
   Se melhorar, você achou a causa. Se piorar, volte atrás e tente a
   próxima.
4. **Anote o que mudou.** Um caderninho, uma nota no celular, um
   arquivo de texto: registre o que você ajustou, em que direção e
   qual foi o resultado. Daqui a três meses, quando o problema
   reaparecer, esse registro vale mais do que qualquer vídeo.

## Antes de mexer em qualquer parâmetro: as cinco verificações de 2 minutos

Antes de abrir a lista de problemas, passe por estas cinco
verificações. Elas resolvem uma parte surpreendente dos defeitos —
e, quando não resolvem, pelo menos eliminam as causas mais bobas
antes de você começar a ajustar parâmetros.

1. **A mesa está limpa?** Passe o dedo: se houver poeira, gordura
   ou resíduo de impressão anterior, lave a mesa com água morna e
   detergente neutro e seque bem. Mesa suja é a causa número um de
   descolamento (problema 11.1) e contamina o diagnóstico de quase
   todos os outros problemas.
2. **O filamento no programa é o mesmo que está na impressora?**
   Confira o perfil de filamento selecionado na aba *Preparar*:
   material, marca e cor. Imprimir PETG com perfil de PLA — ou o
   contrário — dá errado em temperatura, aderência e fluxo ao mesmo
   tempo, e nenhum ajuste de parâmetro resolve.
3. **O bico é o mesmo do perfil?** Se você trocou o bico de 0,4 mm
   por um de 0,6 mm (ou o contrário) e não atualizou o perfil da
   impressora, todos os cálculos de fluxo e de largura de linha
   saem errados.
4. **O filamento está seco?** Se o rolo está aberto há semanas, se
   houve dias úmidos ou se você ouve estalos durante a impressão,
   suspeite de umidade (problema 11.15) antes de culpar qualquer
   parâmetro.
5. **A primeira camada saiu boa?** Acompanhe os primeiros minutos:
   linhas unidas, sem falhas e sem ondulação. Se a primeira camada
   está ruim, pare a impressão ali — o resto não vai melhorar
   sozinho (problema 11.7).

Se as cinco verificações passaram e o problema continua, aí sim
abra o problema correspondente abaixo e siga a lista de causas na
ordem.

Um último aviso de vocabulário: neste capítulo os nomes de menus,
botões e parâmetros do programa aparecem em inglês, exatamente como
são exibidos no Bambu Studio — *Slice*, *Nozzle*, *Retraction*,
*Z-hop* e assim por diante. Dependendo do idioma configurado no seu
programa, eles podem aparecer traduzidos; o nome em inglês é o que
vale para encontrar o parâmetro.

---

## 11.1 Peça descolando da mesa

### Sintoma

A peça começa bem, mas em algum momento se solta da mesa — às vezes
inteira, às vezes só de um lado, e a impressora continua imprimindo no
ar, formando um emaranhado de filamento. Em mesas flexíveis, a peça
pode até ser encontrada caída ao lado da mesa no fim da impressão.

### Causas prováveis

1. **Mesa suja.** Gordura dos dedos, poeira e resíduos de impressões
   anteriores são a causa número um. A aderência cai drasticamente
   numa mesa suja, mesmo que ela pareça limpa a olho nu.
2. **Primeira camada mal ajustada.** Se o bico está longe demais da
   mesa, o filamento não é pressionado contra ela e gruda pouco.
3. **Temperatura da mesa baixa demais para o material.** PLA pede mesa
   em torno de 55–65 °C; PETG e ABS pedem mais.
4. **Área de contato pequena.** Peças altas e estreitas, ou com a base
   muito pequena, têm pouca área grudada e descolam com facilidade.
5. **Corrente de ar ou ambiente frio.** Uma janela aberta ou um
   ventilador apontado para a impressora resfria a peça e a mesa.

### Solução

1. Limpe a mesa: água morna com detergente neutro, esfregando com uma
   esponja macia, depois enxágue e seque completamente. Em mesas
   texturizadas, a lavagem com água e detergente funciona melhor do
   que álcool isopropílico. Depois de limpa, evite tocar na superfície
   com os dedos.
2. Refaça o nivelamento da mesa e confira a primeira camada na prévia:
   as linhas devem estar levemente achatadas e unidas, sem falhas
   entre elas.
3. Suba a temperatura da mesa em 5 °C por vez (por exemplo, de 55 para
   60 °C no PLA) e teste.
4. Ative a aba de aderência (*brim*) nas configurações de processo:
   *Build plate adhesion type → Brim*. Uma borda de 5–10 mm ao redor
   da peça aumenta a área grudada sem mudar o modelo. Para peças com
   base muito pequena, use *Raft* — uma base inteira sob a peça.
5. Imprima longe de janelas e correntes de ar. Em impressoras abertas,
   uma caixa ou uma tampa improvisada ao redor já ajuda.

### Prevenção

- Limpe a mesa a cada poucas impressões, e sempre que tocar nela com
  as mãos.
- Acompanhe os primeiros minutos de toda impressão: se a primeira
  camada estiver boa, a chance de descolar cai muito.
- Guarde a mesa de impressão longe de poeira quando não estiver
  usando.

## 11.2 Warping — cantos levantados

### Sintoma

Os cantos da base da peça se levantam da mesa durante a impressão,
como se a peça estivesse "encolhendo" para dentro. A base fica
arqueada, a peça balança quando apoiada na mesa e, em casos graves,
ela descola por completo. É muito comum em peças grandes e planas,
principalmente em ABS e ASA.

### Causas prováveis

1. **Contração do material ao resfriar.** O plástico quente encolhe
   quando esfria; os cantos, que esfriam primeiro, puxam o resto da
   peça para cima.
2. **Mesa fria demais para o material.** ABS e ASA pedem mesa em torno
   de 90–110 °C; abaixo disso, a base esfria rápido demais.
3. **Ambiente frio ou com corrente de ar.** O contraste entre a mesa
   quente e o ar frio acelera a contração.
4. **Primeira camada fraca.** Se a primeira camada não grudou bem, os
   cantos têm menos resistência para segurar a contração.

### Solução

1. Suba a temperatura da mesa: para ABS/ASA, em torno de 95–110 °C;
   para PETG, em torno de 70–85 °C. Suba de 5 em 5 °C.
2. Ative o *brim* (largo, em torno de 8–15 mm) ou o *raft* — a borda
   extra segura os cantos e absorve parte da contração.
3. Reduza a velocidade da ventoinha de resfriamento nas primeiras
   camadas (*Fan speed* nas primeiras camadas perto de 0%) para a
   base não esfriar depressa demais.
4. Imprima com a impressora fechada (ou cubra uma impressora aberta)
   e afaste-a de janelas e ventiladores. O ar ao redor da peça deve
   estar o mais estável possível.
5. Se nada resolver, considere imprimir com PLA uma peça que não exige
   ABS — o PLA encolhe bem menos.

### Prevenção

- Para ABS e ASA, prefira impressora fechada e ambiente sem corrente
  de ar.
- Modele cantos arredondados em peças grandes e planas: cantos vivos
  concentram a tensão da contração.
- Use *brim* por padrão em peças com base grande em ABS/ASA.

[ILUSTRAÇÃO: foto de uma peça com os cantos da base visivelmente levantados, ao lado da mesma peça impressa com brim, com a base reta]

## 11.3 Entupimento do bico

### Sintoma

O filamento para de sair — ou sai em fio fino, irregular, com falhas.
Às vezes a impressora continua se movendo, mas nada é depositado. Em
outros casos, o extrusor faz um "clique" repetido, tentando empurrar o
filamento sem conseguir. O problema pode aparecer no meio de uma
impressão que começou perfeita.

### Causas prováveis

1. **Resíduo carbonizado dentro do bico.** Filamento queimado ou
   sujeira acumulada estreita a passagem.
2. **Filamento com umidade ou de má qualidade.** Bolhas de vapor
   dentro do filamento e impurezas travam o fluxo.
3. **Temperatura do bico baixa demais para o material.** O filamento
   não funde por completo e o extrusor não consegue empurrá-lo.
4. **Retração excessiva.** O filamento quente é puxado para uma parte
   fria do extrusor, onde endurece e forma um tampão.
5. **Troca de material sem purga suficiente.** Restos do material
   anterior, com temperatura de fusão maior, ficam no bico.

### Solução

1. Aqueça o bico na temperatura do material (em torno de 220 °C para
   PLA) e empurre o filamento manualmente pelo tubo até sair um fio
   contínuo. Se sair, o entupimento era leve.
2. Se não sair, faça um *cold pull*: aqueça o bico, empurre o
   filamento, deixe esfriar até em torno de 90–100 °C e puxe o
   filamento de uma vez — ele traz a sujeira junto. Repita duas ou
   três vezes até a ponta sair limpa.
3. Em último caso, troque o bico. Bicos são peças de desgaste: se o
   problema volta sempre, o bico pode estar gasto ou com o furo
   alargado.
4. Depois de desentupir, suba a temperatura do bico em 5 °C e observe
   se o fluxo fica estável.
5. Reduza a retração se o entupimento acontece sempre no mesmo ponto
   da impressão: *Retraction length* para em torno de 0,5–1,0 mm em
   extrusão direta (Bambu Lab) é um bom ponto de partida.

### Prevenção

- Use filamento de marca confiável e guarde-o seco (veja o problema
  11.15).
- Ao trocar de material, purgue bem o bico até sair só o material
  novo.
- Não deixe o bico aquecido parado por muito tempo sem extrusão:
  o filamento parado dentro dele carboniza.

## 11.4 Stringing — fios entre partes

### Sintoma

Fios finos de plástico ligam uma parte da peça à outra, como teia de
aranha. Eles aparecem principalmente em impressões com várias torres,
buracos ou partes separadas, onde o bico viaja de um ponto a outro
sem imprimir. Os fios são fáceis de remover com a mão, mas em peças
com muitos detalhes o acabamento fica ruim.

### Causas prováveis

1. **Retração insuficiente.** O filamento continua escorrendo do bico
   enquanto ele viaja entre duas partes.
2. **Temperatura do bico alta demais.** O filamento fica mais fluido e
   escorre com mais facilidade.
3. **Filamento úmido.** A umidade vira vapor e empurra o filamento
   para fora do bico.
4. **Velocidade de deslocamento baixa.** O bico demora a chegar ao
   próximo ponto, dando tempo para o filamento escorrer.

### Solução

1. Aumente a retração em passos pequenos: suba o *Retraction length*
   em torno de 0,2 mm por vez e teste. Em impressoras Bambu, valores
   entre 0,5 e 1,0 mm costumam bastar; acima disso, o risco é de
   entupimento (problema 11.3).
2. Baixe a temperatura do bico em 5 °C por vez, até o menor valor em
   que o material ainda funde bem.
3. Ative o *Wipe while retracting* (limpar o bico durante a retração)
   e o *Avoid crossing walls* nas configurações de processo — o bico
   passa a viajar por dentro da peça, onde um fiozinho não aparece.
4. Aumente a *Travel speed* (velocidade de deslocamento) em torno de
   10–20% para o bico chegar mais rápido ao próximo ponto.
5. Se os fios persistirem, seque o filamento (problema 11.15).

### Prevenção

- Faça um teste de retração (uma torrinha de teste) sempre que trocar
  de marca ou de material — cada filamento pede um ajuste diferente.
- Guarde o filamento seco: umidade é uma das causas mais comuns de
  stringing teimoso.

## 11.5 Under-extrusion — falhas, linhas faltando

### Sintoma

A peça sai com linhas falhando, paredes finas demais, furos
inesperados e camadas que não se completam. Ao olhar contra a luz, dá
para ver através das paredes. A peça fica frágil e, em casos graves,
parece uma esponja. O problema pode aparecer em toda a peça ou só em
certos trechos.

### Causas prováveis

1. **Fluxo (flow rate) baixo.** Sai menos filamento do que o programa
   calculou.
2. **Bico parcialmente entupido.** O fluxo sai irregular, com
   interrupções.
3. **Temperatura do bico baixa.** O filamento não funde o suficiente
   e o extrusor não consegue empurrá-lo na velocidade pedida.
4. **Velocidade de impressão alta demais.** O bico pede mais filamento
   do que o extrusor consegue entregar.
5. **Filamento escorregando no extrusor.** A engrenagem do extrusor
   patina — às vezes por tensão fraca da mola, às vezes por filamento
   com diâmetro irregular.
6. **Diâmetro do filamento configurado errado.** Se o programa acha
   que o filamento tem 1,75 mm e ele tem 1,70 mm, o cálculo de fluxo
   sai errado.

### Solução

1. Faça a calibração de fluxo do Bambu Studio (menu *Calibration →
   Flow rate*): o programa imprime padrões e você escolhe o melhor.
   Ajuste o *Flow ratio* em passos de 0,02.
2. Suba a temperatura do bico em 5 °C e observe se as falhas somem.
3. Reduza a velocidade de impressão em torno de 20–30% para testar
   se o problema é capacidade de extrusão.
4. Confira o diâmetro real do filamento com um paquímetro em três
   pontos do rolo e corrija o valor no perfil de filamento
   (*Filament diameter*).
5. Limpe a engrenagem do extrusor: poeira de filamento acumulada faz
   a engrenagem patinar.
6. Se as falhas aparecem sempre no mesmo ponto, suspeite de
   entupimento parcial (problema 11.3).

### Prevenção

- Calibre o fluxo uma vez para cada filamento novo.
- Não imprima no limite de velocidade do material: filamentos
  comuns têm um limite de fluxo em torno de 15–25 mm³/s; acima
  disso, as falhas aparecem.
- Mantenha o extrusor limpo e o tubo de filamento sem curvas
  apertadas.

## 11.6 Over-extrusion — excesso, bolhas

### Sintoma

A peça sai com excesso de material: bolhas e caroços na superfície,
cantos inchados, detalhes pequenos entupidos de plástico e dimensões
maiores do que o modelo. A primeira camada pode ficar com ondulações
e o bico pode arrastar no excesso acumulado (veja também o problema
11.16).

### Causas prováveis

1. **Fluxo (flow rate) alto.** Sai mais filamento do que o programa
   calculou.
2. **Primeira camada com o bico perto demais da mesa.** O material
   é espremido para os lados e forma ondulações.
3. **Temperatura do bico alta demais.** O filamento fica fluido
   demais e espalha.
4. **Diâmetro do filamento configurado errado.** Se o programa acha
   que o filamento tem 1,75 mm e ele tem 1,80 mm, sai material demais.

### Solução

1. Faça a calibração de fluxo (menu *Calibration → Flow rate*) e
   reduza o *Flow ratio* em passos de 0,02 até as bolhas sumirem.
2. Afaste o bico da mesa levemente: ajuste o *Z-offset* para cima em
   torno de 0,02–0,05 mm, ou refaça o nivelamento.
3. Baixe a temperatura do bico em 5 °C por vez.
4. Meça o diâmetro real do filamento com paquímetro e corrija o valor
   no perfil de filamento (*Filament diameter*).
5. Confira a prévia em *Preview*: se as linhas da primeira camada se
   sobrepõem muito, o fluxo está alto.

### Prevenção

- Calibre o fluxo para cada filamento novo — não copie o valor de
  outro rolo.
- Desconfie de filamento barato com diâmetro irregular: meça antes
  de imprimir peças de precisão.

## 11.7 Primeira camada ruim — muito grudada ou muito solta

### Sintoma

A primeira camada é a base de tudo, e quando ela sai errada a peça
inteira sofre. Dois extremos são comuns: **muito solta** — as linhas
ficam separadas, como espaguete, e a peça descola; ou **muito
grudada** — as linhas são espremidas, formam ondulações, o bico
arrasta no material e a base fica com textura de "elefante" (veja
também o problema 11.17). O ideal é o meio-termo: linhas levemente
achatadas, unidas umas às outras, sem falhas nem sobreposição.

### Causas prováveis

1. **Distância bico–mesa errada.** Longe demais, o filamento não é
   pressionado; perto demais, ele é espremido.
2. **Mesa desnivelada.** Um lado fica bom e o outro, ruim.
3. **Mesa suja ou com resíduo.** A aderência varia de um ponto a
   outro.
4. **Velocidade da primeira camada alta demais.** O filamento não tem
   tempo de grudar.
5. **Temperatura da primeira camada baixa.** O material esfria antes
   de aderir.

### Solução

1. Refaça o nivelamento da mesa com mesa e bico aquecidos, na
   temperatura de impressão.
2. Imprima um teste de primeira camada — um quadrado fino cobrindo
   boa parte da mesa — e ajuste o *Z-offset* em passos de 0,02 mm
   até as linhas ficarem unidas e lisas.
3. Reduza a velocidade da primeira camada para em torno de 20–30
   mm/s (*Initial layer speed*).
4. Suba a temperatura da mesa em 5 °C e a do bico em 5 °C só na
   primeira camada (*Initial layer nozzle temperature*).
5. Limpe a mesa antes do teste — sem mesa limpa, nenhum ajuste de
   altura é confiável.

### Prevenção

- Acompanhe a primeira camada de toda impressão nova. Cinco minutos
  de atenção no início economizam horas de impressão perdida.
- Refaça o nivelamento sempre que trocar o bico ou mover a
  impressora de lugar.

[ILUSTRAÇÃO: comparação lado a lado de três primeiras camadas — linhas separadas e soltas, linhas unidas e lisas, e linhas espremidas com ondulações]

## 11.8 Layer shift — camadas deslocadas

### Sintoma

A peça sai com um degrau repentino: a partir de certa altura, todas
as camadas estão deslocadas para o lado, como se alguém tivesse
empurrado a peça no meio da impressão. O deslocamento pode ser pequeno
(um ou dois milímetros) ou grande, e pode acontecer uma ou várias
vezes na mesma peça.

### Causas prováveis

1. **Colisão do bico com a peça.** Uma parte levantada ou empenada
   bate no bico e a impressora perde a posição (veja o problema
   11.16).
2. **Velocidade ou aceleração alta demais.** O motor perde passos
   quando precisa mudar de direção depressa demais.
3. **Correia frouxa ou polia solta.** A correia do eixo X ou Y
   escorrega e a posição se perde aos poucos.
4. **Peça descolando da mesa.** A peça se move na mesa e as camadas
   seguintes saem fora do lugar.
5. **Impressora instável.** A mesa balança ou a impressora vibra
   sobre uma superfície mole.

### Solução

1. Confira se a peça descolou ou empenou: se sim, resolva primeiro o
   problema 11.1 ou 11.2.
2. Reduza a velocidade de impressão e a aceleração em torno de 20–30%
   e teste com a mesma peça.
3. Verifique a tensão das correias: elas devem estar firmes, sem
   folga, mas sem estarem esticadas ao ponto de cantar. Aperte os
   parafusos das polias.
4. Ative o *Z-hop* (problema 11.16) para o bico não bater na peça
   durante os deslocamentos.
5. Coloque a impressora sobre uma superfície firme e nivelada. Se a
   mesa treme quando a impressora trabalha, troque o apoio.

### Prevenção

- Revise correias e polias a cada poucos meses — é manutenção de
  rotina, não conserto de emergência.
- Não imprima no limite de velocidade em peças altas: quanto mais
  alta a peça, maior o braço de alavanca de qualquer batida.

## 11.9 Ringing / ghosting — ondulações perto de cantos

### Sintoma

Perto de cantos, letras e mudanças bruscas de direção, a superfície
da peça mostra ondulações — linhas que repetem o formato do canto e
vão sumindo aos poucos, como um eco. O defeito é mais visível em
superfícies lisas e brilhantes, e não afeta a resistência da peça,
só o acabamento.

### Causas prováveis

1. **Velocidade e aceleração altas demais.** A impressora vibra ao
   frear e acelerar nos cantos, e a vibração marca a peça.
2. **Estrutura da impressora vibrando.** Mesa frouxa, impressora
   sobre superfície instável ou peças soltas amplificam a vibração.
3. **Pressão avançada (pressure advance) desajustada.** O fluxo não
   acompanha as mudanças de velocidade e o canto fica marcado.

### Solução

1. Reduza a velocidade das paredes externas (*Outer wall speed*) para
   em torno de 30–50 mm/s — a parede externa é a que aparece, e
   imprimi-la mais devagar melhora o acabamento sem custar muito
   tempo.
2. Reduza a aceleração (*Acceleration*) em torno de 20–30%.
3. Verifique se a impressora está firme: aperte parafusos, confira a
   mesa e coloque a impressora sobre uma base rígida.
4. Faça a calibração de pressão avançada (menu *Calibration → Flow
   dynamics*): com o valor certo, os cantos ficam mais limpos.
5. Se o problema persistir só em um eixo, suspeite de correia frouxa
   nesse eixo (veja o problema 11.8).

### Prevenção

- Use velocidades menores nas paredes externas por padrão — o ganho
  de qualidade compensa os poucos minutos a mais.
- Evite apoiar a impressora sobre móveis que vibram junto com ela.

## 11.10 Costura muito visível

### Sintoma

Uma linha vertical percorre a lateral da peça, do início ao fim —
é a costura, o ponto onde cada camada começa e termina. Em peças
cilíndricas ela aparece como uma cicatriz reta; em peças com cantos,
ela pode ficar escondida. Quando a costura está muito marcada, ela
forma uma saliência ou uma falha visível ao longo de toda a altura.

### Causas prováveis

1. **Posição da costura mal escolhida.** O modo padrão alinha todos
   os inícios de camada no mesmo ponto, o que concentra o defeito.
2. **Retração desajustada no início da camada.** Sobra ou falta
   material no ponto de início.
3. **Pressão avançada desajustada.** O fluxo demora a estabilizar
   no começo de cada camada.

### Solução

1. Mude o modo da costura: em *Seam position*, experimente *Aligned*
   (alinhada num canto, onde ela some no ângulo), *Nearest* (a mais
   próxima, espalha um pouco) ou *Random* (aleatória — esconde a
   linha, mas espalha pequenas marcas pela peça). Para peças com
   canto vivo, *Aligned* no canto é quase sempre a melhor escolha.
2. Ative o *Wipe* (limpeza do bico ao fim da camada) se ainda não
   estiver ativo.
3. Ajuste a retração em passos pequenos (problema 11.4): costura
   com bolha indica retração curta demais; costura com falha indica
   retração longa demais.
4. Calibre a pressão avançada (menu *Calibration → Flow dynamics*).

### Prevenção

- Sempre confira a costura na prévia: na aba *Preview*, o ponto de
  início de cada camada aparece marcado. Se ele cair no meio de uma
  superfície lisa e visível, mude o modo antes de imprimir.
- Em peças decorativas, prefira *Aligned* num canto traseiro ou
  inferior.

[ILUSTRAÇÃO: prévia no Bambu Studio mostrando os pontos de costura marcados numa peça cilíndrica, com a costura alinhada num canto]

## 11.11 Suporte que não sai ou marca demais

### Sintoma

Depois da impressão, o suporte não quer sair: gruda na peça, quebra
em pedacinhos ou arranca lascas do modelo ao ser removido. No outro
extremo, quando o suporte sai, ele deixa marcas profundas na
superfície que tocava — uma textura áspera ou pequenos buracos onde o
suporte encostava.

### Causas prováveis

1. **Distância entre suporte e peça (Z distance) pequena demais.**
   O suporte funde com a peça.
2. **Interface de suporte com densidade alta demais.** A camada de
   contato fica sólida e gruda.
3. **Suporte do tipo errado para a peça.** Suporte em árvore (*Tree*)
   e suporte normal (*Normal*) se comportam muito diferente.
4. **Material de suporte igual ao da peça.** Sem material solúvel ou
   de interface diferente, a separação depende só da distância.

### Solução

1. Aumente o *Top Z distance* (distância entre o topo do suporte e a
   peça) para em torno de 0,15–0,25 mm — com bico de 0,4 mm, algo
   perto de 0,2 mm costuma separar bem sem deixar a superfície
   despencar.
2. Reduza a densidade da interface do suporte (*Support interface
   density*) para em torno de 60–80% e use apenas 2–3 camadas de
   interface.
3. Troque o tipo de suporte: *Tree* (árvore) toca a peça em poucos
   pontos e sai mais fácil em superfícies curvas; *Normal* sustenta
   melhor áreas planas e grandes.
4. Em impressoras com AMS, use um material de interface diferente
   (por exemplo, PETG como interface de uma peça de PLA, ou vice-
   versa): materiais diferentes não grudam um no outro e o suporte
   sai limpo.
5. Remova o suporte com a peça ainda morna, com alicate de corte e
   paciência — puxar com força arranca lascas.

### Prevenção

- Antes de imprimir, olhe a prévia e confira onde os suportes tocam
  a peça: evite suporte em superfícies que ficarão visíveis.
- Faça um teste pequeno com o mesmo material e os mesmos parâmetros
  de suporte antes de imprimir uma peça grande.

## 11.12 Buracos e falhas no topo

### Sintoma

O topo da peça — superfícies planas e horizontais — sai com buracos,
falhas ou uma textura de "grade" aparecendo por baixo. Em peças com
topo curvo, o defeito aparece como degraus ou rasgos. A peça parece
incompleta por cima, mesmo com as laterais perfeitas.

### Causas prováveis

1. **Poucas camadas de topo.** O preenchimento interno aparece
   através de um topo fino demais.
2. **Preenchimento (infill) muito baixo.** O topo não tem onde se
   apoiar e afunda entre as linhas do preenchimento.
3. **Under-extrusion no topo.** Falta material justamente onde a
   superfície precisa fechar (veja o problema 11.5).
4. **Velocidade alta nas camadas de topo.** O filamento não tem tempo
   de preencher os vãos.

### Solução

1. Aumente o número de camadas de topo (*Top shell layers*) para
   4–6 camadas em peças comuns; em peças com preenchimento baixo,
   5–7 camadas.
2. Suba o preenchimento para em torno de 15–25% ou troque o padrão
   de preenchimento para *Grid* ou *Gyroid*, que sustentam melhor o
   topo.
3. Ative o *Ironing* (alisamento) nas configurações de processo: o
   bico passa de novo sobre o topo, quente e sem extrusão, alisando
   a superfície. Deixe a velocidade de *Ironing* baixa (em torno de
   15–30 mm/s).
4. Reduza a velocidade das camadas de topo (*Top surface speed*) em
   torno de 20–30%.

### Prevenção

- Peças com topo plano e grande pedem mais camadas de topo e mais
  preenchimento — não economize nos dois ao mesmo tempo.
- Confira o topo na prévia, camada por camada: buracos no topo
  aparecem no fatiamento antes de aparecer na peça.

## 11.13 Paredes com frestas — gaps entre linhas

### Sintoma

As paredes da peça mostram frestas: linhas paralelas que não se
encostam, deixando vãos por onde entra luz. A peça fica frágil, pode
vazar líquido e o acabamento fica áspero. As frestas aparecem
principalmente em paredes finas e em curvas.

### Causas prováveis

1. **Under-extrusion.** Falta material para preencher a largura da
   parede (veja o problema 11.5).
2. **Largura de linha incompatível com a espessura da parede.** Se a
   parede tem 1,0 mm e a linha tem 0,45 mm, sobram 0,1 mm sem
   preencher.
3. **Poucas paredes (perímetros).** Com um só perímetro, qualquer
   falha vira fresta.
4. **Sobreposição entre preenchimento e parede baixa demais.** O
   preenchimento não encosta na parede e deixa um vão.

### Solução

1. Resolva primeiro qualquer under-extrusion (problema 11.5):
   calibre o fluxo e confira o bico.
2. Aumente o número de paredes (*Wall loops*) para 3–4 em peças
   funcionais. Mais paredes também deixam a peça mais forte.
3. Ative o *Detect thin walls* (detectar paredes finas) nas
   configurações de processo — o fatiador passa a preencher paredes
   que antes eram ignoradas por serem finas demais.
4. Aumente a sobreposição entre preenchimento e parede (*Infill/wall
   overlap*) para em torno de 20–30%.
5. Se a parede do modelo tem espessura estranha (por exemplo,
   1,0 mm), ajuste a largura de linha (*Line width*) para um valor
   que divida a espessura — ou modele a parede com espessura múltipla
   da largura de linha.

### Prevenção

- Ao modelar, faça paredes com espessura múltipla da largura de
  linha do seu bico (para bico de 0,4 mm: 0,8 mm, 1,2 mm, 1,6 mm...).
- Use pelo menos 2–3 paredes por padrão em peças que precisam de
  resistência.

## 11.14 Peça quebrando entre camadas — baixa adesão entre camadas

### Sintoma

A peça se parte ao longo de uma camada, como se fosse feita de folhas
empilhadas. Às vezes ela quebra na mão com pouca força; às vezes
rachaduras aparecem sozinhas depois de um tempo. As camadas se
separam com facilidade, e a quebra é sempre horizontal, na junção
entre duas camadas.

### Causas prováveis

1. **Temperatura do bico baixa demais.** As camadas não fundem uma
   na outra.
2. **Resfriamento forte demais.** A ventoinha esfria a camada antes
   da próxima chegar, e elas não se soldam.
3. **Velocidade alta demais.** A camada anterior já esfriou quando a
   próxima é depositada.
4. **Material úmido.** Bolhas de vapor enfraquecem a união entre
   camadas (veja o problema 11.15).
5. **Altura de camada grande demais para o bico.** Camadas muito
   altas têm menos área de contato entre si.

### Solução

1. Suba a temperatura do bico em 5–10 °C. Para ABS e ASA, trabalhe
   na faixa alta recomendada pelo fabricante do filamento.
2. Reduza a velocidade da ventoinha de resfriamento (*Fan speed*)
   para em torno de 30–50% em ABS/ASA — ou desligue-a por completo
   nas primeiras camadas. Em PLA, reduza para em torno de 50–70%
   se a peça estiver quebrando.
3. Reduza a velocidade de impressão em torno de 20–30%.
4. Reduza a altura de camada: para bico de 0,4 mm, fique em torno de
   0,16–0,24 mm quando a resistência entre camadas importa.
5. Seque o filamento antes de tentar outros ajustes (problema 11.15).

### Prevenção

- Peças funcionais pedem temperatura mais alta e resfriamento menor
  do que peças decorativas.
- Oriente a peça na mesa de forma que o esforço principal não caia
  sobre a junção entre camadas: a resistência entre camadas é sempre
  menor do que ao longo da camada.

## 11.15 Filamento estalando / bolhas — umidade

### Sintoma

Durante a impressão, o filamento estala, chia ou solta vaporzinho no
bico. A peça sai com bolhas, furinhos e superfície áspera, e o fluxo
fica irregular. O problema piora em rolos abertos há semanas e em
dias úmidos — e some quando você abre um rolo novo.

### Causas prováveis

1. **Filamento absorveu umidade do ar.** PLA, PETG e principalmente
   nylon e TPU absorvem água; ao passar pelo bico quente, a água vira
   vapor e forma bolhas.
2. **Armazenamento inadequado.** Rolo aberto, fora de saco fechado,
   em ambiente úmido.
3. **Rolo novo já úmido.** Alguns rolos chegam úmidos de fábrica,
   principalmente os mais baratos.

### Solução

1. Seque o filamento: use um secador de filamento, ou o forno da
   impressora se ela tiver essa função, ou um forno comum em
   temperatura baixa e controlada (em torno de 45–55 °C para PLA,
   60–65 °C para PETG, por algumas horas). Nunca use temperatura
   alta demais — o filamento pode amolecer e grudar no rolo.
2. Depois de seco, imprima uma peça de teste: se os estalos sumiram e
   a superfície ficou lisa, o problema era umidade.
3. Se não tiver secador, guarde o rolo num saco fechado com sílica
   por um ou dois dias — ajuda, mas é mais lento do que secar com
   calor.
4. Em casos extremos, descarte o trecho inicial do rolo: a parte de
   fora absorve mais umidade do que o miolo.

### Prevenção

- Guarde os rolos em sacos vedados com sachês de sílica, de
  preferência em caixa fechada com desumidificador.
- Anote a data de abertura em cada rolo: rolos abertos há mais de um
  ou dois meses em clima úmido quase sempre precisam de secagem.
- Nylon, TPU e PETG pedem mais cuidado que PLA — seque-os antes de
  imprimir, não depois de ver o defeito.

[ILUSTRAÇÃO: foto de uma peça com bolhas e superfície áspera por umidade, ao lado da mesma peça impressa com o filamento seco, com superfície lisa]

## 11.16 Bico arrastando na peça — colisão, Z-hop

### Sintoma

Durante os deslocamentos, o bico raspa na peça já impressa: você ouve
um barulho de arrasto, vê marcas de raspagem no topo e, em casos
graves, o bico empurra a peça, desloca camadas (problema 11.8) ou
derruba a peça da mesa. O defeito aparece mais em peças com partes
altas e em impressões com várias peças na mesa.

### Causas prováveis

1. **Over-extrusion.** O excesso de material forma saliências que o
   bico encontra no caminho (veja o problema 11.6).
2. **Warping ou cantos levantados.** A peça sobe e invade o caminho
   do bico (veja o problema 11.2).
3. **Z-hop desativado.** O bico não levanta durante os
   deslocamentos e raspa na superfície.
4. **Primeira camada com excesso.** Ondulações na base levantam a
   peça inteira.

### Solução

1. Ative o *Z-hop* nas configurações de processo (*Z-hop type → Normal*
   ou *Spiral*) com altura em torno de 0,2–0,4 mm. O bico passa a
   levantar a cada deslocamento, evitando a raspagem. O custo é um
   pouco mais de tempo de impressão.
2. Resolva a causa de fundo: se há over-extrusion, calibre o fluxo
   (problema 11.6); se há warping, ajuste mesa e *brim* (problema
   11.2).
3. Ative o *Avoid crossing walls* para o bico viajar por dentro da
   peça em vez de cruzar as paredes.
4. Reduza a velocidade de deslocamento (*Travel speed*) em torno de
   10–20% se as batidas continuarem.

### Prevenção

- Deixe o *Z-hop* ativado por padrão em impressões com várias peças
  ou com partes altas e finas.
- Nunca ignore marcas de raspagem no topo: elas são o aviso de que
  a próxima batida pode deslocar a peça inteira.

## 11.17 Elephant's foot — base alargada

### Sintoma

A base da peça fica mais larga do que o resto — um "pé de elefante"
de um ou dois milímetros ao redor do contorno inferior. A peça não
encaixa onde deveria, e a base tem uma borda visível que não existe
no modelo.

### Causas prováveis

1. **Bico perto demais da mesa.** A primeira camada é espremida e o
   material transborda para os lados.
2. **Primeira camada quente demais.** O material fica mole por mais
   tempo e escorre.
3. **Mesa quente demais.** A base permanece mole nas primeiras
   camadas e cede sob o peso das camadas de cima.

### Solução

1. Ajuste o *Z-offset* para cima em passos de 0,02 mm, ou refaça o
   nivelamento — a primeira camada deve ficar levemente achatada,
   não esmagada.
2. Use a compensação de pé de elefante do programa: *Elephant foot
   compensation* com valor em torno de 0,1–0,2 mm — o fatiador
   encolhe só as primeiras camadas para compensar o alargamento.
3. Baixe a temperatura da mesa em 5 °C e a temperatura da primeira
   camada do bico em 5 °C.
4. Se o problema for só estético, lixe a base depois da impressão —
   mas o ideal é corrigir a causa, porque base alargada também
   indica primeira camada espremida demais, o que pode afetar a
   aderência das camadas seguintes.

### Prevenção

- Calibre a primeira camada (problema 11.7) antes de imprimir peças
  que precisam encaixar em algo.
- Deixe a compensação de *elephant foot* ativada com um valor pequeno
  por padrão se você imprime muitas peças funcionais.

## 11.18 Impressão parando no meio / filamento acabando

### Sintoma

A impressão para no meio: a impressora continua se movendo, mas nada
sai do bico, ou a impressora para de vez e mostra erro. Outra versão
do mesmo problema: o filamento acaba no meio da peça e a impressora
não percebe — ou percebe, mas você não está por perto para trocar.

### Causas prováveis

1. **Filamento acabou.** O rolo terminou no meio da impressão.
2. **Filamento embolado no rolo.** O fio se cruzou e travou, e o
   extrusor não consegue puxar.
3. **Entupimento no meio da impressão.** O fluxo para de repente
   (veja o problema 11.3).
4. **Queda de energia ou falha no cartão microSD.** Em impressoras
   sem bateria ou sem recuperação, a impressão morre.
5. **Sensor de filamento desligado ou com defeito.** A impressora não
   detecta que o filamento acabou.

### Solução

1. Se o filamento acabou e a impressora pausou: troque o rolo,
   empurre o filamento até sair pelo bico e retome a impressão. Nas
   Bambu Lab com AMS, a troca para outro rolo do mesmo material pode
   ser automática — configure o *AMS auto refill* na aba
   *Dispositivo*.
2. Se o filamento embolou: desenrole o trecho embolado com calma,
   reenrole o rolo com o fio sempre tensionado e nunca solte a ponta
   sem prendê-la nos furos laterais do carretel.
3. Se houve entupimento, siga o problema 11.3 e retome a impressão
   do ponto em que parou, se a impressora oferecer a opção de
   retomada (*Resume*).
4. Se a impressão morreu por falta de energia: em impressoras com
   recuperação de queda de energia, retome; sem ela, a peça está
   perdida — meça a altura impressa e, se valer a pena, imprima só o
   restante do modelo e cole as partes.
5. Confira se o sensor de filamento está ativado nas configurações
   da impressora.

### Prevenção

- Antes de imprimir peças longas, pese o rolo ou confira na prévia
  quanto filamento a peça vai gastar — e compare com o que resta no
  rolo.
- Use o *AMS auto refill* ou deixe um rolo reserva do mesmo material
  carregado.
- Nunca solte a ponta do filamento sem prendê-la: é assim que o rolo
  embola.

## 11.19 Cores trocando errado no multicolor

### Sintoma

Numa impressão multicolor (AMS ou outro sistema de troca), as cores
saem erradas: uma cor aparece onde deveria estar outra, há manchas
da cor anterior dentro da nova, ou a troca acontece no lugar errado
da peça. Às vezes a impressora troca de cor, mas a peça sai toda de
uma cor só.

### Causas prováveis

1. **Ordem das cores no AMS diferente da do projeto.** O programa
   acha que a posição 1 é vermelha, mas o rolo vermelho está na
   posição 2.
2. **Purga insuficiente na troca.** Resta material da cor anterior
   no bico e ele contamina a nova cor.
3. **Cores atribuídas ao objeto errado.** No modelo, a parte que
   deveria ser azul foi pintada de verde.
4. **Filamentos de materiais diferentes no AMS.** Trocar PLA por
   PETG no meio da impressão não funciona bem — as temperaturas são
   diferentes.

### Solução

1. Confira a correspondência de cores antes de imprimir: na aba
   *Preparar*, compare cada posição do AMS com a cor usada no
   modelo. Corrija no programa ou troque os rolos de lugar — o
   importante é que os dois lados concordem.
2. Aumente o volume de purga (*Flushing volumes*) nas configurações
   de troca de filamento, principalmente ao trocar de cor escura
   para cor clara — trocas de preto para branco pedem o maior volume
   de purga.
3. Use a torre de purga (*Prime tower*) quando o modelo tiver trocas
   frequentes: ela absorve o material de transição fora da peça.
4. Na ferramenta de pintura (*Paint*), confira parte por parte qual
   cor foi aplicada — um clique errado pinta a região inteira com a
   cor errada.
5. Use o mesmo material em todas as posições do AMS numa mesma
   impressão (todo PLA, por exemplo).

### Prevenção

- Antes de enviar, olhe a prévia colorida camada por camada: erros
  de cor aparecem na prévia antes de aparecer na peça.
- Mantenha uma ordem fixa de cores no AMS (por exemplo, sempre o
  branco na posição 1) para não precisar conferir do zero a cada
  impressão.
- Ao trocar de cor escura para clara, aumente a purga — é a troca
  que mais mancha.

## 11.20 Tempo estimado muito diferente do real

### Sintoma

O Bambu Studio estima 2 horas, mas a impressão leva 3. Ou estima 5
horas e termina em 3 horas e meia. A diferença é grande o suficiente
para atrapalhar o planejamento — você programa a impressão para a
noite e ela termina de madrugada, ou vice-versa.

### Causas prováveis

1. **Aceleração real diferente da configurada.** A estimativa usa os
   valores do perfil; se a impressora limita a aceleração no
   firmware, o tempo real cresce.
2. **Calibrações automáticas antes da impressão.** Nivelamento,
   calibração de fluxo e de pressão avançada levam vários minutos e
   não entram na estimativa do fatiador.
3. **Trocas de cor e purgas.** Cada troca de filamento no AMS leva
   tempo — e em peças multicolor com muitas trocas, esse tempo soma
   horas.
4. **Aquecimento e resfriamento.** O tempo para aquecer bico e mesa
   e para a impressora estabilizar não está na estimativa.
5. **Velocidade limitada pelo fluxo máximo do material.** Se o
   filamento não consegue fundir na velocidade pedida, a impressora
   desacelera — e o tempo real aumenta.

### Solução

1. Some uma margem à estimativa: em impressões comuns, acrescente em
   torno de 10–15%; em impressões multicolor, acrescente o tempo de
   cada troca (em torno de 1–2 minutos por troca) multiplicado pelo
   número de trocas.
2. Desative as calibrações automáticas que você não precisa em cada
   impressão: na tela de envio (*Send*), desmarque a calibração de
   fluxo quando o filamento já foi calibrado — ela leva vários
   minutos.
3. Reduza o número de trocas de cor no modelo: agrupe as cores por
   altura ou por região, em vez de alternar a cada camada.
4. Confira os limites de aceleração e velocidade no perfil da
   impressora: se os valores do perfil são maiores do que a máquina
   consegue, a estimativa sempre será otimista.
5. Depois de algumas impressões, anote a diferença entre estimado e
   real para os seus perfis mais usados — esse fator de correção
   pessoal vale mais do que qualquer fórmula.

### Prevenção

- Nunca programe uma impressão longa contando com o tempo estimado
  ao minuto: deixe sempre uma folga.
- Para peças multicolor, fatie e olhe o número de trocas na prévia
  antes de prometer um prazo.

---

## Tabela-resumo: sintoma → onde aprofundar

| Sintoma | Para aprofundar |
|---|---|
| Peça descolando da mesa | Capítulo 4 — primeira camada e aderência |
| Warping (cantos levantados) | Capítulo 4 — primeira camada; Capítulo 9 — materiais (ABS/ASA) |
| Entupimento do bico | Capítulo 8 — calibração de fluxo; Capítulo 9 — materiais |
| Stringing (fios entre partes) | Capítulo 8 — retração e pressão avançada |
| Under-extrusion | Capítulo 8 — calibração de fluxo |
| Over-extrusion | Capítulo 8 — calibração de fluxo |
| Primeira camada ruim | Capítulo 4 — primeira camada e nivelamento |
| Layer shift (camadas deslocadas) | Capítulo 8 — velocidades e aceleração |
| Ringing / ghosting | Capítulo 8 — velocidades e aceleração |
| Costura muito visível | Capítulo 6 — paredes e costura; Capítulo 8 — pressão avançada |
| Suporte que não sai ou marca demais | Capítulo 6 — suportes |
| Buracos e falhas no topo | Capítulo 5 — preenchimento e camadas de topo |
| Paredes com frestas | Capítulo 5 — paredes e preenchimento |
| Peça quebrando entre camadas | Capítulo 9 — materiais; Capítulo 8 — temperatura e resfriamento |
| Filamento estalando / bolhas (umidade) | Capítulo 9 — armazenamento de filamento |
| Bico arrastando na peça (Z-hop) | Capítulo 6 — deslocamentos; Capítulo 8 — velocidades |
| Elephant's foot (base alargada) | Capítulo 4 — primeira camada |
| Impressão parando no meio | Capítulo 1 — primeira impressão; Capítulo 7 — AMS |
| Cores trocando errado no multicolor | Capítulo 7 — AMS e impressão multicolor |
| Tempo estimado diferente do real | Capítulo 3 — perfis; Capítulo 7 — AMS |

---

## O que vem a seguir

Você já sabe reconhecer os 20 problemas mais comuns, descobrir a
causa mais provável e corrigir um parâmetro por vez. No **Capítulo
12**, vamos juntar tudo num fluxo de trabalho completo: do modelo
baixado à peça finalizada, com os checklists de cada etapa — o
resumo prático de todo o guia.

---

# Capítulo 12 — Economia de filamento: onde cortar sem enfraquecer a peça

> **Sobre os nomes em inglês:** neste capítulo (e em todo o guia), os menus, botões e abas do Bambu Studio aparecem em inglês, como são exibidos no programa — por exemplo, *Infill*, *Walls*, *Support* e *Brim*. Dependendo do idioma configurado no seu Bambu Studio, esses nomes podem aparecer traduzidos para o português. O conteúdo é o mesmo; só a etiqueta muda.

Filamento é o custo que mais pesa no dia a dia de quem imprime. Um rolo de PLA de 1 kg custa, em valores aproximados, entre R$ 80 e R$ 150, dependendo da marca — e ele acaba mais rápido do que parece, principalmente quando cada peça sai com preenchimento alto, paredes grossas e suportes enormes. A boa notícia: dá para economizar muito filamento sem deixar a peça fraca. O segredo é saber **onde o filamento vai** e cortar no lugar certo.

Este capítulo mostra as maiores fontes de gasto e, para cada uma, o corte que enfraquece a peça e o corte que não enfraquece. No fim, você também vai aprender a calcular o custo de cada peça — porque economizar sem saber quanto cada peça custa é chutar no escuro.

## 12.1 As maiores fontes de gasto

Antes de cortar qualquer coisa, vale entender para onde vai o filamento numa impressão típica. Numa peça comum, em valores aproximados:

- **Preenchimento (*infill*):** de 15% a 40% do filamento, dependendo da densidade escolhida. É a maior fonte de gasto em peças grandes e ocas.
- **Paredes (*walls*):** de 20% a 35%. Peças pequenas e detalhadas gastam proporcionalmente mais em paredes do que em preenchimento.
- **Suportes (*support*):** de 0% a 30% — zero quando a peça não precisa de suporte, e uma parcela enorme quando precisa de muito.
- **Purga e torre:** em impressão de uma cor só, quase zero. Em multicolor, pode passar de 50% do total (o Capítulo 10 explica por quê).
- **Brim e raft:** de 2% a 10%. O *brim* é uma borda fina ao redor da base da peça; o *raft* é uma base inteira impressa sob a peça. Os dois são descartados depois.

Repare que **preenchimento, paredes e suportes** respondem pela maior parte do gasto em quase toda impressão. É ali que estão as economias — e é ali também que moram os erros de quem corta no lugar errado.

> **A regra de ouro deste capítulo:** a resistência de uma peça vem, na maior parte, das **paredes externas e da orientação** — não do preenchimento. Peças com 100% de preenchimento são pesadas, caras e, na maioria dos casos, apenas um pouco mais resistentes do que a mesma peça com 15% a 20%. Corte no preenchimento primeiro; mexa nas paredes por último.

## 12.2 Reduzir o preenchimento com inteligência

O preenchimento é a estrutura interna da peça. Ele existe para dar apoio às camadas de cima (o teto da peça) e para dar alguma rigidez ao conjunto. Mas ele não precisa ser denso — e o padrão faz mais diferença do que a porcentagem.

### Padrões leves: Lightning e Gyroid

Dois padrões merecem destaque para quem quer economizar:

- **Lightning:** um padrão que coloca material só onde é estruturalmente necessário — basicamente, ramificações que sustentam o teto da peça e quase nada nas laterais. Com densidade em torno de 10% a 15%, o *Lightning* sustenta o topo da peça gastando uma fração do filamento de um preenchimento comum. É ideal para peças decorativas e objetos que não sofrem esforço. A limitação: a peça fica mais frágil nas laterais, porque por dentro ela é quase oca. Não use em peças funcionais que vão sofrer pancada ou peso.
- **Gyroid:** um padrão de ondas que distribui a resistência em todas as direções. É mais resistente que os padrões retilíneos na mesma densidade e imprime rápido, sem muitas mudanças de direção do bico. Com densidade em torno de 10% a 15%, o *Gyroid* dá uma peça leve e surpreendentemente rígida — um bom meio-termo entre economia e resistência. É o padrão que recomendamos como padrão de uso geral quando o objetivo é economizar sem arriscar.

Outros padrões comuns — *Grid*, *Triangles*, *Cubic* — também funcionam, mas gastam mais para a mesma resistência, ou imprimem mais devagar. O *Grid*, por exemplo, é rápido, mas o bico cruza as linhas já impressas e pode gerar atrito; o *Cubic* é resistente, mas denso demais para quem quer economizar.

### A densidade certa para cada uso

Em valores aproximados, como ponto de partida:

- **Peças decorativas** (vasos, bonecos, enfeites): preenchimento entre 5% e 15%, com *Lightning* ou *Gyroid*. A peça só precisa se sustentar e sustentar o próprio teto.
- **Peças de uso leve** (suportes, organizadores, peças que ficam paradas): entre 15% e 20%, com *Gyroid*. É o padrão do perfil *Standard* do Bambu Studio, e funciona para a maioria das coisas.
- **Peças funcionais** (peças que sofrem força, peso ou impacto): entre 20% e 40%, com *Gyroid* ou *Cubic*, dependendo da direção do esforço. Acima de 40%, o ganho de resistência por grama de filamento cai muito — quase nunca vale a pena.
- **100% de preenchimento:** só em casos muito específicos — peças pequenas que precisam de peso, roscas impressas que vão sofrer torque, ou partes que serão usinadas depois. Para o resto, é desperdício.

[ILUSTRAÇÃO: captura da aba Preview mostrando a mesma peça fatiada com 15% de Gyroid e com 100% de preenchimento, com o consumo de filamento de cada uma visível no painel]

## 12.3 Menos paredes onde não há esforço

As paredes são as camadas externas da peça — o *perímetro* que forma a casca. Elas são a principal fonte de resistência: uma peça com paredes grossas e preenchimento baixo é, em geral, mais resistente do que uma peça com paredes finas e preenchimento alto. Por isso o corte nas paredes pede mais cuidado do que o corte no preenchimento.

Mesmo assim, há economia segura a fazer:

- **O padrão de 2 paredes** (o *Standard* do Bambu Studio usa 2 paredes com bico de 0,4 mm) é suficiente para a maioria das peças decorativas e de uso leve. Subir para 3 ou 4 paredes só vale quando a peça sofre esforço — um suporte de celular, um gancho, uma peça que vai ser parafusada.
- **Reduza para 2 paredes** peças decorativas que você vinha imprimindo com 3 ou 4 por hábito. A diferença visual é nenhuma; a economia é real.

## 12.4 Orientação: menos suporte é menos gasto

Suporte é filamento que vai para o lixo. Toda vez que você orienta uma peça de forma que ela precisa de suporte, está pagando filamento para sustentar o ar. A orientação certa pode eliminar o suporte por completo.

As regras práticas:

- **Gire a peça para que a maior face plana fique na mesa.** Uma peça deitada, em vez de em pé, quase sempre precisa de menos suporte — e imprime mais rápido.
- **Evite saliências em ângulo maior que 45° a 60° em relação à vertical.** Até esse ângulo, o filamento se sustenta sozinho, camada sobre camada. Acima disso, precisa de suporte. Girar a peça alguns graus pode transformar uma saliência que precisa de suporte numa saliência que se sustenta sozinha.
- **Divida peças grandes em partes menores.** Uma peça que precisa de suporte quando impressa inteira pode ser dividida em duas metades que se imprimem sem suporte e depois são coladas ou encaixadas. Além de economizar suporte, as partes menores imprimem mais rápido e, se uma der errado, você só reimprime uma parte.
- **Use suporte em árvore (*Tree*)** quando o suporte for inevitável. O suporte em árvore usa menos material do que o suporte comum, porque ele ramifica a partir de poucos pontos de contato, em vez de preencher toda a área sob a saliência. O Capítulo 6 explica os tipos de suporte; aqui o ponto é econômico: em peças com suportes grandes, a árvore pode cortar o gasto de suporte pela metade.

Confira sempre na prévia: o Bambu Studio mostra os suportes em cor diferente. Se a área de suporte parece maior que a área da peça, pare e repense a orientação.

## 12.5 Brim só quando precisa

O *brim* é aquela borda fina impressa ao redor da base da peça, que aumenta a área de contato com a mesa e ajuda a peça a não descolar. Ele é barato — poucos gramas — mas é filamento jogado fora em toda impressão. E muita gente deixa o *brim* ligado por padrão, mesmo em peças que não precisam dele.

Use *brim* quando:

- a base da peça é pequena em relação à altura (peças altas e estreitas, que podem tombar);
- o material empena com facilidade (ABS, ASA);
- a peça já descolou antes.

Não use *brim* quando:

- a peça tem base larga e baixa — ela já adere bem sozinha;
- o material é PLA, que adere bem à mesa limpa;
- o acabamento da base importa — o *brim* deixa uma rebarba na borda que precisa ser removida.

O *raft* é outro caso: uma base inteira impressa sob a peça. Hoje, com mesas modernas e nivelamento automático, o *raft* quase nunca é necessário — ele é herança de uma época em que as mesas eram irregulares. Se o seu perfil usa *raft* por padrão, desligue-o. A economia é imediata, e a qualidade da base melhora, porque a peça passa a tocar a mesa diretamente.

## 12.6 Altura de camada maior em peças grandes

A altura de camada é a espessura de cada camada impressa. Camadas mais grossas usam mais filamento por camada, mas precisam de **menos camadas** — e o tempo total cai muito. O gasto de filamento por volume é praticamente o mesmo, então onde está a economia?

Está no **tempo** — e tempo, para quem imprime muito, é dinheiro: menos horas de impressora ligada, menos desgaste, menos chance de algo dar errado no meio. E há uma economia indireta: camadas grossas permitem paredes e preenchimento mais eficientes em peças grandes, onde o detalhe fino não importa.

Como referência, com bico de 0,4 mm:

- **0,12 mm a 0,16 mm:** peças pequenas e detalhadas — miniaturas, letras pequenas, peças com encaixe fino. Mais lento, mais detalhe.
- **0,20 mm:** o padrão *Standard*. Bom equilíbrio para a maioria das peças.
- **0,24 mm a 0,28 mm:** peças grandes e simples — vasos, caixas, suportes, organizadores. O acabamento fica com as camadas mais visíveis, mas a peça sai em quase metade do tempo.

A regra é simples: **não imprima uma caixa de 20 cm de altura com camada de 0,12 mm**. O detalhe extra não aparece numa peça grande e lisa, e você paga o dobro do tempo por ele. Reserve as camadas finas para onde o olho alcança o detalhe.

## 12.7 Reaproveitar sobras e calcular o custo por peça

### Reaproveitar sobras

Todo mundo que imprime acumula sobras: pedaços de filamento que sobraram no fim do rolo, a torre de purga, os suportes removidos, as peças que deram errado. A maior parte disso não tem reaproveitamento prático em casa — reciclar filamento exige equipamento próprio. Mas algumas sobras valem:

- **Pedaços de filamento com 1 a 2 metros** ainda servem para peças pequenas — chaveiros, testes de cor, cubos de calibração. Guarde-os enrolados e identificados por material e cor.
- **Peças que deram errado** servem como material de teste: para calibrar fluxo, testar uma cor nova ou treinar a remoção de suporte.

### Calcular o custo por peça

Aqui está o hábito que mais muda a relação com o gasto: **saber quanto custa cada peça que sai da impressora**. O Bambu Studio já mostra o consumo em gramas na prévia, depois de fatiar. O resto é uma conta simples.

Primeiro, informe o preço do quilo no perfil do filamento: no Bambu Studio, cada perfil de filamento tem um campo de preço por quilo (ou por rolo). Preencha com o preço que você pagou. A partir daí, o programa calcula o custo estimado de cada impressão e mostra junto com o tempo.

A conta, para fazer à mão, é:

> **custo da peça = (gramas consumidas ÷ 1.000) × preço do quilo**

Um exemplo: uma peça que consome 50 g de um PLA que custou R$ 100 o quilo sai por R$ 5,00 de filamento. Uma peça que consome 200 g do mesmo filamento sai por R$ 20,00. Quando você passa a ver esses números, as decisões de economia ficam óbvias — e fica fácil precificar peças para vender, cobrar por encomendas ou simplesmente decidir se vale a pena imprimir aquela peça grande.

Inclua nessa conta, se for vender: o tempo de impressão (energia elétrica e desgaste da impressora) e o seu tempo de acabamento. O filamento é o custo mais visível, mas não é o único.

## 12.8 Quando NÃO economizar

Economizar é bom — até o ponto em que a peça deixa de cumprir a função dela. Há situações em que cortar filamento é erro, não economia:

- **Peças funcionais sob esforço:** um suporte que segura peso, um gancho, uma peça de reposição de um equipamento, um encaixe que vai ser montado e desmontado. Nesses casos, use paredes a mais (3 a 4), preenchimento entre 30% e 40% e o material certo. Uma peça que quebra em uso custa mais do que o filamento economizado — e pode causar um acidente.
- **Peças de segurança:** qualquer peça cuja falha possa machucar alguém ou danificar algo — suportes de objetos pesados, peças de bicicletas, brinquedos para crianças pequenas. Aqui não se economiza: use os parâmetros mais conservadores e teste a peça antes de confiar nela.
- **Peças que vão ficar ao ar livre ou sob calor:** sol e calor enfraquecem o PLA. Economizar no preenchimento de uma peça que vai ficar no sol é pedir para ela deformar. O Capítulo 9 fala de materiais para cada uso — a escolha do material pesa mais que a economia de filamento nesses casos.
- **Encaixes e roscas:** peças com tolerância apertada precisam de paredes suficientes para o encaixe não deformar com o uso. Um encaixe com 2 paredes pode funcionar novo e folgar depois de algumas montagens.

> **A pergunta certa não é "quanto filamento eu consigo economizar?", e sim "quanto filamento esta peça precisa para fazer o trabalho dela?".** Peças decorativas precisam de pouco. Peças funcionais precisam do suficiente. Saber a diferença é o que separa quem economiza de quem só imprime peça fraca.

## 12.9 Checklist: fatiando com economia

- [ ] Preenchimento entre 5% e 20% para peças decorativas e de uso leve; *Lightning* ou *Gyroid*.
- [ ] Paredes em 2 para peças sem esforço; 3 a 4 só onde há esforço.
- [ ] Orientação revisada: dá para eliminar o suporte girando a peça?
- [ ] Suporte em árvore quando o suporte for inevitável.
- [ ] *Brim* só quando a peça é alta, estreita ou o material empena.
- [ ] *Raft* desligado.
- [ ] Altura de camada adequada ao tamanho da peça — 0,24 mm a 0,28 mm para peças grandes e simples.
- [ ] Preço do quilo preenchido no perfil do filamento, para o custo aparecer na prévia.
- [ ] Custo e tempo conferidos na prévia antes de imprimir.

## 12.10 O que vem a seguir

Você já sabe onde o filamento vai e como cortar o gasto sem enfraquecer a peça. No **Capítulo 13**, vamos juntar tudo: cinco projetos completos, passo a passo, do chaveiro à plaquinha multicolor, com os perfis, os ajustes e os resultados esperados — e um roteiro de treino de 7 dias para praticar.

---

# Capítulo 13 — Exemplos práticos passo a passo

> **Sobre os nomes em inglês:** neste capítulo (e em todo o guia), os menus, botões e abas do Bambu Studio aparecem em inglês, como são exibidos no programa — por exemplo, *Prepare*, *Preview*, *Support*, *Vase Mode* e *Paint*. Dependendo do idioma configurado no seu Bambu Studio, esses nomes podem aparecer traduzidos para o português. O conteúdo é o mesmo; só a etiqueta muda.

Os capítulos anteriores explicaram os conceitos — perfis, camadas, preenchimento, suportes, AMS. Este capítulo junta tudo em cinco projetos completos, do início ao fim. Cada projeto segue o mesmo roteiro: objetivo, modelo sugerido, perfis escolhidos, ajustes feitos e por quê, tempo e consumo estimados, e o que observar no resultado.

Os modelos sugeridos são genéricos — "suporte de celular", "vaso", "plaquinha com nome" — e podem ser encontrados nas bibliotecas gratuitas citadas no Capítulo 1 (MakerWorld, Printables, Thingiverse), buscando pelo nome do objeto. Não há links aqui de propósito: procure o modelo que mais gostar, leia os comentários de quem já imprimiu e escolha um arquivo bem avaliado.

Os tempos e consumos são estimativas aproximadas, para impressoras Bambu Lab com bico de 0,4 mm e PLA. O seu resultado vai variar conforme o tamanho exato do modelo que escolher, a impressora e o perfil — use os números como referência, não como promessa. A forma de conferir os números reais é sempre a mesma: fatie e leia o tempo e o consumo na aba *Preview*.

## 13.1 Projeto 1 — Chaveiro simples em PLA (primeira peça decorativa)

### Objetivo

Fazer uma primeira peça decorativa completa — do modelo à mesa — e aprender o fluxo básico: importar, posicionar, fatiar, imprimir e avaliar. É o projeto ideal para quem acabou de instalar o Bambu Studio e quer ver uma peça pronta no mesmo dia.

### Modelo sugerido

Um chaveiro simples: uma plaquinha arredondada ou no formato de um objeto (uma pata, uma estrela, um coração) com um furo para a argola. Procure por "chaveiro" ou "keychain" nas bibliotecas. Escolha um modelo com espessura em torno de 3 mm a 5 mm e sem detalhes menores que 1 mm — detalhes muito finos somem na impressão e frustram a primeira experiência.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab (ou o perfil genérico, se for outra marca).
- **Filamento:** PLA, na cor que você tiver carregada.
- **Processo:** *Standard* (0,20 mm), sem nenhuma mudança. A primeira peça não precisa de ajuste nenhum — o perfil padrão existe para isso.

### Ajustes feitos (e por quê)

Nenhum ajuste de processo. Os únicos passos são de preparação:

1. Importe o modelo na aba *Prepare*.
2. Confira se ele está deitado sobre a mesa, com a face maior para baixo. Um chaveiro impresso em pé cai com facilidade e demora mais.
3. Se o furo da argola estiver na horizontal, gire o modelo para que o furo fique na vertical em relação à mesa — assim o furo sai redondo, sem suporte dentro dele.
4. Fatie e confira a prévia: a primeira camada deve cobrir bem a mesa e não deve haver suporte (um chaveiro bem orientado não precisa de suporte).

A ideia aqui é deliberada: **a primeira peça deve ser fácil**. Todo ajuste que você fizer agora é uma variável a mais para confundir o diagnóstico, se algo der errado. Aprenda o fluxo primeiro; os ajustes vêm nos próximos projetos.

### Tempo e consumo estimados

- **Tempo:** em torno de 20 a 40 minutos, para um chaveiro de 4 cm a 6 cm.
- **Consumo:** em torno de 5 g a 10 g de PLA.
- **Custo de filamento:** menos de R$ 1,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **Primeira camada:** o fundo do chaveiro deve estar liso, com as linhas bem unidas. É o primeiro diagnóstico que você aprendeu no Capítulo 1 — se o fundo estiver falhado, o problema está no nivelamento ou na mesa suja.
- **O furo:** passe a argola do chaveiro. Se o furo saiu menor do que deveria ou com rebarba, lixe levemente ou alargue com uma broca manual. Anote: furos impressos costumam sair um pouco menores que o modelo, e o Capítulo 4 explica como compensar.
- **As bordas:** passe o dedo na borda do chaveiro. Se houver rebarbas ou fios finos, remova com um estilete. Um pouco de rebarba é normal na primeira peça.
- **Resistência:** tente entortar o chaveiro com as mãos. Com 3 mm a 5 mm de espessura e 15% a 20% de preenchimento, ele deve ser rígido. Se dobrar fácil demais, o preenchimento estava baixo demais ou o PLA estava úmido.

Se o chaveiro saiu bom, você já sabe o fluxo inteiro. Guarde-o: é a sua primeira peça de referência.

[ILUSTRAÇÃO: foto de um chaveiro impresso em PLA ao lado da prévia fatiada na aba Preview, mostrando a primeira camada e o tempo estimado]

## 13.2 Projeto 2 — Suporte de celular com encaixe (peça funcional, orientação e paredes)

### Objetivo

Imprimir uma peça funcional — um suporte de celular — e aprender as duas decisões que mais pesam numa peça que sofre esforço: **a orientação** (de que lado a peça trabalha) e **o número de paredes** (o que dá resistência de verdade).

### Modelo sugerido

Um suporte de celular de mesa, do tipo que segura o aparelho inclinado para assistir a vídeos. Procure por "suporte de celular" ou "phone stand". Escolha um modelo com base larga, um apoio inclinado e, se possível, um encaixe ou uma trava — é o encaixe que vai ensinar a lição de tolerância deste projeto. Evite modelos com braços finos e longos: eles quebram com facilidade, qualquer que seja o ajuste.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA. Se o suporte for ficar dentro do carro, no sol, prefira PETG — o PLA deforma com calor, e o Capítulo 9 explica os materiais para cada uso.
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Orientação — a decisão principal.** O suporte deve ser impresso com a maior face plana na mesa. Na maioria dos modelos, isso significa imprimir o suporte deitado, com a parte inclinada para cima. Assim, as camadas ficam perpendiculares à força que o celular faz quando apoiado — e peças impressas resistem muito mais à força perpendicular às camadas do que à força que tenta separar as camadas. Imprimir o suporte em pé, com as camadas paralelas ao peso do celular, é o erro clássico: a peça quebra na linha entre duas camadas.
2. **Paredes — de 2 para 3.** O perfil *Standard* usa 2 paredes. Para uma peça funcional que segura peso, suba para 3 paredes (*Walls* = 3). Como o Capítulo 12 explica, a resistência vem principalmente das paredes — e uma parede a mais aqui custa poucos gramas e muda completamente a rigidez do suporte.
3. **Preenchimento — 20% a 30% com *Gyroid*.** Suba um pouco em relação ao padrão, mas não exagere: acima de 30%, o ganho de resistência por grama cai muito. O *Gyroid* distribui a resistência em todas as direções, o que ajuda num suporte que recebe força em ângulo.
4. **Suporte — só se o modelo pedir.** Se o modelo tem uma saliência que fica no ar, ative o suporte (*Support*), de preferência em árvore (*Tree*), que usa menos material. Mas antes de ativar, tente girar o modelo: muitas vezes uma rotação de 90° elimina o suporte por completo.
5. **Brim — só se a base for estreita.** Se o suporte tem base larga, não precisa de *brim*. Se a base for estreita e a peça for alta, ative o *brim* para ela não tombar no meio da impressão.

### Tempo e consumo estimados

- **Tempo:** em torno de 1 a 2 horas, dependendo do tamanho do suporte.
- **Consumo:** em torno de 40 g a 80 g de PLA.
- **Custo de filamento:** em torno de R$ 4,00 a R$ 8,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **O encaixe:** se o modelo tem encaixe, teste-o antes de comemorar. Encaixes impressos costumam sair apertados: o plástico expande levemente e o furo sai menor que o modelo. Se não entrar, lixe as superfícies de contato com uma lixa fina, aos poucos, testando a cada passada. Se entrar folgado demais, o modelo tinha folga de sobra — anote para o próximo: em peças com encaixe, vale imprimir primeiro uma versão de teste pequena só do encaixe, em vez da peça inteira.
- **Rigidez:** apoie o celular e empurre levemente. O suporte não deve flexionar de forma visível. Se flexionar, a orientação estava errada (camadas paralelas à força) ou as paredes estavam finas demais.
- **A base:** o suporte deve ficar firme na mesa, sem balançar. Se balançar, a base empenou — mesa suja, temperatura errada ou material inadequado. O Capítulo 11 cobre o empenamento.
- **A superfície de apoio:** passe o dedo onde o celular encosta. Se houver rebarba de suporte ali, lixe — é a parte da peça que fica em contato com o aparelho todos os dias.

Este é o projeto que separa a impressão decorativa da impressão funcional. Se o suporte aguentar uma semana de uso diário sem folgar nem quebrar, você já sabe projetar para esforço.

## 13.3 Projeto 3 — Vaso em modo espiral / Vase Mode (paredes, velocidade, acabamento)

### Objetivo

Imprimir um vaso em *Vase Mode* — o modo espiral — e aprender como uma única parede contínua, impressa sem interrupção, produz um acabamento liso e uma peça leve. É também o projeto que ensina que **nem toda peça precisa de preenchimento**.

### Modelo sugerido

Um vaso simples, de paredes lisas ou com uma leve ondulação, com altura em torno de 12 cm a 18 cm. Procure por "vaso" ou "vase". Escolha um modelo **sem alças, sem detalhes em relevo e com a boca mais larga que a base** — qualquer saliência fora da parede do vaso quebra a lógica do modo espiral, como veremos abaixo.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA. Um PLA com efeito — seda, mármore ou translúcido — fica especialmente bonito em modo espiral, porque a parede única mostra o efeito do filamento sem interrupção.
- **Processo:** *Standard* (0,20 mm), com o *Vase Mode* ativado.

### Ajustes feitos (e por quê)

1. **Ativar o *Vase Mode* (*Spiral Vase*).** Nas configurações de processo, ative o modo espiral. O que ele faz: em vez de imprimir camada por camada, com parada e início em cada camada, o bico sobe continuamente em espiral, imprimindo **uma única parede** do início ao fim, sem emenda. O resultado é uma superfície lisa, sem a marquinha de início de camada que aparece nas impressões normais.
2. **Altura de camada — 0,20 mm a 0,28 mm.** Camadas mais grossas deixam o vaso mais rápido e dão um efeito visual de ondas suaves na parede. Camadas finas deixam a parede mais lisa, mas demoram mais. Para um vaso decorativo, 0,20 mm a 0,24 mm é um bom equilíbrio.
3. **Velocidade — reduza um pouco.** O modo espiral imprime uma parede contínua e fina; velocidade alta demais faz a parede vibrar e o acabamento piora. Reduza a velocidade de parede externa para algo em torno de 60% a 80% do padrão, e veja o resultado. Se a parede sair lisa, pode subir de novo na próxima.
4. **Sem preenchimento, sem topo, sem suporte.** O *Vase Mode* já desliga o preenchimento e o topo automaticamente — o vaso é oco, com uma única parede e o fundo fechado. Não ative suporte: qualquer suporte dentro de um vaso em modo espiral é impossível de remover depois.
5. **Sem *brim* se a base for larga.** Vasos têm base larga e aderem bem. Se o modelo tiver base estreita, ative o *brim* — um vaso que tomba no meio da impressão é uma perda total, porque não dá para retomar do meio.

### Tempo e consumo estimados

- **Tempo:** em torno de 1 a 2 horas, para um vaso de 12 cm a 18 cm de altura.
- **Consumo:** em torno de 30 g a 60 g de PLA — bem menos do que um vaso impresso do modo normal, porque não há preenchimento nem paredes múltiplas.
- **Custo de filamento:** em torno de R$ 3,00 a R$ 6,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **A parede:** olhe o vaso contra a luz. A parede deve ser contínua, sem emendas verticais e sem falhas. Se houver uma linha vertical, o modo espiral não estava ativado — confira nas configurações.
- **Transparência:** segure o vaso contra uma luz forte. Com uma única parede, a luz passa levemente pelo PLA — é normal, e é parte do charme do modo espiral. Se quiser um vaso opaco, imprima com 2 paredes no modo normal (e aceite o tempo maior).
- **A base:** o fundo do vaso deve estar fechado e firme. Se o fundo ficou falhado, o preenchimento da base estava leve demais — aumente as camadas de base (*Bottom Layers*) na próxima.
- **Estanqueidade:** o vaso em modo espiral **não é à prova d'água** — uma única parede deixa passar umidade com o tempo. Use-o como cachepô (com um copo dentro) ou para flores secas, não como vaso direto com água. Se quiser guardar água, passe resina ou verniz no interior.

O modo espiral é a técnica com melhor relação entre esforço e resultado em todo o guia: um ajuste, e a peça sai com acabamento de outro nível.

[ILUSTRAÇÃO: captura da aba Preview mostrando o caminho do bico em espiral contínua num vaso, sem as interrupções de início de camada]

## 13.4 Projeto 4 — Peça com suporte em árvore (escolha do suporte, remoção)

### Objetivo

Imprimir uma peça que **precisa** de suporte — e aprender a escolher o tipo certo, a remover o suporte sem danificar a peça e a avaliar a superfície que ficou por baixo dele. É o projeto que tira o medo do suporte.

### Modelo sugerido

Um objeto com uma saliência clara: uma miniatura de personagem com um braço estendido, um busto com o queixo para fora, um porta-objetos com uma aba, ou uma peça com um arco. Procure por "miniatura" ou "busto" e escolha um modelo que, na orientação natural, tenha uma parte flutuando no ar. Se não tiver certeza, fatie o modelo sem suporte e olhe a prévia: as partes em vermelho (ou sem nada por baixo) são as que precisam de suporte.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab.
- **Filamento:** PLA.
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Orientação primeiro, suporte depois.** Antes de ativar o suporte, gire o modelo e veja se alguma orientação elimina ou reduz a área que precisa de suporte. Uma miniatura inclinada para trás pode transformar um braço que precisa de suporte num braço que se sustenta sozinho. Só ative o suporte para o que restar — suporte é filamento jogado fora, e o Capítulo 12 explica a conta.
2. **Suporte em árvore (*Tree*).** Nas configurações de suporte (*Support*), escolha o tipo *Tree*. O suporte em árvore cresce a partir de poucos pontos na mesa e ramifica até tocar a peça, como galhos. Ele usa menos material que o suporte comum, toca a peça em menos pontos e, na hora de remover, solta-se em pedaços maiores. Para miniaturas e peças com detalhes, é quase sempre a melhor escolha.
3. **Distância Z do suporte (*Top Z Distance*).** É a folga entre o topo do suporte e a peça — em torno de 0,15 mm a 0,25 mm com camada de 0,20 mm. Essa folga é o que permite remover o suporte depois: sem folga, o suporte gruda na peça e não sai; com folga demais, a superfície da peça afunda sobre o suporte e fica áspera. O valor padrão do Bambu Studio funciona bem na maioria dos casos — mexa nele só se a remoção estiver difícil.
4. **Ângulo de suporte (*Threshold Angle*).** É o ângulo a partir do qual o programa coloca suporte — em torno de 30° a 45°. Abaixo desse ângulo, a saliência se sustenta sozinha. Se o programa estiver colocando suporte em lugares que não precisam, aumente o ângulo; se estiver deixando de colocar onde precisa, diminua.
5. **Densidade do suporte.** Para PLA, a densidade padrão (em torno de 15% a 20%) é suficiente. Suporte muito denso gruda mais na peça e é mais difícil de remover; suporte muito ralo pode ceder sob o peso da peça.

### Tempo e consumo estimados

- **Tempo:** em torno de 2 a 4 horas, dependendo do tamanho da peça e da quantidade de suporte.
- **Consumo:** em torno de 60 g a 150 g de PLA, dos quais 20% a 40% podem ser só suporte.
- **Custo de filamento:** em torno de R$ 6,00 a R$ 15,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **A remoção:** retire o suporte com as mãos primeiro, puxando com cuidado, e só use alicate de corte ou estilete para os pontos que resistirem. Se o suporte sair em pedaços grandes e limpos, os ajustes estavam certos. Se ele esfarelar em pedacinhos grudados, a distância Z estava pequena demais; se a superfície da peça afundou, estava grande demais.
- **A superfície sob o suporte:** olhe a área que estava apoiada. Ela nunca fica tão lisa quanto o resto da peça — fica com uma textura levemente áspera, com as marcas dos pontos de contato. É normal. Uma lixa fina (grão 200 a 400) suaviza bastante. Se a área ficou muito áspera, a distância Z estava grande demais ou o suporte estava ralo.
- **Os detalhes:** confira os detalhes finos da peça — dedos de miniatura, pontas, relevos. Suporte mal colocado quebra detalhes na remoção. Se um detalhe quebrou, anote: na próxima, vale pintar o suporte manualmente (o Bambu Studio permite bloquear suporte em áreas e forçar suporte em outras) ou mudar a orientação.
- **O quanto de suporte foi gasto:** pese a peça e pese o suporte removido, se tiver balança. É o exercício do Capítulo 12 na prática: se o suporte pesou mais que a peça, a orientação estava errada — e o próximo projeto com suporte deve começar pela orientação, não pelo suporte.

Depois deste projeto, o suporte deixa de ser um monstro: é só uma estrutura temporária, com ajustes que você já sabe fazer.

## 13.5 Projeto 5 — Plaquinha multicolor com nome (AMS, pintura, purga)

### Objetivo

Imprimir uma plaquinha com um nome em relevo, em duas cores, usando o AMS — e aprender o fluxo multicolor completo: pintar o modelo, conferir as trocas na prévia e controlar a purga. É o projeto que junta tudo o que o Capítulo 10 ensinou.

### Modelo sugerido

Uma plaquinha retangular ou em formato de nuvem/estrela, com um nome em relevo na superfície. Procure por "plaquinha com nome" ou "name plate". O ideal é um modelo em que o nome já está em relevo — letras com 1 mm a 2 mm de altura em relação à base — porque a pintura por altura funciona perfeitamente nesse caso. Se não encontrar com o nome que quer, use um modelo genérico e troque o nome no próprio Bambu Studio: a ferramenta de texto (*Text*) permite adicionar letras em relevo sobre a placa.

### Perfis escolhidos

- **Impressora:** o modelo da sua Bambu Lab, com AMS (ou AMS lite) conectado.
- **Filamento:** dois PLAs de cores contrastantes — por exemplo, base preta com letras brancas, ou base branca com letras coloridas. O contraste alto é o que faz a plaquinha funcionar; duas cores parecidas somem uma na outra.
- **Processo:** *Standard* (0,20 mm), com os ajustes abaixo.

### Ajustes feitos (e por quê)

1. **Carregar as duas cores no AMS.** Coloque os dois rolos nas posições do AMS e confira no programa qual cor está em cada posição (o Capítulo 10 explica a conferência). A base vai numa cor e as letras, noutra.
2. **Pintar por altura (*Height Range*).** Este é o caso perfeito para a pintura por altura: tudo até a altura da base numa cor, tudo acima (as letras) noutra. Defina a faixa de altura no ponto exato em que as letras começam — dá para descobrir olhando a prévia por camada: avance camada por camada até ver as letras aparecerem, anote a altura e use-a como divisão. É a técnica mais previsível de pintura, sem risco de borrar a borda das letras.
3. **Conferir as trocas na prévia.** Depois de fatiar, olhe a aba *Preview*: a plaquinha deve ter **uma única troca de cor** — a base inteira numa cor, as letras inteiras noutra. Se a prévia mostrar várias trocas, algo está errado na pintura (provavelmente a divisão de altura cortou o meio das letras). Uma troca só é o ideal: purga mínima, tempo mínimo.
4. **Ativar o *Flush into Infill*.** A plaquinha tem preenchimento suficiente para absorver a purga da única troca. Ative a opção nas configurações de multicolor — a purga vai para dentro da peça e a *Prime Tower* encolhe.
5. **Primeira camada em cor única.** A base da plaquinha é de uma cor só, então a primeira camada não tem troca — é só a base, lisa. Confira na prévia que a primeira camada está completa e bem aderida, porque a plaquinha é fina e qualquer descolamento estraga a peça.

### Tempo e consumo estimados

- **Tempo:** em torno de 30 minutos a 1 hora, para uma plaquinha de 10 cm a 15 cm.
- **Consumo:** em torno de 15 g a 30 g de PLA, mais uma pequena quantidade de purga — em torno de 5 g a 10 g, por haver apenas uma troca.
- **Custo de filamento:** em torno de R$ 2,00 a R$ 4,00, com PLA a cerca de R$ 100 o quilo.

### O que observar no resultado

- **A leitura do nome:** afaste a plaquinha e leia o nome. As letras devem estar nítidas, com as bordas limpas. Se as bordas estiverem borradas ou com a cor da base misturada, a purga da troca foi insuficiente — aumente um pouco o *Flush Volume* da troca escuro-para-claro na próxima impressão.
- **A contaminação de cor:** olhe as letras de perto. Se as letras brancas estiverem levemente cinzas ou amareladas, a cor da base contaminou a purga. É o sintoma clássico de volume de purga baixo demais numa troca de escuro para claro (o Capítulo 10 explica a ordem das cores e os volumes).
- **A superfície da base:** a base deve estar lisa, sem marcas da *Prime Tower* — a torre fica ao lado da peça, não em cima dela. Se houver alguma marca, confira o posicionamento da torre na mesa.
- **A conta da purga:** compare o consumo de purga com o consumo da peça na prévia. Com uma única troca, a purga deve ser uma fração pequena do total. Se a purga estiver maior que a peça, volte ao Capítulo 10 e revise a pintura — quase certamente há trocas demais.

Este projeto é a prova de que multicolor não precisa ser desperdício: com a pintura por altura e uma única troca, a plaquinha sai colorida gastando quase o mesmo filamento que uma peça de uma cor só.

[ILUSTRAÇÃO: captura da aba Preview mostrando a plaquinha fatiada em duas cores, com a torre de purga ao lado e a divisão de cores visível na lateral da peça]

## 13.6 Roteiro de treino — 7 dias para praticar

Os cinco projetos acima são o treino. Abaixo está um roteiro de 7 dias para fazê-los com calma, um conceito por dia, sem pressa. Se você só pode imprimir no fim de semana, faça dois projetos por dia e complete o roteiro em um fim de semana prolongado — a ordem importa mais que o calendário.

### Dia 1 — O fluxo completo (Projeto 1)

Imprima o chaveiro. Objetivo do dia: aprender o caminho inteiro — importar, posicionar, fatiar, conferir a prévia, imprimir, avaliar. Não mexa em nenhum ajuste de processo. No fim do dia, você deve saber responder: quanto tempo levou, quanto filamento gastou, como ficou a primeira camada.

### Dia 2 — Paredes e orientação (Projeto 2, parte 1)

Imprima o suporte de celular com os ajustes do Projeto 2: 3 paredes, preenchimento de 20% a 30% com *Gyroid*, orientação com a maior face na mesa. Use o celular nele por um dia inteiro e observe: ele flexiona? A base balança? Anote o que observou.

### Dia 3 — Suporte em árvore (Projeto 4)

Imprima a peça com suporte em árvore. Objetivo do dia: perder o medo do suporte. Pratique a remoção com as mãos e com o alicate, lixe a superfície que ficou por baixo e avalie: a remoção foi limpa? A superfície ficou aceitável? Se não ficou, ajuste a distância Z e reimprima só a parte que falhou — não a peça inteira.

### Dia 4 — Modo espiral (Projeto 3)

Imprima o vaso em *Vase Mode*. Objetivo do dia: ver uma parede única e contínua saindo do bico e entender o que o modo espiral faz. Compare o tempo e o consumo com um vaso igual impresso no modo normal (fatie os dois e compare na prévia, sem imprimir o segundo). Anote a diferença.

### Dia 5 — Multicolor (Projeto 5)

Imprima a plaquinha com nome em duas cores. Objetivo do dia: pintar por altura, conferir a única troca na prévia e controlar a purga. Depois de pronta, olhe as letras de perto: há contaminação de cor? Se houver, aumente o *Flush Volume* e reimprima — é a forma mais rápida de aprender a calibrar a purga.

### Dia 6 — Economia na prática (revisão)

Escolha um dos projetos anteriores e reimprima-o com os olhos do Capítulo 12: reduza o preenchimento para *Lightning* ou *Gyroid* em baixa densidade, tire o *brim* se não precisou dele, suba a altura de camada se a peça for grande. Compare o tempo, o consumo e o custo com a primeira versão — e compare a resistência com as mãos. Anote quanto economizou e o que mudou na peça.

### Dia 7 — Projeto livre e revisão

Escolha um modelo que você realmente quer — um organizador, um presente, uma peça de reposição — e imprima-o aplicando tudo: orientação sem suporte (ou com suporte em árvore se precisar), paredes conforme o esforço, preenchimento conforme o uso, altura de camada conforme o tamanho. Depois, revise o guia: volte aos capítulos dos ajustes que você usou e confira se entendeu o porquê de cada um. Se algum conceito ainda estiver confuso, reimprima o projeto daquele capítulo.

> **Depois dos 7 dias:** você já sabe o fluxo completo, já imprimiu peça decorativa e funcional, já usou suporte, modo espiral e multicolor, e já sabe calcular o custo de cada peça. O resto do guia — os capítulos de calibração fina, materiais avançados e solução de problemas — existe para quando você quiser ir além. Guarde as peças destes 7 dias: elas são o seu portfólio de aprendizado e a referência para comparar as próximas impressões.

## 13.7 O que vem a seguir

Você completou a parte prática do guia. Nos próximos capítulos, vamos aprofundar: calibração fina de fluxo e pressão avançada, materiais além do PLA e do PETG, e a solução de problemas — o que fazer quando a impressão falha no meio, quando o bico entope e quando a peça descola.

---

# Apêndice A — Os parâmetros do Bambu Studio explicados um a um

Este apêndice é uma referência de consulta: cada parâmetro do Bambu
Studio explicado em poucas linhas, na ordem em que aparece nas abas de
configuração do programa. Se um assunto precisa de contexto, o texto
indica em qual capítulo ele é explicado em detalhe.

**Como usar:** cada entrada traz o nome do parâmetro em inglês, como ele
aparece no programa, seguido de **o que faz**, o **valor típico** (ou o
padrão) e **quando mexer** — e quando **não** mexer. Os valores são
faixas aproximadas, para bico de 0,4 mm e PLA, salvo indicação em
contrário. Use-os como ponto de partida e ajuste em passos pequenos, um
parâmetro por vez.

**Aviso:** os nomes e a lista exata de parâmetros variam conforme a
versão do Bambu Studio e o perfil de impressora selecionado. Alguns só
aparecem quando outro está ativado (as opções de *Ironing*, por exemplo,
só aparecem com o *Ironing* ligado), e outros só existem em versões
recentes. Se um parâmetro deste apêndice não aparecer na sua tela, sua
versão provavelmente é mais antiga — ou mais nova — que a usada como
referência. Os valores padrão também mudam de um perfil para outro.

Este apêndice cobre os parâmetros de **processo** (as abas *Quality*,
*Strength*, *Speed* e *Support*) e os de **filamento, impressora e
outros** (*Filament*, *Printer* e *Others*). Ao todo são cerca de 150 parâmetros catalogados aqui — a lista exata varia conforme a versão do programa e o perfil de impressora selecionado.

---

## Quality

A aba *Quality* (Qualidade) controla o acabamento: altura de camada,
largura das linhas, paredes e camadas sólidas, e os detalhes finos do
fatiamento. É aqui que você decide entre uma peça rápida e uma peça
bonita — as duas coisas quase nunca andam juntas.

### Layer height

Espessura de cada camada, em mm. Camadas finas dão acabamento mais liso
e mais detalhe; camadas grossas imprimem mais rápido. **Típico:** 0,20 mm
no perfil *Standard*; 0,12 mm para mais detalhe; 0,28 mm para peças
rápidas. **Mexer** quando o acabamento importar mais que o tempo, ou o
contrário. **Não mexer** para corrigir aderência ou resistência — altura
de camada não resolve nenhum dos dois.

### Initial layer height

Espessura só da primeira camada, a que gruda na mesa. Uma primeira
camada um pouco mais grossa perdoa pequenos erros de nivelamento e
melhora a aderência. **Típico:** 0,20 mm; alguns perfis usam 0,24 mm.
**Mexer** se a primeira camada não gruda bem, subindo para 0,24–0,28 mm.
**Não mexer** se a primeira camada já está boa — grossa demais, ela deixa
o fundo da peça com aparência de "escadinha".

### Line width

Largura da linha de filamento que o bico deposita, em mm. O padrão é um
pouco maior que o diâmetro do bico. **Típico:** 0,42 mm para bico de
0,4 mm. **Mexer** quase nunca no valor geral — o padrão funciona para a
maioria dos casos. As variantes abaixo permitem ajustar cada tipo de
linha separadamente:

- **Outer wall line width** (parede externa, a superfície visível):
  0,42 mm. Reduzir um pouco (para 0,40 mm) pode melhorar detalhes finos
  e cantos; em paredes muito finas, uma linha mais estreita ajuda o
  fatiador a encaixar a geometria. Não mexa esperando melhorar o
  acabamento geral — isso é trabalho da altura de camada.
- **Inner wall line width** (paredes internas): 0,45 mm. Aumentar um
  pouco acelera a impressão e reforça a peça, com pouco efeito no
  acabamento visível. Paredes internas muito largas podem empurrar a
  parede externa e criar protuberâncias.
- **Top surface line width** (superfície superior): 0,42 mm. Reduzir
  levemente pode deixar o topo mais liso. Não mexa sem motivo: o topo é
  a parte mais visível da peça e o padrão já é conservador.
- **Sparse infill line width** (preenchimento esparso): 0,45 mm.
  Aumentar acelera a impressão de peças grandes com muito preenchimento.
  Em peças pequenas a economia é desprezível e linhas muito largas podem
  deformar paredes finas por dentro.
- **Internal solid infill line width** (preenchimento sólido interno):
  0,42 mm. Mexa quase nunca — para deixar o topo mais forte, o ajuste é
  o número de camadas de topo (*Top shell layers*).
- **Support line width** (suportes): 0,42 mm. Aumentar deixa os suportes
  mais rígidos em peças altas; diminuir facilita a remoção. Se os
  suportes já saem com facilidade e sustentam bem, não mexa — suporte é
  estrutura temporária.

### Wall loops

Número de voltas de parede (o perímetro) da peça. Mais voltas deixam a
peça mais forte e com laterais mais lisas; menos voltas economizam tempo
e filamento. **Típico:** 2 voltas no perfil *Standard*; 3 para peças
funcionais que vão sofrer esforço. **Mexer** quando a peça precisa de
resistência mecânica ou quando as paredes ficam com falhas. **Não mexer**
para corrigir vazamento de preenchimento pelo topo — isso se resolve com
mais camadas de topo.

### Top shell layers

Número de camadas sólidas no topo da peça, que fecham o preenchimento
por cima. **Típico:** 5 camadas (cerca de 1 mm com camada de 0,20 mm).
**Mexer** se o topo fica com buracos ou com o preenchimento aparecendo
através dele, aumentando para 6–8 camadas. **Não mexer** para deixar a
peça mais forte no geral — topo grosso não reforça a peça, só o
acabamento de cima. **Top shell thickness** é a mesma coisa definida por
espessura, em mm (típico 0,8–1,0 mm): o programa usa o maior dos dois
valores, então ajuste um só.

### Bottom shell layers

Número de camadas sólidas no fundo da peça, que fecham o preenchimento
por baixo. **Típico:** 3–5 camadas. **Mexer** se o fundo fica com falhas
ou com o preenchimento aparecendo, aumentando para 5–6 camadas. **Não
mexer** se o fundo já sai liso — camadas demais no fundo só gastam tempo.
**Bottom shell thickness** é a mesma coisa definida por espessura, em mm
(típico 0,6–1,0 mm): o programa usa o maior dos dois valores, então
ajuste um só.

### Top surface pattern

Padrão das linhas da camada de topo, o desenho que o bico faz na
superfície superior. Opções mais comuns: *Monotonic* (linhas paralelas
num só sentido), *Monotonic line*, *Aligned rectilinear* e *Concentric*
(círculos concêntricos). **Típico:** *Monotonic*. **Mexer** para mudar a
aparência: *Concentric* fica bonito em peças redondas; *Monotonic* é o
mais uniforme em superfícies planas. **Não mexer** esperando resolver
defeito de topo — o padrão muda a aparência, não o fechamento.

### Bottom surface pattern

Padrão das linhas da camada de fundo, o desenho da primeira camada vista
por baixo. As opções são as mesmas do topo. **Típico:** *Monotonic*.
**Mexer** para um acabamento mais bonito em peças redondas vistas por
baixo, com *Concentric*. **Não mexer** se o fundo já está bom — a
primeira camada é mais sensível à aderência do que ao padrão.

### Infill pattern

Desenho do preenchimento interno da peça. **Não detalhado aqui:** os
padrões (grade, gyroid, cúbico, favo de mel e os demais) e quando usar
cada um estão no **Capítulo 5**. O padrão é escolhido na aba *Strength*
— e quase nunca é a causa de um problema de acabamento.

### Ironing

Alisamento do topo: depois da última camada, o bico passa de novo por
cima dela, quente e quase sem extrudar, para alisar a superfície. Deixa
o topo bem mais liso, mas aumenta o tempo de impressão. **Típico:**
desligado por padrão. **Mexer** em peças planas onde o topo precisa
ficar bonito (tampas, placas, peças de exposição). **Não mexer** em
peças funcionais ou com topo pequeno — o ganho não compensa o tempo, e
em superfícies curvas o *Ironing* nem faz diferença. As opções, que só
aparecem com o *Ironing* ligado, são:

- **Ironing type** — em quais superfícies o alisamento é aplicado: *All
  top surfaces* (todas as superiores, o padrão), *Topmost surface only*
  (só a mais alta — economiza tempo em peças com vários degraus) ou *All
  solid surfaces* (todas as sólidas, incluindo as internas).
- **Ironing pattern** — o desenho do movimento: *Rectilinear* (linhas
  retas, o padrão) ou *Concentric* (círculos, mais bonito em superfícies
  redondas). Não corrige topo com falhas — melhora a textura, não fecha
  buracos.
- **Ironing line spacing** — distância entre as linhas do alisamento, em
  mm (típico cerca de 0,1 mm). Menor alisa mais e demora mais; diminua um
  pouco se o topo continuar áspero depois do *Ironing*.
- **Ironing flow** — quantidade de filamento durante o alisamento, em %
  do fluxo normal (típico cerca de 10%). Se o topo fica com sulcos ou
  falhas, aumente para 12–15%; se fica com excesso e rebarbas, diminua.
  Teste numa peça pequena primeiro — o *Ironing* é sensível a esse valor.
- **Ironing speed** — velocidade do alisamento, em mm/s (típico cerca de
  30 mm/s). Diminuir melhora o alisamento em topos grandes; aumentar
  economiza tempo quando o topo já é razoavelmente liso.
- **Ironing inset** — quanto o alisamento recua da borda da superfície,
  em mm (típico cerca de 0,2 mm), para o bico não criar rebarba na borda.
  Aumente o recuo se as bordas do topo ficarem com rebarba; recuo demais
  deixa uma faixa sem alisar ao redor do topo.

### Seam position

Onde fica a costura — o ponto onde cada camada começa e termina, que
deixa uma marquinha na lateral da peça. Opções: *Nearest* (o ponto mais
próximo da camada anterior), *Aligned* (tudo alinhado num canto), *Back*
(atrás da peça) e *Random* (aleatório). **Típico:** *Aligned*. **Mexer**
para esconder a costura: *Back* a deixa atrás da peça; *Random* espalha
as marcas para não formarem uma linha. **Não mexer** esperando eliminar
a costura — ela sempre existe; o que muda é onde ela fica.

### Seam gap

Pequena folga que o fatiador deixa no ponto da costura, em porcentagem,
para compensar o excesso de material que se acumula ali. **Típico:**
cerca de 10–15%. **Mexer** se a costura fica com um calombo (aumente a
folga) ou com um buraco (diminua). **Não mexer** sem olhar a peça
impressa de perto — o padrão já é bom para a maioria dos casos.

### Wall order

Ordem em que as paredes são impressas em cada camada: *Inner/Outer*
(dentro para fora) ou *Outer/Inner* (fora para dentro). **Típico:**
*Inner/Outer*. **Mexer** para melhorar o acabamento da superfície
externa em peças com detalhes finos, com *Outer/Inner*. **Não mexer**
se a peça já imprime bem — a ordem padrão é a mais testada e estável.

### Only one wall on top surfaces

Quando ativada, usa só uma parede nas superfícies superiores, em vez de
todas as voltas. Deixa o topo mais limpo, porque as voltas extras não
criam marcas na superfície. **Típico:** ativada por padrão. **Mexer**
desativando se o topo ficar fraco ou com falhas nas bordas — as voltas
extras ajudam a sustentar a borda. **Não mexer** em peças comuns: o
padrão já é o certo para quase tudo.

### Detect thin wall

Quando ativada, o fatiador tenta imprimir paredes mais finas que a
largura de linha, ajustando o fluxo para caber na geometria. **Típico:**
ativada por padrão. **Mexer** desativando se aparecerem artefatos
estranhos em paredes finas, ou se o fatiador criar linhas onde não
deveria. **Não mexer** em modelos normais — ela só faz diferença em
peças com paredes muito finas, como letras e relevos.

### Detect overhang wall

Quando ativada, o fatiador identifica paredes em balanço (inclinadas
para fora) e ajusta a impressão delas para reduzir a deformação.
**Típico:** ativada por padrão. **Mexer** desativando se as paredes
inclinadas saírem com defeito, para testar se a detecção está
atrapalhando. **Não mexer** em peças sem balanço — o parâmetro não faz
nada nelas.

### Slice gap closing radius

Raio, em mm, dentro do qual o fatiador fecha pequenos vãos entre linhas
ao fatiar — corrige imperfeições minúsculas do modelo. **Típico:** cerca
de 0,05 mm. **Mexer** se o modelo tem falhas pequenas que aparecem como
buracos na prévia, aumentando um pouco. **Não mexer** para tentar
corrigir modelo quebrado — vãos grandes são problema do modelo, não do
fatiamento.

### Resolution

Precisão com que o fatiador simplifica as curvas do modelo, em mm.
Valores menores preservam mais detalhe; valores maiores simplificam e
aceleram o fatiamento. **Típico:** cerca de 0,01 mm. **Mexer** para
0,02–0,05 mm se o fatiamento de um modelo muito detalhado estiver
demorando demais. **Não mexer** em modelos normais — o padrão já é um
bom equilíbrio.

### Elephant foot compensation

Compensa o "pé de elefante": a primeira camada tende a ficar um pouco
mais larga que o resto, porque o filamento é espremido contra a mesa.
O valor encolhe as primeiras camadas para compensar. **Típico:** cerca
de 0,15 mm. **Mexer** se a base da peça fica visivelmente mais larga
que o resto, aumentando a compensação. **Não mexer** se a base está
normal — compensação demais deixa a base mais estreita que o corpo.

### XY hole compensation

Encolhe ou alarga os furos horizontais da peça, para compensar o fato
de que furos impressos tendem a sair menores que o modelo. **Típico:**
0 mm (desligado) nos perfis padrão. **Mexer** se um furo precisa
encaixar um parafuso ou um eixo e está saindo apertado, aumentando em
passos de 0,05 mm. **Não mexer** em furos decorativos — a diferença é
pequena e o padrão serve para a maioria dos casos.

### XY contour compensation

Ajusta o contorno externo da peça no plano XY, encolhendo ou alargando
todas as dimensões horizontais. **Típico:** 0 mm (desligado). **Mexer**
quando a peça precisa encaixar em outra com precisão e está saindo
sistematicamente maior ou menor que o modelo. **Não mexer** sem medir a
peça impressa com paquímetro — compensar no escuro só piora o encaixe.

### Precise wall

Quando ativada, o fatiador usa um cálculo mais exato para posicionar as
paredes, melhorando a precisão dimensional em peças com paredes finas.
**Típico:** desativada por padrão. **Mexer** ativando em peças que
precisam de medida exata, como encaixes e peças mecânicas. **Não mexer**
em peças comuns — o ganho é pequeno e o fatiamento fica um pouco mais
lento.

### Small area flow compensation

Compensa o fluxo em áreas muito pequenas, onde o bico passa pouco tempo
e o filamento tende a acumular ou faltar. **Típico:** ativada por padrão,
com valores pequenos. **Mexer** se detalhes minúsculos (letras, relevos,
pontas) saem deformados ou com excesso de material, ajustando em passos
pequenos. **Não mexer** se os detalhes já saem bons — é um ajuste fino,
não uma correção de problema grande.

### Fuzzy skin

Cria uma textura rugosa e fosca na superfície externa da peça, como uma
casca. É um efeito estético: o bico faz pequenos desvios aleatórios ao
imprimir a parede externa. **Típico:** desligado por padrão. **Mexer**
quando você quer esconder as linhas de camada ou dar um acabamento
diferente à peça (capas, suportes, peças de exposição). **Não mexer**
em peças que precisam de medida exata — a textura muda as dimensões
externas em alguns décimos de milímetro. As opções, que só fazem sentido
com o *Fuzzy skin* ativado, são: **Fuzzy skin thickness** — a amplitude
do desvio, em mm (típico cerca de 0,3 mm; aumente para uma textura mais
grossa e visível, diminua para um efeito mais sutil); e **Fuzzy skin
point distance** — a distância entre os pontos de desvio, em mm (típico
cerca de 0,8 mm; diminua para uma textura mais fina e densa, aumente
para uma mais grossa e espaçada).

---

## Strength

A aba *Strength* (Resistência) controla o interior da peça: quanto
preenchimento, com que padrão, e como o preenchimento se liga às paredes.
É a aba que decide se a peça aguenta esforço ou quebra na primeira queda.
A regra geral: parede e topo/fundo fazem mais pela resistência do que o
preenchimento — não adianta encher a peça de infill se as paredes são
finas.

### Sparse infill density

Porcentagem de preenchimento interno da peça. 0% é oca, 100% é maciça.
**Típico:** 15% no perfil *Standard*. **Mexer** subindo para 20–30% em
peças que vão sofrer esforço, ou baixando para 5–10% em peças decorativas
para economizar tempo e filamento. **Não mexer** para corrigir topo com
buracos — isso se resolve com mais camadas de topo, não com mais
preenchimento.

### Infill pattern

Desenho do preenchimento interno. Os padrões e quando usar cada um estão
no **Capítulo 5** — aqui vale o resumo: *Grid* e *Triangles* são rápidos
e bons para peças comuns; *Gyroid* distribui o esforço em todas as
direções e é o melhor para peças funcionais; *Cubic* e *Adaptive cubic*
economizam material em peças grandes. **Típico:** *Grid* ou *Gyroid*,
conforme o perfil. **Mexer** quando a peça precisar de resistência em
várias direções ou quando quiser economizar filamento. **Não mexer**
esperando resolver defeito de superfície — o padrão não aparece por fora.

### Infill direction

Ângulo das linhas do preenchimento em relação à mesa, em graus. O
programa alterna o ângulo a cada camada para cruzar as linhas. **Típico:**
45° na primeira camada, alternando com -45° nas seguintes. **Mexer**
quase nunca. **Não mexer** para tentar reforçar uma direção específica
— se a peça precisa de resistência direcional, o padrão *Gyroid* ou mais
paredes resolvem melhor.

### Infill wall overlap

Quanto o preenchimento se sobrepõe às paredes, em porcentagem, para
garantir que os dois grudem bem um no outro. **Típico:** cerca de
15–25%. **Mexer** se a peça delamina — isto é, se o preenchimento se
solta das paredes — aumentando a sobreposição. **Não mexer** se a peça
está inteira — sobreposição demais empurra material para fora da parede
e cria protuberâncias na superfície.

### Infill combination

Quando ativada, combina várias camadas de preenchimento numa só camada
mais grossa, imprimindo o infill com altura de camada maior que a das
paredes. Economiza tempo em peças com preenchimento alto. **Típico:**
desligada por padrão. **Mexer** ativando em peças grandes com muito
preenchimento, para ganhar velocidade. **Não mexer** em peças pequenas
ou com preenchimento baixo — a economia é mínima e a qualidade do
preenchimento cai.

### Top/bottom shell

Não é um parâmetro separado nesta aba: é o conjunto das camadas sólidas
de topo e de fundo, definido em *Quality* por *Top shell layers*,
*Top shell thickness*, *Bottom shell layers* e *Bottom shell thickness*.
**Mexer** quando a peça parecer frágil por cima ou por baixo — topo e
fundo grossos deixam a peça mais rígida e com melhor acabamento. Veja as
entradas correspondentes em *Quality*.

### Wall loops

Também aparece na aba *Quality*, e é o mesmo parâmetro: o número de
voltas de parede. A relação com a resistência é simples — cada volta a
mais de parede vale mais do que muito preenchimento a mais. **Mexer**
para deixar a peça mais forte, subindo primeiro as voltas de parede (de
2 para 3 ou 4) e só depois pensando no preenchimento. Veja a entrada
completa em *Quality*.

### Ensure vertical shell thickness

Quando ativada, garante que as paredes inclinadas tenham a espessura
mínima de casca, adicionando material onde a inclinação deixaria a
parede fina demais. **Típico:** ativada por padrão. **Mexer**
desativando se paredes inclinadas saírem com excesso de material ou com
aparência estranha. **Não mexer** em peças sem inclinação — o parâmetro
não faz nada nelas.

### Internal solid infill

Preenchimento sólido interno — as camadas sólidas entre o topo, o fundo
e o preenchimento esparso. Nesta aba, o que importa é que ele existe e é
controlado pelos mesmos valores de *Quality*: a largura de linha está em
*Quality* (*Internal solid infill line width*) e a velocidade, na aba
*Speed*. **Mexer** na velocidade ou na largura de linha se as camadas
sólidas internas ficarem com falhas — não aqui. Veja as entradas
correspondentes em *Quality* e *Speed*.

### Bridge settings

Controlam as pontes — os trechos em que o bico imprime no ar, ligando
dois pontos de apoio. **Bridge flow** é a quantidade de filamento nas
pontes (típico cerca de 90–100% do fluxo normal — pontes precisam de
menos fluxo, porque o filamento é esticado no ar; diminua se as pontes
caem ou ficam com fios soltos, aumente se ficam finas demais e quebram).
**Bridge speed** é a velocidade das pontes, em mm/s (típico cerca de
30–50 mm/s — pontes precisam ser rápidas, para o filamento não ter tempo
de cair; aumente se as pontes caem no meio, diminua se ficam cheias de
falhas). **Atenção:** estes parâmetros podem não aparecer na sua versão
do programa — em algumas versões, as configurações de ponte ficam em
outras abas ou não são expostas.

### Infill anchor

Comprimento de ancoragem do preenchimento nas paredes: o quanto a linha
de infill entra dentro da parede para grudar nela. **Típico:** cerca de
1–2 mm. **Mexer** se o preenchimento se solta das paredes em peças com
paredes finas, aumentando a ancoragem. **Não mexer** em peças normais —
o padrão já prende bem. **Infill anchor max length** é o comprimento
máximo dessa ancoragem (típico cerca de 5 mm): limita o quanto a linha
pode entrar na parede, para não desperdiçar material nem deformar a
parede. Mexa quase nunca — o padrão já é um limite seguro, e mexer no
máximo sem entender o mínimo não muda nada na prática.

---

## Speed

A aba *Speed* (Velocidade) controla o quão rápido o bico se move em cada
parte da impressão. Velocidade demais causa defeitos — vibração, cantos
arredondados, pontes caindo; velocidade de menos só gasta tempo. Os
perfis prontos já trazem velocidades adequadas para cada impressora,
então esta é uma aba para ajustar com calma, um valor por vez.

### Initial layer speed

Velocidade da primeira camada, em mm/s. A primeira camada é impressa
devagar para grudar bem na mesa. **Típico:** cerca de 20–30 mm/s no
perfil *Standard*. **Mexer** diminuindo para 15–20 mm/s se a primeira
camada não gruda ou fica com falhas. **Não mexer** para ganhar tempo —
a primeira camada é uma só, e a economia é de segundos.

### Outer wall speed

Velocidade da parede externa, em mm/s. É a velocidade que mais afeta o
acabamento visível da peça. **Típico:** cerca de 30–60 mm/s, conforme o
perfil. **Mexer** diminuindo para 20–30 mm/s quando o acabamento lateral
importar (peças de exposição), ou aumentando quando a peça é funcional
e o tempo importa. **Não mexer** para corrigir defeito de aderência ou
de resistência — parede externa lenta não resolve nenhum dos dois.

### Inner wall speed

Velocidade das paredes internas, em mm/s. Como elas não aparecem, podem
ser impressas mais rápido que a parede externa. **Típico:** cerca de
80–150 mm/s. **Mexer** aumentando para ganhar tempo em peças grandes,
ou diminuindo se as paredes internas estiverem com falhas que afetam a
parede externa. **Não mexer** em peças pequenas — a economia é
desprezível.

### Sparse infill speed

Velocidade do preenchimento esparso, em mm/s. É uma das velocidades mais
altas da impressão, porque o preenchimento não aparece. **Típico:**
cerca de 150–270 mm/s, conforme o perfil. **Mexer** diminuindo se o
preenchimento sair com falhas ou se a impressora vibrar demais;
aumentando se a peça é grande e o preenchimento está bom. **Não mexer**
em peças com pouco preenchimento — não há o que ganhar.

### Internal solid infill speed

Velocidade do preenchimento sólido interno, em mm/s. **Típico:** cerca
de 150–250 mm/s. **Mexer** diminuindo se as camadas sólidas internas
ficarem com falhas que aparecem no topo. **Não mexer** sem motivo — é
uma velocidade alta por padrão e funciona bem na maioria dos casos.

### Top surface speed

Velocidade da camada de topo, em mm/s. O topo é a parte mais visível da
peça, então é impresso mais devagar que o preenchimento. **Típico:**
cerca de 50–100 mm/s. **Mexer** diminuindo para 30–50 mm/s se o topo
ficar áspero ou com falhas entre as linhas. **Não mexer** para ganhar
tempo — o topo é uma fração pequena da impressão.

### Support speed

Velocidade com que os suportes são impressos, em mm/s. **Típico:**
cerca de 50–150 mm/s. **Mexer** diminuindo se os suportes ficarem
fracos ou caírem; aumentando se os suportes estão bons e a peça tem
muito suporte. Veja também a entrada *Support speed* na aba *Support*
— é o mesmo valor. **Não mexer** para corrigir suporte que não gruda na
peça — isso é trabalho das distâncias de suporte (*Top/Bottom Z
distance*), não da velocidade.

### Travel speed

Velocidade dos deslocamentos sem extrusão, quando o bico se move de um
ponto a outro sem imprimir, em mm/s. **Típico:** cerca de 200–500 mm/s,
conforme a impressora. **Mexer** diminuindo se a impressora vibrar
muito nos deslocamentos ou se aparecerem fios finos entre as partes
(*stringing*). **Não mexer** para corrigir defeito de impressão —
deslocamento não imprime nada, então não afeta a qualidade da peça em si.

### Acceleration

Aceleração do bico em cada tipo de movimento, em mm/s² — o quão rápido
ele ganha velocidade. Há uma aceleração para cada parte da impressão:
*Initial layer*, *Outer wall*, *Inner wall*, *Top surface*, *Sparse
infill*, *Internal solid infill* e *Travel*. **Típico:** cerca de
500–1.000 mm/s² para a parede externa e a primeira camada, e até
5.000–10.000 mm/s² para preenchimento e deslocamentos, conforme a
impressora. **Mexer** diminuindo a aceleração da parede externa se as
laterais ficarem com ondulações (*ringing*), ou a do preenchimento se a
impressora vibrar demais. **Não mexer** em todas de uma vez — ajuste
uma, imprima e compare.

### Jerk

Limite de variação brusca de velocidade nas mudanças de direção, em
mm/s. Valores altos deixam a impressão mais rápida, mas com mais
vibração; valores baixos deixam tudo mais suave. **Típico:** cerca de
8–12 mm/s, conforme o perfil. **Mexer** diminuindo se aparecerem
ondulações nas laterais perto dos cantos. **Atenção:** pode não aparecer
na sua versão do programa ou no seu perfil de impressora — em algumas
versões, o controle de vibração é feito por outros meios e o *Jerk* não
é exposto.

### Max volumetric speed

Velocidade volumétrica máxima, em mm³/s — o quanto de filamento pode
sair do bico por segundo. É um teto de segurança: se a combinação de
velocidade, altura de camada e largura de linha pedir mais filamento do
que o bico consegue derreter, o programa reduz a velocidade. **Típico:**
cerca de 12–20 mm³/s para PLA em bico de 0,4 mm. **Mexer** aumentando
se você trocou para um bico de alto fluxo ou um filamento que derrete
mais rápido; diminuindo se aparecer subextrusão em velocidades altas.
**Não mexer** para tentar imprimir mais rápido sem mudar mais nada — o
teto existe para proteger a qualidade.

### Slow down for overhangs

Quando ativada, o programa reduz a velocidade automaticamente nas partes
em balanço (overhangs), para o filamento ter tempo de esfriar e não
cair. **Típico:** ativada por padrão. **Mexer** desativando se os
balanços já saem bons e você quer ganhar tempo, ou ajustando os limites
de ângulo se os balanços saírem deformados. **Não mexer** em peças sem
balanço — o parâmetro não faz nada nelas.

### Slow down for curled perimeters

Quando ativada, reduz a velocidade nos perímetros que tendem a enrolar
— cantos e curvas pequenas que se deformam com o calor. **Típico:**
ativada por padrão. **Mexer** desativando para testar se ela está
deixando a impressão lenta sem necessidade; mantenha ativada em peças
com muitos cantos pequenos. **Não mexer** se a peça já imprime bem — é
um ajuste de segurança, não de qualidade.

### Small perimeters speed

Velocidade dos perímetros pequenos — contornos curtos, como furos
pequenos e detalhes finos — em mm/s. Eles são impressos mais devagar
para não deformar. **Típico:** cerca de 50% da velocidade da parede
externa. **Mexer** diminuindo se os detalhes pequenos saírem deformados
ou com excesso de material. **Não mexer** em peças sem detalhes
pequenos — o parâmetro não faz nada nelas.

### Small area speed

Velocidade das áreas pequenas — regiões com pouca área por camada, como
pontas e torres finas — em mm/s. Áreas pequenas acumulam calor, então
imprimir devagar dá tempo de esfriar. **Típico:** cerca de 50% da
velocidade normal. **Mexer** diminuindo se pontas e torres finas
derreterem ou deformarem. **Não mexer** em peças grandes e maciças — o
parâmetro só age nas áreas pequenas.

---

## Support

A aba *Support* (Suporte) controla as estruturas temporárias que
sustentam as partes da peça que ficariam no ar. Suporte bem configurado
sustenta o que precisa e sai fácil depois; suporte mal configurado gruda
na peça, deixa marca ou não sustenta nada. O Capítulo 6 explica quando
usar suporte e como escolher o tipo — aqui ficam os parâmetros, um a um.

### Enable support

Liga ou desliga os suportes. **Típico:** desligado por padrão; o
programa não coloca suporte sozinho. **Mexer** ativando sempre que a
peça tiver partes em balanço com ângulo maior que o limite do seu
filamento (em geral, acima de 45–60° a partir da vertical) ou partes
flutuando no ar. **Não mexer** sem olhar a prévia — ative, fatie,
confira na aba *Pré-visualizar* onde os suportes apareceram e só então
imprima.

### Support type

Tipo de suporte: *Normal* (o clássico, em grade ou em linhas, que sobe
em coluna), *Tree* (em árvore, com galhos que se ramificam e tocam a
peça em poucos pontos) ou *Organic* (o nome que algumas versões dão ao
suporte em árvore). **Típico:** *Normal*. **Mexer** usando *Tree* em
peças orgânicas ou com superfícies curvas — ele marca menos a peça e usa
menos material; *Normal* em peças com balanços grandes e planos, onde a
sustentação precisa ser uniforme. **Não mexer** sem testar: o melhor tipo
depende da geometria da peça.

### Support threshold angle

Ângulo a partir do qual o programa coloca suporte, em graus medidos a
partir da vertical. Ângulos menores que o limite não recebem suporte.
**Típico:** 30°. **Mexer** aumentando para 45–60° se a sua impressora
imprime balanços bem e você quer menos suporte; diminuindo para 20° se
os balanços saírem deformados. **Não mexer** sem testar o balanço da sua
impressora — cada filamento e cada impressora têm um limite diferente.

### Support on build plate only

Quando ativada, os suportes só nascem na mesa, nunca sobre a própria
peça. **Típico:** desligada por padrão. **Mexer** ativando quando a peça
tem balanços que podem ser sustentados a partir da mesa — evita marcas de
suporte sobre a peça. **Não mexer** se a peça tem balanços no meio do ar
sem mesa embaixo: sem suporte sobre a peça, esses balanços não terão
sustentação nenhuma.

### Support critical regions only

Quando ativada, o programa coloca suporte só nas regiões críticas — os
balanços mais difíceis — e ignora os balanços leves. **Típico:**
desligada por padrão. **Mexer** ativando para economizar material e
tempo em peças com muitos balanços leves que a impressora aguenta
sozinha. **Não mexer** em peças com balanços difíceis — as regiões
críticas são justamente as que mais precisam de suporte.

### Support top Z distance

Distância vertical entre o topo do suporte e a peça, em mm. Essa folga
é o que permite remover o suporte depois. **Típico:** cerca de 0,2 mm
(uma camada). **Mexer** diminuindo para 0,1 mm se o balanço ficar com a
parte de baixo deformada (o suporte estava longe demais), ou aumentando
para 0,3 mm se o suporte grudar na peça e for difícil de remover.
**Não mexer** sem testar — é o ajuste que mais afeta a facilidade de
remoção do suporte.

### Support bottom Z distance

Distância vertical entre a base do suporte e a mesa (ou a peça, quando
o suporte nasce sobre ela), em mm. **Típico:** cerca de 0,2 mm.
**Mexer** ajustando junto com o *Top Z distance*: os dois trabalham em
par. **Não mexer** sozinho sem motivo — o valor padrão funciona para a
maioria dos casos.

### Support X-Y distance

Distância horizontal entre o suporte e a peça, em mm. Evita que o suporte
grude na lateral da peça. **Típico:** cerca de 0,2–0,5 mm. **Mexer**
aumentando se o suporte grudar nas laterais da peça; diminuindo se o
suporte ficar longe demais e não sustentar a borda do balanço. **Não
mexer** se a remoção já está fácil — folga demais deixa o balanço sem
apoio na borda.

### Support density

Porcentagem de preenchimento do suporte. Suportes mais densos sustentam
melhor, mas gastam mais material e são mais difíceis de remover.
**Típico:** cerca de 15%. **Mexer** subindo para 20–25% em balanços
grandes e pesados; baixando para 5–10% em balanços leves, para facilitar
a remoção. **Não mexer** esperando que o suporte fique mais fácil de
remover só com densidade — a distância Z é o que mais importa para isso.

### Support pattern

Desenho do preenchimento do suporte: *Rectilinear* (grade reta), *Grid*,
*Honeycomb* e outros, conforme o tipo de suporte. **Típico:**
*Rectilinear*. **Mexer** para mudar o equilíbrio entre sustentação e
remoção: *Honeycomb* sustenta bem com pouco material; *Rectilinear* é o
mais fácil de remover. **Não mexer** sem motivo — o padrão é o que menos
afeta o resultado, perto da densidade e das distâncias.

### Support interface

Camada de interface entre o suporte e a peça — uma ou mais camadas mais
densas no topo e na base do suporte, que dão uma superfície lisa para o
balanço apoiar. As opções são: *Top interface layers* e *Bottom
interface layers* (quantas camadas de interface, em geral 2–3), *Top
interface spacing* e *Bottom interface spacing* (a distância entre as
linhas da interface, em geral 0,2–0,5 mm — espaçamento maior facilita a
remoção) e *Interface pattern* (o desenho da interface, em geral
*Rectilinear* ou *Concentric*). **Típico:** 2–3 camadas de interface no
topo, 2 na base. **Mexer** aumentando as camadas se a parte de baixo do
balanço sair áspera, ou aumentando o espaçamento se a interface grudar na
peça. **Não mexer** sem necessidade — a interface padrão já equilibra
sustentação e remoção.

### Support speed

Velocidade com que os suportes são impressos, em mm/s. É o mesmo valor
que aparece na aba *Speed* — mudar num lugar muda no outro. **Típico:**
cerca de 50–150 mm/s. **Mexer** diminuindo se os suportes ficarem fracos
ou caírem durante a impressão. **Não mexer** para corrigir suporte que
não gruda na peça — isso é trabalho das distâncias de suporte, não da
velocidade.

### Tree support branch diameter

Diâmetro dos galhos do suporte em árvore, em mm. Galhos mais grossos
sustentam mais peso; galhos mais finos marcam menos a peça. **Típico:**
cerca de 2–5 mm. **Mexer** aumentando em peças pesadas ou com balanços
grandes; diminuindo em peças leves para deixar menos marca. **Não mexer**
sem o suporte em árvore ativado — o parâmetro só existe para o tipo
*Tree*.

### Tree support branch angle

Ângulo máximo de inclinação dos galhos do suporte em árvore, em graus.
Galhos mais inclinados alcançam balanços mais distantes, mas sustentam
menos peso. **Típico:** cerca de 40–45°. **Mexer** aumentando se os
galhos não alcançarem o balanço; diminuindo se os galhos inclinados
dobrarem ou falharem. **Não mexer** sem o suporte em árvore ativado.

### Tree support wall loops

Número de voltas de parede dos galhos do suporte em árvore. Mais voltas
deixam os galhos mais rígidos. **Típico:** 1 volta. **Mexer** subindo
para 2 voltas em peças altas ou pesadas, quando os galhos balançarem ou
dobrarem. **Não mexer** em peças pequenas — uma volta já sustenta bem e
economiza material.

### Support painting

Ferramenta de pintura de suporte: em vez de deixar o programa decidir
onde vai suporte, você pinta diretamente no modelo as áreas que precisam
de suporte (ou as que não precisam). Funciona com o pincel na aba
*Preparar*: escolha o tamanho do pincel, pinte as regiões e fatie — o
suporte aparece só onde você pintou. **Usar** quando o suporte automático
coloca suporte onde não precisa, ou não coloca onde precisa. **Não
usar** em peças simples, onde o suporte automático já acerta — pintar à
mão em peça simples é trabalho à toa.

### Support base pattern

Desenho da base do suporte, a primeira camada dele sobre a mesa. Uma
base bem desenhada evita que o suporte descole da mesa no meio da
impressão. **Típico:** *Rectilinear* ou o padrão da primeira camada.
**Mexer** se os suportes descolarem da mesa, mudando o padrão da base ou
aumentando a área de contato. **Não mexer** se os suportes ficam firmes
na mesa — base de suporte é detalhe, e o padrão já funciona.

---

## Filamento, impressora e outros

Os parâmetros abaixo ficam nos perfis de filamento e de impressora e na aba *Others*. O formato é o mesmo da primeira parte: o que faz, um valor típico ou padrão, e quando mexer (e quando não mexer).
## Filament — Temperature

Os parâmetros de temperatura ficam na aba *Filament*, seção *Temperature*. Eles dizem ao programa em que temperatura o bico, a mesa e a câmara devem trabalhar para aquele material. São os primeiros valores a conferir quando se troca de filamento.

### Nozzle temperature (first layer)

É a temperatura do bico na primeira camada, em geral igual à das outras camadas ou 5 °C acima, para ajudar a aderência: PLA 205–220 °C, PETG 235–250 °C. **Mexa** se a primeira camada não grudar mesmo com a mesa limpa e nivelada, subindo 5–10 °C. **Não mexa** para resolver problemas das camadas de cima: a primeira camada só afeta o começo.

### Nozzle temperature (other layers)

É a temperatura do bico da segunda camada até o fim: PLA 200–220 °C, PETG 230–250 °C, ABS e ASA 250–270 °C, TPU 220–240 °C. **Mexa** se houver falha de adesão entre camadas (suba 5–10 °C) ou muitos fios e brilho exagerado (desça 5 °C). **Não mexa** em passos grandes: ajuste de 5 em 5 °C e teste antes de decidir.

### Bed temperature (first layer)

É a temperatura da mesa na primeira camada, em geral igual à das outras camadas ou 5 °C acima: PLA 55–65 °C, PETG 70–80 °C, ABS 90–110 °C. **Mexa** se a peça descolar no começo da impressão, subindo a mesa em 5 °C. **Não mexa** para corrigir empenamento de cantos em peças altas: isso se resolve com câmara fechada ou *brim*.

### Bed temperature (other layers)

É a temperatura da mesa durante o resto da impressão, mantendo a base aquecida para não contrair e descolar: em geral os mesmos valores da primeira camada, ou 5 °C abaixo. **Mexa** se a peça empenar no meio da impressão (suba 5 °C) ou se a base ficar mole e deformada (desça 5 °C). **Não mexa** sem necessidade em PLA: acima de 65 °C o PLA amolece e a base da peça pode deformar.

### Chamber temperature

É a temperatura alvo dentro da câmara fechada da impressora. Só existe em impressoras com câmara aquecida e controlada, como a X1C — em impressoras abertas, o campo nem aparece ou fica sem efeito. Valores típicos: desligada ou ambiente para PLA, 40–50 °C para PETG, 50–65 °C para ABS e ASA. **Mexa** ao imprimir ABS ou ASA: câmara quente reduz empenamento e rachaduras entre camadas. **Não mexa** para PLA: câmara quente com PLA pode amolecer o filamento no tubo e entupir o bico.

### Nozzle temperature range

É a faixa de temperatura do bico considerada válida para aquele filamento — um mínimo e um máximo. O programa usa essa faixa como referência para as funções automáticas da impressora e para avisar quando um valor está fora do recomendado: PLA 190–230 °C, ABS 240–280 °C. **Mexa** só se o fabricante do filamento recomendar uma faixa diferente da que está no perfil. **Não mexa** para tentar "forçar" uma temperatura: o valor que manda na impressão é o *Nozzle temperature*, não esta faixa.

### Softening temperature

É a temperatura em que o filamento começa a amolecer. O programa usa esse valor nas operações de carga e descarga do filamento — para amolecer a ponta antes de puxar ou empurrar o material — e não durante a impressão. O valor típico fica um pouco abaixo da temperatura de impressão: PLA 180–200 °C, PETG 210–230 °C, ABS 230–250 °C. **Mexa** apenas se a troca de filamento falhar, com a ponta saindo deformada ou travando no tubo. **Não mexa** para resolver problemas de qualidade da peça: esse parâmetro não afeta a impressão.

### Max temperature

É a temperatura máxima do bico permitida para aquele filamento — um teto de segurança que o programa não ultrapassa ao calcular a impressão. O valor típico fica acima da temperatura de impressão, com margem: PLA 240–250 °C, ABS 280–300 °C. **Mexa** somente se o perfil estiver limitando uma temperatura que o fabricante recomenda, e você souber que sua impressora suporta. **Não mexa** para "liberar" temperaturas altas em impressoras com tubo de PTFE, que não aguentam acima de 260 °C por muito tempo: passar desse limite degrada o tubo e solta fumaça tóxica.

## Filament — Cooling

Os parâmetros de resfriamento ficam na aba *Filament*, seção *Cooling*. Eles controlam os ventiladores de resfriamento da peça — quanto vento, quando começa e quando para. A regra geral: PLA gosta de muito vento, ABS e ASA gostam de pouco ou nenhum.

### Min fan speed

É a velocidade mínima do ventilador de resfriamento da peça, em porcentagem. O ventilador trabalha entre esse mínimo e o máximo, variando conforme o tempo de cada camada: camadas rápidas usam mais vento, camadas lentas usam menos. Valores típicos: PLA 50–100%, PETG 30–60%, ABS e ASA 0–25%. **Mexa** se os balanços saírem caídos (suba o mínimo) ou se as camadas não grudarem umas nas outras (desça o mínimo). **Não mexa** em ABS e ASA sem motivo: vento demais nesses materiais causa rachadura entre camadas.

### Max fan speed

É a velocidade máxima do ventilador de resfriamento da peça, em porcentagem — o teto que o ventilador atinge nas camadas mais rápidas ou mais delicadas. Valores típicos: PLA 100%, PETG 60–100%, ABS e ASA 0–30%. **Mexa** junto com o mínimo: os dois formam a faixa de trabalho do ventilador, e o programa ajusta a velocidade dentro dela conforme o tempo de camada. **Não mexa** esperando resolver empenamento: ventilador no máximo piora o empenamento em ABS, não melhora.

### Fan speed for overhangs

É a velocidade do ventilador quando o bico imprime um balanço — uma parte da peça que fica suspensa no ar, sem apoio embaixo. Balanços precisam de resfriamento forte para o filamento endurecer antes de cair. O valor típico é 100% para PLA e PETG, e 50–100% para ABS e ASA, mesmo que o resto da peça use pouco vento. **Mexa** se os balanços saírem caídos ou com aspecto derretido: suba para 100%. **Não mexa** se os balanços já saem bons: vento forte demais em balanço de ABS pode descolar a camada de baixo.

### Fan speed for bridges

É a velocidade do ventilador quando o bico imprime uma ponte — um trecho de filamento esticado entre dois apoios, sem nada embaixo. Pontes são o caso mais extremo de resfriamento: sem vento forte, o filamento cai no meio do vão. O valor típico é 100% para quase todos os materiais. **Mexa** se as pontes saírem com barriga ou caindo: confirme que está em 100% e reduza a velocidade de impressão da ponte. **Não mexa** para baixo: ponte com pouco vento quase sempre falha.

### Close fan for the first X layers

É o número de camadas iniciais impressas com o ventilador desligado. As primeiras camadas precisam de calor para grudar na mesa — vento nelas esfria o filamento antes da hora e a peça descola. O valor típico é 2–3 camadas para PLA e PETG, e 4–5 ou mais para ABS e ASA. **Mexa** se a primeira camada descolar com frequência: aumente para 3–4 camadas. **Não mexa** para zero em peças pequenas: sem vento nas primeiras camadas, a base pode ficar mole e deformada.

### Auxiliary part cooling fan

É o ventilador auxiliar de resfriamento da peça, presente em algumas impressoras Bambu Lab (como X1 e P1) — um ventilador extra na lateral da câmara, que sopra ar sobre a peça de lado. O valor típico é 70–100% para PLA e 0% (desligado) para ABS e ASA. **Mexa** se a peça tiver balanços ruins mesmo com o ventilador principal no máximo: o auxiliar ajuda nesses casos. **Não mexa** em ABS e ASA: o vento lateral esfria a peça de forma desigual e piora o empenamento.

### Chamber fan

É o ventilador da câmara — o exaustor que tira o ar quente de dentro da impressora fechada. Ele ajuda a controlar a temperatura interna e a retirar fumos, mas também esfria a câmara. O valor típico é baixo ou desligado para ABS e ASA (para manter a câmara quente) e moderado para PLA. **Mexa** se a câmara esquentar demais imprimindo PLA, ou se houver cheiro forte de filamento no ambiente: aumente a exaustão. **Não mexa** para cima durante uma impressão de ABS: tirar o ar quente da câmara no meio da peça é um convite ao empenamento.

### Nozzle fan

É o ventilador do bico — o ventilador que resfria a região do bico e do bloco aquecedor, diferente do ventilador que sopra na peça. Ele evita que o calor suba pelo tubo e amoleça o filamento antes da hora, o que causaria entupimento. Na prática, ele é automático: liga quando o bico esquenta e desliga quando esfria. **Mexa** somente se o perfil da sua impressora oferecer o ajuste e você estiver com entupimentos por calor subindo no tubo (*heat creep*). **Não mexa** no dia a dia: desligar esse ventilador é uma das formas mais rápidas de entupir o bico.

## Filament — Retraction & Flow

Os parâmetros de retração e fluxo ficam na aba *Filament*, nas seções *Retraction* e *Flow*. Eles controlam quanto filamento entra e sai do bico, e como o programa compensa o atraso entre o comando e a saída real do material. Em impressoras Bambu Lab, boa parte já vem calibrada de fábrica — mexa com calma e um parâmetro por vez.

### Retraction length

É o quanto o filamento é puxado para trás quando o bico vai se deslocar sem imprimir — o "recuo" que impede o plástico derretido de vazar e formar fiozinhos. O valor típico depende do tipo de extrusora: em *direct drive* (como nas Bambu Lab), 0,5–1 mm; em Bowden (tubo longo entre o motor e o bico), 3–6 mm. **Mexa** se houver muitos fiozinhos entre as partes da peça: aumente em passos de 0,2–0,5 mm. **Não mexa** para cima sem limite: retração longa demais puxa ar para dentro do bico e causa falhas no recomeço da linha.

### Retraction speed

É a velocidade com que o filamento é puxado para trás durante a retração, em milímetros por segundo. Valores típicos: 30–40 mm/s em *direct drive* e 40–60 mm/s em Bowden. **Mexa** se os fiozinhos persistirem mesmo com o comprimento certo: subir a velocidade ajuda a cortar o fio de plástico derretido. **Não mexa** para valores muito altos: retração rápida demais desgasta o filamento, pode moê-lo na engrenagem e causar falhas de extrusão.

### Deretraction speed

É a velocidade com que o filamento volta para frente depois da retração, retomando a extrusão. Costuma ser igual ou um pouco menor que a velocidade de retração — valores típicos de 20–40 mm/s. **Mexa** se aparecerem falhas ou bolhas no ponto onde cada linha recomeça: deretração mais lenta empurra o filamento com mais controle. **Não mexa** sem necessidade: em perfis prontos, ela já vem ajustada para combinar com a retração.

### Retraction minimum travel

É a distância mínima de deslocamento sem imprimir para que a retração aconteça. Deslocamentos menores que esse valor não retraem, porque o risco de fiozinho é pequeno e retrair toda hora desgasta o filamento. O valor típico é 1–2 mm. **Mexa** se houver fiozinhos em deslocamentos curtos, dentro de detalhes pequenos: reduza para 0,5–1 mm. **Não mexa** para zero: retrair em todo deslocamento, por menor que seja, aumenta o desgaste do filamento e o tempo de impressão sem ganho visível.

### Z-hop type

É o estilo do levantamento do bico durante os deslocamentos sem imprimir. As opções são *Normal* (sobe reto e desce reto), *Spiral* (sobe em espiral, mais suave) e *Slope* (sobe em rampa, acompanhando o movimento). O padrão é *Normal*. **Mexa** para *Spiral* ou *Slope* se o bico estiver batendo nas partes já impressas e deixando marcas, ou se você ouvir o bico raspando na peça. **Não mexa** se não houver esse problema: os outros modos são mais lentos e só valem a pena quando há colisão.

### Z-hop height

É a altura que o bico levanta durante os deslocamentos, em milímetros. O valor típico é 0,2–0,6 mm — o suficiente para passar por cima da camada sem encostar. **Mexa** se o bico arrastar na peça durante os deslocamentos: suba para 0,4–0,6 mm. **Não mexa** para valores altos sem motivo: cada levantamento custa tempo, e altura exagerada aumenta o risco de fiozinhos, porque o filamento tem mais espaço para vazar.

### Wipe

É a limpeza do bico no fim de cada linha: antes de retrair, o bico faz um pequeno movimento de volta sobre a linha que acabou de imprimir, "limpando" o plástico que sobrou na ponta. Vem ativado na maioria dos perfis. **Mexa** (ative) se houver fiozinhos no ponto onde as linhas terminam, mesmo com a retração ajustada. **Não mexa** (não desative) sem motivo: a limpeza custa quase nada e ajuda a manter as costuras discretas.

### Flow ratio

É a quantidade de filamento extrudado em relação ao calculado — o ajuste fino de fluxo. O valor padrão é 1,00 (ou 0,95–1,00, conforme o filamento): 1,00 significa "extrude exatamente o calculado". **Mexa** depois de calibrar o fluxo (o Capítulo 8 mostra como): se a peça sair com excesso de material e linhas inchadas, desça para 0,95–0,98; se sair com falhas e linhas separadas, suba para 1,02–1,05. **Não mexa** no chute: fluxo errado estraga tudo ao mesmo tempo — paredes, preenchimento e acabamento. Calibre com um cubo de teste antes.

### Pressure advance (Flow dynamics — K factor)

É a compensação do atraso entre o comando de extrusão e a saída real do filamento — o famoso *pressure advance*, que no Bambu Studio aparece como *Flow dynamics* e é medido pelo fator K. Quando está certo, os cantos ficam retos e as mudanças de velocidade não deixam falhas nem excessos. Valores típicos em *direct drive*: K entre 0,02 e 0,05 para PLA; cada material e cada bico têm o seu. **Mexa** somente através da calibração do programa (menu *Calibração*): nunca chute o valor. **Não mexa** para corrigir outros problemas: cantos inchados podem ser velocidade alta, não pressão avançada — e um K errado piora a impressão inteira.

### Max volumetric speed

É a velocidade máxima de extrusão que o filamento aguenta, em milímetros cúbicos por segundo — o limite de quanto plástico o bico consegue derreter. O programa usa esse valor para limitar a velocidade real de impressão: não adianta pedir 300 mm/s se o filamento só derrete 12 mm³/s. Valores típicos: PLA 12–21 mm³/s, PETG 8–15 mm³/s, ABS 10–18 mm³/s, conforme o material e o bico. **Mexa** se a impressão sair com falhas em velocidades altas (desça o valor) ou se você tiver um bico de alto fluxo e quiser aproveitar (suba com teste). **Não mexa** para cima sem testar: passar do limite derrete mal o filamento e a peça sai fraca, com camadas que se soltam.

### Filament shrinkage

É o quanto o filamento encolhe ao esfriar, em porcentagem — a compensação que o programa aplica no tamanho da peça para ela sair na medida certa. Valores típicos: PLA perto de 0%, PETG 0,2–0,5%, ABS e ASA 0,5–1%. **Mexa** se suas peças saírem sistematicamente menores que o modelo, sempre na mesma proporção: ajuste em passos de 0,1%. **Não mexa** para corrigir uma peça torta ou empenada: encolhimento é uniforme, empenamento não — e mexer aqui não resolve peça que levanta da mesa.

### Filament density

É a densidade do material, em gramas por centímetro cúbico. O programa usa esse valor para calcular o peso da peça e o custo do filamento gasto. Valores típicos: PLA 1,24 g/cm³, PETG 1,27 g/cm³, ABS 1,04 g/cm³, TPU 1,21 g/cm³. **Mexa** somente se você souber a densidade exata informada pelo fabricante do seu rolo — ela varia um pouco entre marcas. **Não mexa** para ajustar a impressão: a densidade não muda nada no G-code, só no cálculo de peso e custo que aparece no resumo.

### Filament cost (price and weight)

É o preço do filamento e o peso do rolo, usados só para estimar o custo de cada impressão. O preço típico é o valor do quilo — por exemplo, PLA entre R$ 80 e R$ 150 o quilo no Brasil, conforme a marca — e o peso é o do rolo cheio (geralmente 1 kg). **Mexa** para deixar a estimativa de custo certa: coloque o preço real que você pagou. **Não mexa** esperando mudar a impressão: esses campos não afetam temperatura, velocidade nem qualidade — só o valor em reais que aparece no resumo depois de fatiar.

## Filament — Advanced

A seção *Advanced* do perfil de filamento guarda os ajustes que não cabem nas outras seções: os códigos de início e fim do filamento, a troca de filamento por objeto e o uso de um material como suporte. São ajustes de uso pouco frequente — a maioria das pessoas nunca precisa mexer neles.

### Start G-code (filament)

É o trecho de comandos G-code executado sempre que esse filamento começa a ser usado — por exemplo, na troca de cor ou de material no meio da impressão. Não é o G-code inicial da impressora, e sim o específico do filamento: ele pode ajustar temperatura, fazer uma purga ou preparar o bico para aquele material. **Mexa** somente se você souber exatamente qual comando quer adicionar e por quê — por exemplo, um comando de purga extra para um filamento que mancha o próximo. **Não mexa** sem entender G-code: um comando errado aqui se repete a cada troca de filamento e pode arruinar a impressão inteira.

### End G-code (filament)

É o trecho de comandos G-code executado quando o uso desse filamento termina — por exemplo, ao final da impressão ou antes de trocar para outro material. Assim como o de início, ele serve para ações específicas daquele material, como baixar a temperatura ou retrair o filamento de um jeito próprio. **Mexa** somente para uma necessidade específica e documentada do material. **Não mexa** no dia a dia: os perfis prontos já trazem os comandos necessários, e o G-code de fim da impressora (que é outro parâmetro) cuida do desligamento geral.

### Filament settings override

É a possibilidade de usar configurações de filamento diferentes das do perfil, para um objeto específico ou uma placa específica. No Bambu Studio, isso acontece quando você seleciona um objeto e muda o filamento dele, ou quando ajusta um parâmetro só para aquela impressão sem salvar no perfil. **Use** quando uma peça precisa de um ajuste pontual — por exemplo, mais temperatura para um objeto específico — sem estragar o perfil que funciona para todo o resto. **Não use** como forma de "consertar" um perfil ruim: se o ajuste vale para todas as impressões, salve no perfil; se ficar só no objeto, você vai esquecer dele na próxima vez.

### Support material interface

É o uso de um filamento como camada de interface do suporte — a camada entre o suporte e a peça, que precisa descolar com facilidade. O caso clássico é imprimir a peça em PETG com a interface do suporte em PLA (ou o contrário), porque os dois materiais não grudam bem um no outro e o suporte sai limpo. **Use** quando o suporte grudar demais na peça e estragar o acabamento: escolha o filamento de interface na aba de suportes e ajuste o perfil dele aqui. **Não use** sem testar: a combinação errada de materiais pode grudar mais que o suporte comum — e filamento de suporte dedicado existe justamente para os casos difíceis.

### Flush volumes

É a quantidade de filamento purgada a cada troca de material ou de cor em impressoras multimaterial — o volume que o bico joga fora (na torre de purga ou no balde de purga) para limpar o material anterior antes de continuar. O valor típico varia com o contraste entre as cores: 100–200 mm³ para cores parecidas, 300 mm³ ou mais ao trocar de uma cor escura para uma clara. **Mexa** quando houver contaminação de cor na peça — por exemplo, o branco saindo amarelado depois do preto: aumente o volume daquela troca específica. **Não mexa** para baixo só para economizar filamento: purga curta demais mancha a peça, e o prejuízo é maior que a economia.

## Printer — Machine

Os parâmetros de impressora ficam na aba *Printer*, seção *Machine*. Eles descrevem a máquina em si — tamanho, bico, mesa, câmara — e o programa usa essas informações para saber o que pode e o que não pode fazer. Diferente do perfil de filamento, que muda a cada rolo, o perfil de impressora muda raramente: só quando você troca de máquina ou de bico.

### Build volume

É o volume de impressão da máquina — a área da mesa e a altura máxima, que definem o maior objeto que cabe nela. Exemplos: X1C e P1S, 256 × 256 × 256 mm; A1, 256 × 256 × 256 mm; A1 mini, 180 × 180 × 180 mm. **Mexa** somente se você estiver criando um perfil para uma impressora que não está na lista, informando as medidas reais da sua máquina. **Não mexa** para "aumentar" o volume da sua impressora: o programa passaria a fatiar peças maiores que a mesa, e o bico bateria no limite da máquina.

### Nozzle diameter

É o diâmetro do bico instalado na impressora, em milímetros. O padrão é 0,4 mm — o que vem instalado na maioria das impressoras — e as opções comuns são 0,2 mm (detalhes finos), 0,6 mm e 0,8 mm (peças grandes e rápidas). **Mexa** sempre que trocar o bico fisicamente: o programa precisa saber o diâmetro real para calcular a largura das linhas e a altura máxima de camada. **Não mexa** sem trocar o bico: informar 0,6 mm com um bico de 0,4 mm instalado faz o programa extrudir mais plástico do que o bico consegue derreter.

### Extruder type (direct drive vs. Bowden)

É o tipo de extrusora da impressora — não um campo que se digita, e sim uma característica da máquina que explica vários outros valores. Em *direct drive*, o motor que empurra o filamento fica junto ao bico, com um caminho curto: a retração é pequena (0,5–1 mm) e a resposta é rápida. Em Bowden, o motor fica longe e empurra o filamento por um tubo: a retração é longa (3–6 mm) e há mais atraso. As Bambu Lab são *direct drive*. **Considere** esse tipo ao copiar valores de retração e de pressão avançada de outra pessoa: um valor de Bowden aplicado numa *direct drive* (ou o contrário) vai dar errado. **Não tente mudar** o tipo no programa: ele é da máquina, não da configuração.

### Machine limits (max speed and acceleration)

São os limites físicos da máquina — a velocidade e a aceleração máximas que a impressora aguenta, em milímetros por segundo e milímetros por segundo ao quadrado. O programa usa esses limites como teto: nenhum perfil de processo pode pedir mais do que a máquina suporta. Exemplos: uma X1C chega a 500 mm/s e 20.000 mm/s² de aceleração; impressoras mais simples ficam em 150–250 mm/s. **Mexa** somente ao criar um perfil para uma impressora que não está na lista, colocando os limites reais do fabricante. **Não mexa** para "deixar a impressora mais rápida": o limite é da máquina, e passar dele causa perda de passos, vibração e peças tortas.

### Retraction (printer)

É a retração definida no perfil da impressora — quando existir. No Bambu Studio, os valores de retração vivem no perfil de **filamento** (veja *Filament — Retraction & Flow*), não no da impressora: cada material retrai de um jeito, então o ajuste acompanha o rolo. O perfil de impressora pode trazer valores padrão que servem de base, mas o que vale na impressão é o do filamento. **Mexa** no perfil de filamento, não no da impressora. **Não procure** a retração nas configurações da máquina esperando encontrá-la lá: se o campo não existir no seu perfil, não é erro — é o programa organizando o ajuste onde ele faz mais sentido.

### Bed type

É o tipo de mesa de impressão instalada — a superfície sobre a qual a peça é impressa. As opções comuns nas Bambu Lab são *Textured PEI Plate* (texturizada, a mais usada), *Smooth PEI Plate* (lisa, para acabamento liso na base), *Cool Plate* (para PLA em temperatura mais baixa) e *Engineering Plate* (para materiais de engenharia). **Mexa** sempre que trocar a mesa fisicamente: o tipo de mesa muda a temperatura recomendada e o cuidado na limpeza. **Não mexa** sem trocar a mesa: informar o tipo errado faz o programa sugerir temperaturas inadequadas para a superfície real.

### Chamber (enclosed vs. open)

É o fato de a impressora ter câmara fechada ou aberta — também uma característica da máquina, não um campo digitado. Impressoras fechadas (X1C, P1S) mantêm o ar quente lá dentro e imprimem ABS e ASA com menos empenamento; impressoras abertas (A1, A1 mini, P1P) ventilam melhor e são mais adequadas para PLA. **Considere** a câmara ao escolher o material: ABS e ASA pedem câmara fechada, PLA funciona em qualquer uma. **Não tente** "fechar" uma impressora aberta só no programa: a câmara é física, e o programa apenas adapta os perfis ao que a máquina realmente tem.

## Printer — Extruder & Motion

A seção de extrusora e movimento do perfil de impressora define o que o bico pode fazer: qual a menor e a maior altura de camada, como a máquina se movimenta e quais comandos ela executa no começo e no fim da impressão. São ajustes que se fazem uma vez, ao configurar a máquina, e depois quase nunca se tocam.

### Nozzle diameter (layer height and line width)

É o mesmo diâmetro do bico da seção anterior, visto pelo lado do que ele permite fazer. O diâmetro do bico limita a altura de camada: a camada mais alta que um bico imprime bem é cerca de 75–80% do diâmetro — para um bico de 0,4 mm, algo como 0,28–0,32 mm — e a largura de linha típica fica perto do próprio diâmetro. **Considere** essa relação ao escolher a altura de camada: pedir 0,3 mm num bico de 0,2 mm não funciona, e o programa vai avisar. **Não force** camadas acima do limite: o filamento não adere direito e a peça sai fraca.

### Min layer height

É a menor altura de camada que o bico consegue imprimir com qualidade. Para um bico de 0,4 mm, o mínimo típico é 0,08 mm; para um bico de 0,2 mm, 0,05 mm. **Mexa** somente ao criar um perfil para um bico diferente, informando o mínimo real dele. **Não mexa** para tentar imprimir mais fino que o mínimo: abaixo dele, o filamento sai irregular, o tempo de impressão explode e o ganho de detalhe é mínimo.

### Max layer height

É a maior altura de camada que o bico consegue imprimir com qualidade — o teto da seção anterior. Para um bico de 0,4 mm, o máximo típico é 0,28–0,32 mm; para um bico de 0,6 mm, 0,45 mm; para um bico de 0,8 mm, 0,6 mm. **Mexa** somente ao trocar de bico, ajustando o teto para o novo diâmetro. **Não mexa** para acelerar uma impressão pedindo camadas acima do máximo: a adesão entre camadas cai, a peça fica frágil e o acabamento piora muito.

### Retraction settings (printer)

São os ajustes de retração que pertencem à impressora — na prática, os valores padrão que o perfil da máquina sugere e que o perfil de filamento pode substituir. Em impressoras de outras marcas, configuradas com perfil genérico, pode haver campos de retração próprios da extrusora, como o comprimento máximo que o motor aguenta. **Mexa** aqui somente se o seu perfil de impressora trouxer esses campos e você souber o limite da sua extrusora. **Não mexa** no dia a dia: o ajuste que vale é o do filamento, explicado na seção *Filament — Retraction & Flow* — mexer nos dois lugares ao mesmo tempo é a receita para não saber o que mudou.

### Z-hop (printer)

É o levantamento do bico definido no perfil da impressora — o valor padrão que a máquina usa quando o perfil de filamento não define outro. Assim como a retração, o Z-hop do dia a dia é ajustado no perfil de filamento (*Z-hop type* e *Z-hop height*, explicados acima). **Mexa** no perfil da impressora somente se você quiser um comportamento padrão diferente para todos os filamentos — por exemplo, sempre levantar o bico em impressoras que raspam na peça. **Não mexa** sem necessidade: dois valores diferentes (impressora e filamento) brigando entre si confundem mais do que ajudam.

### Homing

É o movimento de busca da origem — a operação em que a impressora leva o bico e a mesa até os sensores de fim de curso para saber onde está o ponto zero. O *homing* acontece no início de cada impressão, automaticamente, e é definido pelos comandos de início da impressora. **Mexa** somente se a sua impressora tiver sensores em posições incomuns e o *homing* padrão falhar — nesse caso, o ajuste é feito no G-code inicial, não num campo próprio. **Não mexa** no uso normal: *homing* errado faz o bico bater no limite da máquina e pode danificar a impressora.

### Start G-code (printer)

É o trecho de comandos G-code que a impressora executa antes de começar a imprimir — o ritual de abertura: aquecer o bico e a mesa, fazer o *homing*, nivelar a mesa, limpar o bico e purgar um pouco de filamento. Cada modelo de impressora tem o seu, e o Bambu Studio já traz o correto para cada perfil. **Mexa** somente se você souber exatamente qual comando quer mudar e tiver lido o G-code atual com atenção — por exemplo, para pular uma etapa que sua impressora não precisa. **Não mexa** copiando G-code inicial de outra impressora ou da internet: comandos de um modelo podem mandar o bico para o lugar errado em outro.

### End G-code (printer)

É o trecho de comandos G-code executado quando a impressão termina — o ritual de fechamento: retrair o filamento, desligar o aquecimento do bico e da mesa, levar o bico para uma posição segura e desligar os ventiladores. Também já vem correto para cada perfil de impressora. **Mexa** somente para um ajuste pequeno e consciente — por exemplo, mudar a posição final do bico para facilitar a retirada da peça. **Não mexa** removendo comandos de desligamento: bico quente esquecido ligado depois da impressão é risco de queimadura e de dano à máquina.

## Others (Outros)

A aba *Others* do perfil de processo reúne os ajustes que não cabem em *Quality*, *Strength*, *Speed* nem *Support*: aderência à mesa (*brim*, *skirt*, *raft*), torre de purga, modo vaso, *timelapse* e a ordem de impressão dos objetos. São os ajustes que se mexem por peça — conforme o modelo e o material — e não por impressora.

### Brim type

É o tipo de *brim* — a aba fina de filamento impressa ao redor da base da peça para aumentar a área de contato com a mesa e evitar que ela descole. As opções são *Auto* (o programa decide), *Outer brim only* (só por fora), *Inner brim only* (só nos buracos internos) e *Outer and inner brim* (por fora e por dentro). **Use** *brim* em peças com base pequena, cantos finos ou materiais que empenam, como ABS. **Não use** em peças com base larga que já grudam bem: o *brim* precisa ser removido depois e deixa marca na borda.

### Brim width

É a largura da aba do *brim*, em milímetros. O valor típico é 5–10 mm: 5 mm já ajuda bastante, 10 mm segura peças teimosas. **Mexa** se a peça descolar mesmo com *brim*: aumente para 10–15 mm. **Não mexa** para valores muito grandes em peças pequenas: o *brim* passa a gastar mais filamento e tempo que a própria peça, e a remoção fica trabalhosa.

### Brim-object gap

É a distância entre o *brim* e a peça, em milímetros. Com folga zero, o *brim* gruda firme na peça e segura bem, mas é mais difícil de remover; com folga de 0,1–0,2 mm, ele solta com mais facilidade, mas segura um pouco menos. O valor típico é 0–0,1 mm. **Mexa** se o *brim* estiver difícil demais de tirar e deixando a borda feia: aumente a folga para 0,1–0,2 mm. **Não mexa** para valores grandes: acima de 0,3 mm o *brim* praticamente não segura mais nada.

### Skirt loops

É o número de voltas da *skirt* — o contorno impresso ao redor da peça, sem encostar nela, antes de começar a impressão. A *skirt* serve para purgar o bico e confirmar que o filamento está saindo bem. O valor típico é 1–3 voltas. **Mexa** para 2–3 voltas quando trocar de filamento ou de cor: mais voltas purgam melhor o material anterior. **Não mexa** para muitas voltas sem motivo: a *skirt* é descartada, e cada volta a mais é filamento e tempo jogados fora.

### Skirt distance

É a distância entre a *skirt* e a peça, em milímetros. O valor típico é 2–6 mm. **Mexa** se a *skirt* estiver grudando na peça: aumente a distância. **Não mexa** para zero: sem distância, a *skirt* vira *brim*, e o propósito dela — purgar o bico sem tocar na peça — se perde.

### Skirt height

É a altura da *skirt*, em número de camadas. O valor típico é 1 camada — o suficiente para purgar o bico e verificar a extrusão. **Mexa** para 2–3 camadas se quiser observar a extrusão por mais tempo antes da peça começar, ou para purgar mais material. **Não mexa** para muitas camadas: a *skirt* alta não ajuda a peça em nada e só gasta filamento.

### Raft layers

É o número de camadas do *raft* — a "jangada" de filamento impressa sob a peça, usada quando a aderência à mesa é muito difícil. O *raft* cria uma base grossa e nivelada sobre a qual a peça é construída. O valor típico é de 3 a 6 camadas no total, contando base e interface. **Use** *raft* em peças com base muito pequena ou irregular, ou em materiais que não grudam na mesa de jeito nenhum. **Não use** como solução padrão: o *raft* gasta muito filamento, demora, e a base da peça fica com acabamento ruim onde encosta nele.

### Raft expansion

É o quanto o *raft* se estende para além da peça, em milímetros — a margem da jangada ao redor do objeto. O valor típico é 2–5 mm. **Mexa** se as bordas do *raft* descolarem da mesa: aumentar a expansão distribui melhor a aderência. **Não mexa** para valores grandes: expansão exagerada só aumenta o gasto de filamento e o tempo, sem segurar melhor a peça.

### Prime tower

É a torre de purga — uma torre impressa ao lado da peça em impressões multimaterial, onde o bico purga o filamento antigo antes de trocar de cor ou de material. Sem ela, a troca aconteceria dentro da peça e mancharia as cores. **Ative** sempre que imprimir com duas ou mais cores ou materiais. **Não ative** em impressões de um único filamento: sem troca de material, a torre é só gasto de filamento e tempo.

### Prime tower width

É a largura da torre de purga, em milímetros. O valor típico é 20–40 mm — o suficiente para a purga caber dentro da torre sem transbordar. **Mexa** se a torre estiver transbordando ou desmoronando: aumente a largura para dar mais base a ela. **Não mexa** para valores pequenos demais: torre estreita demais cai no meio da impressão e a purga vai parar dentro da peça.

### Prime tower volume

É o volume de filamento purgado dentro da torre a cada troca de material, em milímetros cúbicos. Ele trabalha junto com o *Flush volumes*: parte da purga vai para a torre, parte para o balde de purga. O valor típico varia com o contraste entre as cores, como no *Flush volumes*. **Mexa** se a cor nova sair contaminada pela antiga mesmo com a torre ativada: aumente o volume. **Não mexa** para baixo só para economizar: purga curta na torre mancha a peça do mesmo jeito que purga curta no balde.

### Spiral vase

É o modo vaso — a impressão em espiral contínua, em que a peça é feita de uma única parede, sem costura e sem troca de camada visível. O bico sobe aos poucos, em espiral, em vez de subir de camada em camada. Para funcionar, a peça precisa ter uma única parede, sem topo e com preenchimento zero. **Use** para vasos, copos e objetos decorativos de parede única: o acabamento fica liso e sem costura. **Não use** em peças que precisam de resistência, topo ou mais de uma parede: o modo vaso não faz nada disso, e a peça sai frágil e aberta em cima.

### Timelapse

É o vídeo em *timelapse* que a impressora grava durante a impressão, quando há câmera. As opções são *Traditional* (uma foto por camada, com o bico parado no mesmo lugar) e *Smooth* (o bico estaciona numa posição fixa a cada camada, para o vídeo ficar sem o bico atravessando a cena). **Use** *Smooth* quando quiser um vídeo bonito para mostrar: o resultado é muito mais limpo. **Não use** *timelapse* quando o tempo importar: o modo *Smooth* para o bico a cada camada e alonga a impressão, e o *Traditional* também adiciona pausas.

### Print sequence

É a ordem em que os objetos da mesa são impressos. As opções são *By layer* (o padrão: a impressora imprime uma camada de todos os objetos, depois a próxima camada de todos) e *By object* (imprime um objeto inteiro antes de passar para o próximo). **Use** *By object* quando quiser retirar as peças prontas uma a uma, ou quando um objeto alto não puder esperar os outros. **Não use** *By object* com objetos altos e próximos: o bico pode bater num objeto já impresso ao passar para o próximo — o programa avisa, mas a margem de segurança é sua.

### Avoid crossing wall

É a opção que faz o bico evitar atravessar as paredes da peça durante os deslocamentos sem imprimir. Em vez de cortar caminho por dentro da peça, o bico contorna as paredes por fora — o que evita marcas e fiozinhos na superfície, mas aumenta o tempo de deslocamento. É o mesmo comportamento que outros fatiadores chamam de evitar cruzar perímetros. **Ative** em peças com acabamento visível e muitos deslocamentos internos: a superfície fica mais limpa. **Não ative** quando o tempo for crítico: os desvios alongam os deslocamentos e a impressão fica mais lenta.

### G-code flavor

É o dialeto de G-code que o programa gera — o conjunto de comandos que a impressora entende. O padrão para a maioria das impressoras é *Marlin*; outras opções são *Klipper*, *RepRap* e *MakerBot*, conforme o firmware da máquina. **Mexa** somente ao criar um perfil para uma impressora com firmware diferente do padrão — o *flavor* precisa combinar com o firmware real. **Não mexa** por curiosidade: G-code no dialeto errado pode ser ignorado pela impressora ou, pior, interpretado de forma diferente do esperado.

### Post-processing scripts

É a possibilidade de rodar um script sobre o G-code depois do fatiamento — um programa externo que lê o arquivo gerado, modifica o que precisar e salva de volta. Serve para automações avançadas, como inserir comandos personalizados em pontos específicos da impressão ou adaptar o G-code para um acessório. **Use** somente se você souber programar e tiver uma necessidade que nenhum parâmetro do programa resolve. **Não use** sem testar o resultado: um script com erro pode corromper o G-code inteiro, e o problema só aparece no meio da impressão.

## Como continuar aprendendo

Mude um parâmetro por vez e imprima uma peça de teste antes de mudar o próximo — assim você sabe o que fez diferença. Guarde os perfis que funcionaram: quando uma combinação de filamento e configuração der certo, salve com um nome claro e não mexa mais nela. E quando travar num problema, leve a peça, o perfil usado e uma foto para o grupo Impressão 3D Brasil: com essas três informações, alguém consegue ajudar em minutos.

---

*Grátis — CC BY-NC-SA 4.0 — impressao3dbr.com.br*
