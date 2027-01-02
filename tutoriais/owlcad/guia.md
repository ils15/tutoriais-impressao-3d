---
title: "OwlCAD — Guia Completo"
subtitle: "CAD paramétrico no navegador, gratuito, para impressão 3D"
lang: pt-BR
date: 2027-01-02
---

---

# Sobre este guia

Este guia é gratuito, sob a licença CC BY-NC-SA 4.0.

Você pode baixar, ler, imprimir e compartilhar de graça, desde que dê os créditos e não use para fins comerciais.

Não pode vender este guia, nem incluí-lo em curso, apostila ou material pago, nem remover os créditos e a licença. Pode adaptar, desde que mantenha a mesma licença.

Baixe sempre a versão atualizada no link oficial: github.com/ils15/tutoriais-impressao-3d

Encontrou alguém vendendo? Denuncie abrindo uma issue no repositório: github.com/ils15/tutoriais-impressao-3d/issues

## Versão coberta e projetos de referência

**Versão coberta: OwlCAD beta, acessado em 2 de janeiro de 2027, em owlcad.com/app.** O OwlCAD não mostra número de versão em lugar nenhum — nem na página inicial, nem no editor, nem em "What's new". O que existe é o selo **BETA** ao lado do logotipo e um painel de novidades datado por semana ("Week of December 28, 2026", "Week of December 14, 2026"). Por isso este guia não cita versão numerada: ele cita a **data de acesso** e o que a interface mostrava nesse dia. Tudo o que está aqui foi visto, clicado e fotografado no editor rodando no navegador, em 2 de janeiro de 2027. Se você está lendo meses depois, os conceitos continuam valendo — sketches, extrusão, timeline, roscas, engrenagens, verificação de impressão, exportação — mas os nomes de menu, a posição dos botões e alguns valores padrão podem diferir. O OwlCAD é um beta jovem, de uma única empresa (Spare Matter Corp), lançado por volta de setembro de 2026, e muda rápido: o próprio painel de novidades registra mudanças semanais.

O OwlCAD é gratuito para modelar, importar e exportar — sem login, sem instalação, sem assinatura. O único recurso pago é a **IA** (OwlCAD Pro, US$ 12 por mês), que gera e edita modelos por texto e dá acesso a um servidor MCP para agentes de IA. Tudo o que este guia usa — sólidos, sketches, extrusão, revolução, roscas, engrenagens, fixadores, montagens, verificação de impressão, exportação de STL e 3MF — é gratuito e funciona sem conta.

**Como saber se você está no mesmo OwlCAD deste guia:** abra owlcad.com/app. A barra superior mostra o logotipo "OwlCAD BETA", o menu **File**, o nome do documento e os botões **Share** e **Sign in**. O painel esquerdo começa com **SHAPES** e o painel direito com **3D PRINT**. Se a sua tela for essa, você está no lugar certo — mesmo que um botão tenha mudado de lugar desde janeiro de 2027.

**Projetos de referência: quatro peças reais e imprimíveis, construídas ao longo dos capítulos.** Não há peça de exemplo decorativa neste guia: cada capítulo constrói uma parte de um projeto que você pode imprimir no fim. O fio condutor é o seguinte:

- **O cubo de calibração de 20 mm** (Capítulos 3 e 13) — a primeira peça de qualquer pessoa que modela para impressão 3D. Um cubo de 20 × 20 × 20 mm, 12 triângulos, centrado na origem e apoiado em Z = 0. Serve para calibrar a impressora e para aprender o ciclo completo: abrir o editor, colocar um sólido, ajustar as medidas, exportar. É também a peça que prova, de ponta a ponta, que a exportação funciona — o arquivo gerado foi lido de volta e conferido triângulo a triângulo.
- **O suporte em L** (Capítulos 4, 5, 6, 7, 8 e 13) — a peça funcional do guia. Base de 60 × 40 × 5 mm, parede de 62,17 × 5 × 25 mm, dois furos M3 com escareado (counterbore Ø 5,9 mm). Medidas finais conferidas na verificação de impressão e no arquivo 3MF exportado: 62,17 × 40 × 30 mm, volume de 19,45 cm³, 424 triângulos. É aqui que aparecem o sketch cotado, a extrusão sobre uma face, o furo de parafuso, a união, a subtração e a timeline — e os números reais da verificação, incluindo a surpresa da altura da extrusão, que é absoluta, e a da exportação STL, que travou duas vezes nesta máquina.
- **O vaso** (Capítulo 9) — um perfil girado 360° em torno de um eixo: 62 × 62 × 80 mm, 880 triângulos, oco, com borda. É a demonstração do Revolve, a ferramenta que transforma um desenho 2D em peça redonda sem um único cubo — e a prova de que modelar no OwlCAD é, muitas vezes, desenhar um perfil e girar.
- **A engrenagem e a rosca** (Capítulo 10) — uma engrenagem reta de 20 dentes (módulo 2, Ø primitivo 40 mm, 44 × 44 × 6 mm) e uma rosca M3 externa de 16 mm de comprimento. É o projeto que mostra que o OwlCAD não é só "caixa e cilindro": ele gera geometria de mecanismo — dentes involutos, filetes de rosca ISO — a partir de parâmetros.

Todos os valores — medidas, volumes, contagens de triângulos, resultados das verificações — foram conferidos no programa e estão registrados nos capítulos. Nenhum número deste guia foi inventado: quando um valor aparece, ele foi lido na tela do OwlCAD em 2 de janeiro de 2027 ou no arquivo que o programa gerou. Quando algo não pôde ser confirmado naquela máquina, o guia diz isso com todas as letras — é o caso da exportação STL do suporte em L e da importação de um STL pelo seletor de arquivo.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem nunca modelou em CAD paramétrico. Os Capítulos 1 e 2 situam você no programa e na interface. O Capítulo 3 constrói o cubo e ensina o ciclo de trabalho do OwlCAD: colocar um sólido, ajustar, exportar. Os Capítulos 4 e 5 ensinam o sketch e a extrusão — o vocabulário inteiro da modelagem paramétrica. O Capítulo 6 abre os fixadores. O Capítulo 7 ensina a combinar sólidos. O Capítulo 8 explica a timeline, o recurso que mais assusta quem vem de outros CADs e o que mais salva quem erra. Os Capítulos 9 e 10 tratam da revolução e dos mecanismos. O Capítulo 11 mostra os geradores, a biblioteca e os templates. O Capítulo 12 reúne os doze problemas mais comuns, com a causa e a correção. O Capítulo 13 fecha com montagens, verificação de impressão e exportação — o caminho do modelo até o fatiador. O Apêndice A explica os parâmetros um a um, para consulta rápida. O Apêndice B é a referência rápida de atalhos e menus. O Apêndice C é a ponte entre o modelo e a impressão.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

**Como consultar depois de ler:** o guia foi escrito para ser lido uma vez e consultado muitas. O Capítulo 12 é a consulta de problemas (procure o sintoma). O Apêndice A é a consulta de parâmetros (procure o ajuste). O Apêndice B é a consulta de atalhos (procure a tecla). O Apêndice C é a consulta de impressão (procure a decisão do fatiador). E o Glossário, no fim, é a consulta de termos (procure a palavra). Se você lembrar onde procurar, não precisa lembrar o conteúdo — e é para isso que os apêndices existem: para que o guia continue útil depois que a leitura termina.

> **Dica:** o OwlCAD roda inteiro no navegador — não há nada para instalar, nem no Windows, nem no Linux, nem no Mac. Isso tem uma consequência prática que nenhum outro guia desta série tem: o "programa" deste guia é um endereço web. Se o endereço mudar, se o serviço sair do ar ou se a empresa fechar, o guia perde o objeto. É por isso que o Capítulo 1 dedica uma seção inteira às ressalvas — beta jovem, empresa única, trabalho sem login que vive só no navegador — e que o Capítulo 13 ensina a guardar o modelo fora do navegador (arquivo `.owkcad`, STL e 3MF) desde o primeiro dia.

---

## Como usar este guia

Este guia foi feito para ser lido em ordem, mas também para ser consultado. Os capítulos 1 a 3 apresentam o programa e o primeiro modelo; os capítulos 4 a 8 ensinam o fluxo paramétrico — sketch, extrude, fixador, combine, timeline; os capítulos 9 e 10 ensinam as formas redondas e os mecanismos; o capítulo 11 ensina os geradores e a biblioteca; o capítulo 12 resolve os problemas; o capítulo 13 fecha o ciclo — montagem, verificação, exportação.

Se você já modela em outro CAD, leia os capítulos 1, 2 e 5 — o que muda no OwlCAD é a altura absoluta do extrude, o dimensionamento por dois pontos e o comportamento da timeline. Se você nunca modelou, faça os projetos na ordem: o cubo, o suporte em L, o vaso, a engrenagem. Cada projeto usa o anterior e acrescenta uma ferramenta.

O **Apêndice A** é o dicionário de parâmetros — consulte quando um campo não fizer sentido. O **Apêndice B** é a referência rápida — atalhos, menus e formatos numa página. O **Apêndice C** é a ponte para o fatiador — o que fazer com o arquivo depois de exportar. E o **Glossário** define cada termo técnico usado no texto, na ordem alfabética.

Os projetos de referência deste guia são quatro: o **cubo de 20 mm** (Capítulo 3), o **suporte em L** (Capítulos 4 a 8 e 13), o **vaso** (Capítulo 9) e a **engrenagem com rosca** (Capítulo 10). Os números deles — medidas, triângulos, volumes — foram lidos na tela ou no arquivo gerado, e estão no texto. Quando um número não foi confirmado, o texto diz que não foi confirmado.


# Capítulo 1 — Começando

## 1.1 O que é o OwlCAD

O OwlCAD é um programa de CAD paramétrico que roda no navegador. Você abre um endereço, e o editor inteiro — sólidos, sketches, timeline, verificação de impressão — carrega na aba. Não há instalador, não há versão para baixar, não há conta obrigatória: o botão **Sign in** existe, mas é opcional, e o editor abre e modela sem ele.

A palavra importante da frase anterior é **paramétrico**. No OwlCAD você não empurra vértices com o mouse até a peça "ficar parecida" com o que você quer. Você define medidas — 60 mm de largura, 40 mm de profundidade, 5 mm de altura — e o modelo obedece a essas medidas. Se você mudar a largura de 60 para 80 mm depois, a peça inteira se reconstrói com 80 mm, e tudo o que dependia dela (a parede, os furos, a verificação de impressão) acompanha. É essa ideia — *a medida manda, a geometria obedece* — que separa um CAD paramétrico de um modelador de malha, e é ela que este guia ensina do começo ao fim.

O OwlCAD é feito para quem imprime em 3D. Isso não é marketing: é arquitetura. Os sólidos prontos têm nomes de peça de impressora (parafuso, porca, engrenagem, rosca, suporte). O painel de verificação de impressão fala a língua do fatiador (overhang, parede mínima, volume, massa de filamento). A exportação oferece STL, 3MF e até projeto do Bambu Studio. E os geradores — engrenagem, rosca, caixa, jarra com rosca, suporte de placa — são peças que existem porque alguém precisou imprimir.

O serviço é da **Spare Matter Corp** e está em **beta** desde aproximadamente setembro de 2026. Beta, aqui, não é um rótulo decorativo: o programa muda toda semana (o painel "What's new" registra as novidades por semana), alguns fluxos ainda têm arestas — este guia encontrou duas, a exportação STL que trava e a cota por clique em linha que não abre — e a empresa é uma só. Nada disso impede o uso; tudo isso pede um hábito que o guia repete várias vezes: **guarde o modelo fora do navegador**.

## 1.2 O que é grátis e o que é Pro

A página inicial do OwlCAD resume a oferta numa frase: "Free browser-based parametric CAD for 3D printing" — CAD paramétrico gratuito no navegador para impressão 3D. Abaixo dela, quatro promessas: "Free to use", "Private by default", "Runs in your browser", "Start without an account". O preço listado na página é 0 USD.

Na prática, testado em 2 de janeiro de 2027:

| Recurso | Grátis? | Observação |
|---|---|---|
| Modelar (sólidos, sketches, extrusão, revolução) | Sim | Sem login |
| Timeline, variáveis, fórmulas | Sim | Sem login |
| Fixadores, roscas, engrenagens, geradores | Sim | Sem login |
| Biblioteca de peças e templates | Sim | Sem login |
| Verificação de impressão | Sim | Sem login |
| Exportar STL, 3MF, OBJ, GLB, STEP, SVG, DXF | Sim | Sem login |
| Importar (STL, 3MF, OBJ, STEP, etc.) | Sim | Sem login |
| Montagens, mates, datums, vista explodida | Sim | Sem login |
| Salvar na nuvem e compartilhar por link | Não | Exige conta gratuita |
| Guardar formas próprias ("My Shapes") | Não | Exige conta |
| IA — gerar e editar por texto, créditos | Não | OwlCAD Pro, US$ 12/mês |
| Servidor MCP para agentes de IA | Não | OwlCAD Pro |

O painel de IA deixa isso explícito: "AI is a Pro feature. Create a free account to get started, then upgrade to Pro to generate and edit models with AI." — a IA é um recurso Pro; crie uma conta gratuita para começar e depois faça upgrade para o Pro para gerar e editar modelos com IA. A geração por IA usa Claude Opus 5.6 com créditos (o Opus 5.5 continua disponível com a sua própria chave de API, segundo o painel de novidades). Nada neste guia usa a IA — e nada neste guia pede que você assine nada.

> **Atenção:** "grátis" aqui significa *sem pagar*, não *sem custo*. O custo do OwlCAD gratuito é a sua atenção ao backup: sem login, o trabalho vive só no navegador desta máquina. A seção 1.4 explica o que isso significa na prática e como se proteger.

## 1.3 Abrir o editor

O endereço é **owlcad.com/app**. Na primeira visita, o editor abre com um tour de boas-vindas de seis passos e uma barra de consentimento de telemetria (PostHog, com os botões Decline e Accept). Feche os dois e você está no editor. Não há tela de login obrigatória, não há escolha de plano, não há "crie sua conta para continuar".

Se o seu navegador não tem aceleração de hardware — é o caso de máquinas virtuais e de muitos computadores com driver de vídeo genérico — aparece um aviso na parte inferior da tela: "Your browser is drawing the 3D view without your graphics card, so the editor will feel slow. Turn on hardware acceleration in your browser's settings (or update your graphics driver), then restart the browser." O editor funciona mesmo assim, com WebGL2 por software (SwiftShader), mas tudo fica mais lento: a exportação STL do cubo de 20 mm levou mais de 80 segundos na primeira tentativa, e a do suporte em L não terminou. Não é um defeito do seu modelo — é o preço de desenhar 3D sem placa de vídeo. Num computador comum, com aceleração ligada, esses tempos caem muito.

![O editor do OwlCAD ao abrir, com o painel SHAPES à esquerda, a cena vazia no centro e o painel 3D PRINT à direita.](imagens/cap-01-01.png)

A primeira tela já mostra a estrutura inteira do programa: à esquerda, o painel **SHAPES** com os sólidos; no centro, a cena (a grade infinita, ou a mesa da impressora, se você escolheu uma); à direita, o painel **3D PRINT**; embaixo, a **TIMELINE**. O Capítulo 2 destrincha cada pedaço.

## 1.4 As três ressalvas — leia antes de modelar

Este guia foi escrito por quem usou o programa, não por quem leu o site dele. Três ressalvas apareceram no uso real e merecem estar no Capítulo 1, não num rodapé.

**Primeira: é um beta jovem, de uma única empresa.** O OwlCAD nasceu por volta de setembro de 2026. Em janeiro de 2027 ele já fazia muita coisa — e fazia bem — mas a história do software está cheia de betas bons que sumiram. Não construa o seu fluxo de trabalho em cima de um único serviço sem saída: exporte os modelos em STL e 3MF, guarde o arquivo `.owlcad` do projeto, e trate o OwlCAD como uma ferramenta, não como um arquivo.

**Segunda: sem login, o trabalho vive só no navegador.** O editor salva automaticamente no navegador (autosave local), e o documento reaparece quando você volta ao mesmo endereço, no mesmo navegador, na mesma máquina — foi assim que o suporte em L sobreviveu a uma troca de máquina virtual no meio deste guia. Mas se você limpar os dados do navegador, trocar de máquina ou trocar de navegador, o trabalho some. O próprio programa avisa: ao criar um projeto novo, ele pergunta "Save your work?" e explica — "Create a free account to keep your projects safe and reach them from any device. A guest session is tied to this browser — clear its data or switch devices and you lose access to your work." (Crie uma conta gratuita para manter seus projetos seguros e alcançá-los de qualquer dispositivo. Uma sessão de convidado está presa a este navegador — limpe os dados dele ou troque de dispositivo e você perde o acesso ao seu trabalho.) A conta é gratuita; o guia não pede que você crie uma, mas registra que a opção existe e para que serve.

**Terceira: o editor é lento sem aceleração de hardware.** Com WebGL2 por software, cada operação 3D custa segundos, e a exportação STL de um modelo com operações booleanas pode travar — travou duas vezes durante este guia, com o toast "Exporting STL…" parado por mais de seis minutos e o botão Cancel sem efeito. A exportação 3MF, no mesmo modelo, terminou em segundos. O Capítulo 13 conta essa história completa, com os números e a saída.

> **Na prática:** antes de modelar qualquer coisa séria, faça o teste do cubo do Capítulo 3 e exporte-o em STL e em 3MF. Se os dois arquivos saírem e abrirem no seu fatiador, o seu fluxo está provado. Se um deles travar, você já sabe qual formato usar — e já sabe que o problema é da máquina, não do modelo.

## 1.5 Criar o primeiro projeto

No menu **File**, o item **New** abre o diálogo "Save your work?" — o aviso da seção anterior. O botão **Continue as guest** segue sem conta. Depois vem o diálogo **New project**, com dois campos: **NAME** e **PRINTER**.

![O diálogo "New project", com o nome do projeto e a escolha da impressora.](imagens/cap-01-02.png)

O campo PRINTER "sizes the build plate and grid" — dimensiona a mesa e a grade. A lista de marcas é: Elegoo, eufyMake (AnkerMake), Flashforge, Generic, LulzBot, MakerBot, Prusa, QIDI, Raise3D, Snapmaker, Sovol, UltiMaker, Voron, Custom… e **None (infinite workspace)** — nenhuma, espaço infinito. "Pick None for an unbounded workspace." — escolha Nenhuma para um espaço sem limites. Com None, não há mesa: a grade continua infinita e as verificações de encaixe ficam desligadas.

![A lista de marcas de impressora do diálogo de novo projeto.](imagens/cap-01-03.png)

Dois detalhes que valem nota. Primeiro: **não há Bambu na lista de marcas** — a Bambu aparece só na exportação (projeto do Bambu Studio). Segundo: o modelo padrão da Prusa é o **CORE One / CORE One+ — 250 × 220 × 270 mm**. Os projetos deste guia usam a Prusa CORE One, porque é ela que alimenta o painel de verificação de impressão com um volume real.

Depois de criar o projeto, aparece o diálogo **Start with a shape** — "Drop one on the plate — or bring in your own model" (solte uma na mesa — ou traga o seu próprio modelo). As opções são Box, Cylinder, Sphere, Cone e Sketch, com os links Tutorial, Templates, Open, Import, Library e Describe embaixo. Feche-o com o X se quiser começar do zero: o Capítulo 3 começa exatamente aí.

---

## 1.5 Um pouco de contexto: de onde veio o OwlCAD

O OwlCAD é um produto da **Spare Matter Corp** — uma empresa pequena, com um produto jovem. O beta foi lançado por volta de setembro de 2026, e o editor ainda muda toda semana: o painel de novidades ("What's new") deste guia, da semana de 28 de dezembro de 2026, lista dezenas de recursos que chegaram no mês anterior — texto no sketch, importação de DXF/SVG, AutoConstrain, exportação Bambu, perfis de impressora com calibração, quatro fidgets novos.

Isso tem dois lados. O lado bom: o programa evolui rápido e escuta os usuários — os recursos chegam porque alguém pediu. O lado que exige cuidado: a interface muda, um botão pode trocar de lugar, e um recurso que existe hoje pode se comportar diferente amanhã. Este guia registra o que foi visto em 2 de janeiro de 2027, com a data de acesso — e o Apêndice "Como este guia foi verificado" diz exatamente o que foi testado e o que ficou pendente.

O modelo de negócio é simples e está escrito na página inicial: modelagem, importação e exportação são gratuitas; o **OwlCAD Pro** (US$ 12 por mês) é só para a IA — geração de peças por texto, edição por IA e o servidor MCP para agentes. Não há limite de peças, de projetos ou de exportações no plano gratuito, e não há marca d'água no STL. O que o Pro vende é a IA — e este guia não usa a IA para nada que um gerador ou um sketch não faça de graça.

> **Atenção:** um beta de uma única empresa é um risco real — se a empresa fechar, o serviço some. É por isso que o Capítulo 13.9 insiste nos três jeitos de guardar: o arquivo .owlcad é seu, o STL é seu, e nenhum dos dois depende do OwlCAD existir amanhã. Guarde os arquivos; não confie só na nuvem.


## 1.6 O que o OwlCAD não é

É útil dizer o que o OwlCAD não é, porque a confusão mais comum de quem chega é esperar dele o que ele não promete.

**Não é um modelador de malha.** Programas como Blender e SculptGL trabalham com malhas — vértices, arestas e faces que você empurra com o mouse. O OwlCAD trabalha com sólidos paramétricos — medidas, restrições e operações. Se você quer esculpir um personagem, o OwlCAD é a ferramenta errada. Se você quer uma peça com medidas exatas, é a certa.

**Não é um CAD de engenharia pesada.** FreeCAD, Onshape e Fusion 360 têm montagens com centenas de peças, simulação, desenho técnico com cotas normalizadas e gestão de revisões. O OwlCAD tem montagens simples (mates, datums, vista explodida), mas não tem simulação, não tem desenho técnico e não foi feito para gerenciar um produto com mil peças. Para a peça funcional que você vai imprimir hoje à noite, ele é suficiente — e mais rápido que os grandes.

**Não é um fatiador.** O OwlCAD verifica se a peça imprime e exporta o arquivo — mas quem decide temperatura, velocidade, suporte e preenchimento é o fatiador (Bambu Studio, OrcaSlicer, PrusaSlicer, Cura). O Apêndice C é a ponte entre os dois mundos.

**Não é offline.** Sem internet, não há OwlCAD. O editor é um aplicativo web: ele carrega do servidor a cada visita. Se a sua oficina não tem internet estável, o OwlCAD não é a ferramenta certa para ela — guarde os arquivos .owlcad e os STLs, que são os únicos artefatos que sobrevivem sem o serviço.

## 1.7 O que você precisa para acompanhar o guia

- Um navegador atual (Chrome, Edge, Firefox ou Safari) com WebGL2 e aceleração de hardware ligada.
- Uma conta gratuita no OwlCAD — opcional, mas recomendada para o backup na nuvem. Sem ela, tudo neste guia funciona, com a ressalva da seção 1.4.
- Um fatiador instalado (qualquer um serve para acompanhar; o guia cita o Bambu Studio, o OrcaSlicer e o PrusaSlicer) e, se possível, uma impressora 3D para imprimir os projetos.
- Um paquímetro — para medir a peça impressa e comparar com o desenho. Sem medir, você não sabe se a sua impressora contrai, expande ou está certa.

> **Na prática:** faça os projetos na ordem. O cubo ensina o ciclo; o suporte em L ensina o paramétrico; o vaso ensina o revolve; a engrenagem ensina os geradores. Pular direto para a engrenagem sem ter feito o suporte em L é como aprender a correr antes de andar: funciona, mas você tropeça no primeiro furo.


## 1.8 A primeira sessão, passo a passo

A primeira vez que você abre o OwlCAD, o fluxo é:

1. **Abra owlcad.com/app.** O editor carrega — a primeira carga demora alguns segundos, porque o aplicativo inteiro baixa para o navegador.
2. **O diálogo "New project" aparece.** O campo NAME vem como "Untitled" — digite o nome do projeto aqui, para o arquivo exportado já sair com o nome certo (Capítulo 12.13).
3. **Escolha a impressora.** O campo PRINTER lista as marcas — Elegoo, eufyMake (AnkerMake), Flashforge, Generic, LulzBot, MakerBot, Prusa, QIDI, Raise3D, Snapmaker, Sovol, UltiMaker, Voron, Custom… e **None** (espaço infinito). Escolha a sua: a mesa e a grade do editor passam a ter o tamanho dela, e a verificação de impressão passa a conferir se a peça cabe. Se a sua impressora não estiver na lista, escolha Custom… e digite as medidas, ou None e trabalhe sem limite.
4. **O editor abre** com um documento vazio: a cena com a mesa, o painel SHAPES à esquerda, o painel Properties à direita, a timeline embaixo com "Start".
5. **Se o aviso de SwiftShader aparecer** ("Your browser is drawing the 3D view without your graphics card, so the editor will feel slow"), ligue a aceleração de hardware nas configurações do navegador e reinicie — o editor fica muito mais rápido.

Depois disso, o fluxo é o do Capítulo 3: um Box, uma medida, uma exportação. E, ao terminar a sessão, **File → Download a copy (.owlcad)** — o gesto que o Capítulo 13.9 explica.


## 1.9 Grátis vs. Pro, linha a linha

A tabela do Capítulo 1.3 resume; aqui está o detalhe, linha a linha, com o que foi confirmado na tela:

| Recurso | Grátis | Pro (US$ 12/mês) |
|---|---|---|
| Modelar (sketches, extrude, revolve) | Sim | Sim |
| Sólidos prontos e fixadores | Sim | Sim |
| Engrenagens, roscas, mecanismos | Sim | Sim |
| Geradores paramétricos | Sim | Sim |
| Biblioteca de peças | Sim | Sim |
| Templates | Sim | Sim |
| Timeline e version history | Sim | Sim |
| Verificação de impressão | Sim | Sim |
| Exportar STL, 3MF, STEP, SVG, DXF | Sim | Sim |
| Importar (STL, 3MF, STEP, SCAD, imagem) | Sim | Sim |
| OpenSCAD (.scad) dentro do documento | Sim | Sim |
| Conta gratuita com nuvem | Sim | Sim |
| Gerar peça por IA (texto → modelo) | Não | Sim (1 crédito) |
| Editar por IA ("Ask for a change") | Não | Sim |
| Servidor MCP para agentes de IA | Não | Sim |
| Modelo de IA | — | Claude Opus 5.6 |

A linha que mais confunde é a do **MCP server**: ele permite que um agente de IA externo (um Claude, um Codex) leia e edite o documento OwlCAD por API. É Pro — e é o recurso que o painel de novidades anuncia como "MCP server for AI agents is part of Pro". Para modelar à mão, você não precisa dele.


## 1.10 O que "paramétrico" significa, na prática

A palavra que define o OwlCAD é **paramétrico** — e vale a pena entender o que ela significa antes de modelar, porque ela explica quase tudo no programa.

Um modelo paramétrico não é um desenho: é uma **receita**. A receita do suporte em L é: "desenhe um retângulo de 60 × 40 mm, extrude 5 mm, desenhe outro retângulo na face de cima, extrude até Z = 30, faça dois furos M3 em X −20 e X 8, una tudo, subtraia os furos". A timeline é a receita escrita em passos — e cada passo tem os seus parâmetros (as medidas, as posições, os diâmetros).

Mudar um parâmetro refaz a receita: mude a largura da base de 60 para 80 mm e a parede, os furos e a união se refazem sozinhos. É o oposto do modelo de malha (Blender, SculptGL), onde mudar uma medida significa empurrar vértices com o mouse. No paramétrico, você muda o número; no de malha, você muda a forma.

As três consequências práticas:

1. **O modelo tem memória.** Cada passo sabe de onde veio — e é por isso que a timeline pode voltar, editar e ramificar.
2. **O modelo tem intenção.** Uma cota de 60 mm não é só um número: é a decisão "a base tem 60 mm". Quando você muda a decisão, o modelo muda junto.
3. **O modelo é reutilizável.** A mesma receita com outros números é outra peça — e é por isso que as variáveis do Capítulo 2.12 e os templates do Capítulo 11.4 existem.

O preço do paramétrico é a rigidez: um modelo paramétrico quebrado (uma aresta apagada que outro passo usava) precisa de conserto — o Capítulo 8.6 trata disso. Mas para peças funcionais, com medidas exatas, o paramétrico é o caminho certo — e é o caminho deste guia.


## 1.11 Por que um CAD no navegador

A pergunta que o OwlCAD responde é: por que instalar um CAD pesado se o navegador já está aberto? A resposta tem três partes:

**Nada para instalar.** O OwlCAD não pede download, não pede instalador, não pede 2 GB de disco nem uma placa de vídeo dedicada. Abre no navegador do notebook, do Chromebook, do computador da oficina — e funciona. Para quem modela de vez em quando, a diferença entre "abrir o navegador" e "instalar um CAD" é a diferença entre modelar e não modelar.

**O modelo vive na nuvem.** Com a conta gratuita, o projeto abre em qualquer máquina — comece no notebook, continue no computador da oficina, mostre no celular. O arquivo .owlcad é o backup local; a nuvem é o original que segue você.

**Sempre atualizado.** Não há versão para baixar nem atualização para instalar: o editor que abre hoje é o mais novo. O preço é que a interface muda — e é por isso que este guia registra a data de acesso em cada afirmação. O que o OwlCAD era em setembro de 2026 não é o que ele é em janeiro de 2027 — e o que ele é em janeiro não será o que ele é em junho.

O preço do navegador é o desempenho: sem aceleração de hardware, o editor é lento (Capítulo 12.1). E o preço da nuvem é a dependência: sem internet, não há OwlCAD (Capítulo 1.6). Para a peça funcional que você modela em casa, com internet e um navegador atual, o navegador é suficiente — e é mais rápido que instalar um CAD.


## 1.12 O menu File, item a item

O menu **File** é o centro de comando do documento. O que cada item faz:

| Item | Atalho | O que faz |
|---|---|---|
| New | Ctrl+N | Novo documento (pergunta se quer guardar o atual) |
| New from template… | — | Novo documento a partir de um template |
| Open… | Ctrl+O | Abrir um documento (.owlcad) do disco |
| Save | Ctrl+S | Salvar (na nuvem, com conta; local, sem conta) |
| Download a copy (.owlcad) | — | Baixar o arquivo editável do projeto |
| Sync to cloud | — | Sincronizar com a nuvem (precisa de conta) |
| Import… | — | Importar modelo, imagem ou código OpenSCAD |
| Export… | — | Exportar STL, 3MF, OBJ, GLB, STEP, SVG, DXF |
| Version history | — | O histórico de versões do documento |
| Document JSON… | — | O documento como dados (JSON) |
| Ask OwlCAD PRO | — | Perguntar à IA (Pro) |
| Send feedback… | — | Enviar um comentário à equipe do OwlCAD |
| Privacy choices | — | As escolhas de privacidade |
| Privacy policy | — | A política de privacidade |
| Terms of service | — | Os termos de uso |

O item que mais importa é o **Download a copy (.owlcad)** — o backup do projeto. E o segundo é o **Save**: com conta, ele grava na nuvem; sem conta, ele grava no navegador. O atalho Ctrl+S é o reflexo que vale a pena criar: salve sempre que terminar um passo importante.


## 1.13 O que mudou neste guia em relação aos outros

Quem leu os guias anteriores desta série — FreeCAD, Blender, OpenSCAD — vai notar três diferenças neste:

**Não há número de versão.** Os outros guias cobrem uma versão com número (FreeCAD 26.3.0, Blender 5.2.6 LTS, OpenSCAD 2026.12-RC2). O OwlCAD não publica número de versão — é um beta web que muda toda semana. Este guia registra a data de acesso (2 de janeiro de 2027) em vez de uma versão — e o Apêndice "Como este guia foi verificado" diz o que foi testado, para você conferir se ainda é verdade.

**Não há instalação.** Os outros guias começam instalando o programa. Este começa abrindo um endereço — owlcad.com/app. O capítulo de instalação virou o Capítulo 1.8: a primeira sessão, passo a passo.

**O programa é o mais jovem da série.** FreeCAD tem mais de vinte anos; o OwlCAD tem meses. Isso aparece no texto: as ressalvas são mais numerosas, os limites são registrados como limites, e cada afirmação traz a sua fonte — a tela, o arquivo gerado, ou o painel de novidades. Quando um recurso não foi confirmado até o fim, o texto diz que não foi confirmado — em vez de descrevê-lo como se tivesse sido.

O que não mudou: o padrão. Capítulos 1 a 13, Apêndices A, B e C, glossário, preface com a licença CC BY-NC-SA 4.0, imagens reais do programa rodando, e nenhum nome de autor. É o último guia da série — e fecha a série no mesmo padrão em que ela foi escrita.


# Capítulo 2 — A interface

## 2.1 O mapa da tela

A tela do OwlCAD tem cinco regiões fixas e duas barras móveis. Decore o mapa agora; o resto do guia cita os nomes sem explicar de novo.

- **Barra superior:** logotipo OwlCAD BETA, menu **File**, nome do documento (clique para renomear), desfazer/refazer, **Share**, **Sign in**. No canto direito, a busca (lupa), a ajuda (ponto de interrogação) e o aviso **Save your work** — o lembrete de que o trabalho não está na nuvem.
- **Trilho esquerdo (ícones):** Shapes, AI, Generate, Components, Reference, Code. Cada ícone troca o painel esquerdo inteiro.
- **Painel esquerdo:** por padrão, **SHAPES** — a caixa de ferramentas do programa. É ele que o Capítulo 2.2 destrincha.
- **Cena (centro):** a grade, o modelo, o gizmo. Em cima do modelo fica a barra de objetos (Move, Rotate, Scale, Combine, Modify, Arrange, Orient, Duplicate, Delete). Embaixo da cena fica a barra de vista (Fit view, X-ray, Print preview, Section view, Measure, Cruise, plano de trabalho, View).
- **Trilho direito (ícones):** Properties, Variables, Mates, 3D Print, Datums, Assembly, Comments.
- **Painel direito:** por padrão, **3D PRINT** — a verificação de impressão. É o painel que você vai abrir dezenas de vezes.
- **Barra inferior:** à esquerda, Snap e unidade (mm); no centro, a **TIMELINE**; à direita, Shortcuts, What's new, Support, o seletor de tema (Light/Dark) e o idioma (English).

A cena tem ainda um seletor **3D / 2D** no canto superior direito da viewport, e um cubo de orientação (TOP / FRONT / RIGHT) que gira a vista ao clicar. O status "Snap 1 mm" e "mm" no canto inferior esquerdo são clicáveis — é ali que se muda o snap e a unidade, ou no menu View, no rodapé da vista 3D.

## 2.2 O painel SHAPES

O painel SHAPES é a caixa de ferramentas. Ele tem um botão **Library** no topo, uma busca ("Search shapes…") e as seções:

- **SOLIDS:** Box, Cylinder, Sphere, Cone, Torus, Pyramid, Wedge, Tube, Text.
- **ROUNDED:** Rounded box, Rounded cylinder.
- **SKETCH:** Extrude, Revolve, Sweep, Loft.
- **FASTENERS:** Screw hole, Insert pocket, Nut trap, Slot, Washer, Hex nut, Standoff.
- **PANELS:** Vent.
- **MECHANISM:** Spur gear, Ring gear, Rack, Thread, Worm.
- **MY SHAPES:** "Save this project as a shape — Sign in to keep your own shapes here." (Salve este projeto como uma forma — faça login para guardar as suas formas aqui.)

Clicar numa forma a coloca na origem; depois você arrasta o gizmo para posicioná-la. Extrude e Revolve abrem a ferramenta de sketch — são elas que os Capítulos 4, 5 e 9 ensinam. As formas de MECHANISM são geradores paramétricos: o Capítulo 10 mostra a engrenagem e a rosca com os números reais.

> **Dica:** a busca do painel ("Search shapes…") aceita o nome em inglês — `gear`, `screw`, `box`. Se você sabe o nome da peça, digite; se não sabe, navegue pelas seções. Os nomes em português deste guia são traduções livres; na tela, tudo está em inglês.

## 2.3 O painel Properties

Clique num objeto na cena e o painel **Properties** (trilho direito, primeiro ícone) mostra quem ele é: o nome, o tipo, as medidas ("20 × 20 × 20 mm"), a contagem de triângulos ("12 tris") e os seletores de cor. Abaixo, as seções:

- **DIMENSIONS:** Width, Depth, Height — cada uma com a unidade (mm) e um botão **ƒx** de fórmula.
- **POSITION MM:** X, Y, Z.
- **ROTATION °:** X, Y, Z.
- **SCALE ×:** X, Y, Z.

![O painel Properties de um cubo: medidas, posição, rotação, escala e cor.](imagens/cap-02-01.png)

O botão **ƒx** é a porta de entrada do paramétrico: em vez de digitar `20`, você digita `=wall*2` — e a medida passa a seguir a variável `wall`. O Capítulo 4.6 explica as variáveis; o painel **Variables** (trilho direito) é onde elas moram.

![O painel Variables, com a explicação de como uma variável alimenta as medidas.](imagens/cap-02-02.png)

O painel Variables diz, com todas as letras: "Define a value once (e.g. wall = 1.2), then drive any dimension by typing =wall*2 in its field. Change the variable and every dimension that uses it updates." (Defina um valor uma vez — por exemplo, wall = 1,2 — e depois alimente qualquer medida digitando =wall*2 no campo. Mude a variável e todas as medidas que a usam se atualizam.) Abaixo, **CONFIGURATIONS** e o botão **Add variable**.

## 2.4 A barra de objetos

Quando um objeto está selecionado, uma barra aparece no topo da viewport com: **Move (M)**, **Rotate (R)**, **Scale (S)**, opções de gizmo (pivô e espaço de transformação), **Combine**, **Modify**, **Arrange**, **Orient**, **Duplicate (Ctrl+D)** e **Delete (Del)**.

O gizmo é o manipulador RGB da cena: seta vermelha para X, verde para Y, azul para Z. Arrastar uma seta move o objeto naquele eixo; arrastar um plano move em dois eixos. O botão de pivô muda o ponto de referência do gizmo; o de espaço alterna entre mundo (World) e local (Local) — o atalho é **X**.

> **Atenção:** o **Duplicate (Ctrl+D)** do teclado não funcionou nesta sessão quando o foco estava no painel Properties — o botão da barra funcionou. Se o Ctrl+D não duplicar, clique no botão. O Capítulo 6 registra o episódio.

## 2.5 A barra de vista e o menu View

A barra no rodapé da cena tem: **Fit view (F)**, **X-ray: off**, **Print preview: off**, **Section view**, **Measure distance**, **Cruise: off**, **Set a work plane from a face** e **View & scene settings**. O botão **View** abre o menu de cena:

![O menu View: snap, ângulo, unidades, sombras, impressora e perfis.](imagens/cap-02-04.png)

O menu View concentra os ajustes da sessão: **Snap** (1 mm), **Angle** (1°), **Sketch in 2D view** (ligado), **Set height after a sketch** (ligado), **Units** (mm/in), **Smooth** (Standard), **Shadows**, **Smooth shading**, **Lighting**, **Performance stats** (desligado), **Pause when idle** (ligado), **Printer** (Prusa), **Model** (CORE One / CORE One+ — 250 × 220 × 270 mm) e **Printer profiles…**. É aqui que você troca a impressora depois de criar o projeto — e é aqui que a verificação de impressão busca o volume que usa como referência.

## 2.6 Atalhos de teclado

O botão **Shortcuts**, no rodapé, abre o diálogo **Keyboard shortcuts**, com busca ("Search shortcuts — a tool or a key") e a lista completa — "Show every tool that can take a key (185)". Os principais:

![O diálogo de atalhos: ferramentas, gizmo, vista e sketch.](imagens/cap-02-03.png)

| Ação | Tecla |
|---|---|
| Sketch | P |
| Push / pull face | E |
| Move face / Move edge / Move vertex | 1 / 2 / 3 |
| Fillet edge | L |
| Move (gizmo) / Rotate (gizmo) / Scale (gizmo) | M / R / S |
| World / local space | X |
| Drop to plate | D |
| Fit view | F |
| Split for printing… | C |

As ferramentas de sketch têm teclas próprias, que só valem com o sketch aberto: Line **L**, Rectangle **R**, Circle **C**, Dimension **D**, Trim **T**, Offset **O**, Copy part edges **U**, 3-point arc **A**. O diálogo avisa: dentro de um sketch, a letra de uma ferramenta de fora não faz nada — ela fica reservada para as ferramentas de sketch. O Apêndice B traz a lista completa das teclas de sketch.

## 2.7 Tema claro e idioma

O rodapé tem o seletor de tema (**Light** / **Dark**) e o idioma (**English**). O tema claro funciona — a interface inteira fica clara, painéis e viewport:

![O editor em tema claro, com a engrenagem e a rosca.](imagens/cap-02-05.png)

O idioma, em janeiro de 2027, era só o inglês: não há opção de português na interface. Este guia traduz os nomes dos menus e painéis no texto e mantém o nome original em inglês entre parênteses na primeira ocorrência — para você achar o botão na tela sem adivinhar.

> **Na prática:** se você vai fotografar a tela para documentar um projeto, o tema claro rende imagens melhores para imprimir. Se vai modelar por horas, o tema escuro cansa menos a vista. Troque quando quiser: é só um botão, e o modelo não muda.

---

## 2.8 Navegar na cena: órbita, zoom e pan

A cena 3D responde ao mouse como qualquer CAD:

- **Órbita:** arraste com o botão esquerdo num espaço vazio (ou com o botão do meio) para girar ao redor do modelo.
- **Zoom:** role a roda do mouse para aproximar e afastar. O zoom mira no cursor, não no centro da tela.
- **Pan:** arraste com o botão direito (ou Shift + botão esquerdo) para deslocar a vista.
- **Fit view (F):** enquadra o modelo inteiro na tela. Use sempre que se perder.
- **Cubo de orientação:** clique em TOP, FRONT ou RIGHT para ver o modelo de cima, de frente ou da direita. Clique de novo para voltar à perspectiva.

Na vista 2D do sketch, os mesmos gestos funcionam: arrastar move a folha, a roda dá zoom. E o seletor **3D / 2D** no canto da viewport alterna entre a vista 3D e a vista 2D do plano atual.

## 2.9 A árvore SCENE

O painel **SCENE**, no canto inferior esquerdo, lista todos os objetos do documento em árvore: sólidos, sketches, uniões, diferenças — aninhados conforme foram criados. Cada linha tem o nome, o ícone do tipo e o olho (visibilidade). Clique numa linha para selecionar o objeto; Shift+clique seleciona uma faixa; Ctrl+clique adiciona à seleção.

A árvore é o lugar mais seguro para selecionar: na cena 3D, clicar numa peça pequena atrás de outra é um exercício de paciência; na árvore, é um clique. E é na árvore que a estrutura do modelo fica visível: no suporte em L, a árvore mostra Difference 9 contendo Difference 8, que contém Union 7, que contém Extrude 3 e Extrude 4 — a história inteira do modelo, lida de cima para baixo.

> **Dica:** renomeie os objetos na árvore (duplo clique no nome) quando o modelo crescer. "Extrude 3" não diz nada daqui a uma semana; "Base 60x40x5" diz tudo. A timeline usa os mesmos nomes — renomear organiza os dois lugares de uma vez.

## 2.10 O painel Comments

O trilho direito tem um ícone **Comments** — comentários. Ele abre um painel para anotar o documento: dúvidas, decisões, medidas a conferir. Numa conta compartilhada, os comentários são a conversa sobre o modelo; sozinho, são o seu caderno de laboratório. Use-o para registrar por que você escolheu 0,4 mm de folga, ou que o furo M3 precisa ser conferido na próxima impressão. O modelo esquece; o comentário lembra.


## 2.11 O painel Properties, campo a campo

O painel **Properties** (trilho direito) é onde o objeto selecionado se edita — e é onde você vai passar a maior parte do tempo depois do sketch. Ele tem as mesmas seções para quase todo objeto:

**General:** o nome do objeto e a cor. A cor é só visual — não vai para o STL nem para o 3MF (a cor por camada, no 3MF, é outra coisa). Renomear aqui renomeia na árvore e na timeline.

**Dimensions:** as medidas do objeto — Length, Width, Height para o Box; Diameter e Height para o Cylinder. Cada campo tem o botão **ƒx** de fórmula: clique e digite `= wall * 2 + 10`, por exemplo, e a medida passa a seguir a variável.

**Position:** X, Y, Z — a posição do centro do objeto em relação à origem. O suporte em L posiciona os furos aqui: X −20 e X 8, Y 12. Os campos aceitam fórmulas também — `= -base_length / 2 + 10` posiciona o furo a 10 mm da borda esquerda, e se a base crescer, o furo acompanha.

**Rotation:** X, Y, Z — a rotação em graus. É aqui que o furo horizontal da parede se faria (rotação X 90°) — o campo existe e aceita o valor; a confirmação visual completa ficou pendente nesta sessão (Capítulo 6.5).

**Scale:** o multiplicador (×) ou o tamanho final (mm), com a trava de proporção e o reset. Escalar um objeto não muda o sketch que o gerou — muda o objeto. Para escalar o modelo inteiro, escale o objeto final (a Difference, não o Extrude).

**Object bar:** a barra de objetos, no topo da cena, mostra os botões de ação para a seleção atual — Duplicate, Arrange, Modify, Orient, Combine, e o botão de visibilidade. Ela muda conforme a seleção: com um objeto, mostra as ações de um objeto; com dois, mostra o Combine.

## 2.12 Variáveis: o exemplo completo

O painel **Variables** é onde o modelo paramétrico vira realidade. Um exemplo completo, do zero:

1. Crie uma variável chamada `wall` com valor `5` mm — a espessura da parede.
2. Crie `base_w` com valor `60` mm — a largura da base.
3. No sketch da base, cote a largura com a fórmula `= base_w` e a altura do extrude com `= wall`.
4. No sketch da parede, cote a altura com `= wall * 6` — 30 mm, seis vezes a espessura.
5. Mude `wall` para `6`: a base engrossa para 6 mm, a parede sobe para 36 mm — e os furos, se posicionados com fórmula, acompanham.

É assim que se faz uma família de peças: um suporte em L de 5 mm e um de 6 mm são a mesma timeline com duas variáveis diferentes. O painel de novidades registra que "a sketch dimension takes a formula and follows the variable" — a cota aceita fórmula e segue a variável. O teste deste guia confirmou o botão ƒx em cada campo do painel Properties; a cadeia completa (variável → cota → extrusão → verificação) é o fluxo que o Capítulo 8 protege com a timeline.

> **Dica:** nomeie as variáveis como você nomearia uma medida num desenho técnico: `wall_thickness`, `hole_diameter`, `base_length` — não `v1`, `v2`, `v3`. Daqui a um mês, `wall_thickness` ainda faz sentido; `v1` não.


## 2.13 A barra superior e a barra de status

A barra superior tem, da esquerda para a direita: o menu **File**, o nome do documento (clique para renomear), os botões **Undo** e **Redo**, o botão **Share** e o botão **Sign in**. O nome do documento é o nome do arquivo exportado — renomeie aqui, não depois. O Share pede login (Capítulo 12.16) — sem conta, ele mostra o diálogo de cadastro.

A barra de status, no rodapé, tem: o **Snap** (1 mm), o **Angle** (1°), as **unidades** (mm), o seletor de **tema** (Light/Dark) e o aviso de SwiftShader, quando houver. O tema claro (Light) deixa a interface inteira clara — o fundo, os painéis, a cena. Este guia foi fotografado no tema escuro, que é o padrão; se você usa o tema claro, os botões estão no mesmo lugar, só a cor muda.

O rodapé da timeline tem os botões **Version history** e **Show all** — o primeiro abre o histórico de versões (Capítulo 8.5), o segundo expande a timeline para mostrar todos os passos de uma vez.


## 2.14 O trilho direito, painel a painel

O trilho direito tem sete ícones — e cada um é um painel. O que cada um faz, em uma frase:

- **Properties:** o objeto selecionado, campo a campo (Capítulo 2.11). É o painel que você mais usa.
- **Variables:** as variáveis do documento (Capítulo 2.12). É onde o modelo vira família de peças.
- **Mates:** as relações entre corpos de uma montagem (Capítulo 13.2). Faces coincidentes, eixos compartilhados, dobradiças.
- **3D Print:** a verificação de impressão (Capítulo 13.5). Estanque, mesa, overhang, parede, custo.
- **Datums:** os planos, eixos e pontos salvos (Capítulo 13.3). As referências para modelar.
- **Assembly:** a lista de peças da montagem (Capítulo 13.4). O que imprimir, quantas de cada.
- **Comments:** as anotações do documento (Capítulo 2.10). O caderno de laboratório do modelo.

E o trilho esquerdo tem seis: **Shapes** (as peças e os geradores), **AI** (a IA Pro), **Generate** (os geradores paramétricos), **Components** (os componentes e as instâncias), **Reference** (as imagens de referência) e **Code** (o JSON, os scripts OpenSCAD e os arquivos). A regra para lembrar: **o trilho esquerdo cria; o trilho direito avalia e organiza**.


## 2.15 A árvore SCENE, em detalhe

O painel **SCENE** merece uma seção própria, porque é onde a estrutura do modelo fica visível — e porque é o lugar mais seguro para selecionar.

A árvore mostra os objetos na ordem em que foram criados, aninhados conforme as operações: um Difference contém o Union e o furo; o Union contém os dois Extrudes; cada Extrude contém o seu sketch. Ler a árvore de cima para baixo é ler a história do modelo — e é assim que você descobre o que uma peça é: "Difference 9" não diz nada; "Difference 9 (Union 7 − Screw hole 5 − Screw hole 5 copy)" diz tudo.

Cada linha da árvore tem três elementos: o **ícone** (o tipo do objeto — Box, Extrude, Difference, Sketch), o **nome** (clique duas vezes para renomear) e o **olho** (a visibilidade — clique para esconder ou mostrar). O olho é a ferramenta de diagnóstico: esconda a parede e veja só a base; esconda os furos e veja o sólido sem eles. E o clique na linha seleciona o objeto — sem a ambiguidade do clique na cena 3D (Capítulo 12.18).

> **Dica:** quando o modelo crescer, renomeie os objetos na árvore com nomes que digam o que eles são: "Base 60x40x5", "Parede 60x5x25", "Furo M3 esq", "Furo M3 dir". A timeline usa os mesmos nomes — e daqui a um mês, "Furo M3 esq" ainda faz sentido; "Screw hole 5" não.


## 2.16 Os botões da viewport: o que cada um faz

A faixa de ferramentas à esquerda da viewport tem sete botões — e cada um é uma ferramenta de modelagem direta:

| Botão | Atalho | O que faz |
|---|---|---|
| Insert a part from the library | — | Abrir a biblioteca de peças |
| Sketch a profile to extrude or revolve | P | Abrir um sketch |
| Push/pull a face to resize (parametric) | E | Empurrar uma face |
| Move face | 1 | Mover uma face |
| Move edge | 2 | Mover uma aresta |
| Move vertex | 3 | Mover um vértice |
| Fillet an edge | L | Arredondar uma aresta |

E a barra inferior da vista tem os controles de visualização: **Fit view (F)**, **X-ray**, **Print preview**, **Section view**, **Measure distance**, **Cruise**, **Set a work plane from a face** e **View & scene settings**. O **Measure distance** merece destaque: clique em dois pontos e a distância aparece — é o paquímetro do editor, para conferir uma medida sem abrir o painel Properties.


## 2.17 O seletor de tema e o idioma

O seletor de tema fica na barra de status, no rodapé: **Light** e **Dark**. O tema claro deixa a interface inteira clara — o fundo, os painéis, a cena, os botões. O tema escuro é o padrão, e é o que as capturas deste guia usam. A escolha é só visual: os botões estão no mesmo lugar nos dois temas, e o modelo não muda.

O idioma é outro assunto: em janeiro de 2027, o OwlCAD só existe em inglês — não há opção de português na interface. Os menus, os painéis e os avisos estão em inglês, e este guia traduz cada um na primeira vez que aparece — com o original em inglês ao lado, para você reconhecer na tela. Se o português chegar um dia, este guia será atualizado — mas, por enquanto, o inglês é o idioma do programa, e a tradução deste guia é a ponte.


# Capítulo 3 — O primeiro modelo: o cubo de 20 mm

## 3.1 Colocar um sólido na cena

Feche o diálogo "Start with a shape" e clique em **Box** no painel SHAPES. Um cubo aparece na origem, com o gizmo RGB em cima e o nome **Box 1** na cena e na timeline. O cubo padrão tem 20 × 20 × 20 mm — é o "Hello, World" do OwlCAD, e é também o seu primeiro teste de impressão.

O painel Properties confirma: "20 × 20 × 20 mm", "12 tris". Doze triângulos é o mínimo possível para um cubo (seis faces, dois triângulos cada) — e é o número que você vai conferir no arquivo exportado, no fim do capítulo.

![A extrusão recém-criada, com o campo de altura selecionado.](imagens/cap-03-01.png)

## 3.2 Ler as medidas

O painel Properties de um sólido é a sua ficha de identidade. Para o Box 1:

- **DIMENSIONS:** Width 20 mm, Depth 20 mm, Height 20 mm.
- **POSITION MM:** X 0, Y 0, Z 0 — o cubo está centrado na origem em X e Y, e apoiado na mesa em Z (o cubo vai de Z = 0 a Z = 20, não de −10 a 10: a base está na mesa).
- **ROTATION °:** 0, 0, 0.
- **SCALE ×:** 1, 1, 1.

Mude um número e pressione Enter: o sólido se reconstrói na hora. Digite `30` em Width e o cubo vira um paralelepípedo de 30 × 20 × 20 mm. Desfaça com Ctrl+Z. É assim que se modela no OwlCAD quando a peça é um sólido pronto: número no campo, Enter, olhar o resultado.

> **Dica:** os campos de medida aceitam fórmulas. Digite `=20*1.5` em Width e o campo resolve para 30 — e guarda a fórmula, não só o resultado. O botão ƒx ao lado do campo abre o editor de fórmulas, onde você pode referenciar variáveis do painel Variables (Capítulo 4.6).

## 3.3 Mudar a cor

Os seletores de cor ficam no topo do painel Properties, abaixo do nome do objeto. São oito cores — cinza, laranja, vermelho, azul, verde, roxo, rosa e uma roda de cor para qualquer outra. A cor é só visual: ela não muda a geometria, não muda a exportação de STL (que não tem cor) e aparece no 3MF como cor do objeto. Use-a para distinguir peças na cena — no suporte em L do Capítulo 5, a base e a parede poderiam ter cores diferentes para você saber qual é qual na timeline.

## 3.4 Exportar o cubo em STL

O ciclo completo do OwlCAD é: modelar, verificar, exportar. Para o cubo, o caminho é **File → Export… → STL**. O submenu de exportação lista os formatos com uma frase cada:

- **STL** — "Universal slicer format" (o formato universal de fatiadores).
- **3MF** — "With thumbnail · recommended" (com miniatura · recomendado).
- **Bambu** — "Bambu Studio project · choose your printer first" (projeto do Bambu Studio · escolha a impressora primeiro).
- **OBJ** — "For 3D modelling apps".
- **GLB** — "glTF 2.0 · AR / web viewers".
- **STEP** — "Solid B-rep for CAD · includes meshes (faceted)".
- **SVG** — "Outline or cross-section · laser-cut / 2D".
- **DXF** — "Outline or cross-section · CAD & CNC interchange".

Abaixo, as opções: "3MF: separate parts as objects" (marcada), "STEP: fit curved surfaces" (desmarcada) e "STEP: keep flat facets" (marcada).

![A base pronta, com o gizmo e a timeline mostrando os dois primeiros passos.](imagens/cap-03-02.png)

Ao clicar em STL, aparece o toast "Exporting STL…" com um botão Cancel. Num computador com aceleração de hardware, o arquivo sai em segundos. Na máquina virtual usada para este guia — sem placa de vídeo, com WebGL2 por software — a primeira tentativa ficou presa no toast por mais de 80 segundos e não gerou arquivo. A segunda tentativa, com o comportamento de download configurado no navegador, completou: o arquivo chegou como **Untitled.stl** — com o nome do documento, não "model.stl" — 684 bytes.

> **Atenção:** o nome do arquivo exportado é o nome do documento. Se o documento se chama "Untitled", o arquivo é `Untitled.stl`. Se se chama "Suporte em L", o arquivo é `Suporte em L.stl`. Não procure por `model.stl` — esse nome não existe no OwlCAD. E a exportação é lenta e silenciosa sob SwiftShader: não clique duas vezes, não cancele cedo demais, e confira a pasta de downloads antes de concluir que falhou.

## 3.5 Ler o arquivo de volta

Um guia que não confere o arquivo que o programa gerou está contando história. O `Untitled.stl` do cubo foi lido de volta com um script em Python, e o resultado foi:

- **12 triângulos** — exatamente os 12 tris que o painel Properties prometia.
- **X de −10 a 10, Y de −10 a 10, Z de 0 a 20** — um cubo de 20 × 20 × 20 mm, centrado na origem em X e Y, apoiado na mesa em Z = 0.

É exatamente certo para impressão: centrado, apoiado, sem nada abaixo da mesa. Se o seu cubo exportado der outros números, volte ao painel Properties e confira Position Z — um cubo com Z = −10 estaria metade enterrado na mesa, e o fatiador cortaria a metade de baixo.

> **Na prática:** guarde o cubo. Ele é o seu teste de fumaça: toda vez que alguma coisa estranha acontecer no OwlCAD — uma atualização, uma máquina nova, um navegador diferente — abra o cubo, exporte e leia de volta. Se der 12 triângulos e Z de 0 a 20, o fluxo está são. O arquivo deste guia está guardado como `owlcad-test-box-20mm.stl`.

---

## 3.6 Os outros sólidos prontos

O Box é o primeiro, não o único. Os sólidos da seção SOLIDS cobrem as formas básicas:

- **Cylinder:** um cilindro de Ø 20 × 20 mm, centrado na origem. É a base de pinos, eixos e buchas — e o ponto de partida do furo: um cilindro subtraído de uma placa é um furo redondo.
- **Sphere:** uma esfera de Ø 20 mm. Serve para botões, bolas e juntas — e para arredondar, via Intersect, um canto que precisa ser esférico.
- **Cone:** um cone de Ø 20 × 20 mm. É o bico, o funil, o guia de encaixe.
- **Torus:** um toro (rosca) de Ø 20 mm. É o anel, a junta, o puxador.
- **Pyramid:** uma pirâmide de 20 × 20 × 20 mm. É o suporte inclinado, o guia, o peso de papel.
- **Wedge:** uma cunha — o calço, o apoio inclinado, a rampa.
- **Tube:** um tubo — um cilindro oco, com parede. É o cano, o espaçador, o guia de cabo.
- **Text:** texto 3D — letras que viram sólido, para placas e etiquetas.

Os **ROUNDED** (Rounded box, Rounded cylinder) são os mesmos sólidos com as arestas arredondadas — para peças que vão à mão, sem canto vivo. E cada sólido tem os mesmos campos do Box: Dimensions, Position, Rotation, Scale, cor — e o botão ƒx de fórmula em cada medida.

## 3.7 Mover, girar e escalar com o gizmo

Selecione um objeto e o gizmo aparece: três setas (X vermelho, Y verde, Z azul) e três planos. O modo **Move (M)** arrasta o objeto; **Rotate (R)** gira; **Scale (S)** escala. As setas movem num eixo; os planos, em dois eixos; o centro do gizmo move livremente.

O gizmo tem dois ajustes no topo da barra de objetos: o **pivô** (o ponto de referência — centro do objeto ou origem do mundo) e o **espaço** (World ou Local — o atalho é X). Girar um objeto no espaço local gira em torno do eixo dele; girar no espaço mundo gira em torno do eixo do mundo. Para uma peça inclinada, a diferença é o resultado.

A escala tem dois modos no painel Properties: **Scale by a multiplier (×)** — multiplica as medidas — e **Scale to a size (mm)** — define a medida final. "Lock scale — keep proportions when editing one axis" trava as proporções; "Reset scale to default" volta para 1. Para imprimir uma peça em outro tamanho, escale por multiplicador: 1,5× num cubo de 20 mm dá 30 mm — e a timeline registra o passo, para você desfazer depois.

## 3.8 Duplicar e arranjar

O botão **Duplicate** cria uma cópia exata do objeto selecionado, na mesma posição. Mova a cópia para o lugar e pronto — é assim que nascem os dois furos do suporte em L (Capítulo 6.4) e as quatro pernas de uma mesa. O menu **Arrange** organiza cópias em grade, em círculo ou em espiral — "arrange copies along a spiral, flat or climbing", segundo o painel de novidades. E o menu **Modify** reúne as operações sobre o objeto selecionado — espelhar, dividir ao longo de um plano, converter em malha ("Convert to mesh turns a slow-to-rebuild part into one fixed mesh"). O menu **Orient** deita a peça na mesa (Lay flat) ou orienta automaticamente (Auto-orient) — o gesto que o painel 3D Print recomenda antes de verificar.


## 3.9 Lendo o STL de volta: o que os 12 triângulos dizem

O arquivo `Untitled.stl` do cubo tem 684 bytes e 12 triângulos. Vale a pena abrir um STL e ler — porque é assim que você confere se a exportação está certa, sem depender do fatiador:

- **12 triângulos** — um cubo tem 6 faces, e cada face é um quadrado dividido em 2 triângulos. 6 × 2 = 12. Se o seu cubo exportar 12 triângulos, está certo; se exportar 24, alguma coisa duplicou as faces.
- **X −10 a 10, Y −10 a 10, Z 0 a 20** — os limites do modelo. O cubo tem 20 mm de lado, centrado na origem em X e Y (de −10 a 10) e apoiado na mesa em Z (de 0 a 20). Se o Z começasse em −10, o cubo estaria enterrado na mesa; se começasse em 5, estaria flutuando.
- **As normais apontam para fora** — cada triângulo tem uma normal (a direção para onde a face "olha"). Normais para fora significam malha estanque; normais para dentro, em algum triângulo, significam um buraco que o fatiador vai tentar consertar — e nem sempre consegue.

O mesmo teste vale para o suporte em L: o 3MF lido de volta tinha 424 triângulos — o mesmo número da verificação de impressão. Se o arquivo exportado tivesse mais triângulos que a verificação promete, alguma coisa não foi combinada (Capítulo 12.11). **Leia o arquivo de volta antes de fatiar** — é o teste mais barato que existe.


## 3.11 As opções de exportação, uma a uma

O menu **File → Export…** tem mais do que os formatos: tem opções que mudam o arquivo gerado. O que cada uma faz:

**"3MF: separate parts as objects"** — cada parte do modelo sai como um objeto separado no 3MF. Sem ela, o modelo sai como um objeto só. Para imprimir a caixa e a tampa (Capítulo 5.7) na mesma mesa, com cores diferentes, ligue-a. Para imprimir o suporte em L (um sólido só), tanto faz.

**"STEP: fit curved surfaces"** — o STEP sai com as superfícies curvas ajustadas (B-rep), em vez de facetadas. Para levar o modelo a outro CAD (FreeCAD, Onshape), ligue-a: o outro CAD recebe curvas de verdade, não triângulos.

**"STEP: keep flat facets"** — o contrário: o STEP sai com as faces planas facetadas. Para um modelo que vai para um programa de malha, é o suficiente — e o arquivo é menor.

**"Export again"** — repete a última exportação, com as mesmas opções. Depois de exportar uma vez, é o atalho para gerar o mesmo formato de novo sem navegar no menu.

E o formato **Bambu** tem a sua própria opção implícita: "choose your printer first" — escolha a impressora antes de exportar, para o projeto sair com o perfil certo (Capítulo 13.10).


## 3.12 O cubo por outros caminhos

O cubo de 20 mm pode ser feito de três jeitos — e cada um ensina uma coisa:

**Pelo sólido pronto (o caminho deste guia):** SHAPES → Box, Length 20, Width 20, Height 20. É o mais rápido — e o que o Capítulo 3 usa.

**Pelo sketch + Extrude:** sketch no plano TOP, retângulo 20 × 20 mm cotado, Finish, Extrude Height 20. É o caminho paramétrico — o retângulo fica na timeline como sketch, e a altura como Extrude. Se precisar mudar o cubo para 25 mm, mude a cota do retângulo e o Height.

**Pela variável:** crie a variável `cube = 20`, faça o Box com Length `= cube`, Width `= cube`, Height `= cube`. Mude `cube` para 30 e o cubo vira 30 mm — sem tocar em nenhum campo. É o caminho da família de peças: um cubo de calibração de 20 mm e um de 30 mm são a mesma receita com uma variável diferente.

Os três chegam ao mesmo cubo — 12 triângulos, X −10 a 10, Y −10 a 10, Z 0 a 20. A diferença é o que fica na timeline: o primeiro deixa um Box; o segundo deixa um sketch e um Extrude; o terceiro deixa um Box com fórmulas. Para o cubo, tanto faz. Para o suporte em L, o sketch é obrigatório — e é por isso que o Capítulo 4 existe.


## 3.13 O que o cubo prova (e o que não prova)

O cubo de 20 mm prova quatro coisas — e não prova uma quinta:

**Prova que o editor abre e modela.** O Box nasceu, as medidas foram digitadas, o modelo apareceu na cena.

**Prova que a exportação STL funciona.** O arquivo saiu, com 12 triângulos, e foi lido de volta com as medidas certas.

**Prova que a verificação funciona.** O print check passou de primeira, com os números certos — 8,00 cm³, 24,00 cm², 9,9 g.

**Prova que o arquivo .owlcad guarda o projeto.** O documento sobreviveu à troca de máquina virtual — o autosave local trouxe o suporte em L de volta.

**Não prova que a sua máquina exporta o STL do suporte em L.** O STL travou duas vezes no suporte em L, nesta máquina virtual sem aceleração de hardware. O cubo prova o fluxo; o suporte em L prova o limite. Os dois estão no guia — o fluxo e o limite — porque os dois são verdade.


# Capítulo 4 — Sketches: desenhar, cotar e travar

## 4.1 O que é um sketch

Um sketch é um desenho 2D que vira sólido 3D. Você desenha um perfil — um retângulo, um círculo, um contorno livre — e o OwlCAD o extruda (empurra) para cima, ou o revolve (gira) em torno de um eixo. Quase tudo neste guia nasce de um sketch: a base do suporte em L, a parede dele, o perfil do vaso. Os sólidos prontos do Capítulo 3 são atalhos; o sketch é o instrumento.

O botão **Extrude** do painel SHAPES abre a ferramenta de sketch em vista 2D Top, sobre a grade. A barra inferior muda: "Extrude | Revolve — Click points to draw the profile to extrude" (clique em pontos para desenhar o perfil a extrudar), com os botões **Wall**, **Import drawing**, **AutoConstrain**, **Finish (⏎)** e **Cancel (Esc)**. O trilho de ferramentas, à esquerda da viewport, ganha as ferramentas de desenho: Select, Line (L), Curve, Rectangle (R), Circle (C), Ellipse, Polygon, Slot, 3-point arc (A), Text, Airfoil, Dimension (D), Trim (T), Offset (O), Copy part edges (U), Mirror, Fillet, Move/copy (M).

![A ferramenta de sketch aberta em vista 2D Top, com o trilho de ferramentas à esquerda.](imagens/cap-04-01.png)

## 4.2 Desenhar um retângulo

A ferramenta **Rectangle (R)** pede dois cliques, não um arrastar: clique no primeiro canto, depois no canto oposto. Durante o desenho, o retângulo aparece tracejado, com o aviso "Click the opposite corner". Ao clicar o segundo canto, o retângulo se fecha, preenchido de laranja, com os cantos marcados por pontos e os selos **H** (horizontal) e **V** (vertical) nas arestas.

![O retângulo fechado, com os selos H e V e o contador de graus de liberdade.](imagens/cap-04-02.png)

O retângulo desenhado para a base do suporte em L mediu, ao ser desenhado livremente, 48 × 33 mm — os números que a ferramenta de cota revelou depois. A barra inferior mostrava **4 DOF** — quatro graus de liberdade: largura, altura e a posição X e Y. Um sketch com 4 DOF ainda pode mudar de tamanho e de lugar; o trabalho das próximas seções é travá-lo.

> **Dica:** o retângulo que você desenha com o mouse quase nunca tem a medida exata. Não tente acertar o tamanho na mão: desenhe aproximado e cote depois. É mais rápido e mais preciso — e é o fluxo que o programa espera.

## 4.3 Cotar: a ferramenta Dimension

A ferramenta **Dimension (D)** mede e trava tamanhos. O aviso dela diz: "Click a line, an arc, a circle or two points (then a second line for an angle)" — clique numa linha, num arco, num círculo ou em dois pontos (e depois numa segunda linha, para um ângulo).

O fluxo que funcionou nesta sessão foi o de **dois pontos**: com a ferramenta Dimension ativa, clique nos dois cantos de uma aresta. Um editor de valor abre sobre a cota, com o valor atual, e o aviso muda para "Type the value and press ↵, or Esc" — digite o valor e pressione Enter, ou Esc. Digite o número e pressione Enter: a aresta muda de tamanho na hora e a cota vira uma cota condutora (driving) — ela passa a mandar no tamanho.

![A cota vertical aberta, mostrando o valor atual de 33 mm.](imagens/cap-04-04.png)

Para a base do suporte em L, o fluxo foi: cota vertical nos cantos esquerdos — valor atual **33** — digitado **40**, Enter. A altura do retângulo passou para 40 mm e o contador caiu para **3 DOF**. Depois, cota horizontal nos cantos superiores — valor atual **48** — digitado **60**, Enter. O retângulo passou para 60 × 40 mm e o contador caiu para **2 DOF**: só falta fixar a posição.

![O retângulo cotado: 60 mm na horizontal, 40 mm na vertical, com as cotas visíveis.](imagens/cap-04-03.png)

## 4.4 Cotas de referência e o aviso de sobre-restrição

Nem toda cota manda. Se você tentar cotar algo que já está travado por outras restrições, o OwlCAD não quebra o sketch: ele transforma a cota em **cota de referência**. O toast explica: "That dimension would over-constrain the sketch, so it was added as a reference: it shows the size and does not hold it." (Essa cota sobre-restringiria o sketch, então foi adicionada como referência: ela mostra o tamanho e não o segura.) A cota de referência aparece entre parênteses — por exemplo, `(180°)` — e não consome grau de liberdade.

O episódio que gerou essa cota neste guia foi instrutivo: dois cliques em dois pontos na mesma horizontal, em vez de nos cantos, fizeram a ferramenta medir o **ângulo** do segmento — 180°, uma linha horizontal — e não a distância. Ao digitar 60 naquele editor, o programa tentou girar a aresta, bateu na restrição horizontal (H) e converteu a cota em referência. A lição é simples: **para cotar um comprimento, clique nos dois cantos exatos da aresta**. Para medir os cantos com precisão, meça os pixels na captura de tela antes de clicar — clicar 40 pixels fora do canto, nesta sessão, errou o alvo todas as vezes.

> **Atenção:** clicar numa **linha** para cotá-la — o gesto que o aviso sugere primeiro — não abriu o editor de cota nenhuma vez nesta sessão, em várias tentativas, inclusive clicando no pixel exato da linha medido na imagem. O gesto que funcionou, sempre, foi o de dois pontos nos cantos. Se o clique na linha não abrir nada na sua máquina, não insista: use os dois pontos.

## 4.5 Graus de liberdade e o que "travado" significa

O contador **DOF** na barra inferior diz quanta liberdade o sketch ainda tem. Um retângulo solto tem 4 DOF: largura, altura, X e Y. Cada cota condutora tira um. Cada restrição (H, V, coincidência, simetria) tira outros. Quando o contador chega a zero, o sketch está **totalmente travado** (fully constrained): nada se move sem uma ordem explícita.

A barra inferior avisa quando o formato está definido: "Shape defined · fix a point to place it" — forma definida, fixe um ponto para posicioná-la. Falta só a posição. Para fixá-la, cote a distância de um canto até a origem, ou use o **AutoConstrain**, que procura restrições que o desenho quase satisfaz e as adiciona. O painel de novidades de dezembro de 2026 registra que cada curva mostra se está totalmente travada — procure o indicador na curva.

Um sketch não precisa estar totalmente travado para virar sólido. A base do suporte em L foi extrudada com 2 DOF restantes (a posição). O preço de deixar a posição solta é que o modelo pode se mover se você mexer no sketch depois — e é por isso que o Capítulo 5 registra as coordenadas da base: ela ficou com X de −32 a +16 mm e Y de −17 a +23 mm, aproximadamente, em vez de centrada. Para uma peça funcional, cote a posição também. Para um rascunho, não precisa.

## 4.6 Variáveis e fórmulas

O painel **Variables** é o coração do paramétrico. Defina `wall = 1.2` uma vez e digite `=wall*2` no campo de qualquer medida: a medida passa a valer 2,4 mm e a seguir a variável. Mude `wall` para 2 e todas as medidas que a usam viram 4 mm — sem tocar em nenhum sketch.

As regras práticas:

- **Uma variável por ideia, não por medida.** `wall` (espessura de parede), `hole_d` (diâmetro de furo), `clearance` (folga) — nomes que você entende daqui a seis meses.
- **Fórmulas aceitam aritmética.** `=wall*2`, `=base/2`, `=hole_d+0.4` (folga de impressão) são fórmulas válidas nos campos com botão ƒx.
- **Uma cota pode ler uma variável.** O painel de novidades registra: "a sketch dimension takes a formula and follows the variable it reads" — uma cota de sketch aceita uma fórmula e segue a variável que ela lê. Mude a variável e a cota do sketch acompanha.
- **Configurações** (CONFIGURATIONS, no topo do painel) guardam conjuntos de variáveis — "Default" é a primeira. É assim que se faz uma mesma peça em dois tamanhos sem duplicar o modelo.

> **Na prática:** o suporte em L deste guia não usou variáveis — os valores foram digitados diretos — e é por isso que a parede saiu com 62,17 mm em vez de 60 mm: o retângulo da parede foi desenhado à mão e nunca cotado. Se a parede tivesse uma variável `base_w = 60` e a cota `=base_w`, o erro não existiria. O Capítulo 12, problema 12.3, conta como corrigir depois.

## 4.7 As outras ferramentas de sketch

O trilho de sketch tem mais do que retângulo e cota:

- **Line (L):** clique em pontos para desenhar segmentos; clique no ponto inicial para fechar o contorno. É a ferramenta do perfil do vaso (Capítulo 9).
- **Curve:** curvas livres; o **Fillet** arredonda cantos e o **Offset (O)** desloca curvas — os dois aceitam curvas livres desde dezembro de 2026.
- **Circle (C), Ellipse, Polygon, Slot, 3-point arc (A):** as formas fechadas. O retângulo, o círculo e o polígono já nascem com as restrições que mantêm o formato.
- **Text:** "Place a line of text; its letters cut and fill like drawn outlines" — coloque uma linha de texto; as letras cortam e preenchem como contornos desenhados. O texto vira região do sketch e aparece em todas as exportações.
- **Airfoil:** desenha um perfil NACA de 4 dígitos — para asas e pás.
- **Trim (T):** apara curvas; **Mirror:** espelha; **Move/copy (M):** move ou copia.
- **Copy part edges (U):** "Copy the edges and flat faces of a part into the sketch, to draw from and dimension to" — copia as arestas e faces planas de uma peça para o sketch, para desenhar a partir delas e cotar em relação a elas. É a ferramenta que resolve o problema da parede do Capítulo 5 sem medir nada.
- **Import drawing:** traz um DXF, SVG ou imagem para dentro do sketch aberto — ou traça uma imagem de referência. E **Sketch from a cross-section** corta uma malha importada e transforma o corte em linhas, arcos e curvas editáveis.
- **Wall:** desenha paredes (o botão aparece na barra inferior do sketch).

O botão **Import drawing** e o **AutoConstrain** ficam na barra inferior do sketch, ao lado de Finish e Cancel. E um detalhe de usabilidade que este guia aprendeu na prática: a tecla **Esc não cancela o sketch** nesta sessão — use o botão **Cancel (Esc)** na tela.

---

## 4.8 Círculos, elipses, polígonos e rasgos

O retângulo não é a única forma fechada do sketch:

- **Circle (C):** clique no centro e depois num ponto da borda — ou digite o raio. O círculo já nasce com a restrição que mantém o formato: mudar o raio não o deforma.
- **Ellipse:** dois eixos — o círculo achatado. É a base de botões ovais e de furos alongados.
- **Polygon:** o polígono regular — triângulo, hexágono, octógono. O polígono de seis lados é a porca: desenhe um hexágono, extrude 5 mm e você tem uma porca hexagonal sem abrir o gerador.
- **Slot:** o rasgo — dois semicírculos ligados por retas. É o furo alongado que permite ajuste: o parafuso desliza no rasgo antes de apertar. Para um suporte que precisa de regulagem, o rasgo é melhor que o furo redondo.
- **3-point arc (A):** o arco por três pontos — dois extremos e um ponto da curva. É o arco de círculo sem precisar do centro.

Todas essas formas aceitam a ferramenta Dimension: clique nos dois pontos do diâmetro do círculo e digite o valor — o círculo passa a ter aquele diâmetro, travado. E todas mostram o contador de DOF: um círculo tem 3 DOF (diâmetro, X, Y); um polígono tem 4 (tamanho, lados, X, Y).

## 4.9 Texto no sketch

A ferramenta **Text** coloca uma linha de texto no sketch: "Place a line of text; its letters cut and fill like drawn outlines" — as letras cortam e preenchem como contornos desenhados. O texto vira região do sketch: ao extrudar, as letras viram sólido — em relevo, se a extrusão for para fora, ou em baixo-relevo, se for para dentro (um corte).

O painel de novidades de dezembro de 2026 registra que o texto chegou ao sketch naquele mês, e que as letras aparecem em todas as exportações — "text tool in sketches (letters fill as regions, build in the part and in every export)". Para uma placa de identificação, um porta-nome ou uma etiqueta, é a ferramenta certa — e é mais rápido que desenhar letra por letra. O template **Nameplate** ("A rounded desk plate with raised text") é o exemplo pronto.

> **Atenção:** texto extrudado em relevo precisa de suporte se as letras tiverem overhang — letras com partes horizontais (o "T", o "E") imprimem bem; letras com curvas fechadas (o "O", o "a") precisam de atenção ao tamanho: com bico 0,4 mm, letras menores que 4 mm de altura ficam ilegíveis. Faça um teste pequeno antes da placa final.

## 4.10 Importar um desenho (DXF, SVG, imagem)

O botão **Import drawing**, na barra inferior do sketch, traz um desenho para dentro do sketch aberto: um **DXF** (o formato de CAD 2D), um **SVG** (o formato vetorial) ou uma **imagem** (PNG, JPG, WEBP). O DXF e o SVG chegam como curvas editáveis — linhas, arcos e curvas que você pode cotar, aparar e extrudar. A imagem chega como referência: ajuste a escala com uma medida conhecida e trace o contorno por cima com a ferramenta Line ou Curve.

O fluxo da imagem é o do painel Reference (Capítulo 13.8): solte a imagem na viewport, ajuste a escala, trace. É assim que se transforma o desenho de uma peça existente — uma foto, um esquema, um logotipo — num modelo 3D. E o **Sketch from a cross-section** faz o inverso com malhas: corta uma malha importada (STL, 3MF) e transforma o corte em linhas, arcos e curvas editáveis.

## 4.11 AutoConstrain e restrições

O botão **AutoConstrain** procura restrições que o desenho quase satisfaz e as adiciona: duas linhas quase horizontais viram H; dois pontos quase alinhados viram coincidentes; um círculo quase centrado na origem vira concêntrico. Cada curva mostra se está totalmente travada — procure o indicador na curva.

As restrições que o OwlCAD reconhece são as usuais de CAD: **H** (horizontal), **V** (vertical), coincidência (dois pontos juntos), tangência, simetria, igualdade (duas arestas com o mesmo tamanho) e concentricidade. Elas aparecem como selos nas arestas — os H e V do retângulo da base. Clicar num selo seleciona a restrição; Delete a remove (com o cuidado do Capítulo 12.6: Delete apaga geometria quando a seleção é geometria).

A regra de ouro é: **restrição primeiro, cota depois**. Primeiro trave a forma (H, V, simetria), depois cote os tamanhos. Um retângulo com H e V em todas as arestas e duas cotas (largura e altura) tem 2 DOF — só a posição. Um retângulo sem H e V e com duas cotas tem 4 DOF — ele pode girar. A ordem importa porque a cota mede o que a restrição permite: sem H, a "largura" pode ser uma diagonal.


## 4.12 Um sketch completo, do zero: a placa com dois furos

Vamos desenhar, do zero, a placa que o suporte em L usa como base — mas agora com os furos já no sketch, para ver o fluxo completo de um sketch bem feito:

1. **Abra o sketch** no plano TOP (botão Sketch, ou P).
2. **Rectangle (R):** clique num canto, clique no canto oposto. Não se preocupe com o tamanho — o retângulo vai sair torto, e tudo bem.
3. **Dimension (D):** clique no canto inferior esquerdo e no canto inferior direito — o editor abre com o valor atual. Digite `60` e Enter. A largura está travada.
4. **Dimension (D) de novo:** clique no canto inferior esquerdo e no canto superior esquerdo — digite `40` e Enter. A altura está travada.
5. **Confira o DOF:** o contador deve mostrar 2 — só a posição. Se mostrar mais, falta uma restrição: confira os selos H e V nas arestas. Se algum faltar, o AutoConstrain resolve.
6. **Circle (C):** clique no centro do primeiro furo (aproximadamente a 10 mm da borda esquerda e 20 mm da borda inferior — o snap de 1 mm ajuda) e depois num ponto da borda. **Dimension:** clique nos dois pontos do diâmetro e digite `3.4`. O círculo está travado em tamanho, mas ainda tem 2 DOF de posição.
7. **Circle (C) de novo:** o segundo furo, a 40 mm do primeiro. **Dimension:** diâmetro `3.4` de novo — ou use a restrição de **igualdade** (o segundo círculo tem o mesmo diâmetro que o primeiro, sem digitar).
8. **Dimension de posição:** cote a distância do primeiro círculo à borda esquerda (`10`) e à borda inferior (`20`). Cote a distância entre os dois círculos (`40`). O DOF deve chegar a zero.
9. **Finish (Enter).** O sketch está pronto: retângulo 60 × 40, dois furos de 3,4 mm, tudo travado.

Extrude 5 mm e você tem a base com os furos — sem o gerador Screw hole, sem Combine. É o caminho "à mão", mais trabalhoso que o Screw hole, mas que ensina o sketch de verdade: cada cota é uma decisão, cada DOF é uma liberdade que você fechou. Quando o DOF chega a zero, o sketch não se move mais — e é isso que "totalmente travado" significa.


## 3.10 O que o cubo ensina sobre o resto do guia

O cubo é um projeto bobo — um quadrado empurrado para cima. Mas ele contém o ciclo inteiro do OwlCAD em miniatura:

1. **Criar** — um sólido pronto, sem sketch.
2. **Medir** — os campos do painel Properties, com as medidas certas.
3. **Verificar** — o print check, que passou de primeira.
4. **Exportar** — o STL, lido de volta e conferido.
5. **Guardar** — o .owlcad, para o modelo não se perder.

Cada projeto seguinte acrescenta um passo ao ciclo: o suporte em L acrescenta o sketch e o Combine; o vaso acrescenta o Revolve; a engrenagem acrescenta os geradores; a montagem acrescenta os mates. Mas o ciclo é sempre o mesmo — criar, medir, verificar, exportar, guardar. Se um projeto falhar, volte ao ciclo e descubra em qual passo: a medida está errada, a verificação apontou alguma coisa, ou a exportação não saiu.


## 4.13 Restrições, uma a uma

O Capítulo 4.11 apresentou o AutoConstrain; aqui estão as restrições que o OwlCAD reconhece, com o que cada uma faz:

| Restrição | Selo | O que faz |
|---|---|---|
| Horizontal | H | A aresta fica horizontal |
| Vertical | V | A aresta fica vertical |
| Coincidência | — | Dois pontos ficam no mesmo lugar |
| Tangência | — | Uma curva toca outra sem cruzar |
| Simetria | — | Dois pontos ficam simétricos em relação a um eixo |
| Igualdade | — | Duas arestas têm o mesmo tamanho |
| Concentricidade | — | Dois círculos têm o mesmo centro |
| Ponto na origem | — | Um ponto fica na origem do sketch |

A coincidência é a mais importante: quando você desenha um retângulo com a ferramenta Rectangle, os quatro cantos já nascem coincidentes — é por isso que o retângulo é um contorno fechado, e não quatro linhas soltas. Se você desenhar quatro linhas com a ferramenta Line, precisa fechar o contorno com coincidência em cada canto — ou o extrude não encontra um perfil fechado e falha.

A tangência é a segunda mais usada: um arco que encontra uma linha com tangência não tem quina — a transição é suave. Para o perfil do vaso (Capítulo 9), a tangência entre a curva do bojo e a linha do pescoço é o que deixa o vaso sem quina. E a simetria é a que mais economiza cotas: um retângulo simétrico em relação ao eixo Y precisa de uma cota de largura — a outra metade é a simetria.

> **Dica:** quando o DOF não chega a zero e você não sabe o que falta, olhe os selos: uma aresta sem H nem V pode girar; um ponto sem coincidência pode sair do lugar; um círculo sem cota de posição pode deslizar. O DOF é o mapa do que falta travar — e cada selo é uma liberdade fechada.


## 4.14 Sketch from a cross-section: o corte que vira desenho

O painel de novidades de dezembro de 2026 registra um recurso que parece mágica: **Sketch from a cross-section** — "Cut a cross-section from an imported mesh or solid and it becomes an editable sketch." Corte uma seção transversal de uma malha importada (ou de um sólido) e ela vira um sketch editável — com linhas, arcos e curvas que você pode cotar, aparar e extrudar.

O uso é a engenharia reversa: importe o STL de uma peça que você quer copiar ou adaptar, corte-a no plano que interessa, e o corte vira o sketch da sua peça nova. Você não precisa medir a peça com o paquímetro e redesenhar: o corte já tem as medidas. E o sketch é editável — cote as medidas que importam, apague o que não interessa, extrude o resto.

O fluxo é: **File → Import… → Model file…** (o STL), selecione o sólido, escolha o plano de corte, e o sketch nasce. Combine com o **Copy part edges (U)** do Capítulo 4.7: copie as arestas do corte para o seu sketch e desenhe por cima — a peça nova nasce com as medidas da peça velha.


## 4.15 O Trim e o Offset: as ferramentas de limpeza

Duas ferramentas do sketch que o guia ainda não usou — e que aparecem em todo desenho real:

**Trim (T):** apara linhas. Desenhe duas linhas que se cruzam e o Trim corta o excesso — o pedaço que sobra além do cruzamento some. É a ferramenta que limpa o desenho: duas linhas que se cruzam viram um canto limpo, sem sobra. O atalho é T, e o gesto é clicar no pedaço que deve sumir.

**Offset (O):** copia um contorno com uma distância. Selecione o contorno externo do vaso e dê Offset de 2 mm para dentro — o contorno interno nasce, com a espessura da parede. É a ferramenta do Capítulo 9.4: o perfil externo com Offset para dentro é a parede. O Offset aceita curvas livres desde dezembro de 2026 — o perfil desenhado com Curve também aceita.

As duas são ferramentas de edição, não de desenho: elas transformam o que já existe. E as duas deixam o sketch mais limpo — e um sketch limpo é um sketch que extrude sem erro.


## 4.16 O sketch que não extrude: o diagnóstico em 30 segundos

Quando o Extrude falha, o diagnóstico é sempre o mesmo — e leva 30 segundos:

1. **Abra o sketch** (duplo clique no passo da timeline) e olhe o contorno: ele está fechado? Procure a fresta — geralmente num canto, onde duas linhas não se encontram.
2. **Confira o DOF:** se o contador mostrar um número alto, o sketch tem liberdade demais — e uma liberdade pode ser um canto aberto.
3. **Use o AutoConstrain:** ele fecha as coincidências que faltam — os cantos que quase se encontram, viram coincidentes.
4. **Tente de novo:** se o Extrude funcionar, o problema era o contorno. Se não funcionar, o problema é outro — um contorno que se cruza, ou duas regiões separadas que o programa não sabe qual é a peça.

O erro mais comum é o contorno aberto — e o segundo é o contorno que se cruza (o "8" do Capítulo 5.9). Os dois se resolvem no sketch, não no extrude: o extrude não conserta desenho, só empurra o desenho para cima.


# Capítulo 5 — Extrude: da sketch ao sólido

## 5.1 Terminar o sketch e escolher a altura

Com o retângulo cotado em 60 × 40 mm, clique em **Finish (⏎)**. O sketch fecha e o OwlCAD extruda o perfil automaticamente, com altura inicial de **10 mm**. A cena volta para 3D e mostra a placa, com um campo **Height [10] mm** e o aviso "Drag the top face, or type a height and press Enter, to set how tall the part is" — arraste a face superior, ou digite uma altura e pressione Enter, para definir a altura da peça. Abaixo, o botão **Done (Esc)**.

Digite **5** e pressione Enter: a placa fica com 5 mm de altura. Clique em **Done**. A timeline ganha dois passos: **Add Extrude 3** e **Resize face** — a extrusão e o ajuste da altura são passos separados, e cada um pode ser editado depois.

## 5.2 A altura é absoluta — a surpresa do suporte em L

Aqui está o fato mais importante deste capítulo, e o mais fácil de entender errado: **a altura que você digita na extrusão é a altura total da peça, medida a partir da mesa (Z = 0) — não a altura acima do plano do sketch**.

A prova está no suporte em L. A parede foi desenhada num sketch aberto sobre a face superior da base — portanto num plano em Z = 5 mm — e extrudada com Height 30. Se a altura fosse relativa ao sketch, o topo da parede estaria em Z = 35 mm. A verificação de impressão e o arquivo 3MF exportado dizem outra coisa: o modelo tem **30 mm de altura total**. O topo da parede está em Z = 30 mm — ou seja, a parede sobe 25 mm acima da base.

A regra, então, é: **Height = coordenada Z do topo da peça**. Para a base, desenhada no plano da mesa (Z = 0), Height 5 significa uma placa de 0 a 5 mm — o que você esperaria. Para a parede, desenhada em Z = 5, Height 30 significa uma parede que termina em Z = 30 — 25 mm acima da base. Se você quiser uma parede de 30 mm acima da base, digite 35.

> **Atenção:** este comportamento foi verificado no modelo do suporte em L (print check: 62,17 × 40 × 30 mm; 3MF: Z de 0 a 30). Ele pode parecer estranho para quem vem de outros CADs, onde a extrusão é relativa ao plano do sketch — mas é o comportamento do OwlCAD em janeiro de 2027. Se uma atualização mudar isso, a verificação de impressão vai denunciar: o tamanho total muda.

## 5.3 Desenhar sobre uma face

A parede do suporte em L não foi desenhada no plano da mesa: foi desenhada **sobre a face superior da base**. O fluxo é: clique na face superior da base na vista 3D e depois clique em **Extrude**. O sketch abre em vista 2D sobre aquela face — a face inteira aparece como um grande retângulo bege, e o desenho que você fizer ali pertence àquele plano.

![O sketch aberto sobre a face superior da base, pronta para receber o retângulo da parede.](imagens/cap-05-01.png)

O painel de novidades de dezembro de 2026 descreve o recurso: "draw on a part's flat face then pull a region out to join or push in to cut (region follows its face)" — desenhe na face plana de uma peça e depois puxe uma região para fora, para unir, ou empurre para dentro, para cortar (a região segue a face). É o gesto central da modelagem sobre peças prontas: a parede nasce grudada na base, no lugar certo, sem que você precise medir a posição.

O retângulo da parede foi desenhado ao longo da borda traseira da face, com cerca de 62 × 5 mm. Ele não foi cotado — e é por isso que a parede terminou com 62,17 mm de largura, ultrapassando a base em ~2 mm à direita, como mostra a captura da parede pronta.

![O retângulo da parede desenhado sobre a face da base.](imagens/cap-05-02.png)

## 5.4 O suporte em L toma forma

Com o retângulo da parede desenhado, **Finish** e altura **30** (que, pela regra da seção 5.2, significa topo em Z = 30). O resultado é a forma em L: base de 60 × 40 × 5 mm e parede de ~62 × 5 mm subindo 25 mm acima da base.

![O suporte em L: base com a parede vertical ao fundo.](imagens/cap-05-03.png)

A cena mostra os dois sólidos como objetos separados — **Extrude 3** (a base) e **Extrude 4** (a parede) — e a timeline registra cada passo. Eles ainda não são uma peça só: são dois sólidos que se tocam. O Capítulo 7 une os dois. Mas antes, o Capítulo 6 abre os furos — porque furar antes de unir é mais fácil de corrigir depois.

> **Na prática:** se a parede ultrapassar a base como aconteceu aqui (62,17 mm contra 60 mm), não volte ao sketch para consertar na mão. O conserto certo é cotar o retângulo da parede — duas cotas, 60 e 5, como no Capítulo 4 — ou usar o **Copy part edges (U)** para copiar a aresta da base para o sketch da parede. O Capítulo 12, problema 12.3, mostra o passo a passo.

---

## 5.5 Sweep e Loft: os outros caminhos do 2D ao 3D

O Extrude empurra um perfil em linha reta; o Revolve gira um perfil em torno de um eixo. Os outros dois botões da seção SKETCH fazem o resto:

- **Sweep:** varre um perfil ao longo de um caminho — um círculo ao longo de uma curva vira um tubo curvo; um retângulo ao longo de uma hélice vira uma mola. O perfil e o caminho são dois sketches: desenhe o caminho primeiro, depois o perfil.
- **Loft:** interpola entre dois ou mais perfis — um quadrado embaixo e um círculo em cima viram uma transição; três perfis viram uma forma orgânica. É a ferramenta do funil, do adaptador, da peça que muda de seção ao longo da altura.

Nenhum dos dois foi usado nos projetos deste guia — o suporte em L, o vaso e a engrenagem não precisam deles. Mas se você precisar de um tubo curvo ou de um adaptador quadrado-para-redondo, são eles — e o gesto é o mesmo do Extrude: sketch, Finish, altura.

## 5.6 Push/pull: empurrar uma face

A ferramenta **Push/pull face** (atalho E) empurra uma face do sólido para dentro ou para fora — sem sketch, sem extrusão. Clique numa face e arraste: a face se move e o sólido se reconstrói, com a operação registrada na timeline como paramétrica ("Push/pull a face to resize (parametric)").

É a ferramenta do ajuste rápido: a parede ficou 2 mm mais alta que o desejado? Empurre a face de cima 2 mm para baixo. A base precisa de 1 mm a mais? Puxe a face de baixo. O valor pode ser digitado — como na extrusão — e a operação fica na timeline, editável. As ferramentas vizinhas fazem o mesmo para arestas e vértices: **Move face (1)**, **Move edge (2)**, **Move vertex (3)** — arrastar uma aresta move a aresta (Alt = para cima/baixo), arrastar um vértice move o canto. E o **Fillet (L)** arredonda uma aresta com um clique — ou um contorno inteiro de uma vez.

> **Na prática:** o push/pull é o corretor de rumo do modelo. Quando a verificação de impressão apontar uma parede fina, não volte ao sketch: empurre a face 0,5 mm e rode a verificação de novo. É mais rápido — e a timeline guarda o passo para você desfazer.


## 5.7 Uma caixa com tampa: o segundo projeto

O suporte em L ensinou extrude com altura absoluta. A caixa com tampa ensina o resto: dois sólidos que se encaixam.

1. **A caixa:** sketch de um retângulo 80 × 60 mm no plano TOP, extrude 40 mm. A caixa é um bloco maciço — por enquanto.
2. **A cavidade:** sketch de um retângulo 76 × 56 mm na face de cima da caixa (clique na face, Sketch), extrude com **profundidade 35 mm para dentro** — a operação de corte. A caixa agora é oca, com parede de 2 mm e fundo de 5 mm. O corte é um Extrude com a opção de subtração — o mesmo gesto do Capítulo 5, com o sentido invertido.
3. **A tampa:** novo sketch no plano TOP, retângulo 80,4 × 60,4 mm — 0,2 mm de folga por lado, a tolerância do Apêndice C. Extrude 5 mm. A tampa é um sólido separado.
4. **O encaixe:** na face de baixo da tampa, um sketch de retângulo 76 × 56 mm, extrude 3 mm para baixo — a aba que entra na caixa. A aba tem a mesma medida da cavidade: 0,2 mm de folga não é necessário aqui, porque a aba é guiada pela cavidade — mas se a aba não entrar, reduza para 75,6 × 55,6 mm.
5. **Verificação:** rode o print check com os dois sólidos selecionados. A caixa e a tampa, como peças separadas, não se sobrepõem — o check deve passar limpo. Exporte em 3MF com "separate parts as objects" e as duas peças saem separadas no fatiador.

O que este projeto ensina: **o corte é um extrude ao contrário**. O mesmo gesto que cria material, com o sentido invertido, tira material. E a tolerância de 0,2 mm por lado é a diferença entre "a tampa fecha" e "a tampa não entra" — a medida mais importante do Apêndice C.


## 5.8 A altura absoluta, em detalhe

A regra do Capítulo 5.4 — a altura do extrude é absoluta, medida a partir da mesa — merece uma tabela, porque é o erro mais comum do guia:

| Sketch | Height digitada | Topo da peça (Z) | Altura real da parede |
|---|---|---|---|
| Na mesa (Z = 0) | 5 | 5 | 5 mm |
| Na face da base (Z = 5) | 5 | 5 | 0 mm (nada acima da base) |
| Na face da base (Z = 5) | 30 | 30 | 25 mm acima da base |
| Na face da base (Z = 5) | 35 | 35 | 30 mm acima da base |

A segunda linha é a armadilha: desenhar na face da base e extrudar 5 mm não cria uma parede de 5 mm — cria uma parede de 0 mm, porque o topo já está em Z = 5. O modelo não muda, e você fica sem entender por que a parede "não apareceu". A regra para não errar: **a altura que você digita é o Z do topo**. Quer uma parede de 25 mm sobre uma base de 5 mm? Digite 30.

E o inverso também vale: para uma peça que precisa ter 30 mm de altura total, com a base de 5 mm, a parede é Height 30 — não 25. O suporte em L deste guia é exatamente esse caso: base 5 mm, parede 25 mm, altura total 30 mm, Height 30.


## 5.9 O que o Extrude não faz

O Extrude é a ferramenta mais usada do OwlCAD — e tem três limites que valem a pena conhecer:

1. **O perfil precisa ser fechado.** Um contorno com uma fresta não extrude — o programa não sabe o que é dentro e o que é fora. Se o Extrude falhar, abra o sketch e procure a fresta: geralmente é um canto sem coincidência (Capítulo 4.13).
2. **O perfil precisa ser simples.** Um contorno que se cruza (um "8") não extrude — o programa não sabe qual região é a peça. Divida o desenho em dois perfis e extrude cada um.
3. **O Extrude não arredonda.** As arestas do sólido extrudado são vivas — 90° exatos. Para arredondar, use o **Fillet (L)** depois, ou desenhe o arredondamento no sketch (o Round corner do painel de novidades). O fillet no sólido é mais rápido; o arredondamento no sketch é mais paramétrico — a escolha é sua.


## 5.10 Medir antes de modelar: o paquímetro e o modelo

O OwlCAD modela em milímetros — e o milímetro do modelo precisa ser o milímetro da peça real. Antes de modelar uma peça que precisa encaixar em outra, meça a outra com o paquímetro e anote as medidas:

1. **Meça o diâmetro do parafuso** — um M3 mede 3,0 mm; um M4, 4,0 mm. O furo com folga é o diâmetro + 0,4 mm (Capítulo 6.9).
2. **Meça a espessura da peça** — a base do suporte em L tem 5 mm; a parede, 5 mm. A espessura é a medida que o extrude precisa.
3. **Meça a distância entre os furos** — no suporte em L, 28 mm entre os centros (X −20 e X 8). A distância entre furos é a medida que mais erra — e a que mais importa, porque os furos precisam alinhar com a outra peça.
4. **Meça a peça impressa depois** — o cubo de 20 mm do Capítulo 3 é o padrão: se ele sair 20,1 mm, a impressora expande 0,05 mm por lado, e os seus furos precisam de 0,1 mm a mais (Apêndice C.4).

O modelo que nasce de medidas anotadas é diferente do modelo que nasce de olho: o primeiro encaixa; o segundo, às vezes. E o OwlCAD guarda as medidas — nas cotas, nas variáveis, na timeline — para você conferir depois.


## 5.11 A base que não é retangular

O suporte em L tem base retangular — mas nem toda base é. Três bases que aparecem em peças reais:

**A base circular:** um sketch com Circle de Ø 60 mm, extrude 5 mm — a base redonda de um suporte de luminária, de um porta-copos, de um pé de mesa. O furo central é um Screw hole no centro (X 0, Y 0).

**A base com cantos arredondados:** um retângulo 60 × 40 mm com Round corner (o arredondamento de canto do painel de novidades) de 5 mm em cada canto — a base que não corta a mão e não prende na bolsa. O arredondamento é feito no sketch, antes do extrude — e é paramétrico: mude o raio e a base muda.

**A base com furo central:** um retângulo 60 × 40 mm com um Circle de Ø 20 mm no centro, extrude 5 mm — a base com passagem de cabo, de eixo, de parafuso. O círculo no sketch vira um furo no sólido — sem o gerador Screw hole, sem Combine. É o furo "à mão" do Capítulo 4.12.

O que as três têm em comum: o sketch define a forma, o extrude define a altura. A forma vem do desenho; a altura, do número.


# Capítulo 6 — Fixadores: furos de parafuso

## 6.1 O que é um fixador no OwlCAD

Um fixador no OwlCAD não é um cilindro que você subtrai: é um objeto paramétrico que já sabe o que é. A seção **FASTENERS** do painel SHAPES tem: **Screw hole** (furo de parafuso), **Insert pocket** (bolsa para inserto), **Nut trap** (alojamento de porca), **Slot** (rasgo), **Washer** (arruela), **Hex nut** (porca hexagonal) e **Standoff** (espaçador). Cada um nasce com os parâmetros certos para o tamanho que você escolhe — e é isso que o separa de um furo desenhado à mão.

Clique em **Screw hole**: um cilindro laranja aparece na origem, e a cena ganha o objeto **Screw hole 5**. Ele ainda não é um furo: é um sólido que ocupa o lugar do furo. O Capítulo 7 explica como ele vira furo de verdade — e por que a ordem importa.

![A ferramenta Screw hole ativa, com o cilindro do furo na origem.](imagens/cap-06-01.png)

## 6.2 O furo M3 com escareado

Selecione o furo e abra o painel **Properties**. O que aparece é uma ficha de parafuso:

- **STANDARD SIZE:** M3 (a lista tem os tamanhos padrão).
- **Clearance / Close / Tap:** folga, justo ou rosca — o tipo de furo.
- **DIMENSIONS:** Hole Ø **3,4 mm**, Depth **12 mm**, Head **Counterbore**, Head Ø **5,9 mm**, Head depth **3 mm**, Sides **Auto 36**.
- **POSITION MM / ROTATION ° / SCALE ×:** como qualquer objeto.

![O painel Properties do furo M3: diâmetro, profundidade, cabeça e posição.](imagens/cap-06-02.png)

Os números fazem sentido para quem imprime: um parafuso M3 precisa de um furo de 3,4 mm para passar com folga (Clearance) — 3,0 mm seria justo (Close) e 2,5 mm seria para abrir rosca (Tap). A cabeça escareada (Counterbore) tem Ø 5,9 mm e 3 mm de profundidade — é o rebaixo onde a cabeça do parafuso se esconde, para o parafuso ficar rente à superfície. A profundidade do furo é 12 mm: mais do que os 5 mm da base, para garantir que o furo atravesse — um furo que termina no meio da peça não é furo, é bolsa.

> **Dica:** "Sides Auto 36" significa que o círculo do furo é aproximado por 36 lados. Para um furo de 3,4 mm, 36 lados são suficientes: o erro de facetamento é menor que 0,01 mm. Se você precisar de um furo mais redondo — para um eixo que gira, por exemplo — aumente os lados. O preço é mais triângulos na exportação.

## 6.3 Posicionar o furo

O furo nasce na origem (X 0, Y 0, Z 0). Para colocá-lo no lugar, use os campos **POSITION MM** do painel Properties. No suporte em L, o primeiro furo foi para **X −20, Y 12**; a cópia foi para **X 8, Y 12** — dois furos alinhados na base, perto da parede, com 28 mm entre centros.

O gesto para editar um campo é: clique no campo, **Ctrl+A** para selecionar tudo, digite o valor, **Enter**. Funciona. O que não funcionou, nesta sessão, foi definir o valor por script (o campo voltava para 0) — os campos são controlados pelo React e só aceitam a digitação real. Se você automatiza alguma coisa por fora, lembre-se disso.

![O furo posicionado em X −20, Y 12, junto à parede da base.](imagens/cap-06-03.png)

A posição Y = 12 merece uma nota: a base vai de Y ≈ −17 a Y ≈ +23, e a parede está na borda traseira (Y ≈ +18 a +23). O furo em Y = 12 fica a cerca de 6 mm da parede — longe o bastante para o escareado de Ø 5,9 mm não invadir a parede, perto o bastante para o parafuso segurar a peça onde ela trabalha. A verificação de impressão confirmou: a parede mínima ficou em ~4,08 mm, bem acima do limite de 0,8 mm.

## 6.4 Duplicar o furo

Com o furo selecionado, o botão **Duplicate** da barra de objetos cria **Screw hole 5 copy** — uma cópia exata, na mesma posição. Mude a posição da cópia (X 8, Y 12) e pronto: dois furos, um só trabalho de parametrização.

O atalho **Ctrl+D** não duplicou nesta sessão quando o foco estava no painel Properties — o botão da barra funcionou. É o segundo gesto de teclado que falha com o foco no painel; o Capítulo 2.4 já registrou o primeiro. Se um atalho não responder, olhe onde está o foco: clique na cena e tente de novo, ou use o botão.

## 6.5 Furar uma face vertical

Um furo na parede do suporte — horizontal, atravessando a parede — pede que o furo seja girado 90° em torno de X. O campo **ROTATION ° X** do painel Properties faz isso: digite 90 e o cilindro do furo deita. A posição, depois, coloca o furo no meio da parede (X −6, Y 20, Z 20, por exemplo).

Nesta sessão, a tentativa de girar o terceiro furo esbarrou num problema de interface: o painel Properties é rolável, e o campo de rotação ficava abaixo da área visível — o clique que deveria cair no campo caiu numa linha da timeline e fez um rollback (Capítulo 8). O furo foi apagado e o suporte ficou com dois furos na base. O gesto está registrado aqui como **não verificado até o fim nesta sessão**: a rotação existe, o campo existe, mas a confirmação visual do furo horizontal ficou para uma próxima sessão. Se você tentar, role o painel Properties até o campo ROTATION ficar visível antes de clicar — e confira o resultado na vista 3D antes de seguir.

> **Atenção:** um furo é um objeto como outro qualquer até você subtraí-lo. Enquanto ele estiver só "em cima" da peça, a verificação de impressão o trata como uma peça separada que se sobrepõe — e avisa. O Capítulo 7 é o que transforma furo em furo.

---

## 6.6 Os outros fixadores

O Screw hole é o mais usado, mas a seção FASTENERS tem seis outros:

- **Nut trap:** o alojamento de porca — um recorte hexagonal onde a porca entra e fica presa, para apertar o parafuso por fora. É o encaixe que dispensa a porca por trás da peça.
- **Insert pocket:** a bolsa para inserto — o recorte onde vai o inserto metálico (o de latão, instalado com ferro de solda), para roscas que precisam aguentar muitos apertos.
- **Slot:** o rasgo — o furo alongado do Capítulo 4.8, como objeto pronto, sem sketch.
- **Washer:** a arruela — o disco que distribui a pressão do parafuso. Como objeto, ela serve para modelar o conjunto parafuso + arruela antes de imprimir.
- **Hex nut:** a porca hexagonal — o objeto da porca, para modelar o conjunto ou para imprimir uma porca de teste.
- **Standoff:** o espaçador — o cilindro que afasta duas placas, com furo para o parafuso. É a peça que segura uma placa eletrônica a 10 mm da base.

Todos têm os mesmos campos do Screw hole: tamanho padrão, diâmetro, profundidade, posição. E todos são objetos que se subtraem ou se unem com o Combine — um Nut trap se subtrai da peça (é um recorte); um Standoff se une (é material).

## 6.7 Porca e parafuso juntos

O conjunto clássico — parafuso + porca + arruela — se modela em três passos: o **Screw hole** com rosca (Tap) ou com folga (Clearance) na peça; a **Hex nut** como objeto, posicionada onde a porca vai ficar; e a **Washer** entre elas. Para imprimir o conjunto, subtraia o furo, una a arruela se ela for impressa junto, e deixe a porca como peça separada (ela imprime solta e rosqueia depois).

O painel de novidades registra que há "new hinges, bearings, snap-fits and bolts with nuts start from them" — novas dobradiças, rolamentos, encaixes e parafusos com porcas começam a partir dos fixadores. Se você precisa de uma dobradiça impressa, comece pelo fixador: ele já tem as medidas certas.


## 6.8 Um suporte com porca embutida

O **Nut trap** merece um exemplo completo, porque é o fixador que mais aparece em peças funcionais — e o que mais confunde quem vem do furo simples:

1. Modele a base do suporte (o suporte em L do Capítulo 5 serve — ou uma placa 60 × 40 × 5 mm).
2. Abra o painel SHAPES, seção FASTENERS, e clique em **Nut trap**.
3. Escolha o padrão **M3** — o Nut trap já vem com o tamanho da porca M3 (5,5 mm entre faces) e o furo de 3,4 mm alinhado.
4. Posicione o Nut trap no lugar: X −20, Y 12 — a mesma posição do furo do suporte em L.
5. **Combine → Subtract** — o Nut trap é um recorte: ele tira da base o espaço da porca e o furo.
6. Imprima a peça, encaixe a porca M3 no recorte (ela entra justa, com um leve aperto) e aperte o parafuso por fora. A porca fica presa no recorte — não gira, não cai.

A diferença para o Screw hole com folga: com o Screw hole, a porca fica solta do lado de fora — você precisa segurá-la com o dedo ou com uma chave. Com o Nut trap, a porca vive dentro da peça. É o encaixe do suporte que vai ser montado e desmontado muitas vezes: o parafuso aperta, a porca não gira, a peça não se desgasta.

> **Atenção:** o Nut trap precisa de folga para a porca entrar — e a folga depende do material e da impressora. Se a porca não entrar, aumente o tamanho do recorte em 0,1 mm e imprima de novo. Se entrar frouxa, diminua 0,1 mm. Imprima um teste pequeno (só o recorte, 10 × 10 × 5 mm) antes da peça inteira.


## 6.9 A tabela dos furos: M2 a M6

Os diâmetros de furo com folga (Clearance) seguem a norma ISO 273, série média — os valores que o gerador Screw hole usa quando você escolhe o padrão:

| Parafuso | Furo com folga (Clearance) | Furo justo (Close) | Furo para rosca (Tap) | Rebaixo da cabeça (counterbore) |
|---|---|---|---|---|
| M2 | 2,2 mm | 2,0 mm | 1,6 mm | 3,8 mm |
| M2,5 | 2,7 mm | 2,5 mm | 2,05 mm | 4,5 mm |
| M3 | 3,4 mm | 3,0 mm | 2,5 mm | 5,9 mm |
| M4 | 4,5 mm | 4,0 mm | 3,3 mm | 7,0 mm |
| M5 | 5,5 mm | 5,0 mm | 4,2 mm | 8,5 mm |
| M6 | 6,6 mm | 6,0 mm | 5,0 mm | 10,0 mm |

O **Clearance** é o furo por onde o parafuso passa livre — o parafuso aperta a peça contra outra. O **Close** é o furo justo — o parafuso passa raspando, para alinhar. O **Tap** é o furo para abrir rosca — o parafuso rosqueia direto no plástico, sem porca. E o **counterbore** é o rebaixo onde a cabeça se esconde — o diâmetro da cabeça mais 0,4 mm de folga.

> **Na prática:** para uma peça impressa que vai ser montada e desmontada, use Clearance + Nut trap (Capítulo 6.8) — o parafuso passa livre e a porca fica presa na peça. Para uma peça que nunca vai ser desmontada, o Tap funciona — mas a rosca no plástico se desgasta a cada aperto. E nunca use Close numa peça impressa sem testar: a contração do material pode fechar o furo.


# Capítulo 7 — Combine: unir, subtrair, intersectar

## 7.1 Por que combinar

O suporte em L, no fim do Capítulo 6, era quatro objetos: dois sólidos (base e parede) e dois furos. Quatro objetos que se tocam não são uma peça: são quatro peças que ocupam o mesmo lugar. A verificação de impressão disse isso com todas as letras: "5 part pairs overlap — they'll fuse into one piece when printed" — cinco pares de peças se sobrepõem, e vão se fundir numa peça só quando impressos. E completou: "If they're meant to be one part, combine them." — se a intenção é que sejam uma peça só, combine-as.

O botão **Combine**, na barra de objetos, só aparece com dois ou mais objetos selecionados. Com um só, clicar nele não faz nada. Selecione dois objetos — na cena ou na árvore da SCENE — e o menu abre:

![O menu Combine: Union, Merge, Subtract, Intersect e Hull.](imagens/cap-07-01.png)

- **Union:** une os sólidos num só.
- **Merge (bridge gap):** une sólidos com um vão entre eles, construindo uma ponte.
- **Subtract:** subtrai o segundo do primeiro — o que faz um furo.
- **Intersect:** fica só com o volume comum aos dois.
- **Hull:** a casca convexa que envolve os dois.

## 7.2 Unir a base e a parede

Selecione **Extrude 3** (a base) e **Extrude 4** (a parede) e clique em **Combine → Union**. A cena ganha o objeto **Union 7**, com os dois extrusões aninhados dentro. A timeline registra o passo. A peça continua com as mesmas medidas — 62,17 × 40 × 30 mm — mas agora é um sólido só.

![A união da base com a parede: Union 7 na árvore da cena.](imagens/cap-07-02.png)

Um detalhe da seleção: na árvore da SCENE, **Shift+clique seleciona uma faixa** — clicar em Union 7 e depois Shift+clicar em Screw hole 5 selecionou quatro objetos (Union 7, Extrude 3, Extrude 4 e Screw hole 5), não dois. O resultado, neste caso, foi correto mesmo assim — mas se você precisa selecionar exatamente dois objetos que não são vizinhos na árvore, clique no primeiro, segure **Ctrl** e clique no segundo. Shift é faixa; Ctrl é adição.

## 7.3 Subtrair os furos

Com a união pronta, subtraia os furos, um de cada vez. Selecione **Union 7** primeiro e **Screw hole 5** depois — a ordem importa: o Subtract mantém o primeiro objeto e subtrai os demais — e clique em **Combine → Subtract**. A cena ganha **Difference 8**, com a união e o furo aninhados. O volume cai de 19,77 cm³ para 19,61 cm³: o furo cortou 0,16 cm³, que é o volume do furo de Ø 3,4 mm com o escareado de Ø 5,9 mm.

Repita para a cópia: **Difference 8** menos **Screw hole 5 copy** dá **Difference 9**. O volume cai para 19,45 cm³. A árvore final fica:

- **Difference 9**
  - **Difference 8**
    - **Union 7**
      - Extrude 3 (base)
      - Extrude 4 (parede)
    - Screw hole 5
  - Screw hole 5 copy

![A segunda subtração: Difference 9 com os dois furos cortados.](imagens/cap-07-03.png)

A verificação de impressão, rodada de novo, confirmou: **zero pares sobrepostos**. A peça é um sólido só, com dois furos de verdade — visíveis na vista 3D como cilindros vazados na base, com o rebaixo do escareado.

> **Na prática:** a ordem certa é **unir primeiro, furar depois**. Se você subtrair o furo da base antes de unir a parede, o furo continua certo — mas a timeline fica mais difícil de ler, e qualquer mudança na parede exige refazer a subtração. Unir tudo e depois furar deixa a árvore legível: uma união, duas diferenças, fim.

## 7.4 Os outros Combine

**Intersect** é o menos usado em peças funcionais, mas é o mais rápido para aparar: intersectar uma peça com uma caixa corta tudo o que sai da caixa. **Hull** envolve dois sólidos numa casca convexa — útil para suportes e para "esticar" uma forma entre dois pontos. **Merge** é a união para peças que não se tocam: ele constrói uma ponte entre elas. Nenhum dos três foi usado nos projetos deste guia; os três estão no menu, com os mesmos gestos do Union e do Subtract.

---

## 7.5 Merge, Intersect e Hull com exemplos

Os três Combine que o suporte em L não usou merecem um exemplo cada — porque um dia você vai precisar deles e o menu não explica.

**Merge (bridge gap):** dois sólidos separados por um vão. O Union falharia — não há interseção para unir. O Merge constrói uma ponte entre eles. Use para ligar duas torres com uma viga, ou duas placas com um suporte, sem desenhar a viga: selecione as duas, Merge, e a ponte aparece com a espessura que você definir.

**Intersect:** fica só com o volume comum. Use para aparar: intersecte a peça com uma caixa e tudo o que sair da caixa some. É o jeito mais rápido de cortar uma peça ao meio sem desenhar um plano de corte — e é o par do Split for printing (C), que divide a peça ao longo de um plano para imprimir em duas partes.

**Hull:** a casca convexa que envolve os dois sólidos — como se você esticasse um plástico sobre eles. Use para suportes orgânicos, para "esticar" uma forma entre dois pontos, ou para criar a base de uma peça que precisa de volume sem detalhe. O Hull de uma esfera e um cubo é uma forma que abraça os dois.

## 7.6 A ordem das operações importa

A timeline registra a ordem em que você combinou — e a ordem muda o resultado. Union e Intersect são comutativos (A ∪ B = B ∪ A); Subtract não é (A − B ≠ B − A). Subtrair o furo da base dá uma base furada; subtrair a base do furo dá um cilindro com um buraco de base — que não é o que você quer.

A regra é: **o primeiro selecionado é o que fica**. Selecione o sólido que vai sobreviver primeiro, depois o cortador. E leia a árvore depois: Difference 8 mostra Union 7 primeiro e Screw hole 5 depois — o sobrevivente e o cortador, nessa ordem. Se a ordem estiver invertida, desfaça e refaça: não há como trocar a ordem de um Difference pronto sem refazê-lo.


## 7.7 Editar a base e ver tudo atualizar

O teste que prova que o modelo é paramétrico: mude a base e veja o resto acompanhar.

1. Clique no passo **Extrude 3** na timeline — o modelo volta ao estado da base, com a parede e os furos escondidos.
2. No painel Properties, mude a **Height** de 5 para 6 mm.
3. Clique no último passo da timeline — o modelo volta ao topo, agora com a base de 6 mm.
4. A parede, que foi desenhada na face de cima da base, subiu 1 mm junto — ela nasce em Z = 6 agora. A altura total continua 30 mm (o Height da parede é absoluto), então a parede ficou com 24 mm acima da base em vez de 25 mm.
5. Os furos, que foram posicionados em Z por cima da base, continuam no lugar — a posição deles é X e Y, não Z.

O que mudou e o que não mudou é a lição: **o que foi desenhado sobre a base acompanha a base; o que foi medido em absoluto não acompanha**. A parede acompanha porque nasceu na face; a altura total não acompanha porque é absoluta. Se você quiser que a altura total acompanhe, use uma variável (Capítulo 2.12): `total_height = 30`, e a parede com Height `= total_height`.


## 7.8 O que a timeline não guarda

A timeline guarda os passos do modelo — mas não guarda tudo. O que ela não guarda:

- **A posição da câmera.** A órbita, o zoom e o pan não são passos — são a vista. Voltar na timeline não volta a câmera.
- **A visibilidade.** Esconder um objeto (o olho na árvore) não é um passo — é um estado da vista. O objeto escondido continua no modelo.
- **O tema e as preferências.** Light/Dark, snap, unidades — são configurações do editor, não do documento.
- **Os comentários.** Os Comments vivem no documento, mas não na timeline — um comentário não é um passo do modelo.

E o que a timeline guarda, mas não mostra: os valores antigos de cada passo. Quando você muda a altura da base de 5 para 6 mm, o valor 5 some da timeline — fica só o 6. Se precisar do valor antigo, o **Version history** (Capítulo 8.5) tem a versão anterior do documento inteiro — com o 5 ainda lá.


# Capítulo 8 — Timeline: voltar no tempo sem medo

## 8.1 O que a timeline é

A **TIMELINE**, na parte inferior da tela, é a história do modelo em passos: cada forma adicionada, cada sketch, cada combinação, cada movimento vira um passo com nome — "Add Box 1", "Add Extrude 3", "Resize face", "Add Screw hole 5", "Move Screw hole 5", "Union", "Difference". O painel diz: "Your edits show up here as a timeline you can scrub, retro-edit, and branch." — as suas edições aparecem aqui como uma timeline que você pode percorrer, reeditar e ramificar.

Percorrer é clicar num passo: o modelo volta àquele ponto, com os passos posteriores escondidos (fantasmas). Reeditar é mudar um passo antigo e ver o resto se reconstruir. Ramificar é criar uma variação a partir de um ponto antigo sem apagar o caminho principal.

## 8.2 Voltar e voltar ao topo

Clique num passo antigo e o modelo regride: as peças dos passos posteriores somem da cena, e aparece o toast "Earlier step · N hidden" (passo anterior · N escondidos), com o botão **Restore**. Para voltar ao topo — ao estado atual do modelo — clique no **último passo** da lista. Não clique no toast.

![O rollback: o modelo regrediu ao cubo, com os passos posteriores escondidos.](imagens/cap-08-01.png)

Dois aprendizados desta sessão. Primeiro: **o botão Restore do toast é destrutivo**. Ele pergunta "Restore to this point? This discards the N later steps." — restaurar para este ponto? Isso descarta os N passos posteriores. Cancelar mantém tudo; confirmar apaga os passos. O nome "Restore" sugere desfazer um erro; o efeito é apagar trabalho. Se você clicou num passo antigo por engano, **não clique em Restore**: clique no último passo da timeline.

Segundo: **não estime a posição da linha da timeline na captura de tela** — meça no DOM ou clique com calma. Nesta sessão, três cliques no que parecia ser a linha "Add Screw hole 6" caíram na linha "Add Screw hole 5 copy" e deixaram o modelo com 1 e depois 2 passos escondidos. A linha certa era a do topo da lista, alguns pixels acima do que a imagem sugeria. O conserto foi sempre o mesmo: clicar na linha do último passo.

## 8.3 Editar um passo antigo

Clique num passo antigo, mude um valor — por exemplo, a altura da extrusão da base, de 5 para 8 mm — e volte ao topo: a parede, os furos e as combinações se reconstruem sobre a base nova. É o paramétrico funcionando: a timeline não é um histórico morto, é uma receita viva.

Se a mudança quebrar um passo posterior — um furo que caia fora da peça, uma parede que não encontra mais a base — o OwlCAD mostra o erro no passo. Não apague o passo quebrado de imediato: volte ao passo que você mudou e ajuste o valor. A maioria das quebras de timeline é um número que ficou fora do intervalo, não um modelo perdido.

## 8.4 Ramificar

A timeline do OwlCAD permite **branch** — ramificar. A partir de um passo antigo, você pode seguir um caminho diferente sem apagar o original: é assim que se testa "e se a parede tivesse 40 mm em vez de 30?" sem duplicar o documento. A ramificação não foi exercitada nos projetos deste guia; o gesto está no menu do passo, e o painel de novidades registra que a timeline suporta "scrub, retro-edit, and branch" desde o início.

> **Dica:** antes de uma mudança arriscada — uma subtração grande, uma reorganização da árvore — duplique o documento (File → Download a copy .owlcad) ou anote o passo atual. A timeline protege contra erros pequenos; o arquivo .owlcad protege contra erros grandes.

![A diferença final do suporte em L, com a árvore completa na cena.](imagens/cap-08-02.png)

---

## 8.5 Version history: a timeline com memória

A timeline é a história do modelo **nesta sessão de edição**; o **Version history** (File → Version history, ou o botão no rodapé da timeline) é a história do documento **no tempo**. Cada salvamento vira uma versão — "v2, 3m ago, latest" — com o botão **Restore** para voltar a ela.

A diferença é de alcance: a timeline volta passos; o version history volta versões. Se você apagou uma peça ontem e só percebeu hoje, a timeline não ajuda — o version history sim. E o Restore da versão, como o da timeline, descarta o que veio depois: faça um Download a copy (.owlcad) antes de restaurar, para não perder o estado atual.

## 8.6 Quando a timeline quebra

Uma timeline quebra quando um passo posterior depende de algo que um passo anterior mudou: você apagou a aresta que o furo usava de referência, ou mudou a altura da base e a parede ficou flutuando. O passo quebrado aparece marcado na timeline — geralmente em vermelho ou com um aviso.

O conserto é quase sempre local: volte ao passo que você mudou, ajuste o valor para um que não quebre o resto, e volte ao topo. Se o passo quebrado for um sketch, abra-o e veja o que mudou: uma cota que aponta para uma aresta que não existe mais, uma restrição que perdeu o par. Apagar o passo quebrado é o último recurso — e, antes de apagar, duplique o documento: o passo quebrado pode conter o único registro de uma medida que você vai precisar.


## 8.7 Branching: dois caminhos para o mesmo modelo

A timeline tem uma operação que os outros guias desta série não têm: **o branching** — ramificar. Quando você volta a um passo antigo e faz uma edição, o OwlCAD não apaga os passos posteriores: ele cria um ramo. O modelo passa a ter dois caminhos a partir daquele passo — o original e o novo — e você pode alternar entre eles.

O uso prático é o teste A/B: volte à base do suporte em L, mude a largura de 60 para 80 mm, e veja o modelo com a base maior — sem perder o modelo de 60 mm. O ramo novo tem a base de 80 mm; o ramo antigo tem a de 60 mm. Compare os dois, escolha o melhor, e continue nele. O outro ramo fica guardado na timeline.

> **Atenção:** o branching é poderoso e confuso — dois ramos significam dois modelos, e é fácil editar o ramo errado. Use-o para testes curtos, e volte ao ramo principal assim que decidir. E lembre-se do Restore: ele descarta os passos posteriores — o branching não descarta, mas o Restore sim.


# Capítulo 9 — Revolve: o vaso

## 9.1 O que o Revolve faz

O **Revolve** gira um perfil 2D em torno de um eixo e cria um sólido de revolução — um vaso, um copo, um pino, uma polia. É a ferramenta mais rápida do OwlCAD para qualquer peça redonda: em vez de empilhar cilindros, você desenha o perfil de lado e gira.

O botão **Revolve** do painel SHAPES abre o sketch em vista 2D Top, com o aviso: "Click points right of the axis to draw the profile to revolve" — clique em pontos à direita do eixo para desenhar o perfil a girar. O eixo é a linha verde vertical no meio da vista. O perfil tem que ficar à direita dele: o que está à esquerda do eixo não gira, ou gira errado.

![O sketch do Revolve aberto, com o eixo verde e o aviso para desenhar à direita dele.](imagens/cap-09-01.png)

## 9.2 Desenhar o perfil do vaso

O perfil do vaso deste guia foi desenhado com a ferramenta **Line (L)**, em 11 pontos, sempre à direita do eixo:

1. Base interna, perto do eixo.
2. Base externa — o fundo do vaso.
3. Parede externa inferior.
4. Parede externa superior, estreitando.
5. Pescoço.
6. Borda externa.
7. Borda interna.
8. Pescoço interno.
9. Parede interna.
10. Fundo interno.
11. Fechamento, de volta ao ponto inicial.

Ao clicar no ponto inicial, o contorno fecha: "Outline closed: click to start another line, or pick Select to move or add points, then Finish (↵)" — contorno fechado: clique para começar outra linha, ou escolha Select para mover ou adicionar pontos, depois Finish.

![O perfil do vaso fechado, à direita do eixo de revolução.](imagens/cap-09-02.png)

O perfil é a seção transversal do vaso: a linha de fora é a parede externa, a linha de dentro é a cavidade, e a faixa entre elas é a espessura da parede. Desenhar o perfil é desenhar o vaso de lado, cortado ao meio. Se a parede ficar fina demais no desenho, o vaso sai fino demais na impressão — a verificação de impressão vai avisar (Capítulo 13).

> **Dica:** desenhe o perfil com a ferramenta Line e pontos retos, como neste guia, se quiser um vaso geométrico. Se quiser curvas suaves, use a ferramenta **Curve** no lugar da Line: os pontos viram âncoras de uma curva, e o vaso sai arredondado. O painel de novidades de dezembro de 2026 registra que o Fillet e o Offset aceitam curvas livres — dá para arredondar a borda do vaso no sketch, antes de girar.

## 9.3 Girar e conferir

Clique em **Finish**. O OwlCAD gira o perfil 360° em torno do eixo e cria o **Revolve 4**: um vaso oco, com borda e cavidade visíveis. O painel Properties confirma: **62 × 62 × 80 mm**, **880 tris**, **Arc 360°**, **Sides Auto**.

![O vaso pronto: 62 × 62 × 80 mm, oco, com a borda visível.](imagens/cap-09-03.png)

O campo **Arc** é o ângulo de revolução: 360° é a volta completa. Digite 180° e o vaso vira meia peça — útil para tampas, calhas e peças que se imprimem em duas metades. O campo **Sides** controla o facetamento da revolução (Auto, neste caso, escolheu sozinho).

O vaso tem 80 mm de altura e 62 mm de diâmetro — cabe na Prusa CORE One (250 × 220 × 270 mm) com folga. É uma peça imprimível sem suporte: as paredes são quase verticais, o fundo é plano e a borda não tem overhang. A verificação de impressão do Capítulo 13 confirma.

> **Na prática:** o perfil do vaso é o lugar onde se decide a espessura da parede. Meça a distância entre a linha externa e a interna no seu desenho: se for menor que 1,2 mm (três perímetros de bico 0,4 mm), o fatiador vai sofrer. Para um vaso decorativo, 2 mm é confortável; para um copo que vai segurar peso, 3 mm.

---

## 9.4 O vaso com curvas: a ferramenta Curve

O vaso deste guia tem paredes retas porque o perfil foi desenhado com Line. Para um vaso com curvas suaves — bojo redondo, pescoço afilado — desenhe o perfil com a ferramenta **Curve**: cada clique é uma âncora, e a curva passa suave por elas. O resultado, girado, é um vaso orgânico — e a diferença na impressão é visível: sem facetas, sem quinas.

O painel de novidades registra que o **Offset** e o **Fillet** aceitam curvas livres desde dezembro de 2026 — dá para desenhar o perfil externo com Curve, dar Offset para dentro (a espessura da parede) e arredondar a borda com Fillet, tudo no sketch, antes de girar. É o fluxo completo do vaso redondo em três ferramentas.

## 9.5 Revolve parcial: meias peças

O campo **Arc** do Revolve não precisa ser 360°. Com 180°, o perfil gira meia volta e cria meia peça — uma calha, uma tampa, uma concha. Com 90°, um quarto de peça. O uso mais comum é a peça que se imprime em duas metades e se cola depois: modele o perfil completo, gire 180°, duplique, gire a cópia 180° no sentido oposto, e você tem as duas metades — cada uma deitada na mesa, sem suporte, com a face plana para baixo.

> **Atenção:** um revolve parcial tem duas faces planas expostas — o corte. Se a peça for imprimir as duas metades coladas, deixe 0,2 mm de folga no corte ou as metades não assentam. Se for imprimir uma só metade como peça final, a face do corte é a face que vai na mesa — e precisa estar plana.


## 9.6 Variações do vaso: três perfis, três vasos

O mesmo gesto — perfil + Revolve 360° — faz três vasos diferentes. O perfil é o que muda:

| Vaso | Perfil | Resultado |
|---|---|---|
| Cilíndrico | Retângulo 62 × 80 mm, oco | Um copo reto, com parede vertical |
| Cônico | Trapézio — base 40 mm, boca 62 mm | Um vaso que abre para cima |
| Bojo | Perfil com Curve — base 30 mm, bojo 62 mm, pescoço 40 mm | Um vaso redondo, com pescoço |

O vaso deste guia é o cilíndrico com detalhe: a parede externa reta, o pescoço afilado, a borda arredondada, a cavidade interna. Para o bojo, desenhe o perfil com a ferramenta **Curve** (Capítulo 9.4) — cada clique é uma âncora, e a curva passa suave por elas. Para o cônico, desenhe o trapézio com Line e cote os dois diâmetros.

O que os três têm em comum: o perfil é fechado, está à direita do eixo, e o Revolve é 360°. O que muda é só o desenho — e é isso que o Revolve ensina: **a forma vem do perfil, não da ferramenta**.


# Capítulo 10 — Mecanismos: engrenagens e roscas

## 10.1 Engrenagem reta (Spur gear)

A seção **MECHANISM** do painel SHAPES tem cinco geradores: **Spur gear** (engrenagem reta), **Ring gear** (engrenagem anelar), **Rack** (cremalheira), **Thread** (rosca) e **Worm** (rosca sem-fim). Clique em **Spur gear** e uma engrenagem aparece na origem — com dentes de verdade, não um cilindro dentado de mentirinha.

O painel Properties da engrenagem deste guia — **Spur gear 5**, 44 × 44 × 6 mm, 2.704 tris — mostra o que o gerador sabe:

- **Pitch Ø 40 mm** — o diâmetro primitivo, onde as engrenagens se tocam.
- **Module 2 mm** — o módulo, que define o tamanho do dente.
- **Teeth 20** — o número de dentes.
- **Pressure ∠ 20°** — o ângulo de pressão do dente involuto.
- **Helix ∠ 0°** — o ângulo de hélice (0° é engrenagem reta; diferente de zero é helicoidal).
- **Cone angle 0°** — o ângulo de cone (diferente de zero é engrenagem cônica).
- **Thickness 6 mm** — a espessura.
- **Bore Ø 5 mm** — o furo central, **Round** (redondo).
- **Backlash 0 mm** — a folga entre dentes.
- **Bore sides Auto 36** — o facetamento do furo.
- **Tooth depth 4,5 mm** e **Tooth tip 1,39 mm** — a profundidade do dente e a espessura da ponta, calculadas.

![A engrenagem reta de 20 dentes com a rosca M3 no centro.](imagens/cap-10-01.png)

As relações entre os números são as da teoria de engrenagens: Ø primitivo = módulo × dentes (2 × 20 = 40 mm). Ø externo = Ø primitivo + 2 × módulo (40 + 4 = 44 mm) — é o 44 × 44 do painel. Se você mudar os dentes para 40, o Ø primitivo vai para 80 mm e a engrenagem dobra de tamanho; se mudar o módulo para 1, os dentes ficam menores e mais numerosos no mesmo diâmetro. O gerador recalcula tudo — é paramétrico de verdade, não uma malha congelada.

> **Dica:** para um par de engrenagens que engrenam, use o **mesmo módulo** nas duas e some os dentes para achar a distância entre centros: distância = módulo × (dentes1 + dentes2) / 2. Uma engrenagem de 20 dentes e outra de 40 dentes, módulo 2, têm centros a 60 mm. O gerador "Customizable Gear Pair" dos templates já faz essa conta — e o painel de novidades registra que a distância entre centros e a fase do engrenamento acompanham automaticamente.

## 10.2 Rosca (Thread)

O gerador **Thread** cria uma rosca — externa ou interna — a partir de um padrão. O exemplo deste guia é uma **Thread 6** M3: **8 × 8 × 16 mm**, **11,2k tris**, com:

- **STANDARD SIZE: M3** — o padrão métrico.
- **Diameter 8 mm** e **Pitch 1,25 mm** — o diâmetro e o passo.
- **Form: ISO / Unified 60°** — o perfil do filete. As opções são: ISO / Unified 60°, American National 60° (hose), Lead screw, None, Trapezoidal 30° e ACME 29°.
- **Starts 1** — o número de entradas da rosca.
- **Length 16 mm** — o comprimento.
- **Kind: External / Internal** — rosca externa (parafuso) ou interna (porca).
- **Mates with: Printed part / Metal hardware** — com o que a rosca vai se acoplar: peça impressa ou ferragem de metal. A escolha muda a folga: uma rosca impressa que vai receber um parafuso de metal precisa de mais folga do que uma rosca que vai receber outra peça impressa.
- **Hand: Right / Left** — rosca direita ou esquerda.
- **Sides Auto 36** — o facetamento.

![O painel Properties da rosca M3: diâmetro, passo, perfil, comprimento e sentido.](imagens/cap-10-02.png)

Onze mil triângulos para uma rosca de 16 mm é muito — e é o preço do filete real: cada volta do filete precisa de muitos segmentos para parecer redonda. Para imprimir, isso não é problema (o fatiador lida bem); para exportar, o arquivo fica maior. Se a rosca for só decorativa, diminua os lados. Se for funcional — um parafuso que vai rosquear de verdade — mantenha.

> **Atenção:** rosca impressa em FDM funciona, mas tem limites. Um passo de 1,25 mm com bico de 0,4 mm imprime bem; um passo menor que 0,8 mm vira ruído. E rosca impressa contra rosca impressa precisa de folga: o campo **Mates with** existe para isso — use "Printed part" quando os dois lados forem impressos. O Capítulo 13, problema 12.9, trata do caso em que a rosca não rosqueia.

## 10.3 Os outros mecanismos

- **Ring gear:** a engrenagem anelar — dentes para dentro, para caixas planetárias. O template "Customizable Planetary" dos templates (Capítulo 11) usa uma: sol, três planetas e anel que continuam engrenados em qualquer número de dentes.
- **Rack:** a cremalheira — a engrenagem esticada em linha reta, para transformar rotação em movimento linear.
- **Worm:** a rosca sem-fim — para reduções grandes com uma só peça.
- **Gear Pair e Planetary:** não estão no painel SHAPES; estão nos **templates** (Capítulo 11), como geradores com sliders de dentes, módulo, espessura e furo.

---

## 10.4 Ring gear, Rack e Worm

Os três mecanismos que o projeto deste guia não usou:

- **Ring gear:** a engrenagem anelar — os dentes ficam na face interna do anel. É a peça externa de uma caixa planetária: o sol gira no centro, os planetas giram entre o sol e o anel. O template **Customizable Planetary** ("A sun, three planets and a ring that stay meshing at any tooth count") é o conjunto pronto — sol, três planetas e anel que continuam engrenados em qualquer número de dentes.
- **Rack:** a cremalheira — a engrenagem "esticada" em linha reta. Serve para transformar rotação em movimento linear: o pinhão gira, a cremalheira anda. O módulo tem que ser o mesmo do pinhão.
- **Worm:** a rosca sem-fim — um parafuso que engrena com uma engrenagem helicoidal e dá reduções enormes (40:1, 60:1) numa só etapa. É a redução do portão automático, do guincho, do foco de telescópio.

Os três têm os mesmos campos da Spur gear — módulo, dentes, espessura, furo — com os campos próprios de cada um (o Worm tem passo e diâmetro da rosca; o Rack tem comprimento e número de dentes).

## 10.5 Um par de engrenagens que engrena

O teste de fogo de uma engrenagem é engrenar com outra. O fluxo é:

1. Crie a primeira engrenagem (Spur gear, módulo 2, 20 dentes).
2. Crie a segunda (Spur gear, módulo 2, 40 dentes) — **o mesmo módulo é obrigatório**.
3. Posicione a segunda a **60 mm** da primeira: distância entre centros = módulo × (dentes1 + dentes2) / 2 = 2 × (20 + 40) / 2 = 60 mm.
4. Gire a segunda de meio passo de dente (9°, para 20 dentes: 360° / 20 / 2) para os dentes se intercalarem, não se chocarem.
5. Rode a verificação: se as engrenagens se sobrepuserem, a distância está errada; se houver um vão, a folga (Backlash) precisa aumentar.

O template **Customizable Gear Pair** faz os passos 2 a 4 sozinho: "Two meshing involute gears with a live ratio — set the pinion and gear teeth; the centre distance and mesh phase track automatically." — duas engrenagens involutas com relação viva: ajuste os dentes do pinhão e da engrenagem; a distância entre centros e a fase do engrenamento acompanham automaticamente. Se você precisa de um par que funciona na primeira impressão, comece pelo template. Se você precisa entender por que funciona, faça à mão uma vez.


## 10.6 A caixa planetária pelo template

O template **Customizable Planetary** é o projeto mais ambicioso desta série — e o melhor teste do que o OwlCAD faz bem:

1. Abra **File → New from template…** e escolha **Customizable Planetary** (MECHANISMS).
2. O template cria o conjunto: **sol** (a engrenagem central), **três planetas** (as engrenagens ao redor) e o **anel** (Ring gear) que envolve tudo.
3. Os parâmetros são vivos: mude o número de dentes do sol e os planetas e o anel se ajustam — "the centre distance and mesh phase track automatically", como no Gear Pair. A relação sol/planeta/anel é o que define a redução: com sol de 12 dentes e anel de 48, a redução é de 5:1.
4. Rode a verificação: as engrenagens se tocam (é o engrenamento), mas não se sobrepõem — o check deve passar, com o aviso de contato entre as peças.
5. Exporte em 3MF com "separate parts as objects" e imprima sol, planetas e anel separados. Monte: o sol no centro, os planetas ao redor, o anel por fora. Gire o sol — os planetas giram, o anel fica parado (ou gira, se você segurar o sol).

O que a caixa planetária ensina: **o OwlCAD modela relações, não só peças**. A distância entre centros e a fase do engrenamento são calculadas, não desenhadas — e é isso que "paramétrico" significa quando o modelo tem mais de uma peça.


## 10.7 A rosca que segura: o parafuso impresso

A rosca M3 deste guia (Ø 8 mm, passo 1,25 mm, 16 mm) é um exemplo — mas o parafuso impresso que você vai usar de verdade tem outras medidas. A tabela dos parafusos impressos mais comuns:

| Parafuso | Diâmetro | Passo | Comprimento | Uso |
|---|---|---|---|---|
| M3 impresso | 8 mm | 1,25 mm | 16 mm | Parafuso curto, peças pequenas |
| M4 impresso | 10 mm | 1,5 mm | 20 mm | Parafuso médio, suportes |
| M5 impresso | 12 mm | 1,75 mm | 25 mm | Parafuso longo, estruturas |
| M6 impresso | 14 mm | 2,0 mm | 30 mm | Parafuso de estrutura |

O diâmetro do parafuso impresso é maior que o do parafuso de metal com o mesmo nome — porque o filete impresso precisa ser grosso para não quebrar. Um M3 de metal tem 3 mm de diâmetro; um M3 impresso, no gerador, tem 8 mm — o filete é o que dá a força. E o passo mínimo é 0,8 mm (Capítulo 12.9): abaixo disso, o filete não imprime.

Para a porca que rosqueia no parafuso impresso, use o gerador Thread com **Kind Internal** e o mesmo diâmetro e passo — e o **Mates with** em **Printed part**, para a folga certa. Imprima um teste curto (10 mm) antes do parafuso inteiro.


## 10.8 A matemática da engrenagem: módulo, dentes e distância

A engrenagem parece complicada, mas tem três fórmulas — e só três:

**Ø primitivo = módulo × dentes.** É o diâmetro onde os dentes de duas engrenagens se tocam. Módulo 2, 20 dentes: Ø primitivo 40 mm. É o número que o gerador mostra no painel Properties — e o que você usa para posicionar a engrenagem.

**Ø externo = Ø primitivo + 2 × módulo.** É o diâmetro da ponta dos dentes. Módulo 2, 20 dentes: 40 + 4 = 44 mm. É o tamanho que a engrenagem ocupa de verdade — e o que a verificação de impressão mede (a Spur gear deste guia tem 44 × 44 × 6 mm).

**Distância entre centros = módulo × (dentes1 + dentes2) / 2.** É a distância para duas engrenagens engrenarem sem folga e sem aperto. Módulo 2, 20 e 40 dentes: 2 × 60 / 2 = 60 mm. É o número do Capítulo 10.5 — e o que o template Gear Pair calcula sozinho.

**Relação = dentes2 / dentes1.** É quantas voltas o pinhão dá para cada volta da engrenagem. 20 e 40 dentes: relação 2:1 — o pinhão gira duas vezes para cada volta da engrenagem. Para uma redução de 5:1, use 12 e 60 dentes — ou a caixa planetária do Capítulo 10.6, que dá 5:1 com sol de 12 e anel de 48.

> **Na prática:** não decore as fórmulas — decore o módulo. O módulo é o que precisa ser igual nas duas engrenagens; o resto o gerador calcula. Duas engrenagens de módulo diferente não engrenam, por mais que os dentes pareçam iguais.

## 10.9 A rosca impressa vs. a rosca de metal

A rosca que o gerador Thread cria é uma rosca impressa — e ela não é igual à rosca de metal com o mesmo nome:

| | Rosca de metal M3 | Rosca impressa M3 (gerador) |
|---|---|---|
| Diâmetro | 3 mm | 8 mm |
| Passo | 0,5 mm | 1,25 mm |
| Filete | Fino, preciso | Grosso, robusto |
| Material | Aço, latão | PLA, PETG |
| Uso | Apertar peças | Imprimir peças que rosqueiam |

A rosca impressa é maior porque o filete impresso precisa ser grosso para não quebrar — um filete de 0,5 mm de passo, impresso com bico 0,4 mm, vira ruído. O passo mínimo imprimível é 0,8 mm (Capítulo 12.9) — e o gerador usa 1,25 mm para o M3 porque é o passo que imprime bem e rosqueia bem.

Quando a rosca impressa precisa casar com metal — um parafuso impresso numa porca de metal, ou uma porca impressa num parafuso de metal — o campo **Mates with** existe para isso: escolha **Metal hardware** e o gerador ajusta a folga. Quando os dois lados são impressos, escolha **Printed part** — a folga é maior, porque os dois lados contraem.


# Capítulo 11 — Geradores, biblioteca e templates

## 11.1 O painel Generate: peças que se fazem sozinhas

O trilho esquerdo tem dois painéis que geram peças: **AI** (que é Pro) e **Generate** (que é grátis). O **Generate** é uma coleção de geradores paramétricos — peças inteiras que nascem de sliders, não de sketch:

![O painel Generate: enclosures, storage, containers, mounts e clamps.](imagens/cap-11-01.png)

- **ENCLOSURES:** Enclosure, Snap-fit, Annular snap.
- **STORAGE:** Gridfinity, Drawer organizer, Battery holder, Cabinet handle.
- **CONTAINERS:** Threaded jar, Vase & planter, Funnel & measuring scoop, Seed tray, Bottle cap.
- **MOUNTS:** Board mount, Electronics tray, Cable clip, Wall mount, VESA mount, Motor mount, Phone stand, LED strip channel.
- **CLAMPS:** (a lista continua abaixo da dobra).

Cada gerador abre um painel de sliders — largura, altura, espessura de parede, diâmetro, passo de rosca — e a peça se reconstrói ao vivo. O **Threaded jar** ("A screw-top container that prints as two parts and threads together — set the diameter, height, wall and thread pitch") é o exemplo perfeito: duas peças que rosqueiam, geradas por quatro sliders. O **Project Box** é "a two-part electronics enclosure — base plus an inset lid with screw bosses", e o **Board Mount** é "a mounting plate with standoffs for a single-board computer — pick your board from the preset list, or enter a custom hole pattern".

> **Dica:** os geradores são o atalho mais rápido do OwlCAD para peças funcionais — e o melhor lugar para aprender paramétrico: mexa num slider e veja a peça mudar. Depois, abra o sketch que o gerador criou e veja como ele foi construído. É engenharia reversa com o modelo na mão.

## 11.2 A biblioteca de peças (Parts library)

O botão **Library**, no topo do painel SHAPES, abre o diálogo **Parts library** — "Search the whole library…" — com coleções e peças prontas para soltar na cena:

![A biblioteca de peças: básicos, maker, geradores e peças da comunidade.](imagens/cap-11-02.png)

As coleções são: **Basics** (Basic, Geometric, Symbols), **Maker** (Brackets & Mounts, Connectors, Electronic Footprints, Enclosure & Panel, Fasteners & Spacers, Mechanism & Flow, Shop & Home) e **Generate** (Enclosure, Snap-fit, Annular snap, Gridfinity, Drawer organizer, Battery holder). As peças vão do básico (Box, Cone, Cylinder, Pyramid, Rounded box, Sphere, Torus, Tube, Wedge) aos footprints eletrônicos — **0.96" OLED (footprint)**, **3 mm LED (footprint)**, **3.5 mm jack cutout**, **5 mm LED (footprint)**, **6×6 mm tactile button**, **9 mm potentiometer**, **9V battery (reference)**, **12 mm buzzer (footprint)**. O diálogo diz "Loading community parts…" — há peças da comunidade além das oficiais. Embaixo, os links **Generate with AI…** e **Import a part…**.

Os footprints eletrônicos são o uso mais valioso da biblioteca para quem imprime: em vez de medir um OLED de 0,96" com paquímetro e desenhar o recorte, você solta o footprint na cena e usa-o como referência — ou como cortador, com um Subtract. É o mesmo gesto do Capítulo 7, com a peça já medida.

## 11.3 A IA (Pro) — o que ela é e o que não é

O painel **AI** (trilho esquerdo) tem dois modos: **Generate a part** (gerar uma peça) e **Ask for a change** (pedir uma mudança). As sugestões de exemplo são: "20% taller", "Round top edges", "M3 corner holes", "Hollow, 2 mm wall". Cada pedido custa **1 credit**.

![O painel de IA: gerar peça, pedir mudança e o aviso de que é recurso Pro.](imagens/cap-11-03.png)

E o aviso, embaixo: "AI is a Pro feature. Create a free account to get started, then upgrade to Pro to generate and edit models with AI." A IA é Pro — US$ 12 por mês — e usa Claude Opus 5.6 com créditos. Este guia não usou a IA em nenhum projeto: tudo aqui foi modelado à mão, com sketch, sólidos e geradores gratuitos. Se você assinar o Pro, a IA vira um atalho — "deixe 20% mais alto" — não um substituto do modelo paramétrico: o que ela gera continua sendo um modelo editável, com timeline e parâmetros.

## 11.4 Templates: começar de um projeto pronto

O menu **File → New from template…** abre o diálogo **Start from a template** — "A ready-to-edit project you can resize, combine, and print. Picking one opens a new project." (Um projeto pronto para editar, que você pode redimensionar, combinar e imprimir. Escolher um abre um novo projeto.)

![O diálogo de templates: placas, caixas, peças funcionais e mecanismos.](imagens/cap-11-04.png)

Os templates são:

- **SIGNS & TAGS:** Nameplate, Name Tag, Keychain Tag.
- **BOXES & CONTAINERS:** Cable Box, Project Box, Threaded Jar, Parametric Box, Pencil Cup, Gridfinity-style Bin.
- **FUNCTIONAL PARTS:** L-Bracket, Board Mount, Coaster, Phone Stand, Cable Clip.
- **MECHANISMS:** Customizable Gear, Customizable Gear Pair, Customizable Planetary.

O **L-Bracket** do template é o parente do suporte em L deste guia — "A two-plate bracket with bolt holes, ready to customize — sliders for width, upright height and bolt size." Se você precisa de um suporte em L e não quer desenhar, comece por ele. Se você quer aprender, desenhe o do Capítulo 5 e compare: o template mostra como um profissional organiza o mesmo problema.

> **Na prática:** templates e geradores resolvem 80% das peças funcionais do dia a dia. O que eles não resolvem — a peça com uma medida esquisita, o encaixe que só existe no seu projeto — é o que os Capítulos 4 a 10 ensinam a desenhar. Use o template quando ele servir; desenhe quando ele não servir.

---

## 11.5 Um gerador passo a passo: o pote rosqueado

O **Threaded jar** (pote rosqueado) é o gerador que mais ensina, porque o resultado é uma peça que você usa no dia seguinte. O fluxo é:

1. Abra o painel **Generate** e clique em **Threaded jar**.
2. Escolha o diâmetro do pote (80 mm é um pote de mesa), a altura (100 mm) e a espessura da parede (2 mm).
3. O gerador cria o corpo do pote, a tampa com rosca e a rosca que casa — os três como objetos separados.
4. Rode a verificação: o pote passa; a tampa, com a rosca interna, também.
5. Exporte em 3MF com a opção "separate parts as objects" — pote e tampa saem como objetos separados no fatiador, para imprimir na mesma mesa com cores diferentes se quiser.

O que o gerador fez por você: desenhou a rosca interna da tampa com a folga certa para a rosca externa do pote — o problema que o Capítulo 12.9 trata. Fazer isso à mão, com dois Thread e um cálculo de folga, é possível; com o gerador, é um clique. E o pote é paramétrico: mude o diâmetro para 120 mm e a tampa acompanha.

## 11.6 Generate vs. Generate with AI

O painel Generate tem dois botões parecidos e um é gratuito e o outro é Pro:

- **Generate** — os geradores paramétricos deste capítulo. Gratuitos, instantâneos, com parâmetros editáveis. O resultado é um modelo com nome e medidas conhecidas.
- **Generate with AI** — o botão **Generate a part** do painel AI: você descreve a peça em texto e a IA gera o modelo. É Pro, consome 1 crédito por geração, e o resultado é um modelo que você precisa conferir — a IA pode gerar uma peça com proporções estranhas ou com um furo no lugar errado.

A regra é simples: **se existe um gerador, use o gerador**. A IA é para a peça que não tem gerador e que você não sabe desenhar — e, mesmo assim, confira cada medida no painel Properties antes de imprimir. O gerador não inventa; a IA, às vezes, sim.


## 11.7 Os geradores, coleção por coleção

O painel **Generate** organiza os geradores em coleções. O que cada uma tem:

**ENCLOSURES (caixas):** **Enclosure** (a caixa com tampa e parafusos), **Snap-fit** (a caixa com encaixe por pressão, sem parafuso) e **Annular snap** (o encaixe anelar — a tampa que gira e trava). É a coleção do projeto eletrônico: a caixa do Arduino, do sensor, da fonte.

**STORAGE (organização):** **Gridfinity** (as caixas do sistema Gridfinity, que se encaixam na grade), **Drawer organizer** (o organizador de gaveta, com divisórias), **Battery holder** (o suporte de pilhas e baterias) e **Cabinet handle** (o puxador de armário). O Gridfinity é o mais usado: uma grade de 42 × 42 mm por célula, com caixas que se encaixam — e o gerador cria a caixa no tamanho certo da grade.

**CONTAINERS (recipientes):** **Threaded jar** (o pote rosqueado do Capítulo 11.5), **Vase & planter** (o vaso e o cachepô — o vaso do Capítulo 9, como gerador), **Funnel & measuring scoop** (o funil e a colher medidora), **Seed tray** (a bandeja de mudas) e **Bottle cap** (a tampa de garrafa, com rosca).

**MOUNTS (suportes):** **Board mount** (o suporte de placa eletrônica — o da placa do Capítulo 5.7), **Electronics tray** (a bandeja de eletrônicos), **Cable clip** (o clipe de cabo), **Wall mount** (o suporte de parede), **VESA mount** (o suporte VESA de monitor), **Motor mount** (o suporte de motor), **Phone stand** (o suporte de celular) e **LED strip channel** (o canal de fita LED).

**CLAMPS (grampos):** os grampos e as braçadeiras — o grampo que prende um tubo, um cabo, uma peça.

Cada gerador tem os seus parâmetros — e todos são editáveis depois de gerados: o objeto aparece na timeline como um passo, com o painel Properties cheio de campos. O gerador não é um atalho que some: ele é um passo paramétrico, como o Extrude.

## 11.8 A biblioteca de peças, coleção por coleção

O diálogo da biblioteca (**Insert a part from the library**) organiza as peças em três coleções:

**Basics:** **Basic** (as formas simples — Box, Cylinder, Sphere, Cone, Torus, Pyramid, Wedge, Tube), **Geometric** (as formas geométricas — poliedros, toros, espirais) e **Symbols** (os símbolos — setas, estrelas, corações, ícones).

**Maker:** **Brackets & Mounts** (suportes e montagens), **Connectors** (conectores), **Electronic Footprints** (as pegadas eletrônicas — 0.96" OLED, 3 mm LED, 3.5 mm jack cutout, 5 mm LED, 6×6 mm tactile button, 9 mm potentiometer, 9V battery (reference), 12 mm buzzer), **Enclosure & Panel** (caixas e painéis), **Fasteners & Spacers** (fixadores e espaçadores), **Mechanism & Flow** (mecanismos e fluxo) e **Shop & Home** (loja e casa).

**Generate:** os geradores do painel Generate — Enclosure, Snap-fit, Annular snap, Gridfinity, Drawer organizer, Battery holder — acessíveis também daqui.

As **Electronic Footprints** merecem destaque: são os recortes e as referências para placas eletrônicas — o furo do LED de 3 mm, o recorte do jack de 3,5 mm, o botão tátil de 6 × 6 mm. Para desenhar uma caixa para uma placa, insira a pegada do componente no lugar certo e subtraia — o furo sai no tamanho exato do componente, sem medir o datasheet.

O diálogo também tem o link **Loading community parts…** — as peças da comunidade, que carregam por baixo — e os links **Generate with AI…** e **Import a part…** no rodapé.


## 11.9 Os templates, um a um

O diálogo **New from template…** tem 14 templates, em quatro grupos. O que cada um faz:

**SIGNS & TAGS (placas e etiquetas):** **Nameplate** — "A rounded desk plate with raised text" (uma placa de mesa arredondada com texto em relevo); **Name Tag** — a etiqueta de nome, com furo para cordão; **Keychain Tag** — a etiqueta de chaveiro, com furo para a argola.

**BOXES & CONTAINERS (caixas e recipientes):** **Cable Box** — a caixa de cabos, com passagem; **Project Box** — a caixa de projeto eletrônico, com parafusos; **Threaded Jar** — o pote rosqueado do Capítulo 11.5; **Parametric Box** — a caixa paramétrica, com medidas editáveis; **Pencil Cup** — o porta-lápis; **Gridfinity-style Bin** — a caixa no estilo Gridfinity, para a grade.

**FUNCTIONAL PARTS (peças funcionais):** **L-Bracket** — o suporte em L deste guia, como template; **Board Mount** — o suporte de placa eletrônica; **Coaster** — o porta-copos; **Phone Stand** — o suporte de celular; **Cable Clip** — o clipe de cabo.

**MECHANISMS (mecanismos):** **Customizable Gear** — a engrenagem configurável; **Customizable Gear Pair** — o par de engrenagens do Capítulo 10.5; **Customizable Planetary** — a caixa planetária do Capítulo 10.6.

O template é o ponto de partida, não o fim: ele cria o modelo com os parâmetros certos, e você edita os parâmetros. O **L-Bracket** do template é o suporte em L com os furos — mas com as medidas do template, não as deste guia. Abra o template, mude as medidas para as suas, e o modelo é seu.


## 11.10 Compartilhar e colaborar

O botão **Share**, na barra superior, abre o diálogo de compartilhamento — e pede login: "Sign in to share this project." Sem conta, não há como compartilhar. Com conta, o projeto pode ser compartilhado por link — e quem recebe o link vê o modelo, com a timeline e os parâmetros.

O painel **Comments** é a conversa sobre o modelo: anote a dúvida, a decisão, a medida a conferir. Numa conta compartilhada, os comentários são a conversa entre quem modela e quem imprime. Sozinho, são o seu caderno de laboratório — e o Capítulo 2.10 explica por que vale a pena usá-lo mesmo sozinho.

E o **Version history** é a memória do projeto: cada salvamento vira uma versão, com data e hora. Quando alguém pergunta "o que mudou?", a resposta está lá — não na memória de quem modelou.

> **Atenção:** compartilhar o projeto não é o mesmo que exportar o arquivo. Quem recebe o link vê o modelo no OwlCAD — e precisa de internet e de um navegador para abrir. Quem recebe o STL vê o modelo em qualquer fatiador — e pode imprimir sem o OwlCAD. Para mandar a peça para imprimir, exporte o arquivo; para mostrar o modelo, compartilhe o link.


## 11.11 O que o OwlCAD faz com o seu arquivo .scad

O painel **Code** aceita arquivos **.scad** — o OpenSCAD, o tema do guia anterior desta série. O que o OwlCAD faz com um .scad:

- **Add .scad files…** — adiciona o arquivo ao documento. O código fica no painel FILES, editável.
- **Run .scad file…** — roda o arquivo e gera a geometria — o modelo OpenSCAD vira um objeto OwlCAD, com a timeline registrando o passo.
- **Run OpenSCAD script…** — mantém o script vivo: mude o código e o modelo se reconstrói. É o OpenSCAD dentro do OwlCAD — o modelo paramétrico por código, não por clique.
- **OpenSCAD code…** — cola o fonte direto, sem arquivo.

O uso prático é a ponte entre os dois guias desta série: o modelo que você fez em OpenSCAD (o guia anterior) roda dentro do OwlCAD — e ganha a timeline, a verificação de impressão e a exportação 3MF. E o inverso também vale: o Document JSON do OwlCAD pode ser lido por um script — o modelo como dados, para automação.

O painel de novidades registra que o STEP importado mantém as superfícies exatas — e que o .scad pode usar `use` e `include` com vários arquivos (o **OpenSCAD folder…**). Para um projeto OpenSCAD com vários arquivos, importe a pasta inteira — as dependências seguem juntas.


## 11.12 O painel Variables, na prática: a família de suportes

O Capítulo 2.12 mostrou o exemplo das variáveis; aqui está o uso completo — a família de suportes em L, com três tamanhos, a partir de uma só timeline:

1. Crie as variáveis `base_w = 60`, `base_d = 40`, `wall_t = 5`, `total_h = 30`, `hole_d = 3.4`.
2. Modele o suporte em L usando as variáveis em cada campo: a base com `= base_w` e `= base_d`, o extrude com `= wall_t`, a parede com `= total_h`, os furos com `= hole_d`.
3. Duplique o documento (File → Download a copy, depois Open) três vezes — ou mude as variáveis e exporte cada variante: `base_w = 80, base_d = 50` (o suporte grande), `base_w = 40, base_d = 30` (o suporte pequeno), `base_w = 60, base_d = 40` (o original).
4. Cada variante exporta o seu STL/3MF — com o nome do documento mudado para cada uma, para os arquivos não se confundirem.

O que a família ensina: **o modelo paramétrico é um programa**. As variáveis são as entradas; a timeline é o código; a exportação é a saída. Mudar as entradas e rodar de novo é o que um programa faz — e é o que o OwlCAD faz quando você muda uma variável. O suporte em L não é uma peça: é uma família de peças, esperando as medidas.


# Capítulo 12 — Problemas comuns

## 12.1 O editor está lento e a exportação trava

**Você vê:** o editor responde com atraso, o toast "Exporting STL…" fica parado por minutos, o botão Cancel não para nada.

**Causa provável:** o navegador está desenhando o 3D sem placa de vídeo (SwiftShader). O aviso no rodapé diz: "Your browser is drawing the 3D view without your graphics card, so the editor will feel slow."

**Faça:** ligue a aceleração de hardware nas configurações do navegador e reinicie. Se não puder — máquina virtual, driver genérico — use o formato **3MF** para exportar: no suporte em L deste guia, o STL travou duas vezes (6+ minutos, sem arquivo) e o 3MF terminou em segundos. E exporte cedo: não deixe para exportar só no fim, com o modelo cheio de operações booleanas.

## 12.2 O documento sumiu depois de limpar o navegador

**Você vê:** o endereço owlcad.com/app abre vazio; o projeto não está lá.

**Causa provável:** sem login, o trabalho vive só no navegador. Limpar os dados do navegador, trocar de máquina ou trocar de navegador apaga o autosave local.

**Faça:** não há recuperação — o arquivo local se foi. Para não repetir: **File → Download a copy (.owlcad)** sempre que terminar uma sessão, e exporte STL/3MF junto. Se o projeto importa, crie a conta gratuita: o aviso do programa é claro — "A guest session is tied to this browser — clear its data or switch devices and you lose access to your work."

## 12.3 A parede (ou a peça) saiu maior que o desenho

**Você vê:** a parede do suporte em L tem 62,17 mm em vez de 60 mm; uma peça desenhada à mão não bate com a medida do projeto.

**Causa provável:** o retângulo foi desenhado livremente e nunca cotado. Desenhar com o mouse não tem precisão de décimos.

**Faça:** abra o sketch da peça (duplo clique no passo da timeline, ou **Edit sketch** no painel Properties), ative a **Dimension (D)**, clique nos dois cantos da aresta e digite o valor. Para a parede: cota horizontal 60 e cota vertical 5. Se a aresta da base já existe, use **Copy part edges (U)** para copiar a aresta da base para o sketch — a parede passa a ter exatamente o comprimento da base, sem digitar número nenhum.

## 12.4 A cota não abre ao clicar na linha

**Você vê:** com a ferramenta Dimension ativa, clicar na linha não abre o editor de valor.

**Causa provável:** o clique na linha exige precisão de poucos pixels — e, nesta sessão, não abriu nenhuma vez, nem no pixel exato da linha medido na imagem.

**Faça:** cote por **dois pontos**: clique nos dois cantos exatos da aresta. O editor abre com o valor atual. Se os dois pontos estiverem na mesma horizontal, a ferramenta mede o **ângulo** (180°) em vez da distância — clique nos cantos, não no meio da aresta. E meça os cantos na captura de tela antes de clicar: errar o canto por 40 pixels é errar o alvo.

## 12.5 A cota virou referência e não muda nada

**Você vê:** a cota aparece entre parênteses, por exemplo `(180°)`, e mudar o valor não muda a peça. O toast diz: "That dimension would over-constrain the sketch, so it was added as a reference: it shows the size and does not hold it."

**Causa provável:** a cota conflita com uma restrição que já existe — por exemplo, tentar girar uma aresta que já tem restrição horizontal (H).

**Faça:** nada — a cota de referência é informativa, não é erro. Se você queria uma cota condutora, apague a restrição conflitante primeiro (clique no selo H/V e delete) ou cote outra coisa. Não tente "forçar" a referência: ela foi criada justamente porque forçar quebraria o sketch.

## 12.6 O Delete apagou as arestas do sketch

**Você vê:** você selecionou uma cota (ou um selo) e pressionou Delete — e o retângulo virou triângulo: duas arestas sumiram.

**Causa provável:** o clique selecionou a geometria por baixo do rótulo, e o Delete apagou a geometria selecionada.

**Faça:** **Ctrl+Z** imediatamente — o desfazer restaura as arestas e as cotas. E não delete cotas com o Delete do teclado: para remover uma cota, selecione-a pelo rótulo com precisão e use o menu de contexto, ou deixe-a como referência. O episódio deste guia terminou bem (Ctrl+Z restaurou o retângulo 60 × 40), mas o susto ensina: Delete no sketch apaga geometria, não anotação.

## 12.7 A timeline voltou sozinha e escondeu passos

**Você vê:** o toast "Earlier step · N hidden" e peças sumidas da cena; a timeline mostra um passo antigo destacado.

**Causa provável:** um clique caiu numa linha da timeline — geralmente ao clicar num campo do painel Properties que fica abaixo da área visível, na altura da timeline.

**Faça:** **não clique em Restore** — ele descarta os passos posteriores. Clique na linha do **último passo** da timeline para voltar ao topo. E role o painel Properties até o campo ficar visível antes de clicar nele: os campos de rotação e escala ficam no fim do painel, e é ali que o clique erra.

## 12.8 A verificação diz que as peças se sobrepõem

**Você vê:** "N part pairs overlap — they'll fuse into one piece when printed. If they're meant to be one part, combine them."

**Causa provável:** dois ou mais sólidos ocupam o mesmo volume — a base e a parede que se tocam, um furo que ainda não foi subtraído.

**Faça:** selecione os sólidos e **Combine → Union**; selecione o sólido e o furo e **Combine → Subtract**. Rode a verificação de novo: o número de pares sobrepostos tem que ir a zero. Atenção: um furo que ainda não foi subtraído conta como sobreposição — e, se exportado assim, vira material sólido no lugar do furo. O Capítulo 7 mostra a sequência completa.

## 12.9 A rosca impressa não rosqueia

**Você vê:** o parafuso impresso não entra na porca impressa, ou entra frouxo demais.

**Causa provável:** falta folga — ou a folga está no lugar errado. Rosca impressa contra rosca impressa precisa de mais folga que rosca impressa contra metal.

**Faça:** no gerador Thread, o campo **Mates with** existe para isso: escolha **Printed part** quando os dois lados forem impressos e **Metal hardware** quando um lado for metal. Se ainda não entrar, aumente o **Backlash** ou o diâmetro do furo interno em 0,2 mm e imprima um teste curto (10 mm de rosca bastam para validar o encaixe antes de imprimir a peça inteira).

## 12.10 O furo saiu menor que o desenho

**Você vê:** o furo M3 mede 3,1 mm no paquímetro, não 3,4 mm.

**Causa provável:** facetamento e contração. O círculo do furo é aproximado por lados (Sides Auto 36) e o plástico contrai ao esfriar.

**Faça:** primeiro, confira o **Sides**: para furos pequenos, 36 lados já dão erro menor que 0,01 mm — não é o facetamento. O culpado é a contração do material e a calibração da impressora: meça um cubo de calibração impresso e ajuste o diâmetro do furo no modelo (3,4 → 3,6 mm, por exemplo) ou a compensação de furo no fatiador. E lembre-se: o furo **Clearance** M3 é 3,4 mm no desenho; o furo **Close** é 3,0 mm — confira qual está selecionado no painel Properties.

## 12.11 O modelo exportado veio sem os furos

**Você vê:** o STL abre no fatiador como um bloco maciço, sem os furos.

**Causa provável:** os furos nunca foram subtraídos — eles estavam como objetos separados, sobrepostos ao sólido.

**Faça:** volte ao Capítulo 7: Union nos sólidos, Subtract nos furos, verificação de impressão com zero sobreposições, e só então exporte. E confira o arquivo exportado antes de fatiar: o 3MF do suporte em L deste guia foi lido de volta e tinha 424 triângulos — o mesmo número da verificação. Se o seu arquivo tiver mais triângulos que a verificação promete, alguma coisa não foi combinada.

## 12.12 A exportação STL trava e o 3MF pede onde salvar

**Você vê:** o toast "Exporting STL…" não termina; ou o 3MF diz "is ready. Choose where to save it." e nada acontece.

**Causa provável:** o STL é gerado por um worker que, sem aceleração de hardware, pode travar em modelos com booleanas — travou duas vezes neste guia. O 3MF usa o seletor nativo de arquivo (showSaveFilePicker), que abre um diálogo do sistema — invisível em capturas de tela remotas e travado se o navegador não mostrar diálogos nativos.

**Faça:** para o STL, espere: na primeira tentativa do cubo, o arquivo saiu na segunda tentativa, depois de configurar o download no navegador. Para o 3MF, clique em **Save** no toast e escolha a pasta no diálogo do sistema. Se o diálogo não aparecer, exporte de novo e observe a janela do navegador — o diálogo é do sistema operacional, não da página.

---

# Capítulo 13 — Montagens, verificação e exportação

## 13.1 Componentes e instâncias

O painel **Components** (trilho esquerdo) resolve o problema da peça repetida: "Select objects and press Make component to define a component, then place instances that all update when you edit the original." — selecione objetos e pressione Make component para definir um componente, depois coloque instâncias que se atualizam todas quando você edita o original.

Um componente é um original com instâncias: edite o original e todas as instâncias acompanham. É a ferramenta certa para um conjunto de suportes idênticos, para as quatro pernas de uma mesa, para os dentes de uma engrenagem que se repetem. O painel **Assembly** conta os componentes uma vez por instância — "Components are counted once per instance" — e o total de peças para imprimir soma as instâncias.

![O painel Mates: novo mate, tipo Coincident, corpos fixo e móvel.](imagens/cap-12-01.png)

## 13.2 Mates: peças que se segur

O painel **Mates** (trilho direito) cria relações entre corpos: "A mate holds two bodies in a relationship — coincident faces, a shared axis, a hinge — and the moved body follows automatically." — um mate mantém dois corpos numa relação — faces coincidentes, um eixo compartilhado, uma dobradiça — e o corpo movido acompanha automaticamente.

O formulário é **NEW MATE**: **Mate type** (Coincident), **Fixed body (A)** — Choose…, **Moved body (B)** — Choose…, **Add mate**, e a instrução "Pick faces in viewport" — escolha as faces na viewport. O mate não funde as peças: ele mantém a relação. Mova o corpo A e o corpo B acompanha, mantendo as faces coincidentes. É a ferramenta da dobradiça que abre e fecha, do eixo que gira no mancal, da tampa que assenta na caixa.

## 13.3 Datums: planos, eixos e pontos salvos

O painel **Datums** guarda referências: "A datum is a saved plane, axis, or point to model against. Set a work plane from a face, then save it here to keep it." — um datum é um plano, eixo ou ponto salvo, para modelar em relação a ele. Defina um plano de trabalho a partir de uma face e salve-o aqui para guardá-lo.

As opções são: **New datum** (Kind Plane, Offset mm, Tilt °), **Save build plate as datum** (salvar a mesa como datum) e **From geometry** — Plane on a face (plano numa face), Point at a corner (ponto num canto), Axis through two corners (eixo por dois cantos), Axis along an edge (eixo ao longo de uma aresta). Um datum é o que permite desenhar um sketch num plano inclinado, ou medir a partir de um canto que não é a origem, sem improvisar.

![O painel Datums: novo datum, salvar a mesa e criar a partir da geometria.](imagens/cap-12-03.png)

## 13.4 O painel Assembly e a vista explodida

O painel **Assembly** responde a pergunta "o que eu preciso imprimir?": "Every part this assembly needs, with how many of each." — cada peça que esta montagem precisa, com quantas de cada. A lista mostra cada peça distinta com a quantidade — no documento da engrenagem: **Spur gear 5 ×1**, **Thread 6 ×1**, "2 distinct parts · 2 to print". Os botões são **Measure**, **Download CSV** (a lista de peças em planilha) e **Save image**.

![O painel Assembly: peças, quantidades e a vista explodida.](imagens/cap-12-02.png)

A **Exploded view** (vista explodida) separa as peças ao longo dos eixos por um valor de **Separation** (0 mm, por padrão): "A view only — your model is unchanged, and exports stay assembled." — só uma vista: o seu modelo não muda, e as exportações continuam montadas. É a vista para documentar a montagem — e para conferir se alguma peça está no lugar errado.

## 13.5 A verificação de impressão (Print check)

O painel **3D Print** é a última porta antes do fatiador. O texto dele diz: "Evaluate the whole model as one solid and check it's ready to print." — avalie o modelo inteiro como um sólido e confira se está pronto para imprimir. Os parâmetros são **Overhang 45°**, **Min wall 0,8 mm** e **Wall sampling** (Standard/Thorough). O botão é **Run print check**.

O resultado do suporte em L, após unir e subtrair tudo:

- **Prints — check these** — o status geral (não é "Ready to print": há 0,1% de overhang).
- **Watertight — closed solid** — estanque, sólido fechado.
- **Fits the Prusa CORE One / CORE One+ build volume** — cabe no volume da impressora.
- **Overhangs need support — 0,1% of surface** — saliências precisam de suporte, 0,1% da superfície.
- **No thin walls found ≥ 0,8 mm** — nenhuma parede fina.
- **No layer narrows to a neck** — nenhuma camada estreita até um pescoço.
- **Size 62,17 × 40 × 30 mm; Volume 19,45 cm³; Surface area 91,78 cm²; Centre of mass −10,28, 6,85, 8,28 mm; Min wall ~4,08 mm; Overhang area 0,06 cm²; Triangles 424; Holes 2.**
- **MATERIAL & COST:** Filament PLA, Ø 1,75 mm, Infill 15%, Shell 1,2 mm, Mass (solid) 24,1 g, Filament volume 12,45 cm³.

![A verificação final do suporte em L: estanque, cabe na mesa, 0,1% de overhang.](imagens/cap-13-03.png)

O "Prints — check these" em vez de "Ready to print" não é reprovação: é o programa dizendo que há um detalhe para olhar — aqui, os 0,1% de overhang, que são os rebaixos dos escareados. O cubo de 20 mm, por contraste, passou com **Ready to print**: sem overhang, sem parede fina, sem pescoço. A diferença entre os dois resultados é a diferença entre "imprima direto" e "imprima com suporte nos escareados" — e é exatamente essa decisão que o Capítulo 13.7 e o Apêndice C tratam.

O painel também oferece **SEND TO PRINT SERVICE** — Printables e MakerWorld: baixa um 3MF e abre a página de upload do serviço, para você soltar o arquivo. E, na barra inferior da vista, o **Print preview** mostra o modelo em raio-X, com as áreas de problema destacadas.

## 13.6 Exportar: STL, 3MF e os outros formatos

O menu **File → Export…** lista os formatos (Capítulo 3.4). Para impressão 3D, os dois que importam são **STL** e **3MF** — e este guia tem uma história diferente para cada um.

**O STL** é o formato universal: todo fatiador lê. No cubo de 20 mm, funcionou — 684 bytes, 12 triângulos, conferidos. No suporte em L, **travou duas vezes**: o toast "Exporting STL…" ficou parado por mais de seis minutos na primeira tentativa e por mais de cem segundos na segunda, com o botão Cancel sem efeito e nenhum arquivo gerado. A máquina era uma VM sem aceleração de hardware; num computador comum, o mesmo modelo pode exportar em segundos. O registro fica: STL confirmado no cubo, não confirmado no suporte em L nesta máquina.

**O 3MF** é o recomendado pelo programa ("With thumbnail · recommended") — e foi o que funcionou no suporte em L: gerou em segundos o arquivo **Suporte em L.3mf** (727.002 bytes). O 3MF é um ZIP com o modelo, uma miniatura e as configurações — e foi lido de volta: **210 vértices, 424 triângulos** (o mesmo número da verificação de impressão), limites **X −41,17 a 21,0 / Y −19,17 a 20,83 / Z 0 a 30** — 62,17 × 40 × 30 mm, exatamente as medidas do print check. A única fricção é o salvamento: o 3MF pede "Choose where to save it" e abre o seletor nativo de arquivo do sistema — clique em **Save** no toast e escolha a pasta.

![O menu de exportação: STL, 3MF, OBJ, GLB, STEP, SVG e DXF.](imagens/cap-13-01.png)

![O 3MF pronto: o toast avisa que o arquivo está pronto e pede onde salvar.](imagens/cap-13-02.png)

Os outros formatos têm usos específicos: **OBJ** e **GLB** para aplicativos de modelagem 3D e visualizadores web/AR; **STEP** para CAD (B-rep sólido, com as malhas facetadas); **SVG** e **DXF** para contorno ou seção transversal — corte a laser e 2D. E o **Bambu** exporta um projeto do Bambu Studio já configurado para a sua impressora — escolha a impressora primeiro, como o menu pede.

> **Atenção:** o menu de exportação tem a opção **Export again** — repetir a última exportação. Depois de exportar uma vez, use-a para gerar o mesmo formato de novo sem navegar no menu. E lembre-se do nome do arquivo: ele segue o nome do documento. Renomeie o documento antes de exportar se quiser um nome de arquivo limpo.

## 13.7 Importar: trazer um modelo para dentro

O menu **File → Import…** aceita **Model file…** — STL · 3MF · OBJ · GLB · STEP · SVG · DXF · CSG · SCAD · PNG · JPG · WEBP — além de **OpenSCAD folder…** (multi-file use/include), **OpenSCAD code…** (colar o fonte), **Run OpenSCAD script…** (mantém o script vivo) e **OpenSCAD file…** (rodar um .scad do disco). Imagens (PNG, JPG, WEBP) entram como referência para traçar no sketch — é o fluxo do painel Reference (Capítulo 13.8).

A importação do STL de teste (o cubo de 20 mm exportado no Capítulo 3) **não foi concluída nesta sessão**: o seletor de arquivo é nativo (showOpenFilePicker) e não respondeu à automação por CDP — nenhum objeto foi adicionado à cena. O menu e os formatos listados foram confirmados na tela; a importação de um STL real, numa máquina comum, é o fluxo esperado — selecione o arquivo no diálogo do sistema e o modelo aparece na origem, pronto para medir, cortar ou combinar. O painel de novidades registra que uma peça importada de STEP mantém as superfícies exatas e exporta para STEP com elas — e que um sketch pode nascer de uma seção transversal de uma malha importada.

## 13.8 O painel Reference e o Code

O painel **Reference** (trilho esquerdo) é para traçar: "Drop an image on the viewport or add one above, then set its scale and trace it with the Sketch tool." — solte uma imagem na viewport ou adicione uma acima, depois ajuste a escala e trace com a ferramenta Sketch. É o fluxo da imagem de referência: importe a foto da peça, ajuste a escala com uma medida conhecida, e desenhe o contorno por cima.

O painel **Code** (trilho esquerdo) é a ponte com o OpenSCAD: **Document JSON** ("2 objects · edit as data" — edite o documento como dados), **SCRIPTS** (New script, Run .scad file… — "No live OpenSCAD scripts yet"), **FILES** (New file, Add .scad files…, Add folder…). Um script .scad pode viver dentro do documento OwlCAD e gerar geometria — é o mesmo OpenSCAD do guia anterior desta série, agora como motor dentro do navegador.

![O painel Code: Document JSON, scripts OpenSCAD e arquivos.](imagens/cap-13-04.png)

## 13.9 Guardar o projeto: .owlcad, nuvem e conta

Três jeitos de guardar, em ordem de permanência:

1. **Download a copy (.owlcad)** — File → Download a copy. É o arquivo editável do projeto, com timeline, sketches e parâmetros. Guarde-o como você guarda qualquer arquivo importante.
2. **Conta gratuita** — o autosave passa a ir para a nuvem, e o projeto abre em qualquer dispositivo. O botão **Sync to cloud** no menu File e o aviso **Save your work** no topo lembram disso.
3. **Exportar STL/3MF** — é o modelo congelado, pronto para o fatiador. Não tem timeline nem parâmetros — mas abre em qualquer programa, para sempre.

> **Na prática:** faça os três. O .owlcad é o seu original editável; a nuvem é o seu backup automático; o STL/3MF é a sua saída para o mundo. Nenhum dos três, sozinho, substitui os outros dois.

---

## 12.13 O modelo exportou com o nome errado

**Você vê:** o arquivo saiu como `Untitled.stl` quando você queria `suporte-em-l.stl`.

**Causa provável:** o nome do arquivo segue o nome do documento — e o documento ainda se chama "Untitled".

**Faça:** clique no nome do documento na barra superior e renomeie antes de exportar. É o único lugar onde o nome do arquivo é definido — não há campo de nome na exportação.

## 12.14 A peça impressa ficou espelhada

**Você vê:** a peça saiu espelhada em relação ao desenho — a parede está do outro lado.

**Causa provável:** a orientação do sketch no plano, ou um espelho acidental no gizmo.

**Faça:** confira no editor: a vista TOP mostra a peça como ela vai sair. Se estiver espelhada no editor, está espelhada no arquivo — corrija no modelo, não no fatiador. E nunca espelhe no fatiador para "consertar": o espelho do fatiador espelha a malha, mas não espelha o que você desenhou — e a próxima exportação volta espelhada.

## 12.15 A vista explodida não separa nada

**Você vê:** você ligou a Exploded view e as peças continuam juntas.

**Causa provável:** a **Separation** está em 0 mm — o valor inicial.

**Faça:** aumente a Separation (10 mm, 20 mm) até as peças se separarem na vista. É só uma vista — o modelo não muda e a exportação continua montada.

## 12.16 O programa pede para assinar e você não quer

**Você vê:** o diálogo "Save your work?" ou "Sign in to share this project." aparece quando você tenta guardar ou compartilhar.

**Causa provável:** guardar na nuvem e compartilhar exigem conta. São as duas únicas funções que exigem login.

**Faça:** clique em **Continue as guest** para continuar sem conta — o autosave local continua funcionando. E lembre-se: sem conta, o arquivo .owlcad é o seu único backup. Baixe-o sempre.


## 12.17 O sketch abriu no plano errado

**Você vê:** você clicou em Sketch e o desenho apareceu de lado, ou num plano que não é o da mesa.

**Causa provável:** o plano de trabalho atual não é o TOP — ou você clicou numa face inclinada sem perceber.

**Faça:** feche o sketch (Cancel) e escolha o plano certo: clique em **TOP** no cubo de orientação, ou clique na face onde o desenho vai nascer. O sketch herda o plano de onde você o abriu — e não há como trocar o plano de um sketch pronto sem refazê-lo.

## 12.18 O objeto selecionado não é o que você clicou

**Você vê:** você clicou numa peça e a seleção foi outra — a peça de trás, ou o sketch por baixo.

**Causa provável:** o clique na cena 3D pega o objeto mais próximo do cursor — e peças sobrepostas disputam o clique.

**Faça:** selecione pela **árvore SCENE** (Capítulo 2.9): um clique na linha certa, sem ambiguidade. Ou use o botão de visibilidade (o olho) para esconder a peça da frente e clicar na de trás.

## 12.19 A verificação passou, mas a peça não imprime

**Você vê:** o print check diz "Ready to print" e o fatiador reclama — ou a peça sai com defeito.

**Causa provável:** o print check avalia a geometria — estanque, parede, overhang. Ele não avalia o material, a temperatura, a aderência à mesa ou o suporte. Uma peça estanque com 0,1% de overhang pode precisar de suporte — e sem ele, o overhang cai.

**Faça:** leia o resultado do check como "a geometria está certa" — e trate o resto no fatiador: brim para aderência, suporte para o overhang, temperatura para o material. O check não substitui o fatiador; ele prepara o modelo para o fatiador.

## 12.20 O fatiador mostra a peça deitada ou de cabeça para baixo

**Você vê:** o modelo abre no fatiador deitado, ou com a base para cima.

**Causa provável:** a orientação do modelo no OwlCAD — a peça foi modelada deitada, ou o sketch nasceu num plano vertical.

**Faça:** no OwlCAD, use **Orient → Lay flat** antes de exportar — a peça deita na mesa, com a maior face para baixo. Ou gire no fatiador: é um clique, e o fatiador lembra a orientação. Mas prefira corrigir no modelo: a orientação certa é a que minimiza o overhang (Capítulo 13.7 e Apêndice C.3).

## 12.21 O arquivo .owlcad não abre

**Você vê:** o arquivo .owlcad baixado não abre — ou abre vazio.

**Causa provável:** o arquivo foi baixado antes do modelo estar salvo, ou o navegador cortou o download.

**Faça:** baixe de novo (File → Download a copy) e confira o tamanho do arquivo — um .owlcad de um modelo com 9 passos tem alguns KB; um arquivo de 0 bytes é um download cortado. E abra pelo **File → Open…**, não arrastando o arquivo para a janela.

## 12.22 O editor não carrega (tela branca ou travada)

**Você vê:** owlcad.com/app abre e fica branco, ou o editor carrega e trava no carregamento.

**Causa provável:** WebGL2 indisponível (navegador sem aceleração, driver antigo, máquina virtual sem SwiftShader) ou a conexão caiu no meio do carregamento.

**Faça:** confira se o navegador suporta WebGL2 (o aviso "drawing without your graphics card" indica o SwiftShader — lento, mas funciona). Ligue a aceleração de hardware e reinicie o navegador. Se o problema persistir, limpe o cache do navegador e recarregue — o editor é um aplicativo web e o cache velho pode travar o carregamento.

## 12.23 A IA gerou uma peça com medidas erradas

**Você vê:** a peça gerada pela IA tem um furo no lugar errado, ou proporções estranhas.

**Causa provável:** a IA interpretou a descrição de outro jeito — "um suporte com dois furos" pode ser um suporte com os furos em qualquer lugar.

**Faça:** não imprima sem conferir: abra o painel Properties de cada objeto e leia as medidas. Corrija o que estiver errado com as ferramentas normais — a peça gerada é um modelo como qualquer outro, editável. E lembre-se: a IA é Pro, consome crédito por geração — descreva a peça com medidas ("suporte em L, base 60 × 40 × 5 mm, dois furos M3 a 10 mm da borda") para acertar na primeira tentativa.

## 12.24 O modelo ficou lento para editar

**Você vê:** cada clique demora segundos; a timeline trava ao rolar; o editor congela ao girar a cena.

**Causa provável:** o modelo cresceu — muitas operações booleanas, engrenagens com milhares de triângulos (a Spur gear tem 2.704; a Thread, 11,2 mil), ou muitos objetos na cena.

**Faça:** use o **Convert to mesh** ("turns a slow-to-rebuild part into one fixed mesh") nas peças prontas: a malha fixa não precisa ser reconstruída a cada edição. Esconda os objetos que não está editando (o olho na árvore SCENE). E divida o modelo em documentos separados quando ele passar de algumas dezenas de peças — o OwlCAD não foi feito para montagens gigantes.


## 12.25 A engrenagem gerada não gira no eixo

**Você vê:** a engrenagem impressa não gira — trava no eixo, ou o eixo não entra.

**Causa provável:** o Bore saiu com o diâmetro exato do eixo — sem folga.

**Faça:** aumente o Bore em 0,4 mm (5 mm → 5,4 mm) para o eixo girar livre, ou 0,2 mm (5 mm → 5,2 mm) para o eixo ficar justo mas girar. E confira o **Bore sides**: Auto 36 é suficiente; menos lados deixam o furo poligonal e o eixo trava nos cantos.

## 12.26 O vaso vazou água (ou o pote não veda)

**Você vê:** o vaso impresso vaza — a água passa pela parede.

**Causa provável:** a parede do vaso é fina demais para o material, ou o infill deixou vazios.

**Faça:** aumente a espessura da parede (o Offset do sketch, Capítulo 9.4) para 1,2 mm ou mais, e imprima com 3 perímetros e infill 100% nas primeiras camadas. Para vedar de verdade, use o modo **vase mode** (espiral) do fatiador — uma parede contínua, sem emenda — ou passe resina epóxi por dentro. O vaso do Capítulo 9 tem parede de 2 mm no perfil — o suficiente para segurar água se impresso com 3 perímetros.

## 12.27 O texto extrudado ficou ilegível

**Você vê:** as letras da placa saíram borradas — os "e" fecharam, os "i" sumiram.

**Causa provável:** as letras são pequenas demais para o bico (Capítulo 4.9).

**Faça:** aumente a altura das letras para 5 mm ou mais, e use uma fonte sem serifa, com traços grossos. Se a placa precisa ser pequena, imprima as letras em relevo de 0,6 mm (duas camadas) em vez de 2 mm — o relevo baixo é mais nítido que o alto. E teste uma letra só antes da placa inteira.

## 12.28 A peça tem uma linha visível onde o Combine juntou

**Você vê:** uma linha fina na peça impressa, exatamente onde dois sólidos se uniram.

**Causa provável:** a união deixou uma aresta interna — os dois sólidos se tocaram mas não se fundiram de verdade, e o fatiador manteve a costura.

**Faça:** rode a verificação: se houver pares sobrepostos, o Union não foi completo. Desfaça o Union, confira se os sólidos se intersectam de verdade (não só se tocam — precisam se sobrepor em volume), e refaça. Dois sólidos que só se tocam numa face não se unem: precisam se atravessar um pouco. A parede do suporte em L se sobrepõe à base em volume — é por isso que o Union funcionou.


## 12.29 O modelo tem uma face invertida (normal para dentro)

**Você vê:** o fatiador mostra uma face com a cor errada, ou a peça sai com um buraco onde não devia.

**Causa provável:** uma operação booleana deixou uma normal invertida — uma face que "olha" para dentro em vez de para fora.

**Faça:** rode a verificação: se o modelo não estiver estanque (Watertight), a normal invertida é a suspeita. O conserto é refazer a operação booleana que gerou a face — geralmente um Subtract com o cortador na posição errada. Se o problema persistir, exporte em 3MF em vez de STL: o 3MF carrega a informação de sólido e o fatiador conserta a normal sozinho.

## 12.30 A peça quebrou na camada do furo

**Você vê:** a peça impressa quebrou exatamente na altura do furo — a camada do furo é o ponto fraco.

**Causa provável:** o furo atravessa a peça e a camada que o contém tem pouca área — a peça quebra ali.

**Faça:** reforce a região do furo: aumente a parede ao redor (o furo M3 numa parede de 5 mm tem 0,8 mm de material de cada lado — pouco). Ou mude a orientação da impressão: imprima a peça deitada, para as camadas ficarem perpendiculares à força. Ou use um **insert** metálico (Capítulo 6.6) em vez de rosca direta no plástico.


## 12.31 O modelo ficou com uma aresta viva onde devia ser redondo

**Você vê:** a peça impressa tem um canto vivo que corta a mão — e o modelo não tem fillet ali.

**Causa provável:** o fillet não foi aplicado — ou foi aplicado no sketch, mas o extrude não o levou.

**Faça:** selecione a aresta no modelo 3D e pressione **L** (Fillet) — o arredondamento aparece no sólido, com o raio que você digitar. Para arredondar um contorno inteiro de uma vez, selecione o contorno. E lembre-se: o fillet no sólido é uma operação da timeline — pode ser editado depois, como qualquer passo.

## 12.32 A peça tem duas cores no fatiador (ou nenhuma)

**Você vê:** o 3MF abre no fatiador com as peças na cor errada — ou todas na mesma cor.

**Causa provável:** a cor do objeto no OwlCAD é só visual — não vai para o 3MF como cor de impressão. O 3MF leva a cor da camada (color layers), não a cor do objeto.

**Faça:** atribua as cores no fatiador, por objeto — o 3MF com "separate parts as objects" deixa cada peça separada, e o fatiador colore cada uma. O painel de novidades registra "Color layers" como recurso de dezembro de 2026 — as camadas de cor do modelo, não a cor do objeto.

## 12.33 O editor pede para recarregar e o trabalho não salvou

**Você vê:** o navegador pede para recarregar a página — e o aviso diz "Your last change may not have saved to the cloud".

**Causa provável:** o autosave local não terminou, ou a sincronização com a nuvem falhou.

**Faça:** não recarregue ainda: espere alguns segundos e veja se o aviso some. Se não sumir, faça **File → Download a copy (.owlcad)** antes de recarregar — o arquivo local tem o estado atual, mesmo que a nuvem não tenha. Depois de recarregar, abra o .owlcad baixado se o modelo voltar vazio.


## 12.34 A peça saiu com uma camada deslocada (layer shift)

**Você vê:** a peça impressa tem uma camada deslocada — um degrau no meio da peça, onde não devia haver.

**Causa provável:** a impressora perdeu passos — correia frouxa, bico batendo na peça, velocidade alta demais. Não é um problema do modelo.

**Faça:** confira a impressora (correias, polias, velocidade) e imprima de novo. Se o deslocamento acontecer sempre na mesma altura, confira o modelo: uma saliência que o bico bate pode ser o culpado — e a verificação de impressão mostra onde está a saliência. Mas, na maioria das vezes, o layer shift é da impressora, não do modelo.

## 12.35 O fatiador diz que o modelo tem erros (non-manifold)

**Você vê:** o fatiador aponta "non-manifold edges" ou "o modelo tem erros" ao abrir o STL.

**Causa provável:** a malha exportada tem arestas compartilhadas por mais de duas faces — geralmente por um Combine incompleto, ou por dois sólidos que só se tocam numa aresta.

**Faça:** volte ao OwlCAD e rode a verificação: se o modelo não estiver estanque (Watertight), o problema está lá. O conserto é o Combine: os sólidos precisam se sobrepor em volume, não só se tocar (Capítulo 12.28). Se o modelo estiver estanque no OwlCAD e o fatiador ainda reclamar, exporte em 3MF — o 3MF leva a informação de sólido e o fatiador conserta sozinho.


## 12.36 O modelo tem um detalhe que o fatiador ignora

**Você vê:** um detalhe pequeno do modelo — um furo de 1 mm, uma letra de 2 mm — não aparece na peça impressa.

**Causa provável:** o detalhe é menor que o bico — um furo de 1 mm não imprime com bico 0,4 mm, porque o furo precisa de pelo menos dois perímetros (0,8 mm) mais o vazio.

**Faça:** aumente o detalhe para o mínimo imprimível: furos com 1,5 mm ou mais, letras com 4 mm de altura ou mais, paredes com 0,8 mm ou mais. Ou troque o bico: um bico 0,25 mm imprime detalhes de 0,5 mm — mas demora o dobro. O detalhe que o fatiador ignora não é um erro do modelo: é um detalhe que a impressora não consegue fazer.


## 12.37 A exportação 3MF saiu com o tamanho errado

**Você vê:** o arquivo 3MF tem um tamanho diferente do esperado — maior ou menor que o da última exportação do mesmo modelo.

**Causa provável:** o 3MF inclui uma miniatura (thumbnail) da cena — e a miniatura muda com a vista. Duas exportações do mesmo modelo, com a câmera em lugares diferentes, geram arquivos de tamanhos diferentes — como as três cópias do suporte em L deste guia (727.002, 748.286 e 769.570 bytes). O modelo é o mesmo; a miniatura é outra.

**Faça:** não se preocupe com o tamanho do arquivo — preocupe-se com o conteúdo. Leia o 3MF de volta (descompacte o ZIP e confira o modelo) e compare a contagem de triângulos com a da verificação de impressão. Se os triângulos baterem, o modelo está certo — e a diferença de tamanho é só a miniatura.


# Apêndice A — Parâmetros um a um

Cada parâmetro aparece no mesmo formato: o que é, quando mexer, o valor inicial e um exemplo concreto. Os valores iniciais são os que o programa mostrou em 2 de janeiro de 2027.

### Overhang (verificação de impressão)

**O que é:** o ângulo máximo de saliência que o programa aceita sem suporte, em graus.

**Quando mexer:** quando a sua impressora e o seu material aguentam mais ou menos que 45° — PETG aguenta menos que PLA, e um bico bem calibrado aguenta mais.

**Valor inicial:** 45°.

**Exemplo:** o suporte em L passou com 0,1% de overhang a 45°. Se você baixar para 30°, o programa vai apontar mais área com suporte; se subir para 60°, vai apontar menos — mas a peça impressa não muda, só o aviso.

### Min wall (verificação de impressão)

**O que é:** a espessura mínima de parede aceita, em milímetros.

**Quando mexer:** quando o seu bico for diferente de 0,4 mm — com bico 0,6 mm, suba para 1,2 mm; com bico 0,25 mm, pode baixar para 0,5 mm.

**Valor inicial:** 0,8 mm.

**Exemplo:** o suporte em L tem parede mínima de ~4,08 mm — cinco vezes o limite. Um vaso com parede de 0,6 mm seria apontado aqui.

### Wall sampling (verificação de impressão)

**O que é:** o rigor da amostragem da parede — Standard ou Thorough (minucioso).

**Quando mexer:** use Thorough antes de imprimir uma peça crítica; Standard basta para o dia a dia.

**Valor inicial:** Standard.

**Exemplo:** a verificação do suporte em L foi rodada em Standard. Se o Thorough apontar uma parede fina que o Standard não viu, confie no Thorough.

### Snap

**O que é:** o passo de grade para mover e desenhar, em milímetros.

**Quando mexer:** 1 mm é o padrão; 0,1 mm para ajustes finos; 5 mm para rascunhos rápidos.

**Valor inicial:** 1 mm.

**Exemplo:** o retângulo da base foi desenhado com snap 1 mm — e ainda assim saiu 48 × 33 mm, porque o snap arredonda o ponto, não a medida. Cote depois.

### Angle

**O que é:** o passo de rotação do gizmo, em graus.

**Quando mexer:** 1° é o padrão; 15° para girar em ângulos comuns; 90° para virar peças de lado.

**Valor inicial:** 1°.

**Exemplo:** girar a rosca 90° para furar a parede do suporte em L pede Angle 90° — ou digitar 90 no campo de rotação.

### Units

**O que é:** a unidade de medida da interface — mm ou in (polegadas).

**Quando mexer:** se você modela a partir de um desenho em polegadas, troque para in — o modelo continua em milímetros por dentro.

**Valor inicial:** mm.

**Exemplo:** o furo M3 tem 3,4 mm — em polegadas, 0,134 in. Ninguém modela parafuso métrico em polegadas; deixe em mm.

### Hole Ø (furo de parafuso)

**O que é:** o diâmetro do furo, em milímetros.

**Quando mexer:** sempre que trocar o parafuso — M3 usa 3,4 mm com folga; M4 usa 4,5 mm; M5 usa 5,5 mm.

**Valor inicial:** 3,4 mm (M3, Clearance).

**Exemplo:** o suporte em L usa dois furos M3 de 3,4 mm com escareado de 5,9 mm.

### Depth (furo de parafuso)

**O que é:** a profundidade do furo, em milímetros.

**Quando mexer:** deixe maior que a espessura da peça para atravessar — 12 mm numa base de 5 mm garante a passagem.

**Valor inicial:** 12 mm.

**Exemplo:** se o furo fosse de 4 mm numa base de 5 mm, ele não atravessaria — seria uma bolsa de 4 mm.

### Head Ø e Head depth (furo de parafuso)

**O que é:** o diâmetro e a profundidade do rebaixo da cabeça (counterbore), em milímetros.

**Quando mexer:** quando a cabeça do parafuso for maior ou menor — uma cabeça M3 tem ~5,5 mm; o rebaixo de 5,9 mm deixa 0,2 mm de folga por lado.

**Valor inicial:** Head Ø 5,9 mm, Head depth 3 mm.

**Exemplo:** com Head depth 3 mm, a cabeça do parafuso fica 2 mm abaixo da superfície (a base tem 5 mm) — rente, sem sobrar.

### Module (engrenagem)

**O que é:** o módulo da engrenagem, em milímetros — define o tamanho do dente.

**Quando mexer:** quando a engrenagem precisa engrenar com outra: as duas têm que ter o mesmo módulo.

**Valor inicial:** 2 mm.

**Exemplo:** módulo 2 e 20 dentes dão Ø primitivo 40 mm. Módulo 1 e 40 dentes dão o mesmo Ø primitivo, com dentes menores.

### Teeth (engrenagem)

**O que é:** o número de dentes.

**Quando mexer:** para mudar a relação de transmissão — mais dentes, mais lenta e mais forte.

**Valor inicial:** 20.

**Exemplo:** 20 dentes com módulo 2: Ø primitivo 40 mm, Ø externo 44 mm.

### Pressure angle (engrenagem)

**O que é:** o ângulo de pressão do dente involuto, em graus.

**Quando mexer:** quase nunca — 20° é o padrão da indústria. 14,5° é o padrão antigo; 25° é para dentes mais fortes.

**Valor inicial:** 20°.

**Exemplo:** deixe em 20° a menos que a engrenagem precise engrenar com uma peça existente de outro ângulo.

### Pitch (rosca)

**O que é:** o passo da rosca, em milímetros — a distância entre filetes.

**Quando mexer:** quando trocar o padrão — M3 usa 0,5 mm de passo métrico; a rosca deste guia usou 1,25 mm (passo grosso, para imprimir).

**Valor inicial:** 1,25 mm (M3, no gerador).

**Exemplo:** um passo menor que 0,8 mm não imprime bem com bico 0,4 mm — o filete vira ruído.

### Length (rosca)

**O que é:** o comprimento da rosca, em milímetros.

**Quando mexer:** para o comprimento do parafuso — 16 mm é um parafuso curto; 30 mm é um parafuso longo.

**Valor inicial:** 16 mm.

**Exemplo:** a rosca M3 deste guia tem 16 mm — o suficiente para atravessar uma porca e sobrar.

### Arc (revolve)

**O que é:** o ângulo de revolução, em graus.

**Quando mexer:** 360° é a volta completa; 180° é meia peça; 90° é um quarto.

**Valor inicial:** 360°.

**Exemplo:** o vaso usa 360°. Uma calha usaria 180°.

### Height (extrusão)

**O que é:** a altura da extrusão — a coordenada Z do topo da peça, em milímetros.

**Quando mexer:** sempre que a peça precisa de outra altura — lembrando que a altura é absoluta, medida a partir da mesa.

**Valor inicial:** 10 mm.

**Exemplo:** base Height 5 (topo em Z = 5); parede Height 30 (topo em Z = 30, 25 mm acima da base).

### Infill, Shell e Price / kg (verificação de impressão)

**O que é:** os parâmetros de custo da verificação — preenchimento (%), espessura de parede (mm) e preço do filamento (por kg).

**Quando mexer:** ajuste para o seu perfil de impressão real: o custo estimado muda junto.

**Valor inicial:** Infill 15%, Shell 1,2 mm.

**Exemplo:** o suporte em L, com 15% de infill, tem massa impressa estimada menor que os 24,1 g do sólido maciço — o volume de filamento foi 12,45 cm³.

---

## 13.10 A exportação Bambu

O formato **Bambu** no menu de exportação cria um projeto do Bambu Studio já configurado para a sua impressora: "Bambu Studio project · choose your printer first". Escolha a impressora primeiro — o menu pede — e o projeto sai com o perfil daquela impressora aplicado. É o atalho para quem imprime em Bambu: o arquivo abre no Bambu Studio pronto para fatiar, sem escolher perfil, sem importar STL.

O painel de novidades de dezembro de 2026 registra que a exportação Bambu chegou naquele mês, junto com os perfis de impressora com calibração — "printer profiles with calibration". Se você imprime em Bambu, é o formato mais rápido do OwlCAD ao bico. Se imprime em outra marca, ignore-o: o 3MF serve para todas.

## 13.11 Document JSON: o modelo como dados

O painel **Code** tem o botão **Document JSON** — "2 objects · edit as data". Ele abre o documento inteiro como JSON: os objetos, as operações, os parâmetros, as medidas. É o modelo sem a interface — e é editável: mude um número no JSON e o modelo muda.

O uso prático é a automação: gerar variantes de uma peça trocando números no JSON, ou versionar o modelo como texto (o JSON entra no git como qualquer arquivo). O painel de novidades registra que "AI agents can read/edit sketches" — os agentes de IA leem e editam o documento por esse JSON, e o MCP server (parte do Pro) expõe o mesmo acesso para agentes externos. Para o uso do dia a dia, você não precisa do JSON — mas é bom saber que ele existe, porque é ele que faz o modelo ser "código", não só desenho.


### Sides (furo, rosca, engrenagem)

**O que é:** o número de lados usados para aproximar um círculo — o facetamento.

**Quando mexer:** quando a peça precisa de um círculo mais liso (mais lados) ou de um arquivo menor (menos lados).

**Valor inicial:** Auto 36.

**Exemplo:** um furo de 3,4 mm com 36 lados tem erro de faceta menor que 0,01 mm. Com 12 lados, o furo vira um dodecágono visível. Com 72 lados, o arquivo dobra de tamanho sem ganho visível.

### Backlash (engrenagem)

**O que é:** a folga entre os dentes de duas engrenagens que engrenam, em milímetros.

**Quando mexer:** quando as engrenagens impressas travam (aumente) ou ficam frouxas demais (diminua).

**Valor inicial:** 0 mm.

**Exemplo:** duas engrenagens impressas com Backlash 0 podem travar pela contração do material. 0,1 mm de Backlash resolve — e 0,2 mm é o valor para peças impressas em PLA com bico 0,4 mm.

### Bore (engrenagem)

**O que é:** o diâmetro do furo central da engrenagem, em milímetros — por onde passa o eixo.

**Quando mexer:** quando o eixo for outro — 5 mm é o padrão deste guia; 8 mm é o eixo de um motor NEMA 17.

**Valor inicial:** Ø 5 mm (Round).

**Exemplo:** a Spur gear deste guia tem Bore Ø 5 mm. Se o eixo for de 5 mm, o furo sai com 5 mm — justo. Para o eixo girar livre, faça 5,4 mm.

### Tooth depth e Tooth tip (engrenagem)

**O que é:** a profundidade do dente e a largura da ponta do dente, em milímetros.

**Quando mexer:** quase nunca — são calculados a partir do módulo. Mexa só se a engrenagem precisar engrenar com uma peça existente de outro padrão.

**Valor inicial:** Tooth depth 4,5 mm, Tooth tip 1,39 mm (módulo 2, 20 dentes).

**Exemplo:** com módulo 2, o dente tem 4,5 mm de profundidade — 2,25 vezes o módulo. É o padrão involuto.

### Helix angle (engrenagem)

**O que é:** o ângulo de hélice dos dentes, em graus.

**Quando mexer:** quando a engrenagem precisa ser helicoidal — mais silenciosa, mais forte, mas com empuxo axial.

**Valor inicial:** 0° (dentes retos).

**Exemplo:** uma engrenagem helicoidal de 20° é mais silenciosa que a reta — mas empurra o eixo para o lado, e o mancal precisa segurar o empuxo.

### Cone angle (engrenagem)

**O que é:** o ângulo de cone da engrenagem, em graus — 0° é cilíndrica; diferente de zero é cônica (bevel).

**Quando mexer:** quando o eixo de saída precisa ser perpendicular ao de entrada — a engrenagem cônica vira o movimento 90°.

**Valor inicial:** 0°.

**Exemplo:** deixe em 0° para engrenagens paralelas. Uma bevel de 45° liga dois eixos perpendiculares.

### Starts (rosca)

**O que é:** o número de entradas da rosca — quantos filetes começam juntos.

**Quando mexer:** quando a rosca precisa avançar mais por volta — uma rosca de 2 entradas avança o dobro por volta.

**Valor inicial:** 1.

**Exemplo:** uma rosca de 2 entradas com passo 1,25 mm avança 2,5 mm por volta — é a rosca de um frasco que abre com meia volta.

### Kind (rosca)

**O que é:** o tipo da rosca — External (macho, o parafuso) ou Internal (fêmea, a porca).

**Quando mexer:** sempre que trocar o lado — o parafuso é External, a porca é Internal.

**Valor inicial:** External.

**Exemplo:** a rosca M3 deste guia é External. A porca que rosqueia nela é Internal, com o mesmo diâmetro e passo.

### Form (rosca)

**O que é:** o perfil do filete — ISO/Unified 60°, American National 60° hose, Lead screw, Trapezoidal 30°, ACME 29°, None.

**Quando mexer:** quando a rosca precisa casar com um padrão — ISO 60° é o métrico; ACME 29° é o de fuso de máquina; Trapezoidal 30° é o de fuso de impressora.

**Valor inicial:** ISO/Unified 60°.

**Exemplo:** uma rosca para fuso de impressora 3D usa Trapezoidal 30° — o perfil que desliza com pouca fricção.

### Hand (rosca)

**O que é:** o sentido da rosca — Right (direita, o normal) ou Left (esquerda, a rosca invertida).

**Quando mexer:** quando a rosca precisa apertar no sentido anti-horário — rosca esquerda é rara, mas existe (pedal de bicicleta, botijão de gás).

**Valor inicial:** Right.

**Exemplo:** deixe em Right a menos que o projeto peça o contrário — uma rosca esquerda impressa por engano não rosqueia em nada.

### Mates with (rosca)

**O que é:** com o que a rosca vai casar — Printed part (peça impressa) ou Metal hardware (metal).

**Quando mexer:** quando o outro lado mudar — a folga é diferente para impresso e para metal.

**Valor inicial:** Printed part.

**Exemplo:** a rosca deste guia casa com Printed part — a porca impressa. Se fosse rosquear num inserto metálico, escolha Metal hardware.

### Thickness (engrenagem, parede)

**O que é:** a espessura da peça, em milímetros.

**Quando mexer:** quando a peça precisa ser mais forte ou mais fina.

**Valor inicial:** 6 mm (Spur gear).

**Exemplo:** a engrenagem deste guia tem 6 mm de espessura. Uma engrenagem de 3 mm é mais fraca; uma de 10 mm é mais forte — e mais pesada.

### Separation (vista explodida)

**O que é:** a distância que as peças se afastam na vista explodida, em milímetros.

**Quando mexer:** quando a vista explodida não separa nada — aumente até ver as peças.

**Valor inicial:** 0 mm.

**Exemplo:** com Separation 20 mm, a engrenagem e a rosca se afastam 20 mm na vista — o suficiente para ver as duas.

### Price / kg (verificação de impressão)

**O que é:** o preço do filamento por quilo, usado para estimar o custo da peça.

**Quando mexer:** quando o preço do seu filamento mudar — o custo estimado muda junto.

**Valor inicial:** não informado (o campo aceita o valor em moeda local).

**Exemplo:** o cubo de 20 mm custou 0,09 (na moeda do painel) com os valores padrão. Com o preço do seu filamento, o custo real aparece.


## 13.12 O que o painel 3D Print mostra, linha a linha

O resultado da verificação de impressão tem mais linhas do que o Capítulo 13.5 mostrou. O que cada linha significa:

| Linha | O que significa |
|---|---|
| Watertight — closed solid | A malha é fechada, sem buracos |
| Fits the build volume | A peça cabe na mesa da impressora |
| Overhangs need support — X% of surface | A porcentagem da superfície que precisa de suporte |
| No thin walls found ≥ 0,8 mm | Nenhuma parede abaixo do mínimo |
| No layer narrows to a neck | Nenhuma camada estreita até um pescoço |
| Size | As medidas da peça (X × Y × Z) |
| Volume | O volume do sólido, em cm³ |
| Surface area | A área da superfície, em cm² |
| Centre of mass | O centro de massa, em mm |
| Min wall | A parede mais fina, em mm |
| Overhang area | A área de overhang, em cm² |
| Triangles | O número de triângulos da malha |
| Holes | O número de furos |
| Mass (solid) | A massa do sólido maciço, em gramas |
| Filament volume | O volume de filamento, em cm³ |
| Filament length | O comprimento de filamento, em metros |
| Mass (printed) | A massa impressa (com infill), em gramas |
| Estimated cost | O custo estimado da peça |

O **"Prints — check these"** do suporte em L não é uma reprovação: é o programa dizendo que há um item para olhar — os 0,1% de overhang. O **"Ready to print"** do cubo é o programa dizendo que não há nada para olhar. A diferença é o que você faz depois: com "Ready to print", exporte direto; com "check these", leia o item e decida — suporte, orientação ou nada.


## 13.13 SEND TO PRINT SERVICE: Printables e MakerWorld

O painel **3D Print** tem o botão **SEND TO PRINT SERVICE**, com dois destinos: **Printables** e **MakerWorld**. O fluxo é: clique no serviço, o OwlCAD baixa um 3MF do modelo e abre a página de upload do serviço — para você soltar o arquivo e publicar.

É o caminho do modelo para a comunidade: o suporte em L, o vaso, a engrenagem — qualquer peça pode ir para o Printables ou para o MakerWorld com dois cliques. O 3MF que sai é o mesmo da exportação normal — com a miniatura, as medidas e os triângulos conferidos. E a publicação é sua: o OwlCAD só entrega o arquivo na página de upload; o título, a descrição e a licença são você quem escreve.

> **Atenção:** publicar uma peça é distribuir um arquivo — e o arquivo tem a sua licença. Se a peça é sua, escolha a licença na publicação (o CC BY-NC-SA 4.0 é a mesma deste guia). Se a peça é um remix de outra, respeite a licença original — e cite a fonte na descrição.


# Apêndice B — Referência rápida

## Atalhos de teclado

| Tecla | Ação |
|---|---|
| P | Sketch |
| E | Push / pull face |
| 1 / 2 / 3 | Move face / Move edge / Move vertex |
| L | Fillet edge |
| M / R / S | Move / Rotate / Scale (gizmo) |
| X | World / local space |
| D | Drop to plate |
| F | Fit view |
| C | Split for printing… |
| Ctrl+Z / Ctrl+Y | Desfazer / refazer |
| Ctrl+D | Duplicate (botão da barra é mais confiável) |
| Del | Delete |
| Esc | Cancelar (use o botão Cancel na tela) |
| Enter | Confirmar (Finish, altura, cota) |

Ferramentas de sketch (só com o sketch aberto): **L** Line, **R** Rectangle, **C** Circle, **D** Dimension, **T** Trim, **O** Offset, **U** Copy part edges, **A** 3-point arc, **M** Move/copy.

## Menus principais

**File:** New (Ctrl+N), New from template…, Open… (Ctrl+O), Save (Ctrl+S), Download a copy (.owlcad), Sync to cloud, Import…, Export…, Version history, Document JSON…, Ask OwlCAD PRO, Send feedback…, Privacy choices, Privacy policy, Terms of service.

**Export…:** STL, 3MF, OBJ, GLB, STEP, SVG, DXF — com as opções "3MF: separate parts as objects", "STEP: fit curved surfaces", "STEP: keep flat facets".

**Import…:** Model file… (STL · 3MF · OBJ · GLB · STEP · SVG · DXF · CSG · SCAD · PNG · JPG · WEBP), OpenSCAD folder…, OpenSCAD code…, Run OpenSCAD script…, OpenSCAD file….

**Combine (2+ objetos):** Union, Merge (bridge gap), Subtract, Intersect, Hull.

**Painel SHAPES:** Box, Cylinder, Sphere, Cone, Torus, Pyramid, Wedge, Tube, Text; Rounded box, Rounded cylinder; Extrude, Revolve, Sweep, Loft; Screw hole, Insert pocket, Nut trap, Slot, Washer, Hex nut, Standoff; Vent; Spur gear, Ring gear, Rack, Thread, Worm.

## Formatos de arquivo

| Formato | Para quê | Observação |
|---|---|---|
| .owlcad | Guardar o projeto editável | Timeline, sketches e parâmetros |
| .stl | Fatiar | Universal; sem cor; verificado no cubo |
| .3mf | Fatiar (recomendado) | Com miniatura; verificado no suporte em L |
| .obj / .glb | Modelagem 3D, web, AR | Não é para fatiar |
| .step | CAD | B-rep sólido |
| .svg / .dxf | Corte 2D, laser, CNC | Contorno ou seção |
| .scad | Scripts OpenSCAD | Roda dentro do OwlCAD |

---

## B.5 Configurações de fatiamento para o suporte em L

Os valores que funcionam para o suporte em L, em PLA, com bico 0,4 mm — como ponto de partida, não como regra:

| Parâmetro | Valor | Por quê |
|---|---|---|
| Altura de camada | 0,2 mm | Equilíbrio entre velocidade e acabamento |
| Perímetros | 3 | Parede forte ao redor dos furos |
| Preenchimento | 15% (giroide) | O valor da verificação de impressão |
| Suporte | Só nos escareados | 0,1% de overhang, só ali |
| Brim | 5 mm | A base é pequena (60 × 40 mm) |
| Temperatura do bico | 210 °C | PLA padrão |
| Temperatura da mesa | 60 °C | PLA padrão |
| Velocidade | 50 mm/s | Peça funcional, sem pressa |

Os furos M3 saem com 3,4 mm no modelo — e com 3,3 mm na peça, pela contração. Se o parafuso não entrar, aumente o furo no modelo para 3,6 mm (Capítulo 12.10) em vez de forçar o parafuso — forçar o parafuso racha a peça.


# Apêndice C — Do OwlCAD ao fatiador

## C.1 O caminho completo

1. **Modele** no OwlCAD, com as medidas em milímetros.
2. **Combine** os sólidos (Union) e **subtraia** os furos (Subtract) — a peça tem que ser um sólido só.
3. **Rode a verificação** (Run print check) e leia o resultado: estanque, cabe na mesa, sem parede fina, overhang conhecido.
4. **Exporte em 3MF** (ou STL, se ele sair na sua máquina) e **leia o arquivo de volta** — confira as medidas e a contagem de triângulos com o que a verificação prometeu.
5. **Abra no fatiador** (Bambu Studio, OrcaSlicer, PrusaSlicer, Cura), escolha o perfil da sua impressora e do seu material, e fatie.
6. **Imprima** e meça a peça com paquímetro: compare com o desenho e anote a diferença.

## C.2 O que o fatiador espera

O fatiador espera uma malha **estanque** (watertight), com as normais para fora e a base apoiada em Z = 0. O OwlCAD entrega isso quando a verificação diz "Watertight — closed solid" — e a exportação 3MF do suporte em L confirmou: Z de 0 a 30, sem nada abaixo da mesa. Se o seu modelo tiver peças sobrepostas não combinadas, o fatiador vai fundi-las — e um furo não subtraído vira material sólido. Combine antes de exportar.

## C.3 Suporte e orientação

O overhang da verificação diz onde o suporte é necessário: acima de 45°, com PLA, o filamento não se sustenta sozinho. O suporte em L tem 0,1% de overhang — os rebaixos dos escareados — e pode ser impresso com suporte só ali, ou com os escareados para cima (a peça deitada muda o overhang). O vaso, com paredes quase verticais, não precisa de suporte. A engrenagem, deitada na mesa, também não. A regra é: **oriente a peça para minimizar o overhang, não para ficar bonita na tela**. O botão **Orient → Lay flat / Auto-orient**, citado no painel 3D Print, faz isso.

## C.4 Tolerâncias que funcionam

Os números que este guia usou e que funcionam em FDM com bico 0,4 mm:

- **Furo com folga (Clearance):** diâmetro do parafuso + 0,4 mm (M3 → 3,4 mm).
- **Furo justo (Close):** diâmetro do parafuso + 0,0 mm (M3 → 3,0 mm).
- **Encaixe com folga:** 0,2 mm por lado (uma tampa de 80 mm entra numa boca de 80,4 mm).
- **Parede mínima:** 0,8 mm (dois perímetros); 1,2 mm é confortável.
- **Rosca impressa:** passo mínimo 0,8 mm; folga extra quando os dois lados são impressos.

Meça sempre a primeira impressão e ajuste: cada impressora, cada material e cada bico têm a sua contração. O cubo de 20 mm do Capítulo 3 é o seu padrão de calibração — se ele sair 20,1 mm, a sua impressora expande 0,05 mm por lado, e os seus furos precisam de 0,1 mm a mais.

---

## B.2 Todos os menus do painel de vista

O menu **View** (barra inferior) tem, na ordem:

- **Snap** — o passo de grade (1 mm).
- **Angle** — o passo de rotação (1°).
- **Sketch in 2D view** — o sketch abre em 2D (ligado).
- **Set height after a sketch** — pede a altura depois do sketch (ligado).
- **Units** — mm / in.
- **Smooth** — Standard (o suavizado da vista).
- **Shadows** — as sombras da cena.
- **Smooth shading** — o sombreamento suave das curvas.
- **Lighting** — a iluminação da cena.
- **Performance stats** — as estatísticas de desempenho (desligado).
- **Pause when idle** — pausa a renderização quando parado (ligado).
- **Printer** — Prusa (a marca da impressora).
- **Model** — CORE One / CORE One+ — 250 × 220 × 270 mm.
- **Printer profiles…** — os perfis de impressora, com calibração.

A barra inferior da vista tem ainda: **Fit view (F)**, **X-ray** (o raio-X do modelo), **Print preview** (a prévia de impressão), **Section view** (o corte), **Measure distance** (a distância entre dois pontos), **Cruise** (a órbita automática) e **Set a work plane from a face** (o plano de trabalho a partir de uma face).

## B.3 Ferramentas de sketch, uma a uma

| Ferramenta | Atalho | Para quê |
|---|---|---|
| Line | L | Linha reta entre dois pontos |
| Rectangle | R | Retângulo por dois cantos |
| Circle | C | Círculo por centro e raio |
| Ellipse | — | Elipse por dois eixos |
| Polygon | — | Polígono regular |
| Slot | — | Rasgo (furo alongado) |
| 3-point arc | A | Arco por três pontos |
| Curve | — | Curva suave por âncoras |
| Text | — | Texto como região |
| Dimension | D | Cota por dois pontos |
| Trim | T | Aparar linhas |
| Offset | O | Copiar contorno com distância |
| Copy part edges | U | Copiar aresta da peça |
| Move / copy | M | Mover ou copiar a seleção |
| Import drawing | — | DXF, SVG ou imagem |
| AutoConstrain | — | Adicionar restrições |

## B.4 A barra de objetos (Object bar)

A barra que aparece no topo da cena quando há uma seleção:

| Botão | Para quê |
|---|---|
| Duplicate | Copiar o objeto |
| Arrange | Organizar cópias (grade, círculo, espiral) |
| Modify | Espelhar, dividir, converter em malha |
| Orient | Deitar na mesa, orientar automaticamente |
| Combine | Union, Merge, Subtract, Intersect, Hull |
| Push / pull | Empurrar uma face |
| Fillet | Arredondar uma aresta |
| Measure | Medir distâncias |
| Hide / Show | Esconder ou mostrar o objeto |



**Manifold:** a malha bem formada — cada aresta é compartilhada por exatamente duas faces, e a malha é estanque. O contrário é o non-manifold — a aresta compartilhada por uma ou por três faces, que o fatiador não sabe interpretar.

**Non-manifold:** a malha com defeito — uma aresta compartilhada por uma só face (um buraco) ou por três ou mais (uma dobra). O fatiador aponta o erro e tenta consertar; o conserto certo é no modelo, não no fatiador.

**Layer shift:** o deslocamento de camada — uma camada impressa fora do lugar, por perda de passos da impressora. Não é um problema do modelo.

**Color layers:** as camadas de cor do modelo — as cores por camada que o 3MF leva para o fatiador. Não são a cor do objeto no editor.

**Branching:** a ramificação da timeline — quando uma edição num passo antigo cria um ramo novo, sem apagar o original. Dois caminhos para o mesmo modelo.

**Template:** o modelo pronto — um ponto de partida com os parâmetros certos, que você edita para as suas medidas.

**Version history:** o histórico de versões do documento — cada salvamento vira uma versão, com data e hora, que pode ser restaurada.


# Glossário

**Backlash:** **O que é:** a folga entre os dentes de duas engrenagens que engrenam, em milímetros. quando as engrenagens impressas travam (aumente) ou ficam frouxas (diminua). (valor inicial: 0 mm.; exemplo: duas engrenagens impressas com Backlash 0 podem travar pela contração. 0,1 mm resolve.

**Bore:** **O que é:** o furo central de uma engrenagem ou polia — por onde passa o eixo. quando o eixo for outro — 5 mm é o padrão; 8 mm é o eixo de um motor NEMA 17. (valor inicial: Ø 5 mm.; exemplo: a Spur gear deste guia tem Bore Ø 5 mm, para o eixo girar justo.

**Clearance:** **O que é:** o furo com folga — o parafuso passa livre, sem rosquear. quando o parafuso precisa apertar a peça contra outra. (valor inicial: 3,4 mm (M3).; exemplo: o suporte em L usa dois furos M3 Clearance de 3,4 mm.

**Close:** **O que é:** o furo justo — o parafuso passa raspando, para alinhar a peça. quando a peça precisa de alinhamento preciso, sem folga. (valor inicial: 3,0 mm (M3).; exemplo: um furo Close M3 tem 3,0 mm — o parafuso de 3 mm passa justo.

**Counterbore:** **O que é:** o escareado — o rebaixo cilíndrico onde a cabeça do parafuso se esconde. quando a cabeça do parafuso precisa ficar rente à superfície. (valor inicial: Head Ø 5,9 mm, Head depth 3 mm (M3).; exemplo: o suporte em L tem escareado de 5,9 mm — a cabeça M3 fica 2 mm abaixo da superfície.

**Helix angle:** **O que é:** o ângulo de hélice dos dentes de uma engrenagem, em graus. quando a engrenagem precisa ser helicoidal — mais silenciosa, mais forte. (valor inicial: 0° (dentes retos).; exemplo: uma engrenagem helicoidal de 20° é mais silenciosa que a reta.

**Infill:** **O que é:** o preenchimento interno da impressão, em porcentagem. quando a peça precisa ser mais forte (mais infill) ou mais leve (menos infill). (valor inicial: 15%.; exemplo: o suporte em L usa 15% — o suficiente para uma peça que segura pouco peso.

**Loft:** **O que é:** a interpolação entre dois ou mais perfis — um quadrado embaixo e um círculo em cima viram uma transição. quando a peça muda de seção ao longo da altura — o funil, o adaptador. (valor inicial: — (não tem valor inicial; depende dos perfis).; exemplo: um quadrado 60 × 60 mm embaixo e um círculo de Ø 40 mm em cima, com Loft, viram um adaptador.

**Nut trap:** **O que é:** o alojamento de porca — o recorte hexagonal onde a porca entra e fica presa. quando a peça precisa de um parafuso que aperta sem segurar a porca com o dedo. (valor inicial: M3 (porca de 5,5 mm entre faces).; exemplo: o suporte do Capítulo 6.8 usa um Nut trap M3 — a porca fica presa na peça.

**Pitch (rosca):** **O que é:** o passo da rosca — a distância entre filetes, em milímetros. quando trocar o padrão — M3 usa 0,5 mm de passo métrico; a rosca impressa usa 1,25 mm. (valor inicial: 1,25 mm (M3, no gerador).; exemplo: um passo menor que 0,8 mm não imprime bem com bico 0,4 mm.

**Rack:** **O que é:** a cremalheira — a engrenagem "esticada" em linha reta, que transforma rotação em movimento linear. quando o movimento precisa ser linear — o pinhão gira, a cremalheira anda. (valor inicial: módulo 2 (o mesmo do pinhão).; exemplo: um pinhão de 20 dentes e módulo 2 engrena com uma cremalheira de módulo 2.

**Ring gear:** **O que é:** a engrenagem anelar — os dentes ficam na face interna do anel. quando a montagem é uma caixa planetária — o anel é a peça externa. (valor inicial: módulo 2 (o mesmo do sol e dos planetas).; exemplo: a caixa planetária do Capítulo 10.6 usa um Ring gear de 48 dentes.

**Standoff:** **O que é:** o espaçador — o cilindro que afasta duas placas, com furo para o parafuso. quando uma placa eletrônica precisa ficar afastada da base. (valor inicial: 10 mm (o afastamento mais comum).; exemplo: um standoff de 10 mm segura a placa a 10 mm da base — com o parafuso passando pelo furo.

**Sweep:** **O que é:** varrer um perfil ao longo de um caminho — um círculo ao longo de uma curva vira um tubo curvo. quando a peça é um tubo curvo, uma mola, um corrimão. (valor inicial: — (não tem valor inicial; depende do perfil e do caminho).; exemplo: um círculo de Ø 10 mm varrido ao longo de uma hélice vira uma mola.

**Tap:** **O que é:** o furo para abrir rosca — o parafuso rosqueia direto no plástico, sem porca. quando a peça nunca vai ser desmontada — a rosca no plástico se desgasta a cada aperto. (valor inicial: 2,5 mm (M3).; exemplo: um furo Tap M3 tem 2,5 mm — o parafuso M3 abre a rosca ao entrar.

**Worm:** **O que é:** a rosca sem-fim — um parafuso que engrena com uma engrenagem helicoidal e dá reduções enormes. quando a redução precisa ser grande (40:1, 60:1) numa só etapa. (valor inicial: módulo 2 (o mesmo da engrenagem).; exemplo: um Worm com uma engrenagem de 40 dentes dá redução de 40:1.

**X-ray:** **O que é:** o modo raio-X da vista — mostra o interior do modelo, com as peças internas visíveis. quando precisar ver um furo interno, uma cavidade, ou uma peça dentro de outra. (valor inicial: desligado.; exemplo: o X-ray do suporte em L mostra os dois furos atravessando a base.

**Autosave:** o salvamento automático do OwlCAD no navegador, sem login. O documento reaparece no mesmo navegador e na mesma máquina — e some se os dados do navegador forem limpos.

**Beta:** a fase do OwlCAD em janeiro de 2027 — funcional, mas em mudança semanal, com arestas.

**Bore:** o furo central de uma engrenagem ou polia — por onde passa o eixo.

**Clearance / Close / Tap:** os três tipos de furo de parafuso — com folga, justo e para abrir rosca.

**Combine:** a operação que junta ou subtrai sólidos — Union, Merge, Subtract, Intersect, Hull.

**Counterbore:** o escareado — o rebaixo cilíndrico onde a cabeça do parafuso se esconde.

**Datum:** um plano, eixo ou ponto salvo, para modelar em relação a ele.

**Difference:** o resultado de um Subtract — o sólido que ficou depois de subtrair outro.

**DOF (degrees of freedom):** graus de liberdade de um sketch — quanta liberdade o desenho ainda tem. Zero é totalmente travado.

**Driving dimension:** cota condutora — a cota que manda no tamanho. A cota de referência, entre parênteses, só mostra.

**Extrude:** a extrusão — empurrar um perfil 2D para cima, criando um sólido.

**Fastener:** fixador — parafuso, porca, inserto, arruela: as peças que prendem outras peças.

**Fillet:** o arredondamento de uma aresta ou canto.

**Gizmo:** o manipulador RGB da cena — setas vermelha (X), verde (Y) e azul (Z) para mover, girar e escalar.

**Helix angle:** o ângulo de hélice de uma engrenagem — 0° é reta, diferente de zero é helicoidal.

**Infill:** o preenchimento interno da impressão, em porcentagem.

**Mate:** a relação entre dois corpos de uma montagem — faces coincidentes, eixo compartilhado, dobradiça.

**Module:** o módulo de uma engrenagem — define o tamanho do dente. Ø primitivo = módulo × dentes.

**Overhang:** a saliência — a parte do modelo que fica no ar, sem nada embaixo, e precisa de suporte.

**Pitch:** o passo — numa rosca, a distância entre filetes; numa engrenagem, a distância entre dentes no Ø primitivo.

**Print check:** a verificação de impressão — o painel 3D Print que avalia o modelo como um sólido.

**Revolve:** a revolução — girar um perfil 2D em torno de um eixo, criando um sólido redondo.

**Snap:** o passo de grade — o quanto o cursor "gruda" ao mover e desenhar.

**SwiftShader:** o WebGL2 por software do Chrome — desenha 3D sem placa de vídeo, devagar.

**Timeline:** a linha do tempo — a história do modelo em passos, que se pode percorrer, reeditar e ramificar.

**Union:** a união — o resultado de somar dois ou mais sólidos num só.

**Watertight:** estanque — a malha fechada, sem buracos, pronta para imprimir.

---

## C.5 O primeiro teste de impressão

Antes de imprimir o suporte em L inteiro, imprima o **cubo de 20 mm** do Capítulo 3 — o mesmo que você exportou em STL. Ele é o teste de calibração: meça os três lados com o paquímetro. Se os três derem 20,0 mm, a impressora está calibrada. Se derem 20,1 mm, a impressora expande 0,05 mm por lado — e os seus furos precisam de 0,1 mm a mais. Se derem 19,9 mm, a impressora contrai — e os encaixes precisam de 0,1 mm a mais.

Depois do cubo, imprima **só o recorte do Nut trap** (Capítulo 6.8) — 10 × 10 × 5 mm, com a porca M3. Se a porca entrar justa, a folga está certa. Se não entrar, ajuste 0,1 mm e imprima de novo. Dois testes de 5 minutos valem mais que uma peça inteira impressa errada.

## C.6 Materiais: PLA, PETG e ABS no OwlCAD

O painel 3D Print pergunta o material — e o material muda o que a verificação diz:

- **PLA:** o padrão do OwlCAD (Filament PLA, Ø 1,75 mm). Contrai pouco, overhang de 45° funciona, parede de 0,8 mm é segura. É o material deste guia.
- **PETG:** contrai mais, overhang de 45° é otimista (use 40°), e a aderência entre camadas é maior — peças com encaixe precisam de mais folga (0,3 mm por lado).
- **ABS:** contrai muito, precisa de mesa quente e câmara fechada, e o overhang de 45° não se sustenta sem suporte. A folga de encaixe é 0,4 mm por lado.

O painel de novidades registra que os perfis de impressora vêm com calibração — o perfil certo já traz a temperatura, a velocidade e o suporte recomendados. Use o perfil da sua impressora e do seu material — e não o perfil genérico.

## C.7 Quando a peça não cabe na mesa

O suporte em L cabe na Prusa CORE One (250 × 220 × 270 mm). Mas e quando a peça é maior que a mesa? Três saídas:

1. **Split for printing (C):** divide a peça ao longo de um plano — duas metades que se imprimem separadas e se colam depois. O painel de novidades registra "split part along any plane" como novidade de dezembro de 2026.
2. **Girar a peça:** uma peça de 300 mm de comprimento cabe numa mesa de 250 mm se for impressa na diagonal — a diagonal de 250 × 220 mm é 333 mm.
3. **Dividir no modelo:** modele a peça em duas partes com encaixe (pino e furo, ou lingueta e ranhura) — cada parte cabe na mesa, e o encaixe une as duas depois.

A verificação avisa quando a peça não cabe: "Fits the Prusa CORE One / CORE One+ build volume" vira um aviso vermelho. Troque a impressora no menu View (a lista tem 14 marcas) ou divida a peça — não imprima uma peça que não cabe.


### Fillet radius

**O que é:** o raio do arredondamento de uma aresta, em milímetros.

**Quando mexer:** quando a peça vai à mão — um raio de 1 mm tira o canto vivo; um raio de 3 mm deixa a peça confortável.

**Valor inicial:** 1 mm.

**Exemplo:** o suporte em L com fillet de 2 mm nas arestas da base não corta a mão — e o fillet não muda nenhuma medida funcional.

### Offset distance

**O que é:** a distância do contorno copiado, em milímetros.

**Quando mexer:** quando precisar de uma parede com espessura — o Offset do perfil externo, para dentro, é a parede.

**Valor inicial:** 2 mm.

**Exemplo:** o vaso do Capítulo 9.4: o perfil externo com Offset de 2 mm para dentro é a parede do vaso. Mude para 3 mm e o vaso engrossa.

### Sketch plane

**O que é:** o plano onde o sketch nasce — TOP, FRONT, RIGHT, ou uma face.

**Quando mexer:** quando o desenho precisa nascer noutro plano — a parede do suporte em L nasce na face de cima da base.

**Valor inicial:** TOP (o plano da mesa).

**Exemplo:** o sketch da parede nasce na face superior da base (Z = 5) — e a altura da extrusão é medida a partir da mesa, não da face (Capítulo 5.4).

### Extrude direction

**O que é:** o sentido da extrusão — para cima (soma) ou para baixo (corta), ou simétrico.

**Quando mexer:** quando a extrusão precisa cortar em vez de somar — a cavidade da caixa do Capítulo 5.7 é um extrude para baixo.

**Valor inicial:** para cima (soma).

**Exemplo:** a cavidade da caixa é um retângulo 76 × 56 mm extrudado 35 mm para dentro — o material some, a caixa fica oca.


## C.8 O arquivo 3MF, por dentro

O 3MF é um ZIP — e vale a pena abri-lo uma vez, para saber o que vai para o fatiador:

- **O modelo** — a malha, em XML, com os vértices e os triângulos. O suporte em L tem 210 vértices e 424 triângulos — os mesmos da verificação de impressão.
- **A miniatura** — uma imagem PNG da cena, para o fatiador mostrar a prévia. É ela que muda o tamanho do arquivo entre exportações (Capítulo 12.37).
- **Os metadados** — o nome do documento, a unidade (milímetros), e as configurações de impressão, quando houver.

Para ler o 3MF de volta sem o fatiador: renomeie a extensão para .zip, descompacte, e abra o arquivo `3D/3dmodel.model` num editor de texto — os vértices e os triângulos estão lá, legíveis. É o mesmo teste do Capítulo 3.9, para o 3MF: **leia o arquivo de volta antes de fatiar** — e confira os limites (X −41,17 a 21,0 / Y −19,17 a 20,83 / Z 0 a 30, no suporte em L) com as medidas que a verificação prometeu.


# Como este guia foi verificado

Este guia foi verificado no programa, não na memória. Em 2 de janeiro de 2027, o editor do OwlCAD foi aberto no Chrome da máquina virtual (Xvfb, SwiftShader, WebGL2) e cada fluxo foi executado e fotografado:

- **O cubo de 20 mm:** Box 1 criado, exportado em STL (segunda tentativa) e lido de volta — 12 triângulos, X −10 a 10, Y −10 a 10, Z 0 a 20. Arquivo guardado como `owlcad-test-box-20mm.stl`.
- **O suporte em L:** base desenhada em sketch e cotada (60 × 40 mm), extrudada a 5 mm; parede desenhada sobre a face da base e extrudada a 30 mm (topo em Z = 30); dois furos M3 com escareado posicionados (X −20 e X 8, Y 12); união e duas subtrações; verificação de impressão rodada três vezes (19,77 → 19,61 → 19,45 cm³); exportação 3MF verificada — 210 vértices, 424 triângulos, 62,17 × 40 × 30 mm.
- **O vaso:** perfil de 11 pontos desenhado com Line à direita do eixo e girado 360° — 62 × 62 × 80 mm, 880 tris.
- **A engrenagem e a rosca:** Spur gear de 20 dentes (módulo 2, Ø primitivo 40 mm) e Thread M3 (Ø 8 mm, passo 1,25 mm, 16 mm) — painéis fotografados com todos os parâmetros.
- **Os painéis:** SHAPES, Properties, Variables, 3D Print, Shortcuts, View, AI, Generate, Components, Reference, Code, Mates, Datums, Assembly, Library, Templates, Version history e Share — todos abertos e fotografados, com os textos transcritos.
- **Os limites:** a exportação STL do suporte em L travou duas vezes (toast "Exporting STL…" por mais de seis minutos, sem arquivo); a cota por clique em linha não abriu nenhuma vez; a importação de um STL pelo seletor de arquivo não foi concluída; o furo horizontal na parede não foi confirmado até o fim. Cada um está registrado no capítulo correspondente como não confirmado — não como fato.

A versão coberta é o OwlCAD beta acessado em 2 de janeiro de 2027, sem número de versão publicado. As capturas são 41 imagens reais do editor rodando, numeradas por capítulo. Nenhum número deste guia foi inventado: quando um valor aparece, ele foi lido na tela ou no arquivo gerado — e a fonte está no texto. Se o programa mudar — e ele vai mudar, porque é um beta em evolução semanal — confira a data de acesso de cada afirmação e compare com a interface atual: o que era verdade em 2 de janeiro de 2027 pode ter outro nome, outro lugar ou outro comportamento hoje. As capturas são 41 imagens reais do editor rodando, numeradas por capítulo. Nenhum número deste guia foi inventado: quando um valor aparece, ele foi lido na tela ou no arquivo gerado — e a fonte está no texto.
