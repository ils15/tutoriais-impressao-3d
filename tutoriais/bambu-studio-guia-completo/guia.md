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

O Bambu Studio é o fatiador oficial da Bambu Lab: transforma um modelo 3D (`.stl`, `.3mf`) em G-code — as instruções que a impressora executa (caminho do bico, filamento, velocidade, temperaturas, suportes).

Ele nasceu do PrusaSlicer — quem já usou PrusaSlicer ou OrcaSlicer vai reconhecer a interface. A Bambu Lab adicionou integração com suas impressoras: envio pela nuvem, câmera, AMS, calibrações automáticas e a MakerWorld.

### O que ele faz — e o que ele não faz

O Bambu Studio **faz**:

- preparar modelos (posicionar, girar, escalar, duplicar);
- fatiar: gerar o G-code com base nos perfis de impressora, filamento e processo;
- mostrar a prévia, camada por camada;
- enviar a impressão (nuvem, rede local ou cartão microSD) e acompanhar o progresso, incluindo a câmera;
- gerenciar filamentos, incluindo o AMS.

O Bambu Studio **não faz**:

- modelagem 3D — para criar peças, use Fusion 360, FreeCAD, Blender ou Tinkercad;
- conserto automático de modelos quebrados — ele avisa o problema, mas o conserto é feito em outro programa;
- milagres com filamento ruim ou impressora desregulada.

## 1.2 Baixando e instalando

O Bambu Studio é gratuito e não tem versão paga.

1. Baixe **sempre do site oficial** da Bambu Lab. Instaladores de outros lugares podem vir adulterados.
2. Escolha a versão do seu sistema:
   - **Windows:** instalador `.exe`, Windows 10 ou superior (64 bits).
   - **macOS:** instalador `.dmg`, macOS 10.15 ou superior.
   - **Linux:** AppImage — baixe, marque como executável e rode. Não há pacote oficial para todas as distribuições.
3. Na instalação, o programa pergunta o idioma e as impressoras que você tem — dá para mudar tudo depois.
4. Na primeira abertura, aceite os componentes extras (drivers de rede e de câmera). São necessários para a comunicação com a impressora.

**Requisitos:** qualquer computador atual fatia normalmente; só a prévia 3D de modelos muito grandes e a câmera pesam.

**Atualizações:** o programa avisa quando há versão nova — vale manter atualizado (correções e perfis novos). Antes de atualizar no meio de um projeto importante, anote a versão atual.

## 1.3 Conta Bambu: nuvem ou só rede local?

Na primeira abertura, o programa oferece login com uma conta Bambu (gratuita). A decisão é **como a impressora vai se comunicar com o programa**:

### Com conta, pela nuvem (o padrão)

- Imprima de qualquer lugar, acompanhe pelo celular e use a câmera remotamente.
- A impressora precisa de internet, e os arquivos passam pelos servidores da Bambu Lab.
- É o modo mais cômodo.

### Sem nuvem, só pela rede local (modo LAN)

- O computador e a impressora conversam direto pela sua rede Wi-Fi, sem passar pela nuvem.
- Você perde o acompanhamento remoto, mas nada sai da sua casa.
- Para ativar, procure a opção de modo LAN nas configurações da impressora e anote o código de acesso exibido na tela — ele será pedido no programa.

**O que recomendamos:** privacidade → modo LAN; praticidade e imprimir de fora → nuvem. Dá para trocar depois.

> **Atenção:** no modo nuvem, evite enviar arquivos com informações sensíveis (peças com dados pessoais, projetos sob sigilo). No modo LAN, esse risco não existe.

## 1.4 Adicionando sua impressora

### Se você tem uma Bambu Lab

1. Ligue a impressora e conecte-a ao Wi-Fi (pela tela dela, em *Configurações → Rede*).
2. No Bambu Studio, vá em *Configuração → Impressora* (ou use o assistente da primeira abertura) e escolha o modelo: X1, X1C, P1P, P1S, A1, A1 mini ou outro.
3. Logado na conta Bambu, a impressora aparece sozinha na lista. No modo LAN, informe o código de acesso.
4. Escolha o bico instalado (0,4 mm é o padrão) e, se tiver AMS, informe quantas unidades estão conectadas.

### Se você tem impressora de outra marca

O Bambu Studio aceita impressoras de terceiros — Creality, Prusa, Elegoo, Anycubic, entre outras — com perfis genéricos:

1. No assistente de impressora, escolha a opção de impressora de outro fabricante (ou *Outro / Genérica*).
2. Informe o tamanho da mesa (por exemplo, 220 × 220 mm), a altura máxima e o diâmetro do bico.
3. O programa cria um perfil genérico — sem os recursos automáticos das Bambu: envio por cartão microSD ou rede local, e calibração manual.

**Não achou o modelo exato?** Comece pelo perfil genérico mais próximo (mesmo tamanho de mesa e mesmo bico) e ajuste depois (Capítulo 3).

## 1.5 A primeira calibração

Antes da primeira impressão, vale calibrar — nas Bambu Lab, boa parte é automática; em outras, manual. São três calibrações que fazem a maior diferença:

### Nivelamento da mesa

**O que é:** a mesa precisa estar a uma distância uniforme do bico — se um canto está mais alto, a primeira camada fica apertada de um lado e solta do outro.

**Quando mexer:** antes da primeira impressão e sempre que a primeira camada sair irregular.

- **Bambu Lab:** automático antes de cada impressão (ou quando você pede, na aba *Dispositivo*).
- **Outras impressoras:** use o nivelamento da própria máquina — manual (parafusos e folha de papel) ou automático (sensor) — com mesa e bico aquecidos, na temperatura de impressão.

### Fluxo (flow rate)

**O que é:** quanto de filamento sai para cada milímetro de movimento. Filamento demais entope os detalhes e cria bolhas; de menos, deixa falhas e peças fracas.

**Quando mexer:** ao trocar de filamento — marcas variam. Faça uma vez para cada filamento novo.

O menu *Calibração* tem uma rotina de fluxo: imprime pequenos padrões e pede para você escolher o melhor.

### Pressão avançada (pressure advance / flow dynamics)

**O que é:** a compensação do atraso entre o comando de extrusão e a saída real do filamento. Desajustada, os cantos ficam inchados e as trocas de direção deixam falhas.

**Quando mexer:** quando os cantos saírem inchados ou as curvas, com falhas — depois que o fluxo já estiver certo.

Nas Bambu Lab, é automática. Em outras, use a rotina de calibração com padrões de teste (Capítulo 8).

> **Não precisa calibrar tudo no primeiro dia.** Com uma Bambu Lab, deixe a calibração automática ligada e imprima. Com outra impressora, faça o nivelamento com calma e deixe fluxo e pressão avançada para depois das primeiras peças.

## 1.6 Conhecendo a primeira tela (visão geral)

Ao abrir o programa, você vê quatro abas no topo (o Capítulo 2 destrincha cada uma):

- **Preparar:** é onde o trabalho acontece — importar o modelo, posicionar na mesa, escolher perfis e fatiar. É a aba que você vai usar em 90% do tempo.
- **Pré-visualizar:** depois de fatiar, mostra a impressão camada por camada. Sempre confira aqui antes de imprimir.
- **Dispositivo:** a impressora — temperaturas, progresso, câmera, AMS e ventiladores.
- **Projetos:** acesso rápido aos modelos prontos da MakerWorld, a biblioteca de modelos da Bambu Lab.

Na lateral da aba *Preparar* ficam os três perfis que governam tudo: **impressora**, **filamento** e **processo** (Capítulo 3). O programa já traz valores prontos para começar.

## 1.7 Seu primeiro modelo: onde baixar e como abrir

Você não precisa modelar nada para a primeira impressão. Bibliotecas gratuitas:

- **MakerWorld** (makerworld.com): a biblioteca oficial da Bambu Lab; muitos modelos já vêm com perfil pronto.
- **Printables** (printables.com): a biblioteca da Prusa, com modelos gratuitos e avaliações da comunidade.
- **Thingiverse** (thingiverse.com): a mais antiga, com acervo imenso — a qualidade varia, então leia os comentários antes de baixar.

Para a primeira impressão, escolha algo simples e pequeno: um cubo de calibração, um suporte de celular, um chaveiro. Evite modelos com muitas partes ou suportes complicados.

**Abrindo o modelo:**

1. Na aba *Preparar*, clique em *Adicionar* (ou arraste o arquivo para dentro da janela). O Bambu Studio aceita `.stl`, `.3mf`, `.obj` e `.step`, entre outros.
2. O modelo aparece na mesa virtual. Se estiver fora da mesa ou flutuando, clique nele e use mover e girar para colocá-lo sobre a mesa.
3. `.3mf` pode trazer vários objetos e até cores; `.stl` traz um objeto só. Se o arquivo vier com vários objetos empilhados, use *Dividir* no menu do botão direito.

## 1.8 Fatiar e imprimir, passo a passo

Com o modelo na mesa e a impressora adicionada, o fluxo é sempre o mesmo:

### Passo 1 — Escolher os perfis

Na lateral esquerda da aba *Preparar*, confirme os três perfis: **Impressora** (o modelo adicionado), **Filamento** (o material carregado — para começar, PLA) e **Processo** (*Standard*, 0,20 mm).

### Passo 2 — Fatiar

Clique em *Fatiar* (ou *Fatiar a placa*). O programa calcula o caminho do bico para cada camada — segundos numa peça pequena, minutos numa peça grande.

### Passo 3 — Conferir a prévia

Mude para a aba *Pré-visualizar* e arraste o controle de camada. Confira três coisas:

1. **Primeira camada:** linhas contínuas, sem falhas nem sobreposição exagerada.
2. **Suportes:** partes flutuando no ar precisam de suporte (o Capítulo 6 explica quando).
3. **Tempo e gasto de filamento:** uma peça pequena não deve levar 8 horas nem gastar meio rolo.

Se algo parecer errado, volte em *Preparar*, ajuste e fatie de novo. Fatiar é grátis — imprimir errado, não.

### Passo 4 — Enviar para a impressora

Clique em *Imprimir*. Opções: **Enviar e imprimir** (a impressão começa); **Enviar apenas** (o arquivo fica na impressora, para depois); **Exportar G-code / cartão microSD** (para impressoras sem rede).

Antes de confirmar, confira se o filamento selecionado no programa é o mesmo que está carregado na impressora. É o erro mais comum de iniciante — e o mais fácil de evitar.

### Passo 5 — Acompanhar

Na aba *Dispositivo*, acompanhe a primeira camada com atenção: é nela que a maioria dos problemas aparece. Se ela estiver boa, o resto costuma ir bem. A câmera ajuda a acompanhar de longe — mas nada substitui olhar a primeira camada de perto na primeira vez.

**Exemplo — sua primeira impressão:** baixe um cubo de calibração de 25 mm na MakerWorld e abra-o na aba *Prepare*. Perfis: sua impressora, PLA, *Standard 0.20mm*. Clique em *Slice*: na prévia, 125 camadas (25 mm ÷ 0,2 mm), cerca de 20 minutos, poucos gramas de filamento. Clique em *Print* e observe a primeira camada: linhas contínuas, sem falhas. Pronto.

## 1.9 O primeiro filamento: comece pelo PLA

Se você nunca imprimiu, comece pelo **PLA**. É o filamento mais fácil: funde em temperatura baixa (200–220 °C no bico, 55–60 °C na mesa), não solta cheiro forte, não empena com facilidade e não exige mesa fechada nem ambiente controlado.

**Carregando o filamento:**

- **Com AMS:** coloque o rolo no compartimento, empurre a ponta do filamento até o alimentador puxar e confirme no programa qual cor e material está em cada posição.
- **Sem AMS (rolo externo):** aqueça o bico na temperatura do material e empurre o filamento pelo tubo até sair pelo bico, com extrusão contínua.

**Guardando o filamento:** PLA absorve umidade do ar. Um rolo úmido imprime com bolhas, estalos e acabamento ruim. Guarde os rolos em sacos fechados com sílica. Se um rolo começar a estalar durante a impressão, seque-o antes de continuar (o Capítulo 8 explica como identificar filamento úmido).

Outros materiais — PETG, ABS, ASA, TPU — têm seus próprios cuidados e aparecem ao longo do guia.

## 1.10 Checklist do primeiro dia

Antes de apertar *Imprimir* pela primeira vez, passe por esta lista:

- [ ] Bambu Studio instalado a partir do site oficial.
- [ ] Impressora adicionada (modelo certo, bico certo).
- [ ] Mesa limpa — sem poeira nem resíduo de impressão anterior. Uma mesa suja é a causa número um de peças que descolam no meio da impressão.
- [ ] Filamento PLA carregado, e o perfil no programa corresponde ao filamento real.
- [ ] Modelo simples, posicionado sobre a mesa, dentro da área de impressão.
- [ ] Perfil de processo *Standard* (0,20 mm).
- [ ] Prévia conferida: primeira camada, suportes, tempo e consumo.
- [ ] Primeiros minutos acompanhados de perto.

## 1.11 Erros comuns de iniciante (e como evitar)

**"Minha peça descolou da mesa no meio da impressão."** Quase sempre é mesa suja ou primeira camada mal ajustada. Limpe a mesa com água e detergente neutro (ou álcool isopropílico, conforme o tipo de mesa), seque bem e refaça o nivelamento (Capítulo 4).

**"A impressão começou, mas nada sai do bico."** O filamento pode não estar carregado até o fim, ou o bico pode estar entupido. Empurre o filamento com o bico aquecido e veja se sai material. Se não sair, limpe o bico (Capítulo 11).

**"Escolhi o filamento errado no programa."** Cancele, corrija o perfil e reenvie — PLA com perfil de ABS (ou o contrário) dá errado em temperatura e aderência.

**"O modelo veio gigante (ou minúsculo)."** Alguns `.stl` vêm em unidade diferente (polegadas em vez de milímetros). Use *Escala* e ajuste para o tamanho desejado — ou marque a opção de converter unidades ao importar.

**"Fatiei, mas o tempo estimado é absurdo."** Confira a altura de camada e o preenchimento: 0,08 mm com 100% de preenchimento numa peça grande leva horas. Para começar, 0,20 mm e 15–20% de preenchimento resolvem quase tudo.

## 1.12 Avaliando sua primeira peça

Quando a impressão terminar, espere a mesa esfriar um pouco antes de retirar a peça — em mesas flexíveis, uma leve flexão solta a peça. Depois, olhe a peça com calma:

- **Primeira camada:** o fundo deve estar liso, com as linhas bem unidas. Falhas ou linhas separadas indicam problema de nivelamento ou de altura da primeira camada (Capítulo 4).
- **Laterais:** as camadas devem estar uniformes, sem degraus exagerados — degraus grandes indicam camada muito alta para o detalhe.
- **Fios finos entre partes (stringing):** fiozinhos de plástico ligando uma parte à outra. Um pouco é normal; muito indica retração desajustada (Capítulo 8).
- **Cantos levantados (warping):** cantos da base subiram — mesa fria demais ou suja, ou material que pede mesa fechada (Capítulo 11).

Guarde essa primeira peça — mesmo com defeitos. Ela é a sua referência: comparar com ela ajuda a descobrir o que mudou quando algo der errado.

## 1.13 Glossário rápido do capítulo

- **Fatiar:** transformar o modelo 3D em camadas e gerar o G-code.
- **G-code:** o arquivo de instruções que a impressora executa.
- **Perfil:** um conjunto de configurações — de impressora, de filamento ou de processo.
- **Processo:** o perfil que define altura de camada, velocidades, suportes e preenchimento.
- **AMS:** o sistema da Bambu Lab que troca filamentos automaticamente durante a impressão.
- **Primeira camada:** a camada em contato com a mesa. Dela depende a aderência de toda a peça.
- **Suporte:** estrutura temporária que sustenta partes que ficariam no ar; é removida depois.
- **Preenchimento (infill):** a estrutura interna da peça, em porcentagem. Peças ocas são mais leves e gastam menos filamento.
- **STL / 3MF:** formatos de modelo 3D. O 3MF guarda mais informações (cores, vários objetos, configurações); o STL, só a geometria.

## 1.14 O que vem a seguir

Você já sabe instalar o programa, adicionar a impressora, carregar o filamento e fazer a primeira impressão. No **Capítulo 2**, vamos abrir cada tela do Bambu Studio: os painéis da aba *Preparar*, as ferramentas de manipulação do modelo, os atalhos que economizam tempo e as configurações que você só precisa mexer uma vez.

# Capítulo 2 — Interface do Bambu Studio: telas, painéis e atalhos

O Capítulo 1 ensinou a instalar o programa, adicionar a impressora e fazer a primeira impressão. Agora vamos conhecer a interface, tela por tela.

> **Sobre os nomes:** neste guia, menus, botões e abas aparecem em inglês, como no programa (*Prepare*, *Preview*, *Slice*). Conforme o idioma configurado, podem aparecer traduzidos — *Prepare* vira *Preparar*, *Preview* vira *Pré-visualizar*. O lugar e a função são os mesmos; só muda o rótulo.

## 2.1 As quatro abas: o mapa da interface

Tudo acontece em quatro abas, sempre visíveis no topo: *Prepare*, *Preview*, *Device* e *Projects*.

- **Prepare** — a oficina: importa o modelo, posiciona na mesa, escolhe os perfis e fatia. Onde você passa a maior parte do tempo.
- **Preview** — a conferência: depois de fatiar, mostra a impressão camada por camada, o caminho do bico, os suportes e o tempo estimado.
- **Device** — o controle: a impressora em tempo real — temperaturas, progresso, câmera, AMS e ventiladores.
- **Projects** — a porta para a MakerWorld: modelos prontos, muitos já com perfil de impressão.

A ordem das abas acompanha o fluxo do trabalho: preparar, conferir, imprimir, buscar o próximo modelo.

![Janela principal do Bambu Studio, com as abas Prepare, Preview, Device e Project no topo](imagens/cap-02-01.png)

### Como a janela é organizada

Independentemente da aba, a janela tem sempre a mesma estrutura:

- **No topo:** as quatro abas e os botões de ação principais (*Slice*, *Print* na aba *Prepare*).
- **No centro:** a área de trabalho — a mesa virtual em *Prepare*, a prévia em *Preview*, o painel da impressora em *Device*.
- **Nas laterais:** painéis com configurações, listas e informações.
- **Embaixo:** a barra de status, com mensagens, avisos e o progresso do fatiamento.

Com tela pequena, os painéis laterais podem ser recolhidos, redimensionados e, em alguns casos, destacados (seção 2.12).

## 2.2 A aba Prepare: onde o trabalho acontece

A aba *Prepare* é a primeira que aparece ao abrir o programa.

### O painel esquerdo: os três perfis

Na lateral esquerda ficam os três seletores que governam toda a impressão — **impressora**, **filamento** e **processo** — três caixas empilhadas com um menu suspenso cada (o Capítulo 3 detalha cada um):

- **Impressora** — para qual máquina você fatia. Trocar a impressora muda a mesa virtual, a área de impressão e os perfis disponíveis.
- **Filamento** — o material. O programa mostra um quadradinho com a cor escolhida, para conferir de relance.
- **Processo** — qualidade e velocidade: altura de camada, preenchimento, suportes. O padrão *Standard 0.20mm* serve para quase tudo.

Abaixo ficam os parâmetros do processo, agrupados por tema (qualidade, paredes, preenchimento, suportes, velocidade). Não é preciso entender tudo agora: o programa já traz valores sensatos, e a maioria só precisa ser tocada quando um problema específico aparece (o Apêndice A explica cada parâmetro).

> **Dica:** clique na engrenagem ao lado de um seletor de perfil para abrir as configurações completas daquele perfil — é assim que se criam perfis próprios (Capítulo 3).

### A mesa virtual: o centro da tela

O centro da aba *Prepare* é a mesa virtual: a mesa da sua impressora em 3D, com grade, medidas e os modelos sobre ela.

A mesa é uma ferramenta de verificação: fora da área cinza, o modelo não cabe; flutuando, a impressão começa no ar; sobrepostos, o fatiador reclama. Antes de fatiar, olhe a mesa.

**Vista:** girar (botão esquerdo + arraste), zoom (rodinha), mover a vista (botão do meio ou *Shift*), vista padrão (ícone de casa ou atalho). Girou sem querer e se perdeu? A vista padrão traz tudo de volta.

### A barra superior: importar e fatiar

- **Add** — importa um modelo (`.stl`, `.3mf`, `.obj`, `.step` e outros). Arrastar o arquivo para a janela também funciona.
- **Add Plate** — nova placa (seção 2.5).
- **Slice** (ou *Slice Plate*) — fatia a placa atual: transforma o modelo em G-code.
- **Print** — envia a impressão (só ativa depois do fatiamento).
- **Export** — exporta o G-code ou o projeto.

Regra de ouro: importe, posicione, escolha os perfis, fatie, confira.

## 2.3 Os painéis laterais: o que cada um mostra

Além do painel de perfis, a aba *Prepare* tem outros painéis.

### O painel de objetos (Object list)

Mostra tudo o que está na mesa, em árvore: cada objeto, suas partes e, quando houver, cores ou materiais:

- **Selecionar um objeto** pelo nome, sem clicar no modelo 3D — útil com várias peças pequenas juntas.
- **Mostrar ou ocultar** um objeto (ícone de olho).
- **Renomear** objetos ("tampa", "base", "engrenagem") — ajuda em projetos com muitas peças parecidas.
- **Ajustar configurações por objeto**: altura de camada, preenchimento ou material só daquele objeto, sem afetar os outros. Recurso avançado, mas bom saber que existe.

Um `.3mf` com vários objetos mostra todos aqui; um objeto com várias partes pode ser dividido (*Split*) ou reagrupado (*Assemble*).

### O painel de filamentos

Abaixo dos seletores, lista os filamentos da impressão atual: cor, material e, com AMS, a posição do rolo. Serve para **adicionar um filamento** à placa, **trocar a cor** (clique no quadradinho) e **sincronizar com o AMS**.

Com uma cor só, quase não precisa de atenção. Ganha importância com várias cores ou materiais na mesma peça.

### O painel de configurações do processo

A lista longa de parâmetros abaixo dos seletores, em grupos que expandem e recolhem:

- **Quality** — altura de camada, largura de linha, primeira camada.
- **Strength** — paredes, preenchimento, topo e base.
- **Support** — se há suporte, de que tipo e com quais ajustes.
- **Speed** — velocidades por tipo de movimento.
- **Others** — costura, retração, resfriamento.

No modo simples, só os mais usados; no avançado, todos — são centenas (seção 2.11; comece pelo simples).

> **Não se assuste com a quantidade de parâmetros.** Os perfis padrão da Bambu Lab já foram ajustados para funcionar. Aprenda os parâmetros aos poucos, quando um problema concreto pedir um ajuste (Apêndice A).

Painel sumiu? A ferramenta que o abre foi fechada — clique nela de novo.

## 2.4 A barra de ferramentas de manipulação do modelo

Na parte superior da mesa virtual (ou na lateral, conforme a versão) fica a barra que manipula o modelo selecionado.

### Move — mover

**O que é:** move o modelo pela mesa. Ao clicar, aparecem setas coloridas nos três eixos — arraste uma seta para mover só naquele eixo — e dá para digitar a posição exata.

**Quando usar:** centralizar uma peça, encostar duas peças ou afastar uma peça da borda. Ou clique no modelo e arraste com o mouse.

> **Cuidado:** peça fora da área da mesa fica em vermelho, e o fatiador recusa.

### Rotate — girar

**O que é:** gira o modelo nos três eixos. Ao clicar, aparecem anéis coloridos: arraste um anel para girar naquele eixo. O painel mostra os ângulos exatos, com botões de 90°.

**Quando usar:** quase sempre — a orientação decide onde vão os suportes, qual face fica lisa e onde fica a costura. Regra básica: a maior face plana para baixo, detalhes importantes para cima (Capítulo 4).

**Exemplo:** um suporte de celular deitado precisa de suporte embaixo da tela. Gire-o 90° para deixá-lo em pé — os suportes somem e a frente fica lisa.

### Scale — escalar

**O que é:** aumenta ou diminui o modelo — por porcentagem (150%) ou medida exata em milímetros (80 mm de largura). Nos três eixos juntos (mantendo a proporção) ou em um eixo só (esticando a peça).

**Valor inicial:** 100%, com a proporção travada — salvo se você precisa de um tamanho específico.

**Cuidado:** escalar sem manter a proporção deforma a peça; escalar para baixo demais cria paredes mais finas que o bico consegue imprimir, e o fatiador ignora esses detalhes.

**Exemplo:** um cubo de 25 mm com *Scale* de 150% vira 37,5 mm. Uma parede de 0,8 mm reduzida a 50% vira 0,4 mm — no limite do bico de 0,4 mm — e pode sumir na prévia.

### Mirror — espelhar

**O que é:** a versão espelhada do modelo — a peça "ao contrário", como num espelho.

**Quando usar:** pares — pé esquerdo e direito, dobradiças espelhadas, peças simétricas. Modele uma e espelhe a outra.

### Cut — cortar

**O que é:** divide o modelo em duas (ou mais) partes ao longo de um plano.

**Quando usar:** a peça não cabe na mesa (corte, imprima separadamente e cole depois); a peça precisa de menos suporte (cortar e imprimir as partes na orientação ideal pode eliminar suportes); a peça é grande demais para o tempo disponível (imprimir em partes aproveita melhor a mesa).

O painel de corte permite escolher a altura do corte, girar o plano e adicionar pinos de encaixe (*connectors*), que ajudam a alinhar as partes na hora de colar. Depois de cortar, cada parte vira um objeto separado.

### Clone, Add e Split

- **Clone** (*Ctrl+D*) duplica o objeto selecionado, com as mesmas configurações. Jeito rápido de imprimir várias cópias — dez chaveiros, quatro pés de mesa, um lote de peças pequenas.
- **Add** importa um novo modelo para a mesa, sem apagar o que já está lá.
- **Split** divide um objeto em partes separadas (útil quando um `.3mf` ou `.stl` vem com várias peças grudadas) ou separa as partes de um objeto em objetos independentes.

### Assemble e outras ferramentas do menu de contexto

O botão direito sobre um modelo abre um menu com mais ferramentas: *Assemble* (agrupa partes em um objeto só), *Split*, *Clone*, *Delete*, *Place on Face* (coloca uma face específica do modelo para baixo — muito útil para assentar peças tortas) e *Lay on Face* (variação da mesma ideia). Abra esse menu uma vez e leia tudo: ele reúne o que não cabe na barra principal.

## 2.5 A mesa virtual e as placas (plates)

Uma das ideias mais úteis do Bambu Studio é a de **placas** (*plates*): cada placa é uma mesa virtual independente, dentro do mesmo projeto — uma para cada peça, ou uma para cada lote.

### Para que servem as placas

Um conjunto com dez peças — base, tampa, quatro pés, duas engrenagens e dois botões — sem placas ficaria todo na mesma mesa, e você fatiaria tudo junto, mesmo querendo imprimir só a base hoje. Com placas: placa 1 com a base, placa 2 com a tampa, placa 3 com os pés — cada uma fatiada e enviada separadamente.

As placas também servem para **separar materiais** (PLA numa, PETG na outra), **separar qualidades** (camada fina numa, rápido na outra) e **organizar lotes** (dez chaveiros por placa, repetindo o lote sem remontar a mesa).

### Trabalhando com placas

As placas aparecem como abas na parte inferior da mesa virtual (ou lista lateral). *Add Plate* cria uma nova; clique no nome para trocar; botão direito → *Rename* para renomear — nomes claros ("base", "tampa", "lote 1") evitam confusão.

**Operações úteis:** **Duplicar uma placa** (*Clone Plate*) copia a placa inteira, com modelos e configurações — perfeito para repetir um lote. **Mover objetos entre placas:** arraste o objeto na lista ou use o menu de contexto. **Fatiar uma placa só:** *Slice Plate* fatia só a atual; *Slice All* (quando disponível) fatia todas. **Excluir:** botão direito → *Delete* — apaga os modelos que estavam na placa.

![Aba Prepare com três placas: cubo, cilindro e esfera](imagens/cap-02-02.png)

### Organizando várias peças numa mesma placa

- **Espaço entre peças:** deixe pelo menos alguns milímetros entre elas — peças grudadas podem se fundir, e o fatiador pode reclamar de sobreposição.
- **Arrange:** distribui os modelos na mesa sozinho, com espaçamento adequado. Primeiro recurso quando a mesa está bagunçada — um clique e tudo se ajeita.
- **Peças pequenas juntas:** agrupe-as no centro da mesa, onde a aderência costuma ser melhor; deixe as bordas para peças maiores.
- **Altura parecida:** peças com alturas muito diferentes fazem o bico viajar muito entre elas — mais tempo e mais risco de fios.

## 2.6 A aba Preview: conferindo antes de imprimir

Depois de clicar em *Slice*, a aba *Preview* fica disponível (antes disso, ela só pede para fatiar). É aqui que você vê o que a impressora realmente vai fazer.

### O que a prévia mostra

A prévia desenha o caminho do bico, camada por camada:

- **Controle de camadas** (régua vertical): arraste para subir e descer pelas camadas.
- **Tipo de cada linha**: cores por função — parede externa, interna, preenchimento, suporte, primeira camada, costura (legenda na lateral).
- **Modo de visualização**: além do caminho (*Line Type*), por *Filament* (cor) e por *Speed* (velocidade) — o modo de velocidade mostra por que uma peça demora tanto.
- **Tempo e consumo**: tempo estimado, filamento (gramas e metros) e custo estimado, com o preço do filamento configurado (Capítulo 3, seção 3.8).

### O que conferir, sempre

Antes de cada impressão, confira na prévia:

1. **Primeira camada:** desça até a camada 1: as linhas devem cobrir a base de forma contínua, sem buracos grandes nem sobreposição exagerada. Se parece falha, o problema pode ser nivelamento, altura da primeira camada ou aderência (Capítulo 4).
2. **Suportes:** suba as camadas procurando partes que flutuam no ar — toda parte sem nada embaixo precisa de suporte ou de outra orientação. Suporte onde não devia? Ajuste o suporte no processo.
3. **Paredes finas e detalhes:** se um detalhe sumiu na prévia, ele não vai aparecer na peça — provavelmente é mais fino que o bico consegue imprimir.
4. **Tempo e consumo:** uma peça pequena não deve levar horas nem gastar meio rolo — confira a altura de camada e o preenchimento.
5. **A costura (seam):** o ponto onde cada camada começa e termina — na prévia, uma linha de marquinhas. Se está no meio de uma face visível, dá para mudá-la de lugar nas configurações (Capítulo 5).

> **Regra de ouro: fatiar é grátis, imprimir errado não.** Cinco minutos olhando a prévia economizam horas de impressão e filamento. Confira sempre — um perfil trocado sem querer muda tudo.

### Quando a prévia mostra um problema

A prévia também é a ferramenta de diagnóstico:

- **Buracos na primeira camada:** nivelamento, altura da primeira camada ou mesa suja.
- **Suporte dentro de um furo:** o suporte automático preencheu um lugar que devia ficar vazio — use suporte manual ou bloqueador.
- **Preenchimento aparecendo na superfície:** a peça pode ter poucas paredes ou poucas camadas de topo.
- **Tempo estimado muito maior que o esperado:** camada muito fina, preenchimento muito alto ou velocidade muito baixa.

Em todos os casos: volte para *Prepare*, ajuste o parâmetro, fatie de novo e confira.

## 2.7 A aba Device: a impressora em tempo real

A aba *Device* é o painel de controle da impressora. Só mostra informações com uma impressora conectada (nuvem ou rede local); sem impressora, mostra a lista de impressoras disponíveis.

### O que você vê em Device

- **Estado da impressora:** pronta, imprimindo, pausada, aquecendo ou com erro — em destaque no topo.
- **Temperaturas:** bico e mesa, atual e alvo. Dá para ajustar manualmente daqui, mas mudar a temperatura no meio de uma impressão afeta a peça.
- **Progresso:** porcentagem, camada atual, tempo decorrido e tempo restante estimado — uma estimativa, que fica mais precisa conforme a impressão avança.
- **Câmera:** nas impressoras que têm, a imagem aparece aqui, com opção de tirar foto e, em alguns modelos, gravar timelapse. Não substitui olhar a primeira camada de perto na primeira vez.
- **AMS:** as posições, com material e cor de cada rolo, e o filamento em uso. Dá para trocar o filamento ativo daqui e ver o nível aproximado de cada rolo.
- **Ventiladores e controles manuais:** ventilador da peça, auxiliar, velocidade de impressão (%) e controles para mover os eixos, aquecer o bico e extrudar manualmente.
- **Histórico e arquivos:** impressões anteriores e arquivos enviados para a impressora.

[ILUSTRAÇÃO: captura da aba Device durante uma impressão, com temperaturas, progresso, câmera e posições do AMS visíveis]

### Controles que pedem cuidado

- **Pausar e cancelar:** pausar é seguro — a impressão retoma do mesmo ponto. Cancelar é definitivo: a peça é perdida.
- **Mover os eixos manualmente:** mover o bico ou a mesa durante uma impressão pode estragar a peça. Use os controles manuais só com a impressora parada.

### Quando a impressora não aparece

Causas mais comuns: impressora desligada ou fora do Wi-Fi, conta Bambu diferente no programa e na impressora, ou modo LAN sem o código de acesso correto (Capítulo 1, seção 1.3).

## 2.8 A aba Projects: a porta da MakerWorld

A aba *Projects* é a mais simples das quatro: abre a MakerWorld dentro do próprio programa. Você navega pelos modelos, abre um que gostou e ele já vem com o perfil de impressão sugerido pelo autor — muitas vezes, é só clicar em *Print*.

Um aviso: nem todo modelo da MakerWorld tem um bom perfil. Leia as avaliações e os comentários — um modelo com muitas impressões bem-sucedidas é mais confiável que um modelo novo sem avaliação. E mesmo com perfil pronto, confira a prévia: o perfil do autor foi feito para a impressora e o filamento dele.

## 2.9 A barra de status e o que significam os avisos

A barra de status, na parte inferior da janela, é discreta — e é por isso que muita gente ignora os avisos dela. Ela mostra três tipos de informação:

- **Mensagens:** "Fatiando...", "Enviando...", "Modelo importado" — informativas, somem sozinhas.
- **Avisos (warnings):** em amarelo ou laranja, indicam algo que pode dar problema, mas não impedem o fatiamento. Exemplos: modelo fora da mesa, peça flutuando, parede muito fina, filamento sem perfil correspondente. Um aviso ignorado é a causa mais comum de impressão que começa bem e termina mal.
- **Erros:** em vermelho, impedem o fatiamento ou o envio. Exemplos: modelo com geometria inválida, placa vazia, impressora sem filamento selecionado.

Avisos também aparecem em outros lugares: um ícone de alerta sobre o modelo na mesa, uma mensagem ao tentar fatiar, um triângulo amarelo no painel de objetos. Sinal amarelo ou vermelho: pare e leia antes de clicar em *Print*.

### Os avisos mais comuns e o que fazer

- **"O modelo está fora da área de impressão":** arraste o modelo para dentro da mesa ou diminua a escala.
- **"O modelo está flutuando":** use *Place on Face* ou arraste o modelo para baixo até encostar na mesa. Peças flutuando imprimem no ar.
- **"A peça tem paredes muito finas":** aumente a escala ou aceite que o detalhe não vai sair.
- **"O perfil de filamento não corresponde ao AMS":** confira se o filamento selecionado no programa é o mesmo que está carregado na impressora.
- **"É preciso fatiar antes de imprimir":** clique em *Slice* — o botão *Print* só funciona depois do fatiamento.

## 2.10 Atalhos de teclado mais úteis

Atalhos economizam mais tempo do que qualquer outra coisa neste capítulo. Comece pelos cinco primeiros e vá somando os outros.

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

> **Atenção:** os atalhos podem variar um pouco entre versões do programa e entre Windows, macOS e Linux (no macOS, *Cmd* substitui o *Ctrl* na maioria dos casos). Se um atalho não funcionar, confira o menu correspondente — o atalho certo aparece ao lado do nome do comando.

**Os três atalhos que mais valem ouro:** *Ctrl + Z* (todo mundo move a peça errada alguma vez), *Ctrl + D* (duplicar é mais rápido que importar de novo) e *Delete* (limpar a mesa rápido evita fatiar a peça errada junto). Depois deles, *Ctrl + S* — salvar com frequência evita perder o trabalho se o programa fechar.

## 2.11 Preferências que valem a pena ajustar uma vez

O menu *Preferences* (*File → Preferences* ou *Configuração → Preferências*) guarda as configurações do programa — não da impressão. Ajustes que você faz uma vez e esquece.

### Idioma

O Bambu Studio vem em vários idiomas, incluindo português. Troque aqui se preferir. Este guia usa os nomes em inglês, então, se trocar para português, os rótulos mudam — a posição de cada botão continua a mesma.

### Unidade de medida

Milímetros é o padrão da impressão 3D e o que este guia usa. Se o seu programa estiver em polegadas, troque para milímetros aqui.

### Modo simples vs. avançado

O painel de configurações do processo tem dois modos: o simples, que mostra só os parâmetros mais usados, e o avançado, que mostra todos. No começo, fique no modo simples. Quando sentir falta de um parâmetro, mude para o avançado — dá para alternar a qualquer momento, sem perder nada.

Também há o modo de desenvolvimento, que expõe configurações internas do programa. Deixe desligado: é para quem desenvolve o fatiador, não para quem imprime.

### Mostrar e ocultar parâmetros

Você também pode escolher quais parâmetros aparecem no painel. Depois de algumas semanas, deixe visíveis só os dez ou doze que ajusta com frequência (altura de camada, preenchimento, suportes, velocidade).

### Outras preferências úteis

- **Lembrar a última pasta de modelos:** evita navegar até os downloads toda vez.
- **Verificar atualizações automaticamente:** deixe ligado — chegam perfis novos e correções.
- **Modo de envio padrão:** deixe escolhido se você sempre envia pela nuvem ou sempre usa o cartão.
- **Avisos de modelo fora da mesa e de sobreposição:** deixe ligados. São os avisos que mais salvam impressões.

> **Não mexa em tudo de uma vez.** Ajuste idioma, unidade e modo simples/avançado agora. O resto, quando sentir falta. Se não sabe para que serve uma opção, deixe como está.

## 2.12 Como organizar o espaço de trabalho

Depois de conhecer cada parte, falta juntar tudo num fluxo de trabalho. Não existe uma organização certa — existe a que te faz errar menos.

### Um fluxo padrão para cada impressão

1. **Abra o projeto ou importe o modelo** na aba *Prepare*.
2. **Posicione e organize** as peças na placa (gire, escale, *Arrange*).
3. **Confira os três perfis** — impressora, filamento e processo certos.
4. **Fatie** e vá para *Preview*.
5. **Confira a prévia** (primeira camada, suportes, tempo).
6. **Imprima** e acompanhe a primeira camada em *Device*.
7. **Salve o projeto** (*Ctrl + S*) com um nome claro, para reutilizar depois.

Seguir sempre a mesma ordem evita os dois erros mais comuns: imprimir com o perfil errado e esquecer de conferir a prévia.

**Exemplo:** você baixou um conjunto de 10 peças na MakerWorld. Em vez de jogar tudo numa placa só, crie 3 placas: "base" (1 peça), "tampa" (1 peça) e "lote" (os 4 pés + 2 botões, com *Arrange*). Fatie só a placa "base", confira a prévia, imprima. Amanhã, repita na placa "lote" — sem remontar nada.

### Organizando os projetos no computador

O Bambu Studio salva projetos em arquivos `.3mf` — modelos, placas, perfis e configurações, tudo junto. Crie uma pasta só para projetos e use nomes claros: `suporte-celular-pla-0.2mm.3mf` diz muito mais que `projeto-final-2.3mf`. Se você imprime o mesmo modelo com variações (cores, tamanhos), salve cada uma como um projeto separado — é mais rápido reabrir do que remontar.

### Um lugar para cada coisa

Com o tempo, crie seus hábitos: um perfil de processo favorito para peças funcionais, outro para peças decorativas; uma pasta de modelos testados; um caderno com os ajustes que funcionaram para cada filamento. O Capítulo 3 volta a isso com os perfis próprios — organize uma vez, reaproveite sempre.

## 2.13 Resumo: o que você deve conseguir fazer

Se você leu este capítulo com atenção (melhor ainda, com o programa aberto ao lado), agora deve conseguir:

- **Navegar entre as quatro abas**: *Prepare* (preparar e fatiar), *Preview* (conferir), *Device* (acompanhar a impressora), *Projects* (buscar modelos).
- **Usar os painéis da aba *Prepare***: escolher os três perfis, encontrar um objeto na lista, trocar a cor de um filamento e abrir as configurações do processo.
- **Manipular modelos** com *Move*, *Rotate*, *Scale*, *Mirror* e *Cut*, além de clonar, dividir e agrupar pelo menu de contexto.
- **Trabalhar com placas**: criar, renomear, duplicar e organizar várias peças, usando o *Arrange* para distribuir tudo na mesa.
- **Conferir a prévia** antes de imprimir: primeira camada, suportes, detalhes finos, tempo e consumo — e saber o que cada problema na prévia indica.
- **Acompanhar a impressora** na aba *Device*: temperaturas, progresso, câmera e AMS, sabendo o que pode ser mexido durante uma impressão.
- **Ler a barra de status** e reagir aos avisos antes de imprimir.
- **Usar os atalhos essenciais** (*Ctrl + Z*, *Ctrl + D*, *Delete*, *Ctrl + S*) e encontrar os outros nos menus.
- **Ajustar as preferências uma vez** — idioma, unidade, modo simples/avançado — e organizar o espaço de trabalho num fluxo fixo.

No próximo capítulo, vamos abrir a caixa-preta dos três perfis: impressora, filamento e processo — o que cada um controla, como eles se combinam, quando criar um perfil próprio e como guardar seus filamentos com marca, cor e preço, para o programa estimar até o custo de cada impressão.

---

# Capítulo 3 — Impressora, perfis e filamento: o que cada perfil controla

Toda impressão combina três perfis: **impressora**, **filamento** e **processo**. Entender o que cada um controla é o que separa quem só aperta *Print* de quem resolve o problema quando a peça sai errada.

> **Uma nota sobre os nomes:** os nomes de menus, botões e abas aparecem aqui em inglês, como vêm no Bambu Studio (por exemplo, *Printer*, *Filament*, *Process*, *Save*). Dependendo do idioma configurado, eles podem aparecer traduzidos para o português. O lugar e a função são os mesmos; só muda o rótulo.

## 3.1 Os três perfis e como eles se combinam

Toda vez que você fatia, o Bambu Studio combina três conjuntos de configurações:

1. **Perfil de impressora** (*Printer*): o que a máquina é — tamanho da mesa, bico, limites de temperatura e velocidade.
2. **Perfil de filamento** (*Filament*): o que o material precisa — temperaturas, resfriamento, retração e fluxo.
3. **Perfil de processo** (*Process*): como a peça será construída — altura de camada, velocidades, paredes, preenchimento e suportes.

### A ordem de decisão

Escolha sempre nesta ordem: **1. impressora** (ela define mesa, bico e limites); **2. filamento** (o material carregado na máquina — o perfil precisa corresponder ao rolo real); **3. processo** (qualidade e velocidade para esta peça: camada fina para uma peça decorativa, camada grossa para um protótipo rápido).

### Onde os perfis aparecem

Os três perfis ficam nos seletores da lateral esquerda da aba *Prepare*, empilhados nessa mesma ordem: impressora em cima, filamento no meio, processo embaixo. Ao lado de cada um há um botão de edição (ícone de engrenagem ou de lápis) que abre as configurações completas daquele perfil — é por ali que se criam perfis próprios (seção 3.5).

> **O erro mais comum de iniciante:** fatiar com o filamento errado selecionado. O programa não sabe o que está carregado na impressora — só sabe o que você selecionou. Antes de cada impressão, confira: o filamento do seletor é o mesmo que está no rolo? Se não for, troque o seletor ou troque o rolo.

**Exemplo — cubo de 25 mm em PLA:** *Printer* = sua impressora (por exemplo, P1S); *Filament* = o PLA do rolo (por exemplo, *Generic PLA*); *Process* = *0.20mm Standard*. Fatie, confira a prévia e imprima.

## 3.2 O perfil de impressora: o que a máquina é

O perfil de impressora descreve a sua máquina para o fatiador. Ele é criado quando você adiciona a impressora (Capítulo 1, seção 1.4). Na maioria dos casos, você nunca precisa editá-lo.

### Área de impressão e altura máxima

O perfil define o tamanho da mesa (por exemplo, em torno de 250 × 250 mm numa X1 ou P1, ou 180 × 180 mm numa A1 mini) e a altura máxima. É por isso que a mesa virtual tem o tamanho certo e que o programa avisa quando o modelo não cabe.

### O bico (nozzle)

O perfil registra o diâmetro do bico instalado — **0,4 mm** na maioria das máquinas. Também existem bicos de 0,2 mm (detalhes finos), 0,6 mm e 0,8 mm (impressões rápidas e peças grandes). O diâmetro do bico limita a altura de camada máxima (em geral, até cerca de 75–80% do diâmetro do bico) e a largura mínima das paredes.

**Troque o bico no perfil sempre que trocar o bico na máquina.** Fatiar para 0,4 mm com um bico de 0,6 mm instalado (ou o contrário) bagunça todas as medidas: altura de camada, largura de linha e quantidade de filamento saem erradas.

### Retração da máquina e limites

Algumas características de retração e de movimento pertencem à máquina, não ao filamento — por exemplo, a capacidade do extrusor e os limites de aceleração. O fatiador não deixa o processo pedir mais do que a máquina consegue entregar. Na prática, você raramente mexe nesses valores.

### Outras informações do perfil de impressora

O perfil também guarda: se a impressora tem AMS e quantas unidades, o tipo de mesa, a presença de câmera e de sensores, e os comandos de início e fim de impressão (o G-code personalizado — aquece a mesa, faz o nivelamento e limpa o bico antes de começar). **Não edite o G-code de início e fim sem saber exatamente o que cada linha faz.** Nos perfis da Bambu Lab, ele já vem certo.

## 3.3 O perfil de filamento: o que o material precisa

O perfil de filamento diz o que o material precisa para imprimir bem. Cada material — PLA, PETG, ABS, ASA, TPU — tem seu próprio perfil, e dentro de cada material há variações por marca. É o perfil que você mais vai trocar no dia a dia, porque ele muda a cada rolo.

### Temperaturas: bico e mesa

Os dois valores mais importantes são as temperaturas. Cada marca tem sua faixa ideal — o rótulo do rolo geralmente informa, e o perfil padrão já vem dentro dela.

| Material | Bico | Mesa |
|---|---|---|
| PLA | 200–220 °C | 55–60 °C |
| PETG | 230–250 °C | 70–80 °C |
| ABS / ASA | 240–260 °C | 90–100 °C ou mais |
| TPU | 210–230 °C | — |

Mesa fria demais é uma das causas mais comuns de peça que descola. A primeira camada pode ser um pouco mais quente que as outras — gruda melhor na mesa.

> **Nunca invente uma temperatura fora da faixa do fabricante.** Se o rótulo do rolo diz 200–220 °C e você imprimir a 260 °C, o material degrada, solta fumaça e pode entupir o bico. Se imprimir a 180 °C, o filamento não funde direito e a peça fica fraca. A faixa do rótulo é o ponto de partida; o ajuste fino vem da calibração (Capítulo 8).

**Exemplo — PLA com rótulo de 200–220 °C:** comece com bico a 210 °C e mesa a 60 °C. Com *stringing* (fiozinhos), baixe o bico para 205 °C e teste de novo. Com camadas que não grudam, suba para 215 °C. Um ajuste por vez, uma peça de teste por ajuste.

### Resfriamento (cooling)

O perfil de filamento define quanto o ventilador da peça trabalha — e quando. O PLA gosta de bastante resfriamento (o ventilador em torno de 80–100% depois das primeiras camadas): ele solidifica rápido, e o resfriamento melhora os detalhes e as pontes. O ABS e o ASA preferem pouco resfriamento (em torno de 0–30%): resfriar rápido demais faz a peça contrair e empenar. O PETG fica no meio do caminho. As primeiras camadas quase sempre vão sem ventilador, para a peça grudar bem na mesa — o ventilador só entra depois da terceira ou quarta camada.

### Retração (retraction)

A retração é o extrusor puxando o filamento para trás quando o bico viaja de um ponto a outro sem imprimir — é ela que evita aqueles fiozinhos de plástico (*stringing*) entre as partes da peça. O perfil de filamento define a distância e a velocidade da retração:

- **Extrusão direta** (como as Bambu Lab): retração curta — em torno de 0,5–1,5 mm.
- **Bowden** (tubo longo entre o extrusor e o bico): retração bem maior — em torno de 4–6 mm.
- **TPU** (flexível): retração menor e mais lenta, para não engasgar no extrusor.

Se a sua peça sai cheia de fiozinhos, a retração é o primeiro lugar a olhar — mas não o único: temperatura alta demais também causa *stringing*, porque o material fica fluido demais.

### Fluxo (flow ratio) e velocidade volumétrica máxima

- **Fluxo (*flow ratio*):** o multiplicador da quantidade de filamento extrudado. O padrão fica em torno de 1,0 (ou 0,95–1,05, conforme o material). Se as paredes saem com falhas ou com excesso de material, o fluxo é um dos culpados — e a calibração de fluxo do Capítulo 1, seção 1.5, existe para ajustar exatamente isso, rolo por rolo.
- **Velocidade volumétrica máxima:** o quanto de filamento (em mm³ por segundo) o material consegue fundir sem falhar. O PLA comum fica em torno de 15–20 mm³/s; filamentos de alta velocidade chegam a 25–30 mm³/s ou mais. Se o processo pede mais do que o filamento entrega, a extrusão falha no meio da peça. É por isso que trocar de marca de PLA pode mudar o resultado mesmo com o mesmo perfil de processo: o limite está no filamento, não no processo.

## 3.4 O perfil de processo: todo o resto

O perfil de processo — chamado simplesmente de *Process* no programa — é o maior dos três: ele define como a peça será construída, camada por camada. É também o perfil que você mais vai ajustar, porque ele muda conforme a peça: uma miniatura pede camada fina, um protótipo pede rapidez, uma peça funcional pede paredes grossas.

### Altura de camada (layer height)

É o parâmetro mais famoso do fatiamento: a espessura de cada camada. Os perfis padrão da Bambu Lab oferecem, em geral, quatro alturas para o bico de 0,4 mm:

- **0,08 mm (*Fine*):** detalhe máximo, tempo máximo — miniaturas e peças decorativas com muito detalhe.
- **0,12 mm (*Extra Fine* ou *High Quality*):** muito detalhe, ainda lento — peças que serão vistas de perto.
- **0,20 mm (*Standard*):** o equilíbrio, bom para quase tudo — é o ponto de partida recomendado neste guia.
- **0,28 mm (*Draft* ou *Fast*):** rápido, com camadas visíveis — protótipos e peças funcionais onde o acabamento não importa.

Quanto menor a camada, mais lisa a peça e mais tempo a impressão: uma peça com 0,08 mm leva cerca de duas vezes e meia o tempo da mesma peça com 0,20 mm.

### Velocidades

O perfil de processo define a velocidade de cada tipo de movimento: paredes externas, paredes internas, preenchimento, suportes, primeira camada, viagens. A parede externa é a mais lenta — é ela que define o acabamento visível — e o preenchimento é o mais rápido. As velocidades padrão ficam em torno de 100–300 mm/s nas Bambu Lab. Mas velocidade no papel não é velocidade real: o limite prático é a velocidade volumétrica do filamento (seção 3.3). Se o filamento não funde rápido o bastante, o bico pode se mover a 300 mm/s que a extrusão não acompanha.

### Paredes, topo, base e preenchimento (strength)

O grupo de resistência define a estrutura da peça:

- **Paredes (*walls*):** quantas linhas formam a casca. Duas ou três resolvem a maioria dos casos; peças funcionais que sofrem esforço pedem quatro ou mais. Mais paredes = peça mais forte e mais lenta.
- **Topo e base (*top/bottom layers*):** quantas camadas fecham a peça em cima e embaixo. Poucas camadas de topo deixam o preenchimento aparecer na superfície — o famoso "teto furado".
- **Preenchimento (*infill*):** a estrutura interna, em porcentagem e em padrão. 15–20% com *gyroid* ou *grid* resolve quase tudo; 100% só faz sentido em peças pequenas que precisam de peso ou de resistência máxima. O padrão importa: o *gyroid* é forte em todas as direções, o *grid* é rápido, o *honeycomb* é bonito mas lento.

### Suportes (support)

O perfil de processo define se há suporte, de que tipo e com quais ajustes — assunto do Capítulo 6. O processo guarda: suporte ligado ou desligado, o tipo (*normal* ou *tree*, em árvore), o ângulo a partir do qual o suporte aparece (em geral, em torno de 30–45°) e a distância entre o suporte e a peça.

### Costura, primeira camada e o resto

O processo ainda guarda dezenas de outros ajustes: a posição da costura (*seam*), a altura e a velocidade da primeira camada, a ordem das paredes e do preenchimento, a compensação de retração, o *ironing* (alisamento da camada superior) e por aí vai (o Apêndice A explica cada um). O importante é o princípio: **o processo é onde mora o "como" da impressão**.

![Painel de configurações do processo, com as abas Quality, Strength, Speed, Support e Others](imagens/cap-03-01.png)

## 3.5 Como criar, duplicar, renomear e exportar/importar perfis

Os perfis padrão já resolvem a maioria das impressões. Mas chega uma hora em que você quer guardar um ajuste que funcionou — uma altura de camada diferente, uma velocidade menor, um suporte que finalmente saiu certo.

### Criar um perfil a partir de um existente

O jeito certo é **duplicar um perfil que já funciona** e ajustar a cópia — nunca editar o perfil padrão diretamente:

1. No seletor do perfil, clique no botão de edição ao lado do nome.
2. Procure a opção de duplicar ou salvar como novo (*Duplicate* ou *Save as New*).
3. Dê um nome claro ao novo perfil (veja abaixo).
4. Ajuste os parâmetros que quiser e clique em *Save*.

O perfil original continua intacto: se o novo der errado, volte ao original e tente de novo.

### Duplicar, renomear e excluir

- **Duplicar (*Duplicate*):** cópia exata do perfil, com outro nome. É o ponto de partida para qualquer perfil próprio.
- **Renomear (*Rename*):** muda o nome de um perfil que você criou. Perfis padrão e do sistema geralmente não podem ser renomeados.
- **Excluir (*Delete*):** apaga um perfil que você criou. Perfis do sistema não podem ser apagados. Antes de excluir, confira se nenhum projeto depende dele — um projeto salvo com um perfil excluído perde as configurações e volta para o padrão.

### Como dar bons nomes aos perfis

Um nome bom diz o que o perfil é e para que serve, sem precisar abrir:

- **Filamento:** marca + material + cor — "PLA Preto — Marca X". Se dois rolos da mesma marca e cor se comportam diferente, acrescente o lote: "PLA Preto — Marca X — lote 2".
- **Processo:** qualidade + uso — "0.12mm — Miniaturas", "0.20mm — Peças funcionais", "0.28mm — Protótipos rápidos".
- **Impressora:** modelo + bico + particularidade — "P1S — bico 0.6mm", "A1 mini — sem AMS".

Evite "teste 1" ou "final-final-2": daqui a um mês, você não vai lembrar o que cada um era.

### Exportar e importar perfis

Na janela de edição do perfil, use *Export* para gerar um arquivo com todas as configurações, e *Import* para trazer um arquivo de volta. Serve para trocar de computador, mandar um perfil para um amigo e, principalmente, como backup: exporte seus perfis próprios de vez em quando e guarde numa pasta segura.

> **Cuidado com perfis baixados da internet.** Um perfil que funciona na impressora de outra pessoa pode não funcionar na sua. Use como ponto de partida, nunca como verdade absoluta: importe, confira os valores principais (temperaturas, velocidades, retração) e faça uma peça de teste antes de confiar.

## 3.6 Perfis genéricos vs. perfis da Bambu

### Perfis da Bambu Lab

São os perfis feitos pela Bambu Lab para as suas impressoras e para os filamentos da sua marca (e de marcas parceiras): temperaturas testadas, retrações calibradas, velocidades compatíveis com a máquina, G-code de início e fim correto. Com impressora Bambu e filamento Bambu, são o melhor ponto de partida. Eles também são atualizados junto com o programa: quando sai uma versão nova do Bambu Studio, novos perfis de filamento chegam junto.

### Perfis genéricos

São os perfis para materiais e impressoras sem perfil específico — por exemplo, "Generic PLA", "Generic PETG" ou o perfil genérico de uma impressora de outra marca. Trazem valores médios, seguros para a maioria dos casos, mas não otimizados para nenhum rolo específico. Use o genérico quando: comprou um filamento de uma marca sem perfil próprio; usa uma impressora de outra marca; está testando um material novo. A partir do genérico, você calibra e cria o seu próprio perfil.

### Perfis de terceiros e da comunidade

Além dos perfis da Bambu e dos genéricos, há perfis criados por fabricantes de filamento e pela comunidade (fóruns, grupos e repositórios). Perfis oficiais de fabricantes valem a pena testar, porque o fabricante conhece o material. Perfis da comunidade variam em qualidade: use-os como referência, confira os valores e teste antes de confiar.

## 3.7 Quando criar um perfil próprio e quando usar o padrão

### Use o padrão quando...

- Você está começando e ainda não sabe o que cada parâmetro faz.
- O material é da Bambu Lab (ou tem perfil oficial) e a peça é comum.
- Você está imprimindo um modelo da MakerWorld com o perfil sugerido pelo autor.
- A impressão anterior com o mesmo perfil saiu boa e nada mudou.

O perfil padrão foi testado em milhares de impressões. A maioria dos problemas de iniciante não está no perfil, e sim na mesa suja, no nivelamento, no filamento úmido ou na orientação da peça.

### Crie um perfil próprio quando...

- **Um ajuste funcionou e você quer repeti-lo.** Baixou a temperatura em 5 °C e o *stringing* sumiu? Salve num perfil com o nome do filamento.
- **Um material se comporta diferente do padrão.** Um PLA que pede mais temperatura, um PETG que só imprime bem com menos resfriamento, um TPU que engasga com a retração padrão.
- **Uma peça pede uma combinação fixa.** Miniaturas sempre em 0,12 mm com paredes extras, protótipos sempre em 0,28 mm com preenchimento baixo, peças funcionais sempre com quatro paredes.
- **Você calibrou o filamento.** Depois da calibração de fluxo e de pressão avançada (Capítulo 8), guarde os valores calibrados no perfil daquele rolo.

### A regra dos pequenos passos

Mude **uma coisa de cada vez** e teste. Se você mudar temperatura, velocidade, retração e preenchimento ao mesmo tempo, não vai saber o que fez a diferença. Um ajuste por vez, uma peça de teste por ajuste, e anote o que mudou — no nome do perfil, nas notas do projeto ou num caderno.

**Exemplo — guardar um ajuste que funcionou:** seu PLA preto sai com fiozinhos a 210 °C. Baixe para 205 °C, imprima um cubo de 25 mm e confira: sem fiozinhos? Duplique o perfil (*Duplicate*), nomeie "PLA Preto — Marca X — 205C", ajuste só o bico para 205 °C e clique em *Save*.

## 3.8 Como salvar filamentos personalizados: marca, cor e preço

O Bambu Studio permite criar filamentos personalizados na lista de filamentos — vale a pena para cada rolo que você usa com frequência. Não é só organização: o programa usa essas informações para estimar o custo de cada impressão.

### Criando um filamento personalizado

Na área de filamentos (na aba *Prepare*, abaixo dos seletores, ou no gerenciador de filamentos), procure *Add Custom Filament* (ou similar). O formulário pede: **material** (PLA, PETG, ABS, ASA, TPU ou outro); **marca (*brand*)**; **cor** (a exata, ou a mais próxima — ela aparece na prévia e na lista, e permite imprimir em várias cores com o AMS); **diâmetro** (1,75 mm é o padrão; confira no rótulo); **preço por kg** (quanto custou o rolo, dividido pelo peso).

Depois de criar, o programa pergunta de qual perfil existente você quer partir — escolha o genérico do mesmo material (por exemplo, *Generic PLA* para um PLA novo). Ajuste as temperaturas conforme o rótulo do rolo e os seus testes, e salve.

### O preço por kg e a estimativa de custo

Com o preço por kg preenchido, o Bambu Studio mostra, na prévia de cada impressão, o custo estimado de filamento daquela peça. É uma estimativa — não inclui energia elétrica, desgaste da máquina nem o seu tempo — mas já resolve as perguntas mais comuns: quanto custa imprimir este chaveiro? Vale a pena imprimir esta peça em 100% de preenchimento? Atualize o valor quando comprar um novo rolo da mesma marca. Se você vende peças impressas, a estimativa de custo é o ponto de partida do preço de venda — some a ela a energia, o tempo e a sua margem.

### Organizando a lista de filamentos

- **Um registro por rolo (ou por marca + cor):** não crie dez registros iguais para dez rolos idênticos — um por combinação marca + material + cor basta.
- **Exclua os que você não usa mais:** só poluem a lista e aumentam o risco de escolher o errado.
- **Sincronize com o AMS:** confira no programa qual rolo está em cada posição.

## 3.9 Sincronização de perfis e o que acontece ao trocar de impressora

### Onde os perfis ficam guardados

Os perfis que você cria ficam guardados no seu computador — e, se você usa conta Bambu, parte deles também é sincronizada pela nuvem:

- **No mesmo computador,** seus perfis estão sempre lá, mesmo que você feche e reabra o programa.
- **Em outro computador,** com a mesma conta Bambu logada, os perfis sincronizados aparecem — mas nem tudo sincroniza: perfis muito personalizados e filamentos criados localmente podem ficar só na máquina onde foram criados (por isso o backup por exportação da seção 3.5 continua valendo).
- **No modo LAN (sem conta),** não há sincronização pela nuvem: os perfis vivem só no computador. Trocar de máquina sem exportar é perder os perfis.

> **Faça backup dos seus perfis.** Exporte os perfis próprios de vez em quando e guarde os arquivos numa pasta de backup (ou na nuvem, num serviço de arquivos comum). É um arquivo pequeno, leva segundos para exportar, e evita refazer semanas de calibração depois de uma formatação.

### O que acontece ao trocar de impressora

Trocar a impressora no seletor muda mais coisa do que parece:

- **A mesa virtual muda** para o tamanho da nova máquina.
- **Os perfis de filamento e processo disponíveis mudam:** cada impressora tem seus próprios perfis. Um perfil de processo criado para a P1S não aparece (ou não funciona igual) na A1 mini.
- **Os projetos salvos guardam a impressora original:** se você abrir um projeto feito para uma impressora e trocar para outra, o programa adapta o que consegue — mas confira os três perfis antes de fatiar, porque nem tudo é transferido automaticamente.

Se você tem duas impressoras, trate os perfis de cada uma como conjuntos separados. Um perfil bom para uma máquina não é automaticamente bom para a outra — as velocidades máximas, o resfriamento e o comportamento do extrusor mudam.

### Perfis e o arquivo .3mf

Quando você salva um projeto em `.3mf`, os perfis usados vão junto com o arquivo — é por isso que dá para abrir um projeto em outro computador e fatiar igual. Mas o `.3mf` guarda uma cópia dos perfis naquele momento: se você depois mudar o perfil no programa, o projeto salvo continua com a versão antiga, até você salvar de novo.

### Quando o programa atualiza e os perfis mudam

Atualizações do Bambu Studio podem trazer perfis novos e, às vezes, mudar valores de perfis existentes — geralmente para melhor, com base em testes da fabricante. Se uma peça que sempre saiu bem mudar de resultado depois de uma atualização, confira se o perfil mudou: compare com o seu perfil próprio salvo. E, como diz o Capítulo 1: antes de atualizar no meio de um projeto importante, anote a versão que estava usando.

## 3.10 Resumo: o que você deve conseguir fazer

- **Explicar os três perfis**: impressora (a máquina e seus limites), filamento (o que o material precisa), processo (como a peça é construída).
- **Escolher os perfis na ordem certa** — impressora, filamento, processo — e conferir se o filamento selecionado é o carregado na máquina.
- **Dizer o que o perfil de impressora controla**: área e altura, bico, limites, AMS e G-code de início e fim.
- **Dizer o que o perfil de filamento controla**: temperaturas, resfriamento, retração, fluxo e velocidade volumétrica máxima.
- **Dizer o que o perfil de processo controla**: camada, velocidades, paredes, preenchimento, suportes, costura e primeira camada.
- **Criar um perfil próprio**: duplicar um perfil que funciona, ajustar uma coisa de cada vez, dar um nome claro e guardar um backup.
- **Distinguir perfis da Bambu, genéricos e de terceiros**, e saber quando usar cada um.
- **Salvar filamentos personalizados** com marca, cor e preço por kg, e usar a estimativa de custo da prévia.
- **Prever o que acontece ao trocar de impressora** — mesa, perfis e projetos salvos — e manter backup dos perfis.

No próximo capítulo, vamos usar tudo isso na prática: primeira camada, aderência à mesa e os ajustes que fazem uma impressão começar bem — ou que explicam por que ela descolou no meio.

---
# Capítulo 4 — Qualidade: altura de camada, paredes, topo e base

> **Sobre os nomes dos menus:** neste guia, os nomes de menus, botões e abas do programa aparecem em inglês, como eles vêm no Bambu Studio original — *Prepare*, *Preview*, *Slice*, *Quality*, *Strength* e assim por diante. Dependendo do idioma configurado no seu programa, eles podem aparecer traduzidos para o português. O lugar de cada configuração é o mesmo; só o rótulo muda.

A qualidade de uma impressão é a soma de quatro decisões: a altura de cada camada, a largura das linhas, quantas paredes a peça tem e quantas camadas sólidas fecham o topo e a base.

Os ajustes deste capítulo ficam no perfil de processo, na lateral da aba *Prepare* — a altura de camada fica na aba *Quality*; paredes, topo e base ficam na aba *Strength* (Capítulo 1, seção 1.8). Os perfis prontos — *Standard*, *Fine*, *Extra Fine* — já são combinações prontas desses mesmos parâmetros.

## 4.1 O que "qualidade" quer dizer na impressão 3D

"Qualidade" mistura três coisas — e vale separá-las, porque cada uma é resolvida por um ajuste diferente:

- **Acabamento da superfície:** dá para ver as camadas? A lateral está lisa ou parece uma escada? O topo está fechado, sem furinhos?
- **Fidelidade ao modelo:** os detalhes pequenos apareceram? Os cantos estão afiados ou arredondados? Os furos ficaram no tamanho certo?
- **Integridade da peça:** as camadas grudaram bem umas nas outras? A peça quebrou ao tirar da mesa ou ao apertar um parafuso?

A altura de camada manda no acabamento e na fidelidade; as paredes e o topo/base, na integridade; a largura de linha afeta os três. E nenhum parâmetro trabalha sozinho: camada fina com paredes finas demais dá uma peça bonita por fora e frágil por dentro.

Regra do capítulo inteiro: **qualidade custa tempo**. Não existe configuração "melhor" em abstrato: existe a configuração certa para cada peça (a seção 4.8 traz uma tabela pronta).

Último aviso: todos os valores deste capítulo são **faixas aproximadas**, para bico de 0,4 mm e filamentos comuns como PLA e PETG. Imprima uma peça de teste e ajuste a partir do que você vir — nenhum número deste guia substitui olhar a peça impressa.

![Aba Strength do perfil de processo: Wall loops, Top shell layers e Bottom shell layers — é aqui que ficam esses campos; a altura de camada está na aba Quality](imagens/cap-04-01.png)

## 4.2 Altura de camada: o ajuste que mais muda a peça

A altura de camada — *Layer height* — é a espessura de cada fatia que a impressora deposita. É o parâmetro de qualidade mais famoso, e com razão: ele é o que mais muda a aparência da peça e o tempo de impressão, ao mesmo tempo. Com bico de 0,4 mm, o Bambu Studio trabalha normalmente entre 0,08 mm e 0,28 mm.

### O que a altura de camada muda na prática

Uma peça de 20 mm de altura tem 100 camadas a 0,20 mm, 200 camadas a 0,10 mm (tempo ~70% a 100% maior) e só cerca de 71 camadas a 0,28 mm (bem mais rápida).

A outra metade da história é o **efeito escada**: a impressora empilha fatias retangulares para construir formas curvas, e qualquer superfície inclinada ou arredondada sai com degraus. Quanto mais alta a camada, maiores os degraus. Uma esfera a 0,28 mm parece feita de anéis empilhados; a mesma esfera a 0,12 mm parece quase lisa ao toque. Em superfícies verticais, a altura de camada quase não aparece: uma parede reta é uma parede reta, com camada de 0,08 ou de 0,28 mm.

Efeito menos comentado: **camadas mais finas grudam melhor umas nas outras**, porque cada camada é "amassada" contra a anterior com mais área de contato proporcional. Uma peça a 0,12 mm costuma resistir melhor a esforço entre camadas do que a mesma peça a 0,28 mm — diferença pequena, mas real.

### A faixa útil, de ponta a ponta

- **0,08 mm — ultra fino.** O menor valor prático para bico de 0,4 mm. Miniaturas, detalhes muito pequenos (textos em relevo, rostos, engrenagens minúsculas), peças de exposição. Custo alto: uma peça de 2 horas a 0,20 mm pode levar de 4 a 5 horas a 0,08 mm.
- **0,12 mm — fino.** O ponto doce para peças de exposição e presentes. Acabamento muito bom, degraus somem na maior parte das curvas, tempo em torno de 50% a 70% maior que o padrão.
- **0,20 mm — o padrão.** O perfil *Standard* do Bambu Studio. Equilíbrio entre tempo e acabamento para a imensa maioria das peças: utilitários, suportes, caixas, peças funcionais, brinquedos. Se você não sabe qual altura usar, use 0,20 mm.
- **0,24 mm — grosso-médio.** Peças grandes e simples, em que o acabamento fino não importa: organizador de gaveta, base de vaso, protótipo rápido. Economiza em torno de 15% a 25% de tempo em relação a 0,20 mm.
- **0,28 mm — o teto prático.** O maior valor recomendado para bico de 0,4 mm. Rascunhos, protótipos e peças grandes e simples. Detalhes menores que 0,28 mm de altura podem sumir ou sair deformados.

### A regra dos 75% do diâmetro do bico

A altura de camada não deve passar de cerca de 75% do diâmetro do bico. Para o bico de 0,4 mm, isso dá 0,30 mm — por isso 0,28 mm é o teto recomendado. Acima disso, o filamento sai quase redondo em vez de achatado em fita: a adesão entre camadas cai e a peça fica fraca. Com bico de 0,6 mm, o teto sobe para cerca de 0,45 mm; com bico de 0,8 mm, para cerca de 0,60 mm. Camadas abaixo de 25% do diâmetro do bico (0,10 mm no bico de 0,4 mm) trazem mais risco do que benefício — por isso 0,08 mm é um valor de exceção, não de rotina.

> **Na prática:** se a sua peça tem curvas suaves e vai ficar à vista, baixe a camada. Se a peça é reta, grande e funcional, suba a camada sem medo. A altura de camada aparece nas curvas; nas paredes verticais ela é quase invisível.

**Exemplo — o mesmo cubo de 25 mm em três alturas:** a 0,20 mm, são 125 camadas; a 0,12 mm, são cerca de 208 camadas (mais liso, ~50–70% mais tempo); a 0,28 mm, são cerca de 89 camadas (mais rápido, degraus visíveis nas quinas arredondadas).

[ILUSTRAÇÃO: mesma esfera impressa em três alturas de camada, lado a lado, mostrando o efeito escada em 0,28 mm, 0,20 mm e 0,12 mm]

## 4.3 Altura da primeira camada: por que ela é diferente

A primeira camada — *Initial layer height* — é a camada em contato com a mesa, e ela tem um trabalho diferente de todas as outras: segurar a peça inteira no lugar durante horas de impressão. Por isso o Bambu Studio trata ela separadamente, com sua própria altura, sua própria velocidade e sua própria largura de linha.

O valor padrão costuma ser **0,20 mm** mesmo quando o resto da peça usa 0,12 mm ou 0,08 mm, e isso é proposital. Uma primeira camada mais grossa é mais tolerante a pequenas imperfeições do nivelamento: uma variação de 0,05 mm na mesa é um quarto de uma camada de 0,20 mm, mas mais da metade de uma camada de 0,08 mm.

A primeira camada é impressa devagar, com o bico bem perto da mesa, e o filamento precisa ser achatado contra a superfície para grudar. Com camada muito fina, a janela de acerto fica estreita demais — um nivelamento um pouco alto demais e o filamento não gruda; um pouco baixo demais e o bico raspa.

### Quando mexer na primeira camada

Na imensa maioria dos casos, **não mexa**: deixe 0,20 mm. Mexa só nestes três casos:

- **Peça com base muito pequena ou detalhes finos no fundo.** Se a primeira camada é a própria base visível da peça — por exemplo, um chaveiro com texto em relevo no verso — use 0,16 mm ou 0,12 mm. Só faça isso com a mesa bem nivelada e limpa.
- **Peça grande com risco de descolar (warping).** Uma primeira camada um pouco mais alta, em torno de 0,24 mm, com largura de linha maior, aumenta a área de contato com a mesa e ajuda a segurar as bordas — ajuda em peças grandes de PETG e ABS (o Capítulo 11 trata do warping a fundo).
> **Erro comum:** baixar a primeira camada para 0,08 mm ou 0,10 mm achando que a base vai ficar "mais lisa". Na prática, acontece o oposto: a camada fica tão sensível ao nivelamento que qualquer variação vira falha de aderência. Base lisa se consegue com mesa limpa, nivelamento certo e camada de 0,20 mm — não com camada fina.

## 4.4 Largura de linha: o filamento achatado

Cada camada é feita de linhas de filamento depositadas lado a lado. A largura de linha — *Line width* — é a largura de cada uma dessas linhas depois de achatada contra a camada anterior. Para o bico de 0,4 mm, o valor padrão do Bambu Studio é **0,42 mm** para a maioria das linhas — um pouco acima do diâmetro do bico, porque o filamento sai redondo e é pressionado até virar uma fita levemente mais larga que o orifício.

A largura de linha aparece em vários lugares do perfil: parede externa, paredes internas, topo, base, preenchimento e primeira camada — cada uma com seu campo na aba *Quality*. Na maioria dos casos, elas já vêm com valores sensatos, e a regra é simples: **mude todas juntas, ou não mude nenhuma**. Desequilíbrio entre larguras (por exemplo, parede externa fina e preenchimento grosso) cria falhas de encaixe entre as regiões da peça.

### Largura maior ou menor: o que muda

- **Largura maior (em torno de 0,50 a 0,60 mm no bico de 0,4 mm):** menos linhas por camada, então a impressão fica mais rápida — cada passada cobre mais área. O preço é a perda de detalhe: letras pequenas, paredes finas e detalhes menores que a largura da linha saem borrados ou somem. Boa escolha para peças grandes, funcionais e sem detalhes.
- **Largura menor (em torno de 0,30 a 0,38 mm):** mais linhas por camada, mais tempo, mas detalhes mais nítidos. Textos pequenos, logotipos em relevo e paredes finas saem melhor. O risco é a fragilidade: linhas muito finas têm menos contato entre si, e a peça pode ficar mais fraca. Abaixo de cerca de 0,30 mm no bico de 0,4 mm, a extrusão fica instável.

### A relação com o diâmetro do bico

A faixa útil da largura de linha gira em torno de **75% a 150% do diâmetro do bico** — de 0,30 mm a 0,60 mm no bico de 0,4 mm. Fora dessa faixa, o fatiador até aceita o número, mas a impressora não entrega o que foi pedido: linha fina demais vira fio solto, linha grossa demais entope o bico e transborda.

### Largura de linha e paredes finas

Aqui está o uso mais prático da largura de linha: ela decide a espessura mínima que uma parede pode ter. Uma parede de 0,8 mm, com linha de 0,42 mm, cabe em duas linhas. Com linha de 0,60 mm, a mesma parede não cabe em uma linha só (0,60 mm) nem em duas (1,20 mm), e o fatiador improvisa — ou deixa a parede mais fina que o modelo, ou ignora o detalhe. Quando paredes finas somem na prévia, teste baixar a largura de linha — ou ativar o *Arachne* (seção 4.5).

[ILUSTRAÇÃO: diagrama em corte mostrando o bico de 0,4 mm depositando linhas de 0,42 mm achatadas contra a camada anterior, ao lado de linhas de 0,60 mm e de 0,30 mm para comparação]

## 4.5 Paredes: o contorno que sustenta a peça

Se a altura de camada é o ajuste mais famoso, o número de paredes é o mais subestimado — e, para peças funcionais, o mais importante. As paredes são os contornos sólidos que o fatiador desenha ao redor de cada camada: a casca da peça. Por dentro fica o preenchimento (Capítulo 5); por fora, a superfície que você vê e toca.

O parâmetro que controla isso é o *Wall loops* — o número de linhas de parede. O padrão do Bambu Studio é **2 paredes** no perfil *Standard*, o que dá uma espessura total em torno de 0,84 mm (duas linhas de 0,42 mm). Duas paredes bastam para peças decorativas e utilitários leves, mas são a primeira coisa a aumentar quando a peça precisa aguentar esforço.

### Quantas paredes usar

- **2 paredes (padrão):** peças decorativas, miniaturas, organizadores leves, protótipos.
- **3 paredes:** o ponto doce para peças de uso diário — suportes, ganchos leves, caixas, peças manuseadas com frequência. A terceira parede quase dobra a rigidez da casca em relação a duas.
- **4 a 5 paredes:** peças funcionais que sofrem esforço — suportes de monitor, peças de reposição, engrenagens, conectores. A partir de 4 paredes, a casca é a principal estrutura da peça.
- **6 ou mais paredes:** peças pequenas e muito solicitadas, ou peças em que a parede *é* a peça — um tubo, um gancho fino, um encaixe.

Cada parede a mais custa em torno de 10% a 20% de tempo e filamento — mas o ganho não é linear: de 2 para 3 paredes, um salto grande; de 5 para 6, um salto bem menor. Para a maioria das peças funcionais, 3 ou 4 paredes é o ponto em que o custo-benefício para de melhorar.

**Exemplo — cubo de 25 mm, camada 0,2 mm, 2 paredes:** a casca tem 0,84 mm de espessura e o cubo fica leve, bom para teste. O mesmo cubo com 4 paredes tem a casca com 1,68 mm — bem mais rígido, por só ~20–40% a mais de tempo e filamento.

### Parede externa vs. paredes internas

A **parede externa** (*Outer wall*) é a linha mais de fora — a superfície visível. As **paredes internas** (*Inner walls*) ficam entre a externa e o preenchimento. O Bambu Studio permite larguras e velocidades diferentes para cada uma:

- A parede externa é impressa **mais devagar** que as internas. Devagar, o filamento deposita com mais precisão e a superfície fica mais lisa. Se a sua peça está saindo com a lateral áspera, a primeira suspeita é a velocidade da parede externa — não a altura de camada.
- As paredes internas são impressas **mais rápido**, porque ninguém vê elas. É aí que o programa ganha tempo sem perder qualidade visível.
- A largura da parede externa também pode ser um pouco menor que a das internas (por exemplo, 0,40 mm fora e 0,45 mm dentro), para ganhar detalhe na superfície sem perder velocidade no miolo.

Na prática, você raramente vai mexer nessas larguras separadamente — os perfis prontos já fazem isso bem. Não acelere tudo igual "para imprimir mais rápido" e depois estranhe o acabamento.

### A ordem de impressão das paredes

O campo *Order of walls* — ou *Wall printing order*, conforme a versão — decide em que sequência as paredes de cada camada são impressas:

- **Inner/Outer (interna, depois externa):** o padrão e o recomendado na maioria dos casos. As internas são impressas primeiro e servem de apoio para a externa, que sai mais precisa — principalmente em balanços (overhangs) e cantos.
- **Outer/Inner (externa, depois interna):** a externa sai primeiro, sem apoio por dentro. Em balanços e detalhes a qualidade cai, e há mais risco de a parede externa descolar da interna. Use só em peças simples, verticais, sem balanços.
- **Inner/Outer/Inner:** um meio-termo — uma interna, depois a externa, depois as demais internas. Ajuda em peças com balanços moderados.

Para quem está começando: **deixe em Inner/Outer**. Só experimente as outras ordens quando tiver um problema concreto para resolver — e teste numa peça pequena antes de comprometer uma impressão longa.

### Classic vs. Arachne: como as paredes são geradas

O campo *Wall generator* escolhe o algoritmo que transforma o modelo em linhas de parede:

- **Classic:** cada parede tem largura fixa (0,42 mm, por exemplo). Em paredes finas demais para caber um número inteiro de linhas sobra vazio — uma parede de 1,0 mm cabe em duas linhas (0,84 mm) e sobram 0,16 mm. O resultado são paredes ocas por dentro ou detalhes que somem.
- **Arachne:** o gerador moderno, padrão nas versões recentes do Bambu Studio. Ele varia a largura de cada linha para preencher exatamente a espessura da parede. Uma parede de 1,0 mm vira duas linhas de 0,50 mm — sem vazio. É ele que faz paredes finas, textos em relevo e detalhes pequenos saírem corretamente.

**Deixe o Arachne ligado.** Ele só perde para o Classic quando você precisa de largura de linha *exatamente* constante, por exemplo em peças de precisão dimensional extrema. Se um modelo antigo estiver com paredes finas sumindo na prévia, confira se o gerador está em Arachne antes de mexer em qualquer outra coisa.

[ILUSTRAÇÃO: corte transversal de uma peça na prévia do fatiador mostrando 2, 3 e 4 linhas de parede com o preenchimento ao centro, e a parede externa destacada em cor diferente]

## 4.6 Topo e base: fechando a peça

Toda peça impressa tem um "chão" e um "teto": as camadas sólidas da base (*Bottom shell layers*) e do topo (*Top shell layers*). Nelas, o fatiador ignora o preenchimento e deposita filamento em toda a área — formando superfícies fechadas, lisas e resistentes. O padrão do Bambu Studio é em torno de **3 a 5 camadas** para o topo e **3 a 4 camadas** para a base, dependendo do perfil. É aqui que nasce o topo com furinhos (o famoso "efeito travesseiro").

### Quantas camadas sólidas usar

Pense em **espessura**, não em número de camadas. O topo precisa de em torno de **0,8 mm a 1,2 mm** de material sólido para ficar bem fechado — com camada de 0,20 mm, isso significa de 4 a 6 camadas de topo; com camada de 0,12 mm, o mesmo 1,0 mm exige de 8 a 9 camadas. Os perfis prontos já seguem essa lógica — mas se você mudar a altura de camada manualmente e deixar o número de camadas de topo fixo, pode acabar com um topo fino demais sem perceber.

- **3 camadas de topo (em torno de 0,6 mm a 0,20 mm):** o mínimo aceitável para peças decorativas e protótipos. Em superfícies planas e grandes, o preenchimento pode ficar "marcado" por baixo.
- **4 a 5 camadas:** o padrão recomendado para a maioria das peças. Fecha bem o topo na maioria dos casos, sem custo exagerado de tempo.
- **6 a 8 camadas:** peças com topo grande e plano (tampas, caixas, bases) ou com preenchimento muito baixo (abaixo de 10%), em que o topo precisa "fazer ponte" sobre vazios grandes.
- **Base — 3 a 4 camadas:** a base sofre menos que o topo, porque a primeira camada já está apoiada na mesa e as camadas seguintes têm apoio total. De 3 a 4 camadas bastam na maioria dos casos. Aumente para 5 ou 6 quando a base recebe esforço — por exemplo, a base de um suporte parafusado na parede.

### O "efeito travesseiro" e como resolver

O defeito mais típico de topo fino se chama *pillowing*, o "efeito travesseiro": o topo sai com ondulações e furinhos, como se o filamento tivesse afundado entre as linhas do preenchimento. As primeiras camadas sólidas do topo são depositadas sobre o preenchimento oco — sem apoio suficiente, elas afundam nos vazios e esfriam deformadas, e cada camada seguinte copia um pouco da deformação da anterior.

A correção é quase sempre a mesma, nesta ordem:

1. **Aumente o número de camadas de topo** — de 3 para 5 ou 6.
2. **Aumente a densidade do preenchimento** — de 15% para 20% ou 25%. Com menos vazios por baixo, o topo tem mais apoio.
3. **Confira o resfriamento.** Com ventilação fraca, o filamento fica mole por mais tempo e afunda mais. Em PLA, o ventilador deve estar ligado nas camadas de topo.
4. **Baixe um pouco a velocidade das camadas de topo.**

> **Atenção:** aumentar as camadas de topo sem aumentar o preenchimento resolve o sintoma, mas a peça continua oca por dentro. Se o topo vai receber peso, aumente os dois — topo e preenchimento trabalham juntos.

### Padrões de topo e base: quando cada um ajuda

O Bambu Studio oferece vários padrões para as camadas sólidas — *Top surface pattern* e *Bottom surface pattern*:

- **Monotonic (padrão):** as linhas seguem sempre a mesma direção. O mais uniforme; use como padrão.
- **Monotonic line:** parecido com o monotonic, mas evita pequenos deslocamentos. Na prática, o resultado visual é quase igual.
- **Concentric:** as linhas seguem o contorno da peça, em anéis concêntricos. Fica bonito em peças redondas — um botão, uma tampa circular, uma base de vaso. Em peças retangulares, o centro pode ficar com um pequeno vazio ou sobreposição.
- **Hilbert curve, Archimedean chords e Octagram spiral:** padrões decorativos — curvas contínuas, espirais, efeito de estrela. Deixam o topo bonito e escondem pequenas imperfeições, mas são mais lentos que o monotonic. Use quando o topo é parte do visual da peça, não como padrão de trabalho.

A regra é simples: **monotonic para tudo, concentric para peças redondas, e os padrões decorativos quando o topo é vitrine**. Nenhum deles muda a resistência de forma relevante. O padrão da **base** quase nunca é visto (é o fundo da peça), então deixe-o no monotonic.

[ILUSTRAÇÃO: topo de uma caixa impressa com o padrão monotonic à esquerda e com o padrão concentric à direita, mostrando a diferença visual entre os dois acabamentos]

## 4.7 Camadas adaptativas: fino onde precisa, grosso onde dá

Até aqui, a altura de camada era um valor único para a peça inteira. Mas nem toda parte da peça precisa da mesma resolução: as curvas suaves de uma miniatura pedem camada fina, enquanto as paredes verticais e retas da mesma peça aceitam camada grossa sem nenhuma perda visível. É para isso que existe a altura de camada adaptativa — *Adaptive layer height*.

O fatiador analisa a geometria da peça e usa camadas finas onde a superfície é inclinada ou curva, e camadas grossas onde a superfície é vertical ou plana. O resultado é um acabamento próximo ao de uma impressão toda em camada fina, com um tempo bem mais próximo ao de uma impressão em camada grossa. Em peças que misturam muita curva e muita parte reta, a economia de tempo fica em torno de 20% a 40% em relação a imprimir tudo fino.

### Como ativar no Bambu Studio

A altura adaptativa não é um campo do perfil de processo — ela é aplicada **depois do fatiamento**, na aba *Preview*:

1. Fatie a peça normalmente, com a altura de camada base (por exemplo, 0,20 mm).
2. Vá para a aba *Preview* e procure o botão *Adaptive layer height*.
3. O programa mostra um gráfico da altura de cada camada. Ajuste a força da adaptação e suavize as transições.
4. Clique para aplicar e fatie novamente. A prévia passa a mostrar camadas de alturas diferentes ao longo da peça.

Dois controles principais: a **altura mínima** (em torno de 0,08 mm a 0,12 mm, nas curvas) e a **altura máxima** (em torno de 0,24 mm a 0,28 mm, nas partes retas). A altura base vira o meio-termo. O controle de suavização (*smoothing*) evita saltos bruscos entre uma camada e a seguinte — sem ele, a transição de 0,12 mm para 0,28 mm pode deixar uma marca visível na lateral.

### Quando usar — e quando não usar

**Use camadas adaptativas quando:** a peça mistura curvas suaves e partes retas — miniatura, busto, vaso ou qualquer modelo orgânico (é onde a economia de tempo é maior); você quer acabamento fino, mas não pode pagar o tempo de imprimir tudo a 0,12 mm (uma peça de 6 horas pode cair para 4 horas com adaptação); a peça tem detalhes inclinados em ângulos suaves, como textos em superfícies curvas ou filetes decorativos.

**Não use quando:** a peça é toda reta e vertical — caixa, suporte, prateleira; a peça é pequena e a impressão já é rápida; a peça é funcional e precisa de resistência uniforme entre camadas; você está calibrando a impressora ou testando um filamento novo (na calibração, camada fixa, sempre).

> **Na prática:** camadas adaptativas são uma ferramenta de acabamento, não de resistência. Use em peças de exposição; deixe desligada em peças funcionais e em protótipos rápidos.

## 4.8 Qualidade vs. tempo: tabela prática de combinações

A tabela resume as combinações recomendadas para os quatro cenários mais comuns. Valores de partida para bico de 0,4 mm, PLA e PETG. O tempo relativo usa o perfil padrão (0,20 mm, 2 paredes, 15% de preenchimento) como referência: 100%.

| Perfil | Camada | Paredes | Topo / Base | Linha | Tempo rel. | Use para |
|---|---|---|---|---|---|---|
| Rascunho | 0,28 mm | 2 | 3 / 3 | 0,50 mm | ~65–75% | Protótipos, testes de encaixe, peças grandes e simples |
| Padrão | 0,20 mm | 2–3 | 4 / 3 | 0,42 mm | 100% | Uso geral: utilitários, suportes, caixas, brinquedos |
| Fino | 0,12–0,16 mm | 3 | 5 / 4 | 0,42 mm | ~140–170% | Peças à vista, presentes, miniaturas simples |
| Ultra | 0,08–0,12 mm | 3 | 6 / 4 | 0,38–0,40 mm | ~200–280% | Miniaturas detalhadas, peças de exposição, textos pequenos |

- **Rascunho não é "qualidade ruim".** É qualidade *suficiente* para o objetivo: testar se uma peça encaixa, se o tamanho está certo, se o modelo tem erro. Rascunho existe para você errar barato.
- **O perfil padrão resolve 80% dos casos.** Se você está em dúvida entre dois perfis, escolha o padrão.
- **O perfil ultra é exceção, não rotina.** Reserve para peças em que o detalhe é o produto.

**Exemplo — suporte de celular em PLA:** perfil Padrão: camada 0,20 mm, 3 paredes, topo 4 / base 3, linha 0,42 mm. Se for só um teste de encaixe, use o Rascunho: 0,28 mm, 2 paredes — pronto em ~70% do tempo.

### Como montar o seu próprio perfil

Salve qualquer combinação com um nome seu:

1. Escolha um perfil pronto próximo do que você quer e clique no ícone de edição ao lado do nome.
2. Ajuste os valores na aba *Quality*.
3. Clique em *Save* e dê um nome descritivo — por exemplo, "0,16 mm — 3 paredes — uso diário".
4. O perfil salvo aparece na lista de processos e pode ser reutilizado em qualquer peça.

Dê nomes que digam o que o perfil faz, não nomes genéricos como "Meu perfil 1". Anote qual perfil usou em cada peça importante: quando uma peça sair perfeita, você vai querer repetir a combinação exata.

[ILUSTRAÇÃO: tabela de perfis do Bambu Studio mostrando os perfis salvos pelo usuário com nomes descritivos, como "Rascunho 0,28" e "Fino presente 0,12"]

## 4.9 Defeitos típicos de qualidade — e qual parâmetro ajustar primeiro

Quando uma peça sai com defeito, a tentação é mexer em tudo ao mesmo tempo. Não faça isso: mude **um parâmetro por vez**, imprima uma peça de teste pequena, e só então decida o próximo passo. O ajuste listado primeiro é o que resolve o problema na maioria dos casos.

### Degraus visíveis nas curvas (efeito escada)

**O que você vê:** superfícies inclinadas ou arredondadas com degraus marcados, como uma escada em miniatura. **Ajuste primeiro:** baixe a altura de camada (de 0,20 mm para 0,12 mm ou 0,16 mm) ou ative as camadas adaptativas (seção 4.7). Se a peça é toda curva, a camada fina resolve. Se só parte dela é curva, a adaptação resolve com menos tempo. **Se não resolver:** gire o modelo para a curva ficar mais vertical — isso reduz o efeito escada sem mudar nenhum parâmetro (Capítulo 5, seção 5.4).

### Linhas visíveis na lateral (banding)

**O que você vê:** listras horizontais regulares ao longo das paredes verticais, como anéis num tronco de árvore. **Ajuste primeiro:** confira se o problema é de fatiamento ou de mecânica. Linhas regulares em todas as peças indicam problema mecânico (fuso sujo, correia frouxa) — nenhum parâmetro do fatiador resolve. Se aparecem só em algumas peças, teste baixar a altura de camada e reduzir a velocidade da parede externa. Não confunda com o efeito escada: banding é em parede vertical e regular; efeito escada é em curva.

### Topo com furinhos ou ondulado (pillowing)

**O que você vê:** o topo da peça com pequenos buracos e ondulações, como um travesseiro mal costurado. **Ajuste primeiro:** aumente as camadas de topo (de 3 para 5 ou 6) — seção 4.6. **Depois:** suba o preenchimento (de 15% para 20% ou 25%) para dar mais apoio ao topo. **Por último:** confira o resfriamento das camadas de topo.

### Paredes finas sumindo ou ocas por dentro

**O que você vê:** na prévia, uma parede do modelo aparece vazia, com uma única linha, ou simplesmente não aparece. Na peça pronta, a parede é frágil ou tem buracos. **Ajuste primeiro:** confira se o gerador de paredes está em *Arachne* (seção 4.5). **Depois:** baixe a largura de linha (de 0,42 mm para 0,36 mm ou 0,38 mm) para caber mais linhas na espessura da parede. **Se nada resolver:** o problema está no modelo — a parede é fina demais para o bico de 0,4 mm. Engrosse a parede na modelagem ou escale a peça.

### Superfície do topo áspera ou com marcas de bico

**O que você vê:** o topo com riscos, marcas de arraste do bico ou textura áspera, mesmo com camadas suficientes. **Ajuste primeiro:** troque o padrão de topo para *Monotonic* (seção 4.6) — padrões como *Concentric* e *Hilbert* deixam marcas de mudança de direção mais visíveis. **Depois:** baixe a velocidade das camadas de topo e confira se o *ironing* (alisamento — passar o bico quente sobre o topo já impresso, sem extrudir) está disponível no seu perfil. Custa tempo, mas deixa o topo visivelmente mais liso; use em peças de exposição.

### Costura visível (seam)

**O que você vê:** uma linha vertical de pequenas marcas ao longo da lateral da peça, onde cada camada começa e termina. **Ajuste primeiro:** a costura é inevitável — toda camada começa em algum lugar — mas dá para escondê-la. O campo *Seam position* controla onde ela fica: *Aligned* (num só lugar), *Rear* (atrás da peça) ou *Random* (espalhada pela peça). Para peças de exposição, *Rear* ou *Aligned* num canto escondido é o melhor. Para peças funcionais, *Random* distribui o defeito e evita um ponto fraco alinhado.

> **Regra de ouro da correção de defeitos:** um parâmetro por vez, uma peça de teste pequena por vez. Quem muda cinco coisas de uma vez nunca sabe qual delas resolveu — e quando o defeito volta, não sabe o que desfazer.

## 4.10 Checklist de qualidade antes de imprimir

Antes de apertar *Slice* e enviar uma peça importante, passe por esta lista:

- [ ] Altura de camada: fina para curvas e exposição; grossa para peças retas e funcionais.
- [ ] Primeira camada em 0,20 mm (ou no valor que você testou e aprovou)?
- [ ] Paredes: 2 para decorativo, 3 para uso diário, 4 ou mais para esforço.
- [ ] Gerador de paredes em *Arachne*?
- [ ] Ordem das paredes em *Inner/Outer* (o padrão)?
- [ ] Topo com espessura suficiente (em torno de 0,8 mm a 1,0 mm de material sólido)?
- [ ] Padrão de topo *Monotonic* — ou outro, por decisão consciente?
- [ ] Costura (*Seam position*) num lugar escondido?
- [ ] Prévia conferida — primeira camada, paredes finas, topo fechado?
- [ ] Camadas adaptativas consideradas, se a peça mistura curvas e retas e vai ficar à vista?

Se alguma for "não", volte na seção correspondente antes de imprimir — é mais barato que reimprimir.

## 4.11 Erros comuns (e como evitar)

**"Baixei a camada para 0,08 mm e a peça ficou igual."** Em paredes verticais e superfícies planas, a diferença entre 0,20 mm e 0,08 mm é quase invisível — a camada fina só aparece nas curvas. Se a sua peça é reta, você pagou o tempo extra sem ganhar nada.

**"Aumentei as paredes para 6 e a peça continua quebrando."** Paredes resolvem fragilidade de casca, não fragilidade entre camadas. Se a peça quebra sempre no mesmo lugar, entre duas camadas, o problema é adesão entre camadas — ou orientação (Capítulo 5, seção 5.4). Mais paredes não colam camadas.

**"Copiei os parâmetros de um vídeo e ficou pior."** Os parâmetros de outra pessoa foram calibrados para a impressora, o filamento e a peça dela. Use-os como ponto de partida, nunca como verdade final.

**"Mudei cinco coisas e agora não sei o que deu certo."** Volte ao perfil *Standard*, imprima uma peça de teste e recomece os ajustes um a um (seção 4.9).

## 4.12 Glossário rápido do capítulo

- **Altura de camada (Layer height):** espessura de cada fatia. Controla acabamento e tempo.
- **Primeira camada (Initial layer height):** a camada em contato com a mesa — mais grossa que as demais.
- **Largura de linha (Line width):** largura de cada linha de filamento. Em torno de 0,42 mm para bico de 0,4 mm.
- **Parede (Wall loop):** cada contorno sólido ao redor da camada.
- **Parede externa (Outer wall):** a linha mais de fora, a superfície visível. É impressa mais devagar.
- **Arachne:** gerador de paredes que varia a largura da linha para preencher a espessura da parede.
- **Topo e base (Top/Bottom shell):** as camadas sólidas que fecham a peça por cima e por baixo.
- **Pillowing:** defeito do topo fino — ondulações e furinhos porque o topo afundou sobre o preenchimento.
- **Monotonic:** padrão de topo/base em que as linhas seguem sempre a mesma direção.
- **Camadas adaptativas (Adaptive layer height):** altura de camada que varia ao longo da peça — fina nas curvas, grossa nas retas.
- **Costura (Seam):** o ponto onde cada camada começa e termina.
- **Efeito escada:** degraus visíveis em superfícies curvas.

## 4.13 O que vem a seguir

Você já sabe controlar o acabamento: altura de camada, paredes, topo e base. Mas uma peça bonita por fora pode ser fraca por dentro — e é disso que trata o **Capítulo 5**: preenchimento, paredes como estrutura e, principalmente, a orientação da peça na mesa — o ajuste que mais muda a resistência de uma peça funcional, e que não custa um minuto a mais de impressão.

---

# Capítulo 5 — Resistência: preenchimento, paredes e orientação da peça

> **Sobre os nomes dos menus:** como no capítulo anterior, os nomes de
> menus, botões e abas do programa aparecem em inglês, como eles vêm
> no Bambu Studio original — *Prepare*, *Preview*, *Slice*, *Strength*,
> *Quality* e assim por diante. Dependendo do idioma configurado no
> seu programa, eles podem aparecer traduzidos para o português. O
> lugar de cada configuração é o mesmo; só o rótulo muda.

No Capítulo 4, você deixou a peça bonita por fora. Agora é a hora de deixá-la forte por dentro — forte onde precisa ser. Resistência não é "encher tudo de filamento": uma peça com 100% de preenchimento e 2 paredes pode ser mais fraca que a mesma peça com 20% de preenchimento e 5 paredes. E a mesma peça, deitada ou em pé, pode aguentar o dobro — ou a metade — do esforço.

Três fatores decidem a resistência: **o preenchimento** (a estrutura interna), **as paredes** (a casca) e **a orientação** (a direção das camadas em relação ao esforço). A orientação é o mais poderoso e o mais barato: não custa tempo nem filamento, só um giro do modelo.

Os ajustes deste capítulo ficam na aba *Strength* do perfil de processo (na lateral da aba *Prepare*) — exceto a orientação, feita nas ferramentas de mover e girar o modelo. Todos os valores aqui são **faixas aproximadas**, para bico de 0,4 mm e PLA/PETG. Teste com peças reais.

## 5.1 Preenchimento: o que é, e o que a densidade muda

**O que é:** o preenchimento — *infill*, ou *sparse infill* no Bambu Studio — é a estrutura interna da peça: o padrão que o fatiador desenha dentro da casca de paredes, para sustentar o topo sem enchê-la de filamento. A densidade (*Infill density*) é a porcentagem do volume interno ocupada por material: 0% é oca, 100% é maciça.

**Valor inicial:** **15%**, o padrão do Bambu Studio. Basta para a imensa maioria das peças — decorativas, utilitários leves, protótipos. Nessa faixa, o preenchimento serve principalmente para sustentar o topo: sem ele, as camadas de topo afundam nos vazios (*pillowing*, Capítulo 4, seção 4.6).

### O que muda quando a densidade sobe

A relação entre densidade e resistência **não é linear**. De 0% para 15%, o salto de rigidez é grande. De 15% para 30%, o ganho é visível, mas menor. De 50% para 100%, o gasto de filamento e o tempo quase dobram, por um ganho pequeno — em torno de 10% a 20%, e às vezes nada, porque o ponto fraco já não é o miolo, e sim a adesão entre as camadas.

A regra prática: **o preenchimento sustenta; as paredes resistem**. As paredes — linhas contínuas de filamento — são o que realmente aguenta tração e flexão. Para deixar uma peça mais forte, aumente primeiro as paredes (seção 5.3) — e só depois o preenchimento.

### Densidade recomendada por uso

- **0% — peça oca.** Só para peças que são pura casca: vaso, tubo, decorativa. Com 0%, o topo precisa de mais camadas sólidas para não afundar — e peças ocas são frágeis a impacto.
- **10% a 15% — o padrão.** Decorativas, organizadores, protótipos, brinquedos. Melhor custo-benefício.
- **20% a 30% — uso diário com esforço moderado.** Suportes, ganchos, peças manuseadas com frequência, caixas que levam peso.
- **40% a 60% — peças funcionais.** Esforço real: suportes de monitor, peças de reposição, conectores, engrenagens sob carga. Aqui o padrão (seção 5.2) passa a fazer diferença.
- **80% a 100% — casos especiais.** Quase nunca é a resposta certa (seção 5.7). Reserve para peças muito pequenas e muito solicitadas, sem espaço para paredes suficientes, ou para furar ou rosquear depois.

> **Na prática:** em dúvida entre 15% e 30%, escolha 20% e aumente uma parede. Na maioria das peças, isso entrega mais resistência que 30% com 2 paredes — e gasta menos filamento.

**Exemplo:** um cubo de 25 mm, camada de 0,2 mm, 2 paredes e 15% de preenchimento — um organizador leve, pronto em pouco tempo. O mesmo cubo com 4 paredes e 30% vira uma peça de uso diário: bem mais rígido, com pouca diferença de tempo.

[ILUSTRAÇÃO: corte transversal de uma peça na prévia do fatiador com preenchimento a 15%, 30% e 60%, mostrando como a estrutura interna fica mais densa]

## 5.2 Padrões de preenchimento: quando cada um é o certo

A densidade diz *quanto* material há por dentro; o padrão (*Infill pattern*) diz *como* ele está organizado. O Bambu Studio oferece mais de uma dezena de padrões — na prática, quatro ou cinco.

### Grid — o padrão de trabalho

- **O que é:** linhas retas cruzadas em duas direções, formando quadrados. O padrão padrão do Bambu Studio.
- **Quando usar:** para quase tudo. Rápido e forte em compressão vertical (o esforço "de cima para baixo", o mais comum).
- **Ponto fraco:** flexão lateral.

### Gyroid — o mais resistente em todas as direções

- **O que é:** curvas contínuas e onduladas, sem linhas retas. O mais isotrópico dos padrões comuns — resiste quase igual em todas as direções — e o mais resistente a impactos, porque as curvas distribuem o esforço.
- **Quando usar:** peças funcionais sob esforço em direções variadas.
- **Preço:** a impressão fica em torno de 10% a 20% mais lenta no preenchimento.

### Honeycomb — forte, bonito e lento

- **O que é:** hexágonos inspirados nas abelhas. Muito resistente para o peso, especialmente em compressão, e bonito quando a peça é translúcida.
- **Quando usar:** quando quiser o visual de colmeia.
- **Ponto fraco:** a impressão fica visivelmente mais lenta — para resistência, o gyroid costuma ser melhor pelo mesmo tempo.

### Lightning — o mínimo para sustentar o topo

- **O que é:** em vez de preencher o volume inteiro, desenha apenas as ramificações necessárias para sustentar o topo. Usa muito pouco filamento (o equivalente a 5% a 10% de densidade, mesmo com a densidade configurada mais alta) e imprime muito rápido.
- **Quando usar:** peças decorativas grandes, em que o único trabalho do preenchimento é segurar o topo.
- **Nunca use em peças funcionais:** por dentro, a peça é praticamente oca — a resistência lateral é quase nula.

### Cubic, Triangles e os demais

- **Cubic:** cubos empilhados em três dimensões. Bom em compressão e melhor que o grid em esforços laterais — meio-termo entre grid e gyroid.
- **Triangles:** triângulos que se repetem. Forte em compressão e em cisalhamento (esforço de "tesoura"). Um pouco mais lento que o grid.
- **Concentric e Rectilinear:** linhas paralelas ou concêntricas. Rápidos, mas fracos — as linhas não se cruzam, então a estrutura não se sustenta sozinha. Servem para rascunhos rápidos.
- **Support cubic e Adaptive cubic:** a densidade varia ao longo da altura — mais densa onde há mais esforço (perto da base ou sob o topo) e mais leve no meio. Vale testar em peças grandes e altas.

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

> **Atenção:** nenhum padrão de preenchimento compensa uma orientação ruim (seção 5.4). Um gyroid a 40% na direção errada continua mais fraco que um grid a 15% na direção certa. Escolha a orientação primeiro; o padrão vem depois.

**Exemplo:** uma caixa de 60 × 60 × 40 mm, camada de 0,2 mm: com grid a 15%, imprime rápido e aguenta o uso do dia a dia. Como suporte de um objeto pesado, pede gyroid a 30% — mais lenta, mas resistente em todas as direções.

## 5.3 Paredes: a principal fonte de resistência

**O que são:** cada parede é uma linha contínua de filamento, depositada sem interrupção ao redor da peça. O preenchimento é uma rede de linhas curtas que se cruzam — e cada cruzamento é um ponto de fraqueza. **As paredes são a estrutura principal da peça**: quando você dobra uma peça, o que resiste são as paredes externas, em tração de um lado e compressão do outro. O preenchimento só impede que essas faces afundem uma em direção à outra.

**Os números:** numa peça típica, passar de 2 para 4 paredes aumenta a resistência à flexão em torno de 50% a 80%, enquanto dobrar o preenchimento de 15% para 30% aumenta em torno de 10% a 20%. E o custo é parecido — as paredes extras gastam menos filamento que o preenchimento extra numa peça grande, porque as paredes só existem no contorno.

### A regra de ouro: paredes primeiro, preenchimento depois

Quando uma peça funcional quebra ou flexiona demais, siga esta ordem:

1. **Aumente as paredes** — de 2 para 3, de 3 para 4, de 4 para 5. Cada parede a mais é o ajuste de resistência com melhor custo-benefício do fatiador.
2. **Só então aumente o preenchimento** — de 15% para 25% ou 30%, de preferência com gyroid ou cubic.
3. **Se ainda não bastar, mude a orientação** (seção 5.4) ou o material (Capítulo 7) — ou redesenhe a peça com mais espessura.

Inverter a ordem — subir o preenchimento para 60% mantendo 2 paredes — é o erro mais comum de quem está começando: a peça fica pesada, cara e lenta, e continua quebrando no mesmo lugar, porque o ponto fraco era a casca fina, não o miolo oco.

### Quantas paredes para cada uso

- **2 paredes:** decorativo e protótipos. Não serve para peça funcional.
- **3 paredes:** mínimo para uso diário.
- **4 paredes:** ponto de partida para esforço real: suportes, ganchos, dobradiças, peças de reposição.
- **5 a 6 paredes:** peças pequenas e muito solicitadas, ou peças em que a parede é quase toda a peça — tubo fino, gancho, encaixe de precisão. Nessa faixa, a peça pode ficar praticamente sólida só de paredes.
- **Acima de 6 paredes:** raramente vale a pena. Se 6 paredes não bastam, o problema provavelmente é a orientação ou o projeto da peça — não o número de paredes.

### Paredes e a espessura da peça

Com bico de 0,4 mm, cada parede tem em torno de 0,42 mm. Uma peça com 4 paredes tem uma casca de em torno de 1,7 mm de cada lado. Se a peça inteira tem só 3 mm de espessura, as paredes dos dois lados se encontram no meio — e a peça sai praticamente sólida, não importa o preenchimento configurado. Em peças finas, aumentar o preenchimento não muda nada: não há volume interno para preencher.

**Exemplo:** uma presilha de 3 mm de espessura, camada de 0,2 mm: com 2 paredes e 30% de preenchimento, o miolo é quase inexistente e a peça quebra na base. Com 4 paredes e 15%, a casca ocupa quase toda a espessura — e a presilha aguenta o uso diário.

## 5.4 Orientação da peça e anisotropia: o ajuste grátis mais poderoso

**O que é:** uma peça impressa em 3D **não tem a mesma resistência em todas as direções** — ela é forte ao longo das camadas e fraca entre as camadas. Esse comportamento tem nome: **anisotropia**.

**Por quê:** dentro de uma camada, o filamento é uma linha contínua e fundida. Entre duas camadas, há apenas uma interface — uma "cola" entre o filamento quente que acabou de sair do bico e a camada já fria de baixo. Essa interface é sempre o ponto mais fraco da peça. Na prática, uma peça de PLA pode ser de 30% a 50% mais fraca quando puxada perpendicularmente às camadas do que quando puxada ao longo delas. Em ABS e PETG, a diferença pode ser maior.

### O que isso significa na prática

Um gancho impresso em pé tem as camadas horizontais, e o esforço de puxar o gancho para baixo age exatamente na direção que separa as camadas — a direção fraca. O mesmo gancho deitado tem as camadas na vertical, e o esforço age ao longo das linhas de filamento — a direção forte. A diferença pode ser o gancho quebrar com 5 kg ou aguentar 15 kg. Só mudou a orientação.

A regra é simples: **o esforço principal deve agir ao longo das camadas, nunca atravessando elas**. Imagine a peça quebrando — ela vai quebrar entre duas camadas. Oriente a peça de forma que a linha de quebra não seja a linha do esforço.

### Como decidir a orientação

Antes de fatiar uma peça funcional, pergunte:

1. **De onde vem o esforço?** Um gancho é puxado para baixo; um suporte de prateleira, empurrado para baixo e para fora; uma dobradiça, torcida.
2. **Onde a peça pode quebrar?** Procure a seção mais fina, o "pescoço" da peça — é ali que ela vai falhar. Se a linha de quebra passa entre duas camadas, gire a peça.
3. **O que a orientação custa?** Girar a peça pode exigir suportes (Capítulo 6) ou piorar o acabamento de uma face visível. Em peças funcionais, a resistência geralmente vale mais que o acabamento.

### Casos típicos

- **Peças longas e finas (barras, hastes, alavancas):** imprima deitadas, com o comprimento na horizontal. Em pé, a peça é uma pilha de camadas finas esperando para ser partida ao meio.
- **Peças com furo para parafuso:** o furo deve ficar com o eixo na horizontal (o parafuso entra de lado), para que o esforço do parafuso não separe as camadas ao redor do furo. Furo vertical concentra o esforço entre camadas.
- **Peças que vão ser apertadas (porcas, braçadeiras):** a força de aperto comprime as camadas umas contra as outras — e compressão entre camadas é o esforço que a impressão 3D aguenta melhor. Peças de aperto funcionam bem em quase qualquer orientação.
- **Peças com dobradiça:** o eixo da dobradiça deve ficar paralelo às camadas, nunca perpendicular a elas. Com o pino na vertical, as camadas atravessam o pino — e ele parte no primeiro uso.

> **Na prática:** antes de imprimir uma peça funcional, segure o modelo na tela e pergunte: "se eu puxar aqui, onde ela quebra?" Se a resposta for "entre duas camadas", gire o modelo. Esse teste de cinco segundos vale mais que qualquer tabela de preenchimento.

[ILUSTRAÇÃO: mesmo gancho impresso em duas orientações — em pé, com as camadas horizontais atravessando o pescoço do gancho, e deitado, com as camadas na vertical — e uma seta indicando a direção do esforço em cada caso]

## 5.5 Como orientar peças com esforço mecânico

A regra da seção anterior aplicada aos quatro casos que mais aparecem no grupo Impressão 3D Brasil: parafusos, ganchos, dobradiças e flexão repetida. Em todos, o princípio é o mesmo — o esforço ao longo das camadas.

### Parafusos e furações

O furo concentra o esforço ao redor dele, e o parafuso, ao ser apertado, empurra as paredes do furo para fora.

- **Imprima o furo com o eixo na horizontal** sempre que possível. O esforço do parafuso age ao longo das camadas, e as paredes ao redor do furo trabalham em conjunto.
- **Deixe material ao redor do furo:** pelo menos em torno de 3 mm a 4 mm de material sólido — menos que isso, e o parafuso rasga a peça ao ser apertado. Se o modelo não tem essa espessura, aumente as paredes na região (seção 5.8) ou redesenhe o modelo.
- **Furos pequenos saem menores que o modelo.** Um furo de 3 mm pode sair com 2,7 mm a 2,8 mm, porque o filamento contrai e o bico arredonda as bordas. Modele o furo em torno de 0,2 mm a 0,3 mm maior que o parafuso — ou fure a peça depois, com uma broca.
- **Roscas impressas funcionam — com limites.** Acima de M8 imprimem bem e aguentam uso leve; M3 e M4 saem frágeis e com folga. Para uso sério, use inserto metálico (cilindro de latão com rosca interna, instalado a quente com ferro de solda): aceita parafuso de verdade, apertado e desapertado muitas vezes.

### Ganchos

Imprima o gancho **deitado**, com a abertura para cima e as camadas na vertical. O peso pendurado puxa ao longo das linhas de filamento, e o pescoço trabalha em tração ao longo da camada, não entre camadas. Use 4 a 5 paredes e 30% a 40% gyroid. Um gancho assim, em PLA, aguenta alguns quilos; o mesmo gancho em pé, com 2 paredes, quebra com menos de 1 kg. Se o gancho precisa ser impresso em pé (parte de uma peça maior que não pode ser girada), reforce o pescoço no modelo ou com um modificador (seção 5.8).

### Dobradiças

O pino é o ponto crítico.

- **O eixo do pino deve ficar paralelo às camadas.** Se o pino fica na horizontal, é uma pilha de discos empilhados — e parte no primeiro movimento. Gire a peça para que o pino fique na vertical, ou imprima o pino separado, deitado, e monte depois.
- **Deixe folga** entre o pino e o furo — em torno de 0,2 mm a 0,3 mm de cada lado — ou a dobradiça sai grudada e não gira.
- **Para uso frequente, prefira pino metálico.** Um pedaço de arame ou um parafuso no lugar do pino impresso dura muito mais.

### Peças que flexionam repetidamente (presilhas, travas, clips)

Presilhas e clips flexionam toda vez que são usados — e cada flexão abre um pouquinho a interface entre as camadas.

- **A direção da flexão deve ser paralela às camadas.** Uma presilha que flexiona para os lados deve ser impressa com as camadas na vertical, para que a flexão dobre as linhas de filamento em vez de separar as camadas.
- **Use material tenaz.** PLA é rígido e quebra com flexão repetida. PETG flexiona mais antes de quebrar e é a escolha usual para presilhas. TPU, quando a peça pode ser flexível, é ainda melhor.
- **Modele a presilha mais grossa na base e mais fina na ponta.** A flexão se concentra na base; é ali que precisa de material.

**Exemplo:** uma presilha de PETG, camada de 0,2 mm, 4 paredes, 25% gyroid, impressa com as camadas na vertical — a flexão dobra o filamento, não separa as camadas. A mesma presilha em PLA, impressa em pé, quebra na base depois de poucos usos.

## 5.6 Espessura mínima para peças funcionais

Uma peça funcional precisa de uma espessura mínima para ter onde colocar paredes e preenchimento. Abaixo dessa espessura, não há ajuste de fatiador que salve — o problema está no modelo.

A conta é simples: com bico de 0,4 mm, cada parede tem em torno de 0,42 mm. Uma parede de peça com 2 paredes de cada lado tem em torno de 1,7 mm de material sólido (0,84 mm de cada lado) e o resto é preenchimento.

| Parte da peça | Espessura mínima | Recomendado |
|---|---|---|
| Parede de peça decorativa | ~0,8 mm (2 linhas) | 1,2 mm |
| Parede de peça de uso diário | ~1,2 mm | 1,6–2,0 mm |
| Parede de peça funcional | ~2,0 mm | 2,4–3,2 mm |
| Base que recebe parafuso | ~3,0 mm | 4,0–5,0 mm |
| Pescoço de gancho ou presilha | ~3,0 mm | 4,0–6,0 mm |
| Pino de dobradiça | ~4,0 mm de diâmetro | 5,0–6,0 mm |

Se você modela suas próprias peças, desenhe já com essas espessuras — é mais fácil engrossar no modelo do que tentar compensar no fatiador. Se baixou um modelo com paredes finas demais, as opções são: escalar a peça, engrossar a parede na modelagem, ou aceitar que a peça é decorativa e não funcional.

> **Atenção:** espessura mínima não é espessura ideal. Uma parede de 2,0 mm aguenta uso funcional — mas uma parede de 3,2 mm aguenta o mesmo uso com uma margem de segurança muito maior, por um custo pequeno de filamento. Em peças funcionais, prefira sobrar a faltar.

## 5.7 Quando usar 100% de preenchimento — e quando é desperdício

Uma peça com 100% de preenchimento é, de fato, mais resistente que a mesma peça com 30% ou 50% — mas o ganho é pequeno comparado ao custo: 100% usa em torno de 3 a 5 vezes mais filamento que 20%, leva muito mais tempo, e o ganho de resistência fica em torno de 10% a 30%. Como vimos na seção 5.3, o que limita a resistência geralmente não é o miolo, e sim as paredes e a adesão entre camadas: uma peça maciça com 2 paredes continua quebrando na casca.

Segundo problema: peças com 100% **sofrem mais com empenamento e tensões internas**. Cada camada maciça contrai ao esfriar e puxa as camadas de baixo — com muito material, essa força empena a peça, levanta os cantos da mesa e pode até trincá-la depois de pronta. Peças grandes com 100% às vezes saem piores que as mesmas peças com 40%.

### Quando 100% vale a pena

- **Peças muito pequenas e muito solicitadas** — um conector, um encaixe de precisão — em que não há espaço físico para 4 ou 5 paredes, e o preenchimento é a única estrutura que cabe.
- **Peças que serão furadas ou rosqueadas depois:** a broca ou o macho precisa de material maciço onde vai passar — com preenchimento parcial, a ferramenta encontra vazios.
- **Peças que precisam de peso** (um peso de porta, um contrapeso): aqui o objetivo nem é resistência — é massa.
- **Peças que vão ser lixadas ou cortadas:** com preenchimento parcial, o lixamento pode abrir os vazios internos.

### Quando 100% é desperdício

- **Peças grandes:** o custo de filamento e tempo explode, e o ganho é mínimo. Uma peça grande com 40% de gyroid e 4 paredes é mais resistente, na prática, que a mesma peça com 100% e 2 paredes — e usa menos da metade do filamento.
- **Peças decorativas.** Não há esforço para resistir; 100% só gasta filamento.
- **Peças que quebram entre camadas:** se o modo de falha é a separação entre camadas, mais preenchimento não ajuda em nada — o que ajuda é a orientação (seção 5.4).

> **Regra prática:** antes de subir para 100%, pergunte: "o que vai falhar primeiro nesta peça — o miolo ou a casca?" Se a resposta for a casca (o que acontece na maioria dos casos), aumente as paredes e deixe o preenchimento em 30% a 40%. Só vá para 100% quando a resposta for claramente o miolo.

## 5.8 Reforços localizados: mais paredes só onde precisa

Nem toda a peça precisa da mesma resistência: um suporte de monitor precisa ser forte na base e no braço, mas a parte decorativa do meio pode ser leve. Imprimir a peça inteira com 5 paredes e 40% de preenchimento resolve a resistência — e desperdiça filamento e tempo nas partes que não precisam.

A solução são os **reforços localizados**: dizer ao fatiador que só uma parte da peça recebe mais paredes ou mais preenchimento.

### Modificadores (Modifier)

**O que é:** um volume — um cubo, um cilindro ou qualquer forma — que você coloca sobre a peça. Tudo o que estiver dentro desse volume usa configurações diferentes do resto.

**Como usar:**

1. Clique com o botão direito sobre o modelo e escolha *Add Modifier* (ou use o menu de modificadores na barra de ferramentas).
2. Escolha a forma — *Cube*, *Cylinder* ou outra — e posicione o volume sobre a região que precisa de reforço, ajustando o tamanho com as ferramentas de mover e escalar.
3. Com o modificador selecionado, mude os parâmetros dele: mais paredes (*Wall loops*), mais preenchimento (*Infill density*) ou outro padrão.
4. Fatie e confira na aba *Preview*: a região do modificador aparece com a estrutura reforçada, e o resto da peça, normal.

**Exemplo:** a base de um suporte que será parafusada — um modificador em forma de cubo cobrindo só a base, com 5 paredes e 40% de preenchimento, enquanto o resto fica com 3 paredes e 15%. Peça forte onde importa, leve onde não importa — e com um tempo de impressão bem menor que o da peça toda reforçada.

### Altura de camada e paredes por faixa de altura (Height range modifier)

Uma variação do mesmo conceito é o modificador por faixa de altura: em vez de um volume 3D, você define uma faixa de altura (por exemplo, de 0 mm a 10 mm) e aplica configurações diferentes só naquela faixa. É útil quando o reforço é uma camada horizontal da peça — a base, por exemplo, ou a região onde um furo atravessa a peça. A lógica é a mesma; muda só a forma de selecionar a região.

### Quando o reforço localizado não basta

Os modificadores resolvem a resistência local, mas não um projeto fraco. Se a peça quebra sempre no mesmo lugar mesmo com o reforço, o problema pode ser o projeto: a seção é fina demais, o esforço está na direção errada ou o material não é o adequado. A solução é redesenhar — engrossar a seção crítica, mudar a orientação ou adicionar um filete (um arredondamento) no canto onde a trinca começa. Um filete de 1 mm a 2 mm num canto interno distribui o esforço e pode dobrar a vida útil da peça.

[ILUSTRAÇÃO: captura da aba Preview mostrando um suporte com um modificador em forma de cubo sobre a base, com a região reforçada visível em cor diferente do resto da peça]

## 5.9 Exemplos comparativos: a mesma peça, três configurações

A mesma peça — um suporte de prateleira em L, com cerca de 80 mm de altura, impresso em PLA, bico de 0,4 mm e camada de 0,20 mm — em três configurações diferentes. Os números de tempo e peso são aproximados: o que importa é a ordem de grandeza e a direção das diferenças, não o valor exato, que varia com o modelo e a impressora.

### Configuração A — leve e rápida (padrão)

- **Paredes:** 2 · **Preenchimento:** 15% grid · **Topo/base:** 4/3
- **Orientação:** em pé, como o modelo veio
- **Tempo:** em torno de 1 h 30 min · **Peso:** em torno de 35 g
- **Comportamento:** aguenta livros leves e objetos decorativos. Flexiona com carga moderada e quebra com facilidade se puxado para fora — a casca fina e as camadas atravessando o braço do L são o ponto fraco.
- **Use para:** protótipo, teste de encaixe, prateleira decorativa com carga leve.

### Configuração B — uso diário (recomendada)

- **Paredes:** 4 · **Preenchimento:** 25% gyroid · **Topo/base:** 5/4
- **Orientação:** deitado, com o braço do L na horizontal
- **Tempo:** em torno de 2 h 15 min · **Peso:** em torno de 55 g
- **Comportamento:** aguenta livros e objetos de uso diário sem flexionar. A orientação deitada coloca o esforço ao longo das camadas, as 4 paredes dão rigidez ao braço e o gyroid distribui o esforço. É o melhor custo-benefício: em torno de 50% mais tempo que a configuração A, para uma resistência várias vezes maior.
- **Use para:** prateleira de uso real, suporte de objetos do dia a dia, peças funcionais em geral.

### Configuração C — máxima resistência (força bruta)

- **Paredes:** 5 · **Preenchimento:** 60% gyroid · **Topo/base:** 6/5
- **Orientação:** deitado, com o braço do L na horizontal
- **Tempo:** em torno de 3 h 30 min · **Peso:** em torno de 95 g
- **Comportamento:** aguenta cargas pesadas e impactos moderados. A diferença em relação à configuração B é real, mas modesta — em torno de 20% a 30% a mais de resistência, por mais que o dobro do tempo e quase o dobro do peso.
- **Use para:** peças que sustentam peso de verdade, suportes de equipamentos, peças de reposição sob carga.

### O que os três exemplos ensinam

- **A orientação vale mais que o preenchimento.** A diferença entre A e B vem tanto da orientação quanto das paredes — e a orientação não custou um minuto a mais.
- **O salto de A para B é maior que o salto de B para C.** Dobrar o preenchimento de 25% para 60% e subir uma parede dá um ganho pequeno, por um custo grande (a lei dos retornos decrescentes da seção 5.1, na prática).
- **A configuração certa depende do uso, não da peça.** O mesmo suporte, para três usos diferentes, pede três configurações diferentes. Pergunte sempre: o que essa peça vai aguentar, e por quanto tempo?

## 5.10 Checklist de resistência antes de imprimir

Antes de fatiar uma peça funcional, passe por esta lista:

- [ ] Qual é o esforço principal — e em que direção ele age?
- [ ] A orientação coloca o esforço ao longo das camadas, não atravessando elas?
- [ ] A peça tem paredes suficientes para o uso — 3 para uso diário, 4 ou mais para esforço real?
- [ ] O preenchimento combina com o uso — 15% decorativo, 20% a 30% uso diário, 40% a 60% funcional?
- [ ] O padrão de preenchimento é o certo — grid para o geral, gyroid para esforço em várias direções, lightning só para decorativo?
- [ ] As regiões críticas (furos, pescoços, bases) têm material suficiente ao redor — em torno de 3 mm a 4 mm no mínimo?
- [ ] Se só uma parte precisa de reforço, um modificador foi usado em vez de reforçar a peça inteira?
- [ ] A prévia na aba *Preview* foi conferida — paredes, furos e regiões de reforço?
- [ ] O material é o adequado para o esforço — PLA para peças rígidas e sem impacto, PETG para flexão e uso externo (Capítulo 7)?

Se todas as respostas forem "sim", fatie com confiança. Se alguma for "não", volte na seção correspondente — é mais barato que reimprimir uma peça quebrada.

## 5.11 Erros comuns (e como evitar)

**"Subi o preenchimento para 80% e a peça continua quebrando."**

O ponto fraco quase nunca é o miolo. Volte à sequência da seção 5.3: paredes primeiro, preenchimento depois, orientação sempre. Uma peça com 80% de preenchimento e 2 paredes quebra na casca — e a casca continua com 2 paredes.

**"Imprimi o gancho em pé porque era mais rápido, e ele quebrou."**

Em pé, o esforço atravessa as camadas — a direção fraca. Gire o modelo (seção 5.4): a orientação é grátis, e a resistência que ela dá não se compra com filamento.

**"A presilha quebrou na base depois de uma semana de uso."**

Flexão repetida é o pior esforço para a impressão 3D. Confira a orientação (a flexão deve ser paralela às camadas), o material (PLA quebra com flexão repetida; PETG aguenta mais) e o projeto (a base da presilha precisa ser mais grossa que a ponta).

**"O parafuso rasgou o furo ao apertar."**

Faltou material ao redor do furo (seção 5.5): menos de 3 mm a 4 mm não segura o aperto. Reforce a região com um modificador ou redesenhe o modelo — e considere um inserto metálico.

## 5.12 Glossário rápido do capítulo

- **Preenchimento (Infill / Sparse infill):** a estrutura interna da peça, definida em densidade (porcentagem) e padrão.
- **Densidade (Infill density):** a porcentagem do volume interno ocupada por material. Padrão: 15%.
- **Grid:** padrão de preenchimento em grade de linhas cruzadas. Rápido e forte em compressão vertical.
- **Gyroid:** padrão de curvas contínuas, resistente quase igual em todas as direções. O melhor para peças funcionais.
- **Honeycomb:** padrão de hexágonos (colmeia). Forte em compressão, lento de imprimir.
- **Lightning:** padrão que só sustenta o topo, com o mínimo de material. Só para peças decorativas.
- **Anisotropia:** a peça é mais forte ao longo das camadas e mais fraca entre elas.
- **Modificador (Modifier):** um volume colocado sobre a peça para aplicar configurações diferentes só naquela região.
- **Inserto metálico:** cilindro de latão com rosca interna, instalado a quente, para parafusos em peças impressas.
- **Filete:** arredondamento num canto interno, que distribui o esforço e evita trincas.

## 5.13 O que vem a seguir

Há peças que não podem ser impressas de uma vez: partes que ficam no ar e balanços que desafiam a gravidade. É disso que trata o **Capítulo 6**: suportes — quando usar, qual tipo escolher e como remover sem estragar a peça.

---

# Capítulo 6 — Suportes: normal, árvore e orgânico — quando usar cada um

> **Uma nota sobre os nomes:** neste capítulo, os menus, botões e abas do
> programa aparecem em inglês, exatamente como vêm no Bambu Studio
> (*Support*, *Tree*, *Normal*, *Organic*, *Speed* e assim por diante).
> Se o seu Bambu Studio estiver configurado em português, esses nomes
> podem aparecer traduzidos — a posição na tela e o funcionamento são os
> mesmos.

Toda peça impressa em 3D é construída camada por camada, de baixo para cima. O plástico derretido precisa de alguma coisa embaixo dele para se apoiar enquanto esfria. Quando uma parte da peça avança para o lado sem nada embaixo — um braço estendido, o teto de uma cavidade, a barriga de uma esfera — o filamento é depositado no ar: e filamento no ar cai, deforma ou vira uma bagunça de fios soltos.

É para isso que existem os suportes: estruturas temporárias, impressas junto com a peça, que sustentam essas partes durante a impressão e são removidas depois.

## 6.1 Por que suportes existem: o ângulo de balanço

Cada camada nova precisa estar apoiada em pelo menos parte da camada de baixo — como tijolos empilhados: cada tijolo pode avançar um pouquinho para o lado, mas se o avanço for grande demais, ele cai. Quando a parede da peça inclina para fora, cada camada avança um pouco em relação à anterior — e isso tem limite.

### A regra dos 45° (mais ou menos)

**A regra:** paredes inclinadas até cerca de 45° em relação à vertical costumam imprimir bem sem suporte, porque cada camada ainda se apoia em mais da metade da camada anterior. Acima disso, o balanço — em inglês, *overhang* — fica grande demais e o filamento começa a ceder.

**Na prática, o limite real varia entre 45° e 60°:**

- com camadas finas (em torno de 0,12 mm), cada avanço lateral é menor, então a peça aguenta inclinações maiores;
- o PLA esfria rápido e segura bem o balanço, enquanto o PETG fica mole por mais tempo e cede mais;
- ventilação forte ajuda o filamento a endurecer antes de ceder.

Ou seja: 45° não é uma lei da física, é uma referência segura. Entre 45° e 60°, vale testar com a sua impressora e o seu filamento — muita gente imprime paredes a 55° sem suporte nenhum e sem problema. Acima de 60°, quase sempre é preciso suporte, a não ser em balanços muito curtos.

### O que é um balanço, na prática

Nem todo avanço lateral é um problema. Há três situações bem diferentes:

- **Parede inclinada:** a superfície avança aos poucos, camada por camada. Até o limite do ângulo, imprime sem suporte.
- **Ponte (bridge):** o filamento atravessa um vão entre dois pontos de apoio, como uma ponte. Pontes curtas — até cerca de 10 a 20 mm, dependendo do material — imprimem bem sem suporte, porque o filamento é esticado entre os dois apoios e esfria no ar. Pontes longas caem no meio e precisam de suporte embaixo.
- **Ilha flutuante:** uma parte da peça que começa no ar, sem nenhuma ligação com o resto nas camadas de baixo. É o caso mais grave: sem suporte, o filamento é depositado sobre o nada e a impressão falha logo no começo. O teto de uma cavidade fechada, o queixo de uma miniatura, a ponta de um braço estendido — tudo isso é ilha flutuante.

O Bambu Studio detecta essas situações quando você ativa o suporte e mostra, na prévia, exatamente onde ele vai colocar material de apoio. Antes de imprimir, olhe as camadas na aba *Preview* e procure partes da peça flutuando sem nada embaixo.

> **Dica:** nem toda marca de suporte é defeito de configuração: uma superfície apoiada sobre suporte nunca fica tão lisa quanto uma superfície impressa sobre a mesa ou sobre a própria peça. Às vezes vale girar a peça para que a face mais visível fique para cima (sem suporte) e a face escondida fique para baixo (com suporte).

**Exemplo:** uma caixa de 60 × 60 × 40 mm, camada de 0,2 mm, com a tampa inclinada a 50° — imprime sem suporte, porque o avanço por camada é pequeno. A mesma caixa com uma saliência horizontal de 25 mm pede suporte: é uma ponte longa demais para se sustentar sozinha.

## 6.2 Suporte normal: o clássico, para bases planas

**O que é:** o suporte *Normal* — chamado de *Grid* em alguns fatiadores e identificado no Bambu Studio pela opção *Normal (auto)* ou *Normal (manual)* — é o tipo mais antigo e mais previsível. Ele constrói uma espécie de andaime: colunas verticais com um padrão interno em grade (*grid*) ou em linhas (*lines*), subindo da mesa (ou da própria peça) até a superfície que precisa de apoio.

### Quando usar

O suporte normal brilha quando a área a sustentar é grande e plana:

- o teto de uma caixa ou de um compartimento interno;
- a base plana de uma peça que foi girada e ficou flutuando;
- superfícies horizontais extensas que precisam de apoio uniforme;
- peças técnicas, onde a precisão do apoio importa mais que o acabamento — porque o suporte normal sustenta a superfície inteira, sem deixar pontos sem apoio.

Ele também é a escolha certa quando a peça é pesada ou alta: as colunas são retas e o padrão interno é denso e regular, então o suporte normal aguenta peso sem entortar — coisa que um suporte fino em árvore pode não conseguir.

### Prós

- **Apoio uniforme:** a grade cobre toda a área sustentada, então a superfície apoiada sai mais plana e regular.
- **Estabilidade:** colunas retas e padrão em grade aguentam peças altas e pesadas sem balançar durante a impressão.
- **Previsível:** o que você vê na prévia é o que vai sair.

### Contras

- **Marca na peça:** o suporte normal deixa a marca mais visível dos três tipos — a superfície apoiada fica rugosa, com o desenho da grade impresso nela.
- **Gasto de material e tempo:** ele preenche a área inteira com colunas e grade, então consome mais filamento que o suporte em árvore na maioria dos casos.
- **Remoção trabalhosa:** em áreas grandes, o suporte gruda em muitos pontos ao mesmo tempo, e o risco de arrancar um pedaço da peça junto é maior.

### O padrão da grade (Support pattern)

Para a maioria das peças, *Grid* com densidade moderada resolve. Mude para *Snug* quando o suporte estiver marcando áreas vizinhas à superfície apoiada, e para *Lines* quando a prioridade for remover o suporte com facilidade e a área não for muito grande.

[ILUSTRAÇÃO: captura da aba Preview mostrando o mesmo modelo fatiado com suporte Normal, com a grade visível embaixo de uma superfície plana, e a legenda indicando a área apoiada]

## 6.3 Suporte em árvore: menos material, remoção fácil

**O que é:** o suporte em árvore — *Tree* no Bambu Studio — ergue um tronco fino a partir da mesa (ou da peça) e vai ramificando até tocar a superfície a sustentar em poucos pontos, como os galhos de uma árvore. Em vez de um andaime que preenche toda a área, só o caminho do tronco até os pontos de contato.

### Quando é melhor que o normal

- **Peça orgânica ou arredondada** (miniaturas, bustos, estátuas, personagens): superfícies que não são planas, onde o suporte normal marcaria uma área enorme.
- **Apoio pontual** — um queixo, a ponta de um braço, a orelha de um animal: pontos pequenos que precisam de apoio, mas não de uma grade inteira embaixo.
- **Remoção fácil:** os galhos tocam a peça em poucos pontos, então o suporte costuma sair com um puxão, quase sem ferramenta.
- **Contornar a peça:** os galhos se curvam e passam por fora de partes já impressas, sem tocar nelas — algo que o suporte normal, sempre vertical, não faz.

Para a maioria das peças decorativas e miniaturas, o suporte em árvore é o ponto de partida. Para peças técnicas com bases planas grandes, o normal ainda ganha.

### Como ele economiza material

O suporte normal preenche o volume inteiro embaixo da área sustentada; o suporte em árvore preenche só o caminho do tronco até os pontos de contato. Em peças com balanços pequenos e espalhados, a diferença de filamento pode passar de 50% — e o tempo acompanha. Porém: se a área a sustentar for muito grande e plana, os galhos precisam se multiplicar tanto que a economia some — e a superfície apoiada fica com pontos sem apoio entre um galho e outro, deixando a face ondulada. Ele é ótimo para pontos, ruim para lajes.

### Prós e contras

**Prós:** menos filamento e impressão mais rápida na maioria das peças orgânicas; sai com muito mais facilidade (pontos de contato poucos e pequenos); deixa menos marca; contorna partes da peça sem encostar nelas.

**Contras:** sustenta mal superfícies planas e grandes (a face apoiada pode ficar ondulada entre os galhos); troncos muito altos e finos podem balançar ou vibrar; em peças pesadas, um único tronco pode não aguentar o peso e entortar — nesse caso, aumente a espessura do tronco ou volte ao suporte normal.

### Ajustes que importam no suporte em árvore

Dois ajustes fazem a maior diferença: o diâmetro do tronco (mais grosso = mais estável, mas gasta mais material) e o ângulo dos galhos (o padrão, em torno de 40° a 50°, funciona para a maioria dos casos). Para peças pequenas, o tronco padrão (em torno de 2 a 3 mm de diâmetro) costuma bastar; para peças altas, aumente um pouco.

> **Cuidado com tronco na peça:** por padrão, o suporte em árvore pode nascer sobre a própria peça, não só sobre a mesa — útil quando não há mesa embaixo do ponto de apoio, mas deixa marca onde o tronco nasceu. Se a peça tem uma face bonita que seria atingida, ative *Support on build plate only* e confira na prévia se todos os pontos continuam apoiados — se algum ficar sem apoio, é melhor aceitar o tronco na peça do que imprimir no ar.

## 6.4 Suporte orgânico: o árvore mais fino e preciso

**O que é:** o suporte *Organic* — também chamado de *Tree Slim* em outros fatiadores — é uma evolução do suporte em árvore: a mesma ideia (tronco que ramifica até os pontos de apoio), mas os galhos são mais finos, mais numerosos e se ramificam mais perto da superfície, tocando a peça em pontos ainda menores e mais distribuídos.

### Diferenças para o suporte em árvore

- **Pontos de contato menores:** onde o *Tree* toca com um galho de alguns milímetros, o *Organic* toca com pontas finas, quase como agulhas — a marca é menor e mais fácil de lixar.
- **Mais ramificações:** em vez de poucos galhos grossos, muitos galhinhos finos — o apoio se distribui por mais pontos e a face apoiada fica menos ondulada que no *Tree* comum.
- **Menos material ainda:** galhos finos significam menos filamento — em miniaturas, a economia em relação ao *Tree* aparece no tempo estimado.
- **Remoção ainda mais fácil:** os pontos de contato finos se rompem com pouca força — em muitos casos, o suporte orgânico sai com os dedos, sem ferramenta.

### Quando usar cada um

- **Normal:** base plana e grande, peça técnica, peso alto.
- **Tree:** peça orgânica de tamanho médio, pontos de apoio espaçados, quando você quer equilíbrio entre estabilidade e remoção fácil.
- **Organic:** miniaturas, detalhes pequenos, peças onde o acabamento da superfície apoiada é o mais importante e a remoção precisa ser a mais suave possível.

Na dúvida entre *Tree* e *Organic*, comece pelo *Organic* em peças pequenas e detalhadas (o padrão recomendado pela Bambu Lab para miniaturas) e use o *Tree* quando a peça for maior ou mais pesada e os galhos finos puderem não aguentar.

### Limites do orgânico

Galhos muito finos são frágeis: em peças altas, podem vibrar e até quebrar no meio da impressão — e o ponto que sustentavam fica sem apoio. Se isso acontecer, aumente a espessura dos galhos ou troque para o *Tree*. Segundo limite: ele não foi feito para superfícies planas grandes — como o *Tree*, deixa a face apoiada ondulada quando a área é extensa.

[ILUSTRAÇÃO: captura da aba Preview com o mesmo modelo fatiado três vezes lado a lado — suporte Normal, Tree e Organic — para comparar a quantidade de material e os pontos de contato]

**Exemplo:** uma miniatura de 80 mm de altura, camada de 0,2 mm, com queixo e braços no ar — use *Organic*: os galhos finos tocam só os pontos críticos e saem com os dedos. A mesma miniatura com 200 mm de altura pede *Tree*: os galhos finos do *Organic* vibrariam e poderiam quebrar no meio da impressão.

## 6.5 Distância Z e densidade: o equilíbrio entre sustentar e soltar

Dois ajustes decidem se a sua experiência vai ser "saiu com um puxão" ou "tive que lixar por meia hora": a distância Z do suporte (*Support Z distance*) e a densidade do suporte (*Support density*).

### Distância Z: o vão entre o suporte e a peça

**O que é:** o espaço vazio entre o topo do suporte e a primeira camada da peça que ele sustenta. Sem esse vão, o suporte grudaria totalmente na peça e viraria parte dela — impossível de remover sem cortar. Com ele, a camada da peça se apoia sobre o suporte sem se fundir.

- **Vão pequeno demais (em torno de 0,05 a 0,1 mm):** a peça gruda no suporte. A superfície apoiada fica mais lisa e mais bem sustentada, mas a remoção vira luta — e o risco de arrancar pedaços da peça junto é alto. Só vale quando o acabamento da face apoiada é crítico e você aceita trabalhar na remoção.
- **Vão padrão (em torno de 0,15 a 0,2 mm):** o equilíbrio usual: a camada da peça se apoia bem, com uma leve cedência, e o suporte sai com força moderada. É o ponto de partida para quase tudo.
- **Vão grande demais (em torno de 0,3 mm ou mais):** o suporte sai com muita facilidade — mas a camada da peça praticamente não tem apoio: ela cede no vão, fica flácida e a superfície apoiada sai ondulada, com fios soltos.

**Valor inicial:** em geral, a distância Z fica em torno de uma altura de camada (por exemplo, cerca de 0,2 mm quando se imprime com camada de 0,2 mm). Com camadas mais finas, o vão pode ser um pouco menor; com camadas grossas, um pouco maior.

> **Regra de bolso:** suporte saindo fácil demais e superfície feia → diminua a distância Z. Superfície bonita mas suporte que não sai nem com alicate → aumente a distância Z. Mude de 0,05 mm por vez — é um ajuste sensível.

### Densidade do suporte: quanto material de apoio

**O que é:** a densidade (*Support density*) é a porcentagem de preenchimento do suporte — quanto material existe dentro da estrutura de apoio.

- **Baixa (em torno de 10% a 15%):** menos material, menos tempo, remoção mais fácil. Para balanços leves e peças pequenas.
- **Média (em torno de 15% a 25%):** o padrão para a maioria das peças. Sustenta bem sem gastar material demais.
- **Alta (em torno de 30% ou mais):** apoio firme para superfícies pesadas ou planas, onde qualquer cedência aparece no acabamento. Custa mais material e mais tempo, e a remoção fica mais difícil.

Aumentar a densidade além de cerca de 25% raramente melhora o acabamento — o que melhora é a interface do suporte, assunto da próxima seção. Se a superfície apoiada está ruim, antes de subir a densidade, confira a distância Z e a interface.

**Exemplo:** suporte *Normal* sob o teto de uma caixa de 60 × 60 mm, camada de 0,2 mm, distância Z de 0,2 mm e densidade de 20% — sustenta o teto e sai com força moderada. Se o teto sair ondulado, não suba a densidade para 40%: diminua a distância Z para 0,15 mm e confira a interface (seção 6.6).

## 6.6 Interface do suporte: o que define a qualidade da superfície

**O que é:** a interface do suporte (*Support interface*) é o teto do suporte — as últimas camadas, imediatamente abaixo da peça, impressas com um padrão mais fechado e denso que o resto da estrutura. É ela — não a grade interna — que a peça realmente "sente" embaixo de si. Por isso, a interface é o ajuste que mais influencia a qualidade da superfície apoiada.

### Como funciona

Sem interface, a camada da peça é depositada sobre os vãos da grade — ela cede nos buracos e fica com o desenho da grade marcado. Com uma interface bem feita, a camada da peça encontra uma superfície quase contínua para se apoiar, e o acabamento melhora muito.

**Ajustes principais:**

- **Espessura da interface:** quantas camadas fechadas existem no topo do suporte. Em geral, entre 2 e 4 camadas (em torno de 0,4 a 0,8 mm de espessura total) já fazem diferença visível. Mais que isso, o ganho é pequeno e a remoção fica mais difícil.
- **Densidade da interface:** impressa com densidade alta — em torno de 80% a 100% — justamente para formar uma superfície quase sólida.

### O equilíbrio certo

Uma interface grossa e densa sustenta melhor e deixa a superfície mais lisa — mas gruda mais e é mais difícil de remover. Uma interface fina e aberta sai fácil — mas deixa a superfície ondulada.

**Ponto de partida (PLA):**

- interface com 2 a 3 camadas;
- densidade da interface em torno de 90% a 100%;
- distância Z em torno de 0,15 a 0,2 mm.

Face apoiada é a parte mais visível da peça? Aumente a interface para 3 ou 4 camadas e diminua a distância Z um pouco. Face escondida? Diminua a interface e aumente a distância Z — o suporte sai mais fácil e ninguém vai ver a diferença.

## 6.7 Suportes manuais: pintar onde precisa, bloquear onde não precisa

O suporte automático do Bambu Studio é bom, mas não sabe o que é importante na sua peça: ele coloca suporte em todo balanço acima do ângulo limite — inclusive onde o suporte vai marcar uma face bonita, ou onde um balanço pequeno imprimiria bem sem ajuda. É aí que entram os suportes manuais: você decide exatamente onde há suporte e onde não há.

### Support painting: pintar as áreas com suporte

**O que é:** a ferramenta de pintura de suporte (*Support painting*, na barra de ferramentas da aba *Prepare*, ícone de pincel) permite pintar diretamente sobre o modelo as regiões que devem ter suporte.

**Como usar:**

1. Selecione o modelo e clique na ferramenta de pintura de suporte.
2. Escolha o tamanho do pincel e pinte as áreas que precisam de apoio.
3. Nas configurações de suporte, escolha o tipo *Manual* (ou *Normal (manual)* / *Tree (manual)*) em vez de *Auto*.
4. Fatie e confira na prévia: o suporte aparece só onde você pintou.

**Quando usar:** quando o suporte automático está exagerando — colocando suporte dentro de um detalhe que imprimiria bem sozinho, ou marcando uma face visível que você prefere deixar com um pequeno defeito de balanço a ter marca de suporte. Também quando você conhece a peça: um balanço curto de 50° numa parede grossa imprime sem suporte, e pintar só os pontos realmente críticos economiza material e tempo.

### Support blocker: bloquear o suporte onde não precisa

**O que é:** o bloqueador de suporte (*Support blocker*) faz o contrário — você coloca um volume (um cubo, um cilindro ou uma esfera) sobre a região onde não quer suporte, e o fatiador ignora aquela área ao gerar os suportes.

**Como usar:**

1. Clique com o botão direito no modelo e escolha *Adicionar bloqueador de suporte* (ou a opção equivalente no menu).
2. Posicione e dimensione o volume sobre a área a proteger.
3. Fatie e confira na prévia: o suporte some de dentro do volume.

**Quando usar:** quando a área a proteger é grande e bem delimitada — por exemplo, a parte de dentro de uma peça onde o suporte ficaria preso para sempre e seria impossível remover. Também serve para proteger um detalhe delicado que o suporte automático insiste em tocar.

## 6.8 Material de suporte dedicado e interface solúvel

Até aqui, falamos de suporte feito com o mesmo filamento da peça. Mas há casos em que isso não basta — e é aí que entram os materiais de suporte dedicados.

### PLA para PETG (e vice-versa): o truque da não-aderência

- **O truque:** PLA e PETG quase não grudam um no outro: peça de PETG + interface de PLA (ou o contrário) = interface que se apoia na peça sem se fundir com ela.
- **Resultado:** superfície apoiada muito mais lisa, com distância Z praticamente zero (não há risco de grudar) e uma remoção que muitas vezes é só puxar o suporte com os dedos.
- **O que precisa:** impressora com troca de filamento (como o AMS) ou troca manual no meio da impressão.
- **Onde configurar:** no Bambu Studio, em *Support / raft interface* ou *Support interface filament* — PLA se a peça for PETG, PETG se a peça for PLA. O resto do suporte continua com o filamento da peça; só as camadas de interface usam o material diferente.
- **Quando vale a pena:** peças onde a face apoiada é visível e precisa ficar bonita — por exemplo, a parte de baixo de uma peça decorativa em PETG, ou um encaixe técnico em PLA cuja face apoiada precisa ficar lisa para encaixar direito.
- **Quando não vale:** peças simples, onde a face apoiada fica escondida, ou quando você não tem AMS — a troca manual de filamento no meio da impressão para poucas camadas de interface é trabalhosa e sujeita a erro.

### Interface solúvel: o suporte que some na água

- **O que é:** material de suporte solúvel — filamentos como PVA (solúvel em água) e BVOH (também solúvel em água), feitos para serem impressos como interface do suporte e depois dissolvidos.
- **Como funciona:** imprime-se a peça com a interface em PVA, depois mergulha-se a peça em água (morna, em torno de 40° a 50° C, acelera o processo) e o suporte se dissolve, deixando a superfície apoiada praticamente perfeita — sem marca, sem lixa, sem risco de quebrar a peça na remoção.
- **É a melhor qualidade de superfície apoiada que existe.** Também é a opção mais cara e mais trabalhosa: o filamento solúvel custa bem mais que PLA ou PETG; o PVA absorve umidade do ar muito rápido e precisa ser guardado seco; a dissolução leva de dezenas de minutos a algumas horas; e nem toda impressora com AMS aceita PVA sem ajustes, porque ele é mais frágil e pode quebrar no tubo.
- **Quando vale a pena:** peças complexas com cavidades internas onde o suporte ficaria preso para sempre, peças com muitos detalhes em que qualquer marca de suporte estragaria o resultado, ou peças técnicas com tolerâncias apertadas na face apoiada. Para o dia a dia, o truque PLA/PETG resolve a maioria dos casos com muito menos custo e trabalho.

> **Detalhe prático:** use o material diferente só nas camadas de interface — não no suporte inteiro — e evite combinar materiais com temperaturas muito distantes (como PLA com ABS) para essa função.

## 6.9 Como orientar a peça para precisar de menos suporte

O melhor suporte é o que você não precisa imprimir. Antes de mexer em qualquer ajuste de suporte, gaste dois minutos girando a peça na mesa: a orientação certa pode eliminar o suporte por completo — ou reduzir drasticamente a área que precisa dele.

### As três perguntas antes de fatiar

1. **Qual face vai ficar visível?** Essa face deve ficar para cima ou para o lado, sem suporte embaixo — faces apoiadas sobre suporte nunca ficam tão lisas quanto faces impressas no ar livre ou sobre a mesa.
2. **Qual é a maior face plana?** Colocar a maior face plana sobre a mesa dá aderência, estabilidade e elimina o suporte daquela área inteira. Uma peça deitada sobre a maior face quase sempre imprime melhor que a mesma peça em pé.
3. **Onde estão os balanços?** Gire a peça de modo que os balanços fiquem dentro do limite de 45° a 60°, ou que sumam. Um balanço de 70° numa orientação vira uma parede de 20° na outra — sem suporte nenhum.

### Exemplos que aparecem toda hora

- **Uma peça com um braço para o lado:** deitada, o braço vira uma ponte curta ou some; em pé, o braço precisa de suporte do início ao fim.
- **Uma tampa ou caixa aberta:** com a abertura para cima, o interior não precisa de suporte; com a abertura para baixo, o teto interno precisa de suporte em toda a área.
- **Uma miniatura em pé:** o queixo, o nariz e os braços precisam de suporte; deitada de costas, quase tudo some — mas as costas ficam com marca de suporte. Se a miniatura vai ficar exposta de frente, deitar de costas é a escolha certa.

### Dividir a peça em partes

Quando nenhuma orientação resolve — porque a peça tem balanços para todos os lados — considere dividir o modelo em duas ou mais partes, imprimir cada uma na sua melhor orientação e colar depois. Muitos modelos já vêm divididos pelos próprios autores, justamente por isso. A cola para PLA (cianoacrilato, a famosa supercola) faz uniões fortes, e a linha da junção pode ser lixada e disfarçada.

> **Cuidado com a resistência:** uma peça impressa em pé é mais fraca na direção das camadas — ela quebra mais fácil entre uma camada e outra. Se a peça vai sofrer esforço (um gancho, um suporte de peso, uma peça funcional), a orientação também precisa levar em conta a direção do esforço: as camadas devem ficar perpendiculares à força, não paralelas a ela. "Menos suporte" e "mais resistente" nem sempre apontam para a mesma orientação — e a resistência vem primeiro quando a peça é funcional.

## 6.10 Remoção e acabamento depois de tirar o suporte

O suporte saiu — e agora? A remoção é metade do trabalho: feita com pressa ou com a ferramenta errada, ela estraga uma impressão que estava perfeita. Feita com calma, deixa no máximo uma marquinha que some com um pouco de lixa.

### Remoção passo a passo

1. **Espere a peça esfriar.** Suporte removido com a peça ainda quente é mais difícil de soltar com limpeza, porque o plástico ainda está mole e deforma. Espere a mesa esfriar até a peça soltar sozinha.
2. **Comece pelas bordas.** Procure a ponta do suporte mais afastada da peça e puxe devagar, em direção à peça, não para longe dela. Puxar para longe arranca lascas; puxar em direção à peça descola a interface aos poucos.
3. **Use as mãos primeiro.** Suporte em árvore e orgânico, com distância Z adequada, costumam sair com os dedos. Só passe para as ferramentas quando as mãos não resolverem.
4. **Alicate de bico fino** para puxar pedaços teimosos em cantos apertados — segure o suporte, não a peça, e torça devagar em vez de puxar com força.
5. **Espátula ou estilete** para descolar a interface que ficou grudada na superfície: enfie a lâmina rente à peça, paralela à superfície, e faça movimentos curtos. Nunca empurre a lâmina em direção aos dedos.
6. **Suporte preso em cavidade:** quebre-o em pedaços com o alicate e tire pedaço por pedaço. Na próxima vez, considere o suporte solúvel ou dividir a peça (seções 6.8 e 6.9).

### Acabamento da superfície apoiada

Depois de remover o suporte, a superfície apoiada quase sempre tem alguma marca: pontinhos onde os galhos tocaram, uma leve rugosidade onde estava a interface, ou uma linha onde a grade encostou. O acabamento segue esta ordem, do mais suave para o mais agressivo:

- **Lixa fina (em torno de 220 a 400):** resolve a maioria das marcas leves. Lixe com movimentos circulares e pouca pressão, e limpe o pó com um pano seco.
- **Lixa mais grossa (em torno de 120 a 180):** só para marcas profundas ou restos de interface grudados. Depois, volte para a lixa fina para uniformizar.
- **Estilete ou lâmina:** para aparar rebarbas e pontinhos altos antes de lixar — raspe de leve, sempre afastando a lâmina de você.
- **Massa de acabamento:** para peças que vão ser pintadas, uma camada fina de massa para modelagem cobre as marcas restantes. Lixe depois de seca.

> **Não lixe PLA com a peça quente:** o atrito da lixa esquenta o plástico e ele amolece, grudando na lixa e piorando o acabamento. Lixe devagar, com pausas — e se a lixa começar a grudar, pare e deixe a peça esfriar.

### O que fazer quando a remoção danificou a peça

Acontece com todo mundo: um pedaço da peça sai junto com o suporte, ou a superfície fica com um buraco. Lascas pequenas se resolvem com cola de cianoacrilato — cole o pedaço de volta, lixe a junção e, se for pintar, a marca some. Buracos podem ser preenchidos com massa de acabamento, lixada depois de seca. Se a peça rachou de forma estrutural, imprima de novo com distância Z maior ou com material de interface diferente — forçar uma peça rachada a funcionar é pedir para ela quebrar no uso.

**Exemplo:** uma peça com suporte *Organic* e distância Z de 0,2 mm, camada de 0,2 mm — o suporte sai com os dedos e sobram só pontinhos de contato. Lixa 220 em movimentos circulares resolve em poucos minutos. Se sobrar um pedaço de interface grudado, passe a espátula rente à superfície antes de lixar.

## 6.11 Checklist de suportes

Antes de enviar a impressão, passe por esta lista:

- [ ] Olhei a prévia camada por camada e confirmei onde vai ter suporte — e onde não vai.
- [ ] A orientação da peça é a melhor possível? A face visível está livre de suporte?
- [ ] O tipo de suporte combina com a peça: *Normal* para base plana e grande, *Tree* para peça orgânica média, *Organic* para miniatura e detalhe.
- [ ] A distância Z está no ponto de partida (em torno de 0,15 a 0,2 mm) — ou ajustada com base no último teste.
- [ ] A interface tem 2 a 3 camadas, com densidade alta.
- [ ] Se a face apoiada é visível e crítica, considerei interface de material diferente (PLA para PETG ou vice-versa).
- [ ] Bloqueei ou pintei manualmente as áreas que o automático tratou errado.
- [ ] O suporte nasce só da mesa, se a peça tem face bonita que o tronco marcaria — e conferi que nenhum ponto ficou sem apoio.

## 6.12 Erros comuns (e como evitar)

**"O suporte não sai nem com alicate."**

Distância Z pequena demais ou interface grossa demais: aumente a distância Z em 0,05 mm e diminua a interface para 2 camadas. Se persistir, troque a interface para material diferente (seção 6.8).

**"O suporte sai fácil, mas a superfície apoiada fica horrível."**

Distância Z grande demais ou interface fina demais: diminua a distância Z e aumente a interface para 3 ou 4 camadas. Confira também a densidade do suporte: abaixo de 10%, a interface pode não ter apoio suficiente por baixo.

**"O suporte em árvore quebrou no meio da impressão."**

Tronco fino demais para a altura, ou peça alta demais para galhos finos: aumente a espessura do tronco, ou troque para *Tree* comum se estava usando *Organic*, ou para *Normal* se a peça for pesada.

**"O suporte nasceu no meio da peça e marcou uma face bonita."**

Ative os suportes só a partir da mesa (*Support on build plate only*) e confira na prévia se todos os pontos críticos continuam apoiados. Se algum ficar sem apoio, pinte suporte manual só naquele ponto.

**"Imprimi sem suporte e a peça falhou no balanço."**

O ângulo estava acima do limite do seu material e da sua altura de camada: ative o suporte automático e olhe a prévia — ou gire a peça para uma orientação com balanços menores (seção 6.9).

## 6.13 Glossário rápido do capítulo

- **Suporte:** estrutura temporária que sustenta partes da peça durante a impressão; é removida depois.
- **Balanço (overhang):** parte da peça que avança para o lado sem apoio embaixo; acima de certo ângulo, precisa de suporte.
- **Ponte (bridge):** trecho de filamento esticado entre dois pontos de apoio, sem suporte embaixo.
- **Suporte normal:** suporte em forma de andaime, com colunas e grade; melhor para bases planas e grandes.
- **Suporte em árvore (Tree):** suporte com tronco e galhos que tocam a peça em poucos pontos; melhor para peças orgânicas.
- **Suporte orgânico (Organic):** versão mais fina e ramificada do suporte em árvore, com pontos de contato menores.
- **Distância Z (Support Z distance):** o vão entre o topo do suporte e a peça; decide se o suporte gruda ou solta fácil.
- **Interface do suporte (Support interface):** as camadas densas no topo do suporte, logo abaixo da peça; definem a qualidade da superfície apoiada.
- **Support painting:** ferramenta para pintar sobre o modelo as áreas que devem ter suporte.
- **Support blocker:** volume que impede a geração de suporte dentro dele.
- **AMS:** o sistema da Bambu Lab que troca filamentos automaticamente durante a impressão.

## 6.14 O que vem a seguir

Você já sabe quando o suporte é necessário, como escolher entre *Normal*, *Tree* e *Organic*, e como ajustar distância Z, densidade e interface para equilibrar sustentação e remoção. No **Capítulo 7**, velocidade e aceleração: onde dá para ganhar tempo sem perder qualidade — e por que dobrar a velocidade quase nunca corta o tempo da impressão pela metade.
