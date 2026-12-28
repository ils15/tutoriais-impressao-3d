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
