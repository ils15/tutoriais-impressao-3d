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
