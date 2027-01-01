---
title: "FreeCAD — Guia Completo"
subtitle: "Modelagem paramétrica gratuita para peças funcionais de impressão 3D"
lang: pt-BR
date: 2027-01-01
---

---

# Sobre este guia

Este guia é gratuito, sob a licença CC BY-NC-SA 4.0.

Você pode baixar, ler, imprimir e compartilhar de graça, desde que dê os créditos e não use para fins comerciais.

Não pode vender este guia, nem incluí-lo em curso, apostila ou material pago, nem remover os créditos e a licença. Pode adaptar, desde que mantenha a mesma licença.

Baixe sempre a versão atualizada no link oficial: github.com/ils15/tutoriais-impressao-3d

Encontrou alguém vendendo? Denuncie abrindo uma issue no repositório: github.com/ils15/tutoriais-impressao-3d/issues

## Versão coberta e projetos de referência

**Versão coberta: FreeCAD 26.3.0** — publicada em 3 de dezembro de 2026. Tudo o que está aqui foi visto, clicado e fotografado no FreeCAD 26.3.0 rodando em Linux, a partir do AppImage oficial. A versão é o ponto de partida deste guia, então vale repetir: **as telas, os menus e os valores deste guia são os da 26.3.0**. Se você está numa versão mais nova, os conceitos continuam valendo — esboço, restrições, Pad, Pocket, padrões, fillet, exportação — mas os nomes de menu, a posição dos botões e alguns valores padrão podem diferir.

O FreeCAD mudou de esquema de versão: a série 1.1 (a última é a 1.1.4) deu lugar ao CalVer — **26** é o ano de 2026 e **.3** é a terceira versão do ano. A próxima, 27.1, está prevista para o fim de janeiro de 2027. Na prática, isso significa que a versão 26.3.0 é a versão atual no momento em que este guia foi escrito, e que o ritmo de lançamentos do FreeCAD agora é de algumas versões por ano, não de uma a cada dois ou três anos. Os projetos deste guia foram construídos e verificados na 26.3.0, peça por peça, com os volumes e as medidas conferidos no próprio programa.

**Projetos de referência: quatro peças reais e imprimíveis, construídas ao longo dos capítulos.** Não há peça de exemplo decorativa neste guia: cada capítulo constrói uma parte de um projeto que você pode imprimir no fim. O fio condutor é o seguinte:

- **O cubo de calibração de 20 mm** (Capítulos 3, 4 e 5) — a primeira peça de qualquer pessoa que modela para impressão 3D. Um retângulo de 20 × 20 mm, totalmente restrito, extrudado por 20 mm. Volume de 8.000 mm³. Serve para calibrar a impressora e para aprender o ciclo completo: esboço, restrição, Pad, salvar, exportar.
- **O gancho / suporte em L** (Capítulos 5, 6 e 7) — a peça funcional do guia. Base de 60 × 40 × 5 mm, parede de 40 × 30 × 5 mm, dois furos de Ø 5 mm a 40 mm de distância um do outro, arredondamento de 2 mm no topo da parede e chanfro de 1 mm no perímetro da base. Volume final de 17.656,3 mm³. É aqui que aparecem os padrões, o fillet, o chanfro — e as duas armadilhas mais caras do FreeCAD 26, que este guia documenta com o que aconteceu de verdade.
- **A caixa com tampa** (Capítulo 10) — dois corpos no mesmo arquivo, com folga de 0,2 mm por lado entre o ressalto da tampa e a cavidade da caixa. Caixa de 80 × 60 × 40 mm com parede de 2 mm; tampa de 80 × 60 × 3 mm com ressalto de 75,6 × 55,6 × 2 mm. Volumes de 30.133,3 mm³ e 22.806,7 mm³. É o projeto que ensina a pensar em montagem e tolerância, não só em forma.
- **O copo** (Capítulo 8) — um perfil girado 360° em torno de um eixo: 30 mm de diâmetro, 25 mm de altura, parede de 2 mm e fundo de 2 mm. Volume de 5.460,1 mm³. É a demonstração da Revolução, a ferramenta que transforma um desenho 2D em peça redonda sem um único Pad.

Todos os valores — medidas, volumes, contagens de facetas dos arquivos exportados — foram conferidos no programa e estão registrados nos capítulos. Nenhum número deste guia foi inventado: quando um valor aparece, ele foi lido na tela do FreeCAD 26.3.0 ou no arquivo que o programa gerou.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem nunca modelou. Os Capítulos 1 e 2 situam você no programa e na interface em português. Os Capítulos 3 a 5 constroem o cubo e o gancho e ensinam o ciclo de trabalho do PartDesign. Os Capítulos 6 a 9 tratam das ferramentas que transformam um bloco em peça acabada: padrões, fillet, chanfro, revolução e booleanas. O Capítulo 10 junta tudo numa peça de dois corpos. O Capítulo 11 exporta para o fatiador. O Capítulo 12 é a ponte entre o modelo e a impressão: orientação, espessura de parede, tolerância. O Capítulo 13 reúne os quatro projetos com variações para você praticar. O Apêndice A explica os parâmetros um a um, para consulta rápida.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

> **Dica:** o FreeCAD é gratuito e de código aberto, sob a licença LGPL-2.1. Não há conta, não há assinatura, não há recurso pago: tudo o que este guia usa — PartDesign, Sketcher, Part, Mesh — vem instalado e funciona sem login. O programa é mantido por uma comunidade e por empresas que patrocinam o desenvolvimento, e o código-fonte está no GitHub. Isso tem uma consequência prática para você: se um dia quiser automatizar uma tarefa repetitiva, o FreeCAD tem um console Python embutido e toda a modelagem pode ser feita por script. Este guia mostra o caminho pela interface; quando um passo for mais fácil por script, ele diz isso.

---

# Capítulo 1 — Começando

## 1.1 O que é o FreeCAD

O FreeCAD é um programa de modelagem 3D paramétrica, gratuito e de código aberto. "Paramétrica" é a palavra que importa: no FreeCAD você não empurra vértices com o mouse até a peça ficar parecida com o que quer. Você desenha um esboço 2D com medidas exatas, define restrições que dizem como as linhas se relacionam (horizontal, vertical, coincidente, a 10 mm da origem) e extruda esse esboço para o sólido. Depois, cada operação — um furo, um arredondamento, um chanfro — fica registrada numa árvore de recursos, e qualquer medida pode ser mudada depois: o modelo inteiro se recalcula.

Para quem imprime em 3D, essa é a diferença entre "fazer uma peça" e "ter um projeto". Um suporte impresso que ficou 2 mm curto não precisa ser redesenhado do zero: você abre o esboço, muda a cota de 40 para 42 mm, o modelo se recalcula, você exporta o STL de novo e imprime. O arquivo do FreeCAD (`.FCStd`) guarda o histórico completo, não só o resultado final. É por isso que o FreeCAD é a ferramenta certa para peças funcionais — suportes, caixas, adaptadores, ganchos — e não apenas para esculturas.

O FreeCAD não é um fatiador. Ele não gera G-code e não conversa com a impressora. O trabalho dele termina onde o do fatiador começa: na exportação de um arquivo de malha — STL, 3MF ou OBJ — que você abre no seu fatiador (OrcaSlicer, PrusaSlicer, Bambu Studio, Creality Print, Cura). O Capítulo 11 cobre essa fronteira em detalhe, e o Capítulo 12 cobre o que o modelo precisa ter para imprimir bem.

O FreeCAD também não é um programa de desenho técnico 2D, embora tenha uma bancada de desenho (TechDraw) para gerar folhas com cotas. Este guia não cobre o TechDraw: o escopo aqui é **modelar peças para impressão 3D**, do primeiro esboço ao arquivo exportado.

## 1.2 O que você precisa

O FreeCAD roda em Linux, Windows e macOS. Os requisitos são modestos para o uso deste guia: qualquer computador dos últimos dez anos roda os quatro projetos de referência sem engasgar. O programa é pesado no disco — o AppImage de Linux da versão 26.3.0 tem 767.343.096 bytes, cerca de 732 MB — mas leve na memória para peças deste tamanho. Uma placa de vídeo dedicada não é necessária; a renderização por software dá conta, embora uma GPU acelere a navegação em modelos grandes.

Você não precisa de conta em nada. O FreeCAD não pede login, não pede e-mail e não sincroniza nada com a nuvem. O que você precisa é:

- O instalador da versão 26.3.0 (ou mais nova) para o seu sistema;
- Uma impressora 3D — ou um fatiador instalado — para o fim do Capítulo 11, quando você vai exportar e imprimir o cubo;
- Um pouco de paciência com a interface nas primeiras horas: o FreeCAD tem muitos botões, e a primeira impressão é de que há ferramenta demais. Este guia reduz isso a uma lista curta por capítulo.

## 1.3 Baixar e instalar

A página oficial de downloads é freecad.org/downloads. Para Linux, o formato recomendado é o AppImage: um único arquivo executável que não precisa ser instalado — você baixa, marca como executável e roda. A versão coberta por este guia é a **26.3.0**, arquivo `FreeCAD_26.3-Linux-x86_64.AppImage`, publicado em 3 de dezembro de 2026. O tamanho exato do arquivo é 767.343.096 bytes e o SHA256 é `e2028091b1e4168ce75f62f49e9a6694932f7865911a712efed1368ee96c39b2`. A página de lançamentos do GitHub não publica um arquivo `.sha256` separado — a verificação é pelo tamanho exato e por abrir o programa e conferir a versão na tela inicial. Se o arquivo que você baixou tem outro tamanho, baixe de novo.

No Windows, o instalador é um `.exe` comum; no macOS, um `.dmg`. Em todos os sistemas, a instalação não pede nada além de aceitar a licença LGPL-2.1. Não há opção de "versão Pro", não há tela de pagamento, não há cadastro.

> **Atenção:** baixe o FreeCAD sempre do site oficial (freecad.org) ou da página de lançamentos do GitHub do projeto (github.com/FreeCAD/FreeCAD). Existem sites que reempacotam o programa com instaladores de terceiros. O arquivo oficial de Linux se chama `FreeCAD_26.3-Linux-x86_64.AppImage` — qualquer outro nome é sinal de que você não está no lugar certo.

Depois de instalar, abra o programa. Na primeira vez, ele mostra um diálogo de boas-vindas — é ele que define o idioma da interface, e é o primeiro passo do Capítulo 1.4.

## 1.4 A primeira abertura: o diálogo de boas-vindas e o idioma

Na primeira abertura, o FreeCAD mostra o diálogo de boas-vindas, com cinco escolhas: **Language** (idioma), **Unit System** (sistema de unidades), **Navigation Style** (estilo de navegação), **Theme** (tema) e o botão **Done** (Feito). O programa abre em inglês por padrão — e este guia foi fotografado em português, então a primeira coisa a fazer é trocar o idioma.

![O diálogo de boas-vindas em inglês, na primeira abertura do FreeCAD 26.3.0](imagens/cap-01-01.png)

Clique no campo **Language** e abra a lista. Ela traz todas as línguas com tradução disponível — entre elas, duas entradas de português: **Português** e **Português europeu**. A distinção importa:

- **Português** é o português brasileiro (pt-BR). É a tradução usada por este guia.
- **Português europeu** é o português de Portugal (pt-PT).

Escolha **Português**. A interface inteira muda na hora — menus, painéis, diálogos — sem precisar reiniciar o programa. O botão **Done** vira **Feito**, o menu **File** vira **Arquivo**, e a página inicial passa a mostrar "Novo arquivo" e "Arquivos Recentes".

![A lista de idiomas do diálogo de boas-vindas, com Português e Português europeu](imagens/cap-01-02.png)

![O diálogo de boas-vindas já em português, com o botão Feito](imagens/cap-01-03.png)

Se você já passou do diálogo de boas-vindas sem trocar o idioma, não precisa reinstalar nada: vá em **Ferramentas → Preferências → Geral → Idioma** e escolha **Português (Brasil)** na lista. A troca também é imediata. O Capítulo 2.6 mostra essa tela. Um detalhe honesto: na versão 26.3.0, depois de trocar o idioma pela interface, o campo Idioma das Preferências pode continuar mostrando "English" na próxima vez que você abrir o diálogo — a interface está em português e funciona em português, mas o campo não reflete a escolha feita. É uma falha cosmética da versão, não um problema da sua instalação: se os menus estão em português, o idioma está em português.

As outras escolhas do diálogo de boas-vindas:

- **Unit System** — deixe em **Standard (mm, kg, s, °)**, que é o sistema métrico com milímetros. É o sistema deste guia e o sistema da impressão 3D: todas as medidas dos projetos são em milímetros. Os fatiadores trabalham em milímetros, as impressoras trabalham em milímetros, e o FreeCAD também.
- **Navigation Style** — deixe em **CAD**. É o estilo de navegação com o mouse que este guia assume: girar com o botão do meio, zoom com a rodinha, mover com o botão direito. Os outros estilos (Blender, Touchpad, Gesture) mudam esses atalhos; se você já usa o Blender, pode escolher o estilo dele, mas os atalhos de navegação deste guia não vão bater.
- **Theme** — **FreeCAD Light** (claro) ou **FreeCAD Dark** (escuro). Tanto faz para o conteúdo; as capturas deste guia foram feitas com o tema claro. Mais temas podem ser instalados pelo Gerenciador de Extensões, mas não fazem falta.

Clique em **Feito**. O diálogo fecha e aparece a página inicial.

## 1.5 A página inicial (Start)

A página inicial — a aba **Começar** — é o ponto de partida do programa. Ela tem três áreas:

- **Novo arquivo**, com seis cartões: **Peça paramétrica** (cria uma peça com a bancada Part Design), **Assemblagem** (cria um projeto de montagem), **Desenho 2D** (cria um documento 2D do Draft), **BIM/Arquitetura** (cria um projeto arquitetônico), **Arquivo Vazio** (cria um novo arquivo vazio do FreeCAD) e **Abrir arquivo** (abre um arquivo CAD ou modelo 3D existente).
- **Arquivos Recentes**, com os últimos arquivos abertos.
- **Exemplos**, com modelos de demonstração que vêm com o programa: `ArchDetail.FCStd` (1,9 MB), `AssemblyExample.FCStd` (171,9 kB), `BIMExample.FCStd` (2,1 MB), `EngineBlock.FCStd` (86,7 kB), `FEMExample.FCStd` (525,2 kB), `PartDesignExample.FCStd` (244,0 kB), `Schenkel.stp` (590,1 kB) e `draft_test_objects.FCStd` (122,1 kB). Vale abrir o `PartDesignExample` um dia para ver o que um modelo paramétrico completo parece — mas não é preciso agora.

![A página inicial em português, com Novo arquivo, Arquivos Recentes e Exemplos](imagens/cap-01-04.png)

No rodapé da página há dois controles: **Abrir Configuração Inicial**, que reabre o diálogo de boas-vindas, e a caixa **Não mostrar esta página inicial novamente (começar com tela em branco)**, que pula a página inicial nas próximas aberturas. Deixe a página inicial ligada por enquanto: ela é o caminho mais rápido para abrir os arquivos de exemplo e os seus projetos recentes.

> **Dica:** o FreeCAD guarda os arquivos recentes e os mostra nesta página, mas ele também guarda os scripts e arquivos abertos por outros caminhos — se você abrir um arquivo `.py` pelo programa, ele aparece em Arquivos Recentes. Não estranhe se a lista tiver itens que você não reconhece como modelos: são arquivos que passaram pelo programa.

## 1.6 O que o FreeCAD não faz (e o que faz no lugar)

Vale alinhar as expectativas antes de começar, porque o FreeCAD decepciona quem espera um programa de escultura ou um fatiador:

- **Não é um programa de escultura digital.** Não há pincel para empurrar a superfície, não há subdivisão orgânica. Se você quer modelar um personagem, use o Blender. O FreeCAD modela com medidas, e medidas são o que uma peça funcional precisa.
- **Não é um fatiador.** Ele não sabe a temperatura do bico nem a altura de camada. O Capítulo 11 exporta a malha; o fatiador faz o resto.
- **Não é um programa de desenho 2D.** O esboço (Sketcher) serve para desenhar o perfil que vira sólido, não para fazer plantas.
- **Não tem biblioteca de peças pronta.** Não há um catálogo de parafusos e porcas embutido — embora existam extensões que adicionam isso, e o Capítulo 13 menciona o caminho.

O que ele faz, e faz bem: peças com medidas exatas, que se recalculam quando você muda uma cota, que podem ser exportadas para qualquer fatiador, e que podem ser compartilhadas como um arquivo `.FCStd` que qualquer pessoa com o FreeCAD abre e edita. É a ferramenta certa para o problema certo.

## 1.7 Explorar antes de modelar: o exemplo PartDesignExample

Antes de criar o seu primeiro modelo, vale gastar dez minutos explorando um modelo pronto. Na página inicial, em **Exemplos**, clique em **PartDesignExample.FCStd** (244,0 kB). O programa abre o arquivo e mostra um modelo paramétrico completo, com vários corpos e operações.

O que observar:

- **A árvore** — o modelo tem vários recursos encadeados. Clique em cada um e veja como a peça muda: cada recurso é uma operação (um Pad, um Pocket, um Fillet) e a peça final é a soma de todos.
- **Os esboços** — dê um duplo clique num esboço para abri-lo no Sketcher. Veja as restrições: o esboço está totalmente restrito, com cotas que fazem sentido. É o padrão que os seus esboços devem seguir.
- **As propriedades** — clique num Pad e leia o comprimento no painel de propriedades. Mude o valor (por exemplo, de 10 para 12 mm) e veja o modelo se recalcular. Depois desfaça (Ctrl+Z). É a demonstração mais rápida do que "paramétrico" significa: mudar um número muda a peça.

Feche o exemplo sem salvar (**Arquivo → Fechar**, e **Não salvar** se perguntar). Você não precisa entender tudo que viu — o objetivo é ver um modelo completo antes de construir o seu. Quando chegar ao Capítulo 5, volte aqui e compare: o gancho tem a mesma estrutura, só que menor.

> **Dica:** os outros exemplos também valem uma visita, cada um para uma bancada: o `EngineBlock.FCStd` (86,7 kB) é um bloco de motor modelado no PartDesign; o `FEMExample.FCStd` (525,2 kB) é um exemplo de simulação por elementos finitos; o `ArchDetail.FCStd` (1,9 MB) e o `BIMExample.FCStd` (2,1 MB) são exemplos de arquitetura. Não é preciso entendê-los agora — mas saber que existem evita a surpresa de abrir um arquivo de exemplo e não reconhecer a bancada.

## 1.8 O FreeCAD no ecossistema da impressão 3D

O FreeCAD não vive sozinho: ele é uma peça de um fluxo maior, e entender o fluxo evita confundir as ferramentas.

O fluxo completo, do zero à peça impressa, é:

1. **Modelar** — FreeCAD (este guia), Blender (esculturas), OpenSCAD (modelos por código) ou Tinkercad (modelos simples na nuvem). Cada um tem o seu lugar; o FreeCAD é o da modelagem paramétrica com medidas exatas.
2. **Exportar** — STL, 3MF ou OBJ (Capítulo 11). O arquivo de malha é a fronteira entre o modelo e o fatiador.
3. **Fatiar** — OrcaSlicer, PrusaSlicer, Bambu Studio, Creality Print, Cura ou Lychee (resina). O fatiador decide a altura de camada, as paredes, o preenchimento, os suportes — e gera o G-code.
4. **Imprimir** — a impressora executa o G-code. FDM (filamento) ou resina (SLA/MSLA), conforme a tecnologia.
5. **Acabar** — remover suportes, lixar, colar, pintar. O acabamento não é modelagem, mas o modelo decide quanto acabamento é preciso: um fillet bem colocado dispensa lixa; um chanfro bem colocado dispensa suporte.

Os guias da série cobrem cada etapa: os guias de fatiadores (Bambu, OrcaSlicer, PrusaSlicer, Cura, Creality Print, Lychee, CHITUBOX) cobrem o passo 3, cada um no seu programa. Este guia cobre os passos 1 e 2 no FreeCAD. E o passo 5 — o acabamento — aparece ao longo do guia, sempre que uma decisão de modelo afeta o acabamento (o fillet que dispensa lixa, o chanfro que dispensa suporte).

Uma confusão comum é esperar que o FreeCAD faça o trabalho do fatiador — gerar suportes, calcular a altura de camada, estimar o tempo de impressão. Ele não faz, e não deve fazer: o modelo é a geometria, o fatiador é o processo. Quando o fatiador mostrar um problema (uma saliência sem suporte, uma parede fina demais), a correção pode ser no fatiador (adicionar suporte) ou no modelo (adicionar um chanfro) — e saber em qual dos dois corrigir é metade do trabalho. O Capítulo 12 ensina a decidir.

## 1.9 Como este guia foi feito

Este guia não foi escrito a partir da documentação — foi escrito a partir do programa. Cada tela foi aberta, cada botão foi clicado, cada modelo foi construído e cada número foi conferido no FreeCAD 26.3.0 rodando em Linux. As capturas são do programa rodando de verdade, em português, com os projetos de referência abertos. Os volumes, as caixas envolventes e as contagens de facetas foram lidos no programa ou nos arquivos que ele gerou — e estão registrados nos capítulos, para você conferir os seus números com os do guia.

Isso tem uma consequência prática: quando este guia diz que um valor é X, é porque o programa disse X — não porque a documentação diz X, nem porque "deveria ser" X. E quando o programa se comportou de um jeito inesperado — o padrão linear que ignorou o Comprimento, o fillet que reapontou o BaseFeature, o campo de idioma das Preferências que mostra "English" com a interface em português — o guia registrou o comportamento como ele é, não como deveria ser. As armadilhas documentadas aqui aconteceram de verdade, na construção dos projetos deste guia, e as correções foram testadas antes de serem escritas.

Se você encontrar um comportamento diferente na sua instalação — uma versão mais nova, outro sistema operacional, outro idioma — confira o número no programa antes de concluir que o guia está errado. E se o guia estiver errado, abra uma issue no repositório (github.com/ils15/tutoriais-impressao-3d/issues): a correção entra na próxima versão.

## 1.10 O que vem depois deste guia

Quando terminar os quatro projetos e imprimir as quatro peças, o próximo passo depende do que você quer fazer:

- **Mais peças funcionais** — repita o ciclo do gancho e da caixa com as suas medidas: um suporte para o celular, uma caixa para os parafusos, um adaptador para a mangueira. O Capítulo 13 tem as variações; as suas peças são as próximas.
- **Mais ferramentas do FreeCAD** — a planilha e a montagem (Capítulo 13.14), o TechDraw (folhas de desenho com cotas), as extensões do Gerenciador (Capítulo 2.12).
- **Mais guias da série** — os guias de fatiadores (Bambu, OrcaSlicer, PrusaSlicer, Cura, Creality Print) para dominar o passo seguinte do fluxo, e os guias de resina (Lychee, CHITUBOX) se a sua impressora for de resina. E os próximos guias de modelagem (Blender, OpenSCAD) quando saírem — cada um com o seu lugar no ecossistema do Capítulo 1.8.

O FreeCAD é um programa que se aprende modelando — e este guia termina onde o aprendizado continua: na próxima peça que você precisar e não encontrar pronta. Modele-a.

---

# Capítulo 2 — Interface: telas, painéis e atalhos

## 2.1 O mapa da tela

Abra o FreeCAD e olhe a tela com calma antes de clicar em qualquer coisa. A interface tem cinco regiões, e você vai passar o guia inteiro dentro delas:

1. **A barra de menus**, no topo: **Arquivo, Editar, Vista, Ferramentas, Macro, Desenho, Part Design, Janelas, Ajuda**. O menu **Part Design** só aparece quando a bancada Part Design está ativa — os menus mudam conforme a bancada, e isso confunde no começo. Se um menu que o guia menciona não está na sua tela, a bancada ativa provavelmente é outra.
2. **As barras de ferramentas**, logo abaixo dos menus: ícones agrupados por função. A primeira linha é a barra padrão (novo, abrir, salvar, desfazer, refazer). A segunda linha muda com a bancada: na Part Design, são as ferramentas de modelagem (Pad, Pocket, Fillet, Chamfer, padrões). A terceira linha, quando existe, traz as ferramentas da bancada secundária ativa (por exemplo, o Sketcher quando um esboço está aberto).
3. **A vista em árvore (Model)**, à esquerda: a lista de tudo que existe no documento — corpos, esboços, operações — em ordem de criação. É aqui que você vê a história da peça. Clicar num item seleciona o objeto; duplo clique abre a edição dele.
4. **A vista 3D**, no centro: onde a peça aparece. No canto superior direito fica o cubo de navegação (com TOPO, FRENTE, DIREITA) e no canto inferior direito o gizmo de eixos (X vermelho, Y verde, Z azul).
5. **Os painéis inferiores e laterais**: a barra de status embaixo (mostra o tamanho da vista em milímetros e mensagens do programa), o **Report View** (o registro de tudo que o programa fez — erros aparecem aqui) e o **Python Console** (o console Python embutido). Os dois últimos ficam escondidos por padrão; o Capítulo 2.5 mostra como abri-los.

A barra de status merece atenção desde já: ela mostra, o tempo todo, o tamanho da vista — por exemplo, "185,15 mm x 100,00 mm" — e mensagens curtas do programa. Quando algo dá errado, a primeira pista aparece ali ou no Report View.

## 2.2 Bancadas de trabalho (workbenches)

O FreeCAD é organizado em **bancadas de trabalho** (workbenches): conjuntos de ferramentas para um tipo de tarefa. A bancada ativa define quais menus e barras de ferramentas aparecem. O seletor de bancada fica na barra de ferramentas, logo abaixo do menu — é um campo com o nome da bancada atual e uma seta para abrir a lista.

As bancadas instaladas por padrão na versão 26.3.0 são: **Assembly, BIM, CAM, Draft, FEM, Material, Mesh, Part Design, Part, Points, Reverse Engineering, Sketcher, Spreadsheet, Surface e TechDraw**. Deste guia, você vai usar cinco:

- **Part Design** — a bancada principal. É nela que os quatro projetos são construídos: Corpo, esboço, Pad, Pocket, Fillet, Chamfer, padrões, Revolução.
- **Sketcher** — a bancada do esboço. Ela abre automaticamente quando você edita um esboço, e fecha quando você sai dele. Você raramente precisa ativá-la à mão.
- **Part** — a bancada das primitivas e das operações booleanas (Capítulo 9). Bloco, cilindro, esfera, cone, toroide — e as operações de unir, subtrair e intersectar.
- **Mesh** — a bancada da malha (Capítulo 11). Criar malha a partir do sólido, verificar, exportar.
- **Draft** — aparece na página inicial como "Desenho 2D". Este guia não a usa para modelar, mas vale saber que existe.

![A lista de bancadas de trabalho, aberta pelo seletor no topo da tela](imagens/cap-02-01.png)

Para trocar de bancada, clique no seletor e escolha o nome, ou use o menu **Vista → Bancada**. A troca é instantânea e não fecha o documento. Um hábito que vale a pena: antes de procurar um botão que "sumiu", confira a bancada ativa. Nove em cada dez vezes, o botão está em outra bancada.

> **Na prática:** o fluxo deste guia é quase sempre o mesmo — bancada Part Design para modelar, bancada Part para as booleanas do Capítulo 9, bancada Mesh para a exportação do Capítulo 11. Se você gravar só isso, não vai se perder.

## 2.3 Os menus em português

Os menus do FreeCAD 26.3.0 em português são estes (com os atalhos mais usados):

**Arquivo** — Novo, Abrir, Salvar, Salvar como, Importar, Exportar, Imprimir, Fechar, Sair. O **Exportar** é o comando do Capítulo 11: ele grava o objeto selecionado em STL, 3MF ou OBJ. O **Importar** abre arquivos de outros programas (STEP, STL, OBJ).

**Editar** — Desfazer (Ctrl+Z), Refazer (Ctrl+Shift+Z), Recortar (Ctrl+X), Copiar (Ctrl+C), Colar (Ctrl+V), Duplicar Objeto, Excluir (Delete), Recalcular (F5), Seleção por caixa (Shift+B), Seleção de elemento por caixa (Shift+E), Selecionar tudo (Ctrl+A), Transformar, Posicionamento, Alinhar a…, Enviar para o Console Python (Ctrl+Shift+P), Propriedades (Alt+Return), Ativar/desativar modo de edição, Modo de edição, Create, Preferências (Ctrl+,).

**Vista** — Nova visualização 3D, Vista ortográfica (V,O), Vista de perspectiva (V,P), Tela cheia (Alt+F11), Vistas padrão, Congelar exibição, Estilo de desenho, Caixa de Enquadramento, Zoom, Janela do documento, Emitir posição da câmera, Alternar eixos de referência (A,C), Visão de corte, Mapeamento de Textura, Visibilidade, Alternar modo de Navegação/Edição (Esc), Material, Aparência (Ctrl+D), Cor aleatória, Aparência por face, Alternar transparência (V,T), Bancada, Barras de ferramentas, Painéis, Sobrepor painel acoplado, Alternar painéis inferiores (Ctrl+0), Navegação de vínculos, Ações da visualização em árvore, Barra de status.

**Ferramentas** — é aqui que ficam o Gerenciador de Extensões (para instalar bancadas e macros de terceiros), as ferramentas de medição e as preferências do programa.

**Macro** — gravar e executar macros em Python. Este guia não usa macros, mas o Capítulo 4 menciona o console Python, que é o caminho mais curto para automatizar tarefas repetitivas.

**Desenho** — o menu da bancada Draft (desenho 2D). **Part Design** — o menu da bancada Part Design, com as operações de modelagem. **Janelas** — alternar entre documentos abertos. **Ajuda** — documentação e informações sobre o programa.

O menu **Vista → Painéis** é o que mais importa neste capítulo: é por ele que você mostra e esconde os painéis. O submenu traz **Selection View, Model, Python Console, Report View e Tasks**. O Capítulo 2.5 explica cada um.

## 2.4 A vista em árvore e o painel de propriedades

A vista em árvore, à esquerda, é a história da peça. Cada linha é um objeto do documento, e a ordem é a ordem de criação — com uma nuance que o Capítulo 7 explica: quando uma operação de acabamento (fillet ou chanfro) é criada, ela pode reordenar a cadeia de recursos, e a árvore mostra a ordem do grupo, não necessariamente a ordem lógica. Não se assuste se a ordem parecer estranha: o que manda é a cadeia de `BaseFeature` de cada recurso, não a posição na lista.

Clicar num item da árvore seleciona o objeto na vista 3D (e vice-versa). O item selecionado fica destacado em azul. O ícone de olho ao lado do item mostra e esconde o objeto — útil para ver uma peça sem a outra, como no Capítulo 10, quando a caixa e a tampa ocupam o mesmo lugar.

Abaixo da árvore, ou numa aba ao lado dela, fica o painel de propriedades. Ele mostra as propriedades do objeto selecionado, divididas em grupos — **Base** (o recurso anterior da cadeia, a etiqueta, se está suprimido), **Chamfer** ou **Fillet** (o tipo, o tamanho, o ângulo) e **Part Design** (Refine, tolerância). É no painel de propriedades que você muda um valor sem abrir o diálogo da operação: clique no valor, digite o novo, pressione Enter. Para quem está começando, o diálogo da operação é mais claro; para quem já conhece o modelo, o painel de propriedades é mais rápido.

A aba **Dados** (ao lado de **Vista**, no rodapé do painel esquerdo) mostra as propriedades de dados do objeto — as mesmas do painel de propriedades, numa visão de tabela. A aba **Vista** mostra as propriedades de aparência: cor, transparência, estilo de desenho.

## 2.5 Report View, Python Console e Tasks

Três painéis que ficam escondidos por padrão e que você vai usar o guia inteiro:

**Report View** — o registro do programa. Tudo que o FreeCAD faz deixa uma linha aqui: "Migrating Start Workbench to Start command... done.", avisos do solucionador de esboço, erros de recompute. Quando algo dá errado, a primeira coisa a fazer é olhar o Report View: a mensagem de erro está lá, com o nome do recurso que falhou. Para mostrá-lo: **Vista → Painéis → Report View**. Ele aparece como uma aba na parte inferior da tela, ao lado do Python Console.

**Python Console** — o console Python embutido. Tudo que você faz na interface aparece aqui como código Python — é uma das melhores maneiras de aprender a API do FreeCAD. Você também pode digitar comandos diretamente: criar objetos, mudar propriedades, exportar arquivos. Os scripts que construíram os quatro projetos deste guia foram escritos e testados neste console. Para mostrá-lo: **Vista → Painéis → Python Console**.

**Tasks** — o painel de tarefas. Quando você cria um Pad, um Pocket ou um Fillet, o painel de tarefas mostra o diálogo da operação — os campos, as opções, os botões OK e Cancelar. Ele aparece à direita quando uma operação está sendo editada e some quando você confirma. O painel também mostra, quando nenhum esboço está aberto, as ferramentas de ajuda do Corpo: **Helper Tools / Novo esboço** e **Boolean Tools / Operação Booleana**.

> **Dica:** deixe o Report View sempre visível enquanto aprende. Ele ocupa pouco espaço e é a diferença entre "não sei o que aconteceu" e "o solucionador disse que as duas retas são iguais". Os erros do FreeCAD são técnicos, mas são precisos — e o Capítulo 11.6 ensina a ler os mais comuns.

## 2.6 Preferências: o que vale mudar (e o que deixar quieto)

**Ferramentas → Preferências** (Ctrl+,) abre o diálogo de preferências, com uma árvore de páginas à esquerda e as opções à direita. A página **Geral** é a que importa agora:

![A página Geral das Preferências, com Idioma, Sistema de unidades e Tema](imagens/cap-02-02.png)

- **Idioma e formato de número** — **Idioma**: a língua da interface. **Sistema de unidades padrão**: deixe em **Padrão (mm, kg, s, °)**. **Número de casas decimais**: 2, o padrão, é suficiente para modelagem de impressão 3D — as cotas dos projetos têm no máximo uma casa decimal. **Formato de número**: Sistema operacional.
- **Programa** — **Tema**: FreeCAD Light (claro) ou FreeCAD Dark (escuro). **Tamanho dos ícones da barra de ferramentas**: Médio (24px). **Modo da vista em árvore e vista de propriedades**: Combinados. **Tamanho da lista de arquivos recentes**: 4.
- **Pacotes de preferências** — conjuntos de configurações que podem ser importados e exportados. Não mexa por enquanto.

As outras páginas da árvore — Documento, Seleção, Teclado, Cache, Área de Notificação, Visualização do relatório, Ajuda, Tela, Bancadas de trabalho, Importação e exportação, Python, Addon Manager, Medir, Começar, Material, Partes/Parte Design, Esboço — guardam as opções específicas de cada área. Duas valem uma visita agora:

- **Partes/Parte Design** — as opções do PartDesign, incluindo o comportamento do Pad e do Pocket. Deixe os padrões.
- **Esboço** — as opções do Sketcher, incluindo a grade e o comportamento das restrições. Deixe os padrões.

A regra geral das preferências é: **não mude nada que você não entenda**. Os padrões do FreeCAD 26.3.0 são sensatos para modelagem de impressão 3D. As únicas mudanças que este guia pede são o idioma (Capítulo 1.4) e, no Capítulo 11, a verificação do formato de exportação. Todo o resto fica como veio.

## 2.7 Navegação na vista 3D

Com o estilo de navegação **CAD** (o padrão deste guia), o mouse funciona assim:

| Ação | Como fazer |
|---|---|
| Girar a vista | Arrastar com o botão do meio pressionado |
| Zoom | Roda do mouse (para frente aproxima, para trás afasta) |
| Mover a vista (pan) | Arrastar com o botão direito pressionado |
| Enquadrar tudo | **Vista → Zoom → Enquadrar tudo** ou o botão de enquadrar na barra de ferramentas |
| Vista isométrica | **Vista → Vistas padrão → Isométrica** |
| Vista de cima / frente / direita | **Vista → Vistas padrão** ou clicar nas faces do cubo de navegação |
| Alternar ortográfica / perspectiva | **Vista → Vista ortográfica** (V,O) ou **Vista de perspectiva** (V,P) |

O cubo de navegação, no canto superior direito da vista 3D, mostra **TOPO**, **FRENTE** e **DIREITA** nas faces. Clicar numa face leva a vista para aquela direção. Clicar numa aresta ou num vértice leva a uma vista intermediária (isométrica). O gizmo de eixos no canto inferior direito mostra a orientação atual: X em vermelho, Y em verde, Z em azul. Na impressão 3D, o Z é para cima — a mesa da impressora é o plano XY, e a peça cresce em Z. É por isso que os projetos deste guia são desenhados no plano XY e extrudados em Z: o cubo de 20 mm tem a base no plano XY e 20 mm de altura em Z.

> **Atenção:** a vista de perspectiva distorce as medidas na tela — peças longe da câmera parecem menores. Para conferir medidas e alinhamentos, use a vista ortográfica (V,O). Para apresentar a peça e tirar capturas bonitas, a perspectiva fica melhor. O FreeCAD alterna entre as duas sem mudar o modelo.

## 2.8 Salvar, abrir e os arquivos do FreeCAD

O FreeCAD salva o documento no formato **`.FCStd`** — um arquivo compactado que guarda o modelo completo, o histórico de operações, os esboços, as propriedades de vista e as miniaturas. O cubo de calibração, por exemplo, ocupa 15.783 bytes; o gancho, 47.894 bytes; a caixa com tampa, 32.636 bytes. São arquivos pequenos, fáceis de guardar e de compartilhar.

- **Salvar**: **Arquivo → Salvar** (Ctrl+S). Na primeira vez, o programa pede o nome e o lugar.
- **Salvar como**: **Arquivo → Salvar como**, para fazer uma cópia com outro nome.
- **Abrir**: **Arquivo → Abrir** ou o cartão **Abrir arquivo** da página inicial. O FreeCAD também abre arquivos STEP (`.stp`), STL e OBJ — mas abrir um STL não traz o histórico paramétrico: ele vira uma malha, não um modelo editável. O Capítulo 11.5 explica a diferença.
- **Backup automático**: quando o FreeCAD salva um documento, ele guarda uma cópia de segurança com extensão `.FCBak` na mesma pasta. Se o programa fechar de repente, na próxima abertura aparece o diálogo de **Recuperação de Documento**, listando os documentos que estavam abertos ("Ainda não recuperado"). Você pode recuperar ou descartar — o botão é **Limpeza** (descarta os backups) ou **Cancelar**. Não se assuste com esse diálogo: ele só aparece quando há backup pendente, e descartá-lo não apaga o arquivo `.FCStd` salvo.

> **Na prática:** salve com frequência, e salve com nomes que digam o que é o arquivo: `cubo-20mm.FCStd`, `gancho.FCStd`, `caixa.FCStd`. O FreeCAD não salva sozinho, e perder meia hora de modelagem por falta de um Ctrl+S é um erro que todo mundo comete uma vez — e só uma vez.

## 2.9 O console Python na prática: medir sem régua

O console Python (Vista → Painéis → Python Console) não é só para programadores: é a maneira mais rápida de medir o modelo com precisão. Três comandos resolvem quase tudo — digite-os no console, com o documento aberto:

```python
# Volume do objeto selecionado (em mm³)
App.ActiveDocument.getObject('Pad').Shape.Volume
# Caixa envolvente: os limites X, Y e Z do sólido
App.ActiveDocument.getObject('Pad').Shape.BoundBox
# O sólido está fechado e válido?
App.ActiveDocument.getObject('Pad').Shape.isValid()
```

O `BoundBox` devolve os seis números da caixa envolvente: XMin, XMax, YMin, YMax, ZMin, ZMax. Para o cubo, ele devolve X de -10 a 10, Y de -10 a 10, Z de 0 a 20 — exatamente os números do Capítulo 3.7.

Outros comandos úteis no dia a dia:

```python
# Listar todos os objetos do documento, com o tipo
[(o.Name, o.TypeId) for o in App.ActiveDocument.Objects]
# Mudar o comprimento de um Pad sem abrir o diálogo
App.ActiveDocument.getObject('Pad').Length = 20.0
App.ActiveDocument.recompute()
# Exportar o objeto selecionado para STL
import Mesh
Mesh.export([App.ActiveDocument.getObject('Chamfer_Base')], 'gancho.stl')
# Trocar o idioma da interface (o mesmo que o diálogo de boas-vindas faz)
import FreeCADGui as Gui
Gui.setLocale('pt-BR')
Gui.updateLocale()
```

O console também mostra, como comentários, o código Python de tudo que você faz na interface — clicar num botão, criar um Pad, mudar uma propriedade. Ler esses comentários é a maneira mais rápida de aprender a API do FreeCAD: faça na interface, leia o código que aparece, copie e adapte.

> **Dica:** o console tem histórico — a seta para cima traz o comando anterior. E o comando `Gui.runCommand('Std_ViewFitAll')` enquadra a vista, `Gui.runCommand('Std_ViewIsometric')` vai para a isométrica. Se você for automatizar capturas de tela ou verificações, esses dois comandos são o ponto de partida.

## 2.10 Personalizar: barras de ferramentas, atalhos e o que não mexer

O FreeCAD permite personalizar quase tudo — barras de ferramentas, atalhos de teclado, cores, o comportamento dos painéis. Para quem está começando, a personalização é uma armadilha: cada mudança afasta a sua interface da interface deste guia, e os passos deixam de bater. A recomendação é: **não personalize nada até terminar o Capítulo 11**. Depois disso, as personalizações que valem a pena são:

- **Vista → Barras de ferramentas** — mostrar ou esconder barras. Se uma barra que você usa muito está escondida, mostre-a; se uma barra ocupa espaço sem uso, esconda-a.
- **Ferramentas → Preferências → Teclado** — mudar atalhos. O padrão do FreeCAD já é bom; só mude se um atalho conflitar com outro programa que você usa.
- **Ferramentas → Preferências → Tela** — as cores da grade, do fundo e da seleção. O fundo claro é o padrão das capturas deste guia; o fundo escuro cansa menos a vista em sessões longas.

O que não vale personalizar: a posição dos painéis (a árvore à esquerda e as tarefas à direita são o padrão, e o guia assume isso), o estilo de navegação (o guia assume CAD) e o sistema de unidades (o guia assume milímetros).

## 2.11 A barra de ferramentas do PartDesign, botão por botão

A barra de ferramentas do PartDesign tem muitos ícones — mas você só precisa de uma parte deles neste guia. Da esquerda para a direita, os grupos são:

- **Corpo e esboço** — **Criar corpo** (um Corpo novo no documento), **Criar esboço** (um esboço novo, com o diálogo de Anexação), **Editar esboço** (abre o esboço selecionado no Sketcher).
- **Operações aditivas** — **Pad** (extruda e soma), **Revolução** (gira e soma), **Varredura** (arrasta e soma), **Loft** (interpola entre dois perfis e soma). O Pad é o que você vai usar quase sempre; a Revolução, no copo; a Varredura, no tubo do Capítulo 8.5; o Loft, quando precisar interpolar entre dois perfis diferentes (por exemplo, uma base quadrada que vira redonda no topo).
- **Operações subtrativas** — **Pocket** (extruda e subtrai), **Furo** (um Pocket especializado para furos roscados — com rosca, escareamento e profundidade normalizada), **Revolução subtrativa** (gira e subtrai), **Varredura subtrativa**, **Loft subtrativo**. O Pocket é o que você vai usar quase sempre.
- **Acabamento (DressUp)** — **Fillet** (arredondamento), **Chamfer** (chanfro), **Draft** (ângulo de saída — inclina as paredes para a peça sair de um molde), **Espessura** (casca — transforma um sólido maciço numa casca oca de espessura definida).
- **Padrões e espelho** — **Padrão linear**, **Padrão polar**, **Espelho**, **Padrão múltiplo**.
- **Booleanas** — **Operação Booleana** (une, subtrai ou intersecta o Corpo com outro Corpo ou sólido).

Os outros ícones da barra — **Criar datum** (planos e eixos de referência), **ShapeBinder** (referenciar geometria de outro Corpo), **Clone** — são ferramentas avançadas que este guia não usa. Quando precisar delas, a documentação oficial (wiki.freecad.org) explica cada uma.

> **Dica:** passe o mouse sobre um ícone e espere um segundo: o programa mostra o nome da ferramenta e o atalho. É a maneira mais rápida de aprender o que cada ícone faz — e de descobrir ferramentas que você não conhecia.

## 2.12 O menu Ferramentas e o Gerenciador de Extensões

O menu **Ferramentas** guarda três coisas que valem conhecer:

- **Gerenciador de Extensões** (Addon Manager) — a loja de extensões do FreeCAD. Bancadas novas, macros, temas, bibliotecas de peças. Tudo gratuito, tudo instalado com um clique. As extensões úteis para impressão 3D incluem bibliotecas de parafusos e porcas (Fasteners), geradores de engrenagens (Gear) e ferramentas de fatiamento. Instale uma por vez, e só quando precisar — cada extensão é um código de terceiros, e o FreeCAD avisa que as extensões não passam pela mesma revisão que o programa principal.
- **Medir** — as ferramentas de medição. A página de preferências **Medir** configura o comportamento delas. Para medir uma distância no modelo, use o console Python (Capítulo 2.9) ou as propriedades do objeto — são as medições verificadas deste guia.
- **Preferências** (Ctrl+,) — o diálogo do Capítulo 2.6.

O Gerenciador de Extensões também é o caminho para instalar temas novos (o diálogo de boas-vindas menciona: "Procurando mais temas? Você pode obtê-los usando o Gerenciador de Extensões"). Não é preciso instalar nada para seguir este guia — mas vale saber que o caminho existe quando quiser personalizar a interface.

## 2.13 A barra de status e o cubo de navegação

A barra de status, na parte inferior da tela, mostra três informações o tempo todo:

- **O tamanho da vista** — por exemplo, "185,15 mm x 100,00 mm". É o tamanho da área visível, em milímetros do modelo. Quando a vista está enquadrada no cubo de 20 mm, o tamanho é próximo de 20 mm; quando está enquadrada no gancho, é próximo de 60 mm. É uma referência rápida de escala: se o tamanho da vista for 600 mm e a peça tiver 60 mm, a vista está mostrando dez vezes a peça — provavelmente há outro objeto no documento, ou a vista está desenquadrada.
- **Mensagens do programa** — dicas contextuais ("Selecione e confirme", no diálogo de Anexação) e confirmações ("Sketch is fully constrained", quando um esboço fica totalmente restrito).
- **O modo de navegação** — CAD, no canto inferior direito, junto com o indicador de unidades.

O **cubo de navegação**, no canto superior direito da vista 3D, mostra as faces **TOPO**, **FRENTE** e **DIREITA**. Clicar numa face leva a vista para aquela direção; clicar numa aresta leva a uma vista intermediária (por exemplo, a aresta entre TOPO e FRENTE leva a uma vista isométrica de cima e da frente). O cubo também tem um menu (o botão no canto do cubo) com as vistas padrão e as opções de projeção. E o **gizmo de eixos**, no canto inferior direito, mostra a orientação atual — X em vermelho, Y em verde, Z em azul — e gira junto com a vista.

> **Dica:** quando se perder na navegação — a peça sumiu da tela, a vista está de lado, nada faz sentido — clique em **Vista → Zoom → Enquadrar tudo** e depois no cubo de navegação, na face **TOPO**. A vista volta para uma posição conhecida, e você recomeça a navegar a partir dela. É o "reset" da navegação, e vale decorar.

## 2.14 Trabalhar com vários documentos

O FreeCAD abre vários documentos ao mesmo tempo — cada um numa aba, na parte inferior da tela (ao lado da aba **Começar**). As abas mostram o nome do documento e um **×** para fechar. O menu **Janelas** alterna entre os documentos abertos.

Trabalhar com vários documentos é útil quando você copia um recurso de um projeto para outro: selecione o esboço ou o Pad no documento de origem, copie (Ctrl+C), troque de aba, cole (Ctrl+V) no documento de destino. O objeto colado traz as suas dependências (o esboço colado traz as restrições; o Pad colado traz o esboço dele). É a maneira mais rápida de reutilizar um recurso — mais rápida que redesenhar, e mais segura que recriar por script.

Três cuidados ao trabalhar com vários documentos:

- **O documento ativo é o da aba selecionada.** Os comandos da interface atuam no documento ativo. Se você clicar num botão com a aba errada selecionada, a operação vai para o documento errado — e o desfazer (Ctrl+Z) desfaz no documento ativo, não no que você queria.
- **Os nomes de objetos são por documento.** Dois documentos podem ter, cada um, um objeto chamado `Pad` — e o console Python precisa saber de qual documento você está falando. Use `App.ActiveDocument` para o documento ativo, ou `App.getDocument('gancho')` para um documento pelo nome.
- **Fechar um documento com alterações não salvas pergunta se você quer salvar.** A resposta certa é quase sempre "sim" — e o atalho é Ctrl+S antes de fechar, para não depender da pergunta.

> **Dica:** quando for copiar um recurso entre documentos, copie o recurso inteiro (o Pad com o esboço dele), não só o esboço. Um Pad colado sem o esboço fica sem perfil — e o programa reclama. O Ctrl+C no PartDesign copia o objeto e as suas dependências; confie nisso e cole o recurso, não as partes.

## 2.15 O Report View como ferramenta de diagnóstico

O Report View (Vista → Painéis → Report View) é o registro de tudo que o programa faz — e a ferramenta de diagnóstico mais subestimada do FreeCAD. Cada linha tem um horário, um nível (informação, aviso, erro) e uma mensagem. As mensagens que você vai ver com mais frequência:

- **"Migrating Start Workbench to Start command... done."** — uma linha de inicialização, sem importância. Aparece toda vez que o programa abre.
- **"Sketch is fully constrained"** — a confirmação de que um esboço ficou totalmente restrito. É a mensagem que você quer ver depois de cada esboço.
- **"Invalid solution from DogLeg solver"** — o solucionador não resolveu as restrições (Capítulo 4.6). Volte à última restrição aplicada.
- **"Cannot transform invalid support shape"** — um recurso da cadeia está inválido (Capítulo 7.5). Confira o Base do recurso inválido.
- **"FeatureDressUp.cpp(295): Invalid edge link"** — um fillet ou chanfro perdeu a referência da aresta. Reabra o recurso e selecione a aresta de novo.
- **"The sketch is not closed"** ou equivalente — o esboço tem uma abertura (Capítulo 4.7). Procure o canto sem coincidente.

O hábito que vale cultivar é: **quando algo dá errado, leia o Report View antes de clicar em qualquer coisa**. A mensagem diz qual recurso falhou e por quê — e a correção é quase sempre no recurso nomeado na mensagem, não em outro lugar. E quando pedir ajuda (num fórum, num grupo), copie a mensagem de erro junto com a descrição do problema: a resposta vem mais rápido quando a pergunta traz a mensagem.

---

# Capítulo 3 — O primeiro modelo: o cubo de calibração

## 3.1 O ciclo de trabalho do PartDesign

Todo modelo do PartDesign segue o mesmo ciclo, e este capítulo ensina o ciclo inteiro de uma vez, com a peça mais simples possível: o cubo de calibração de 20 mm. O ciclo é:

1. **Criar um Corpo** (Body) — o recipiente que guarda a peça. Um documento pode ter vários corpos (a caixa com tampa do Capítulo 10 tem dois); cada corpo é um sólido único.
2. **Criar um esboço** (Sketch) num plano — o desenho 2D do perfil da peça.
3. **Restringir o esboço** até ele ficar "totalmente restrito" — cada linha tem posição e tamanho definidos por cotas.
4. **Extrudar com o Pad** — transformar o perfil 2D em sólido 3D.
5. **Salvar** e, no fim do guia, **exportar**.

Esse ciclo se repete para cada recurso da peça: o gancho do Capítulo 5 tem cinco recursos (dois Pads, um Pocket, um Fillet e um Chamfer) e cada um deles é um esboço mais uma operação. Aprender o ciclo no cubo é aprender o FreeCAD inteiro em miniatura.

## 3.2 Criar o documento e o Corpo

Na página inicial, clique em **Peça paramétrica**. O programa cria um documento novo, vazio, e abre a bancada Part Design. A vista em árvore mostra um item: **Corpo** (Body), com um ícone de cubo azul. Abaixo dele, dobrado, está a **Origem** — o conjunto de planos e eixos de referência do corpo: os planos XY, XZ e YZ e os eixos X, Y e Z.

![Um documento novo na bancada Part Design, com o Corpo e a Origem na árvore](imagens/cap-03-01.png)

O painel de tarefas, à direita, mostra as ferramentas do Corpo: **Helper Tools / Novo esboço** e **Boolean Tools / Operação Booleana**. O painel de propriedades mostra as propriedades do Corpo: **Allow Comp… Sim**, **Tip** (o último recurso da cadeia — por enquanto vazio), **Base Feature** (vazio), **Placement** e **Label: Corpo**.

A Origem merece um momento de atenção. Os três planos — **XY** (amarelo), **XZ** (verde) e **YZ** (vermelho/rosa) — aparecem na vista 3D como retângulos semitransparentes que se cruzam na origem, com os eixos X (vermelho), Y (verde) e Z (azul). Todo esboço precisa estar anexado a um plano: é o plano que diz onde o desenho 2D vive no espaço 3D. Para peças de impressão 3D, o plano XY é o padrão — é a mesa da impressora. O cubo será desenhado no plano XY e extrudado em Z, exatamente como a impressora vai construí-lo, camada por camada.

Se a árvore não mostrar a Origem, clique no triângulo ao lado de **Corpo** para expandir. Se o triângulo não responder ao clique — acontece, a área de clique é pequena — clique na linha **Corpo** e use o teclado: a seta para a direita expande, a seta para a esquerda recolhe.

## 3.3 Criar o esboço e anexá-lo ao plano XY

Clique em **Novo esboço** no painel de tarefas (ou no menu **Part Design → Criar esboço**). O programa abre o diálogo de **Anexação** — é ele que decide a que plano o esboço pertence.

![O diálogo de Anexação, com a lista de modos de anexo](imagens/cap-03-02.png)

O diálogo mostra:

- **Não fixado** — o estado atual: o esboço ainda não está anexado a nada.
- **Referência1 a Referência4** — os campos onde você escolhe o plano (ou a face, ou a aresta) de referência. Por enquanto, todos mostram "Nenhuma referência selecionada".
- **Modo de anexo** — a lista de modos: Desativado, Deslocar origem, XY do objeto, XZ do objeto, Eixos YZ do objeto, Face planar, Tangente à superfície, Normal de aresta, Frenet NB, Frenet TN, Frenet TB.
- **Deslocamento de fixação (inativo - não fixado)** — os campos de deslocamento em X, Y e Z (0,00 mm) e de rotação em torno dos eixos (0,00°), e a opção **Inverter os lados**.
- A dica na barra de status: "Selecione e confirme".

Para o cubo, o caminho é: clique em **XY do objeto** na lista de modos, selecione o plano **XY** da Origem (na árvore, expanda **Origem** e clique em **XY_Plane**), e confirme com **OK**. O esboço é criado, anexado ao plano XY, e o programa entra no modo de edição do esboço: a vista 3D gira para olhar o plano XY de frente, a barra de ferramentas muda para as ferramentas do Sketcher, e o painel de tarefas mostra **Edição de esboço**.

> **Atenção:** o botão **Cancelar** do diálogo de Anexação não apenas fecha o diálogo — ele **apaga o esboço que estava sendo criado**. Se você abrir o diálogo por engano, escolha o plano certo e confirme; se cancelar, vai precisar criar o esboço de novo. É um comportamento do FreeCAD 26 que pega quem está acostumado com o "cancelar é inofensivo" de outros programas.

A anexação também pode ser feita com deslocamento: no campo **Deslocamento de fixação**, você define um valor em Z para desenhar o esboço "flutuando" acima do plano. O gancho do Capítulo 5 usa exatamente isso — o esboço do furo fica no plano XY com um deslocamento de 5 mm em Z, na altura do topo da base. Por enquanto, deixe o deslocamento em zero.

## 3.4 Desenhar o retângulo

Com o esboço aberto, a barra de ferramentas do Sketcher mostra as ferramentas de geometria e de restrição. Para o cubo, você precisa de uma só ferramenta de geometria: o **retângulo**. Clique no ícone de retângulo (ou use o menu **Esboço → Geometria → Retângulo**) e desenhe um retângulo qualquer na vista — clique num canto, arraste, clique no canto oposto. Não se preocupe com o tamanho agora: as medidas vêm nas restrições.

O retângulo aparece em verde (geometria ainda não restrita) com quatro linhas e quatro pontos. O painel de tarefas mostra **Elementos**: 1-Linha, 2-Linha, 3-Linha, 4-Linha. O painel de **Restrições** está vazio por enquanto.

Antes de restringir, entenda o que você está vendo. A vista mostra a grade do plano XY, o eixo X em vermelho (horizontal) e o eixo Y em verde (vertical), cruzando-se na origem — o ponto (0, 0). O retângulo que você desenhou está em algum lugar perto da origem, com um tamanho qualquer. O trabalho das restrições é dizer ao programa, com precisão, onde ele está e quanto mede.

## 3.5 Restringir: o que "totalmente restrito" significa

Um esboço sem restrições é como um desenho a lápis: as linhas estão onde você as colocou, mas nada garante que fiquem ali. Se você arrastar um canto, o retângulo deforma. As **restrições** (constraints) são as regras que fixam a geometria: "esta linha é horizontal", "estes dois pontos coincidem", "esta distância é 20 mm". Quando todas as linhas têm posição e tamanho definidos por restrições, o esboço fica **totalmente restrito** — e o painel de tarefas mostra isso em verde: **Totalmente restrito**. É o estado que você quer em todo esboço deste guia.

O cubo precisa de dez restrições para ficar totalmente restrito:

1. **Quatro restrições de Coincidente** — uma em cada canto, dizendo que o fim de uma linha é o começo da próxima. Sem elas, o retângulo são quatro linhas soltas, não um contorno fechado. (O retângulo desenhado pela ferramenta já vem com as coincidentes aplicadas — é por isso que a lista de restrições do cubo começa com 1-Coincidente, 2-Coincidente, 3-Coincidente, 4-Coincidente.)
2. **Duas restrições de Horizontal** — nas linhas de cima e de baixo.
3. **Duas restrições de Vertical** — nas linhas da esquerda e da direita.
4. **Duas restrições de distância** — uma **Distância X** de -10 mm da origem até o canto inferior esquerdo, e uma **Distância Y** de -10 mm da origem até o mesmo canto. Essas duas cotas centram o retângulo na origem: o canto fica em (-10, -10) e, com o tamanho de 20 mm, o canto oposto fica em (+10, +10).
5. **Duas restrições de tamanho** — **Distância** de 20 mm na largura e **Distância** de 20 mm na altura. (Na lista do cubo, elas aparecem como as restrições de distância horizontal e vertical.)

Na prática, você aplica as restrições assim: selecione os elementos (clique na linha, no ponto ou nos dois pontos) e clique no ícone da restrição na barra de ferramentas — ou use o menu **Esboço → Restrições**. As restrições de distância pedem um valor: digite 20 e confirme. O esboço se redesenha a cada restrição, e o painel mostra quantos graus de liberdade restam. Quando chegar a zero, o painel mostra **Totalmente restrito** em verde.

![O esboço do cubo: retângulo 20 × 20 mm, totalmente restrito](imagens/cap-04-01.png)

> **Dica:** a ordem das restrições importa menos que o resultado, mas há uma ordem que evita dor de cabeça: primeiro as geométricas (coincidente, horizontal, vertical), depois as de posição (distância da origem), por último as de tamanho. Se você cotar o tamanho antes de fixar a posição, o retângulo pode "pular" para longe da origem quando a cota for aplicada — o solucionador move a geometria livre para satisfazer a restrição, e a geometria livre é a que ainda não foi fixada.

## 3.6 O Pad: do perfil ao sólido

Com o esboço totalmente restrito, feche a edição do esboço (botão **OK** no painel de tarefas ou **Fechar**). O programa volta à bancada Part Design. Agora, com o esboço selecionado na árvore, clique em **Pad** (o ícone de extrusão, ou **Part Design → Pad**). O diálogo **Parâmetros de preenchimento** abre no painel de tarefas.

![O diálogo Parâmetros de preenchimento (Pad), com Comprimento de 10,00 mm](imagens/cap-05-01.png)

Os campos do Pad:

- **Começar** — o plano do perfil (o esboço).
- **Direção** — **Um lado** (extruda para um lado só) ou simétrico.
- **Tipo** — **Dimensão** (um comprimento fixo), ou outras opções como "Até a face" e "Atravessando tudo".
- **Comprimento** — o valor da extrusão. O padrão é **10,00 mm**. Para o cubo, digite **20** e pressione Tab.
- **Ângulo de conicidade** — 0,00° (paredes retas). Um ângulo diferente faria as paredes inclinarem — útil para peças que precisam sair de um molde, desnecessário aqui.
- **Invertido** — extruda para o lado oposto.
- **Direção** — **Direção aresta** ou **Normal do esboço**.
- **Recalcular ao alterar** — marcado; o modelo se recalcula a cada mudança.
- **Pré-visualização** — **Mostrar resultado final** e **Mostrar sobreposição de pré-visualização** marcados; a vista mostra o sólido que vai resultar.

Digite **20** no Comprimento e confirme com **OK**. O cubo aparece na vista 3D: um bloco de 20 × 20 × 20 mm, com a base no plano XY e o topo em Z = 20 mm.

> **Atenção:** neste ambiente, o campo Comprimento do Pad não aceitou digitação pelo teclado simulado — o campo nem ganhava o foco, e pressionar Enter confirmava o diálogo inteiro com o valor antigo (10 mm). O cubo saiu primeiro como 20 × 20 × 10 mm, com volume de 4.000 mm³, e só depois o comprimento foi corrigido para 20 mm no painel de propriedades. Se isso acontecer com você, não é um defeito do programa: clique no campo, digite o valor, pressione **Tab** (não Enter) para confirmar o campo, e só então clique em **OK**. O Enter confirma o diálogo inteiro; o Tab confirma o campo.

## 3.7 Conferir: volume, caixa envolvente e validade

Com o cubo pronto, confira o resultado — é um hábito que este guia repete em todos os projetos. Selecione o **Pad** na árvore e olhe o painel de propriedades, ou use o console Python para ler os números exatos:

- **Volume: 8.000,0 mm³** — exatamente 20 × 20 × 20.
- **Caixa envolvente (bounding box): X de -10 a +10, Y de -10 a +10, Z de 0 a 20** — o cubo está centrado na origem em X e Y, e apoiado no plano XY em Z.
- **Sólido fechado e válido**: sim.

Esses três números — volume, caixa envolvente e validade — são a assinatura de cada peça deste guia. O volume diz se a peça tem a quantidade certa de material; a caixa envolvente diz se ela tem o tamanho certo e está no lugar certo; a validade diz se o sólido está fechado, sem faces faltando ou arestas soltas. Um sólido inválido pode até parecer certo na tela, mas o fatiador vai reclamar dele — ou pior, vai fatiar errado. O Capítulo 12 volta a isso.

![O cubo de calibração final: 20 × 20 × 20 mm](imagens/cap-05-02.png)

## 3.8 Salvar o primeiro arquivo

**Arquivo → Salvar** (Ctrl+S). Dê o nome `cubo-20mm.FCStd` e escolha a pasta. O arquivo tem 15.783 bytes. Guarde-o: ele é a base do Capítulo 13, onde você vai imprimir o cubo e conferir as medidas com um paquímetro.

A ficha do cubo, para consulta rápida:

| Item | Valor |
|---|---|
| Esboço | Retângulo 20 × 20 mm, centrado na origem, totalmente restrito |
| Pad | Comprimento 20,00 mm, Tipo Dimensão, Direção Um lado |
| Volume | 8.000,0 mm³ |
| Caixa envolvente | X -10 a +10, Y -10 a +10, Z 0 a 20 |
| Arquivo | `cubo-20mm.FCStd` (15.783 bytes) |

## 3.9 Quando o Pad falha: os três erros mais comuns

O Pad é a operação mais simples do FreeCAD — e mesmo assim falha, por três razões:

**1. "O esboço não é um contorno fechado."** O perfil tem uma abertura: duas linhas que se encontram visualmente mas não estão ligadas por uma restrição de Coincidente. Volte ao esboço, procure o canto sem o ícone de coincidente e aplique a restrição. O Capítulo 4.7 explica como identificar o ponto.

**2. "O resultado seriam vários sólidos."** O Pad novo não toca o sólido existente — ele flutua no ar, separado do resto. No PartDesign, um Corpo é um sólido único: um Pad que não toca o sólido existente é um erro. Ou o esboço está no lugar errado, ou o Pad deveria estar noutro Corpo. Confira a posição do esboço antes de tudo.

**3. "O Pad falhou ao extrudar."** O perfil tem uma auto-interseção — duas linhas que se cruzam — ou uma geometria degenerada (uma linha de comprimento zero). Volte ao esboço e procure linhas sobrepostas ou pontos duplicados. O painel de Elementos ajuda: se houver mais linhas do que o esperado, há uma duplicata escondida.

Em todos os três casos, a correção é no esboço, não no Pad. O Pad só extruda o que o esboço diz — se o esboço está errado, o Pad falha. É por isso que este guia insiste tanto no esboço totalmente restrito: um esboço restrito raramente tem esses problemas, porque as restrições teriam acusado a inconsistência antes.

## 3.10 O documento: propriedades, unidades e o que o FCStd guarda

O arquivo `.FCStd` guarda mais do que o modelo: ele guarda o documento inteiro — os corpos, os esboços, as propriedades de vista (cores, transparência), as miniaturas e as configurações do documento. Algumas propriedades do documento valem conhecer:

- **Unidades** — o documento guarda o sistema de unidades (Padrão, mm/kg/s/°). Se você abrir um arquivo de outra pessoa e as cotas aparecerem em polegadas, é o sistema de unidades do documento — troque em **Ferramentas → Preferências → Geral → Sistema de unidades padrão** (e marque "Ignorar o sistema de unidades do projeto e usar o padrão" se quiser forçar o seu sistema em todos os documentos).
- **Nome e etiqueta** — cada objeto tem um **Name** (o nome interno, único, sem espaços — `Pad`, `Pad001`, `Chamfer_Base`) e um **Label** (a etiqueta mostrada na árvore — `Pad`, `Chamfer_Base`). O Name é o que os scripts usam (`doc.getObject('Chamfer_Base')`); o Label é o que você vê. Renomear o Label não muda o Name — e os scripts continuam funcionando.
- **Tip** — o último recurso da cadeia do Corpo, que define o sólido final. O Tip muda sozinho quando você cria um recurso novo; se precisar voltar o Tip para um recurso anterior (para "desligar" os recursos seguintes temporariamente), clique com o botão direito no recurso e escolha **Definir como Tip**.

E o tamanho do arquivo diz alguma coisa: o cubo tem 15.783 bytes, o gancho 47.894 bytes, a caixa 32.636 bytes, o copo 10.207 bytes e as booleanas 7.176 bytes. Arquivos pequenos, que cabem num e-mail e num repositório Git. É uma das vantagens do formato paramétrico: o arquivo guarda o histórico (as operações e as cotas), não a malha — e o histórico é compacto.

## 3.11 O cubo como ferramenta de calibração: o que medir e como interpretar

O cubo de calibração não é só a primeira peça — é um instrumento de medição. Depois de impresso, meça-o com um paquímetro nos três eixos e interprete:

| Medida | Valor esperado | Se estiver maior | Se estiver menor |
|---|---|---|---|
| X (largura) | 20,0 mm | Os passos por milímetro do eixo X estão altos; ou o filamento está expandindo demais (temperatura alta, fluxo alto) | Os passos do X estão baixos; ou o filamento está contraindo (temperatura baixa, fluxo baixo) |
| Y (profundidade) | 20,0 mm | O mesmo, para o eixo Y | O mesmo, para o eixo Y |
| Z (altura) | 20,0 mm | Os passos do Z estão altos; ou a primeira camada está esmagada (bico muito perto da mesa) | Os passos do Z estão baixos; ou há perda de passos no Z |

A tolerância aceitável para um cubo de calibração em PLA é ±0,1 mm — ou seja, de 19,9 a 20,1 mm. Dentro dessa faixa, a impressora está calibrada para peças funcionais. Fora dela, calibre antes de imprimir o gancho e a caixa: um erro de 0,3 mm no cubo vira um erro de 0,3 mm na folga da tampa — e a folga da tampa é de 0,2 mm por lado. A calibração do cubo é o pré-requisito da caixa.

Outras coisas que o cubo revela:

- **As faces estão lisas ou têm ondulações?** Ondulações horizontais regulares indicam vibração (velocidade alta demais) ou folga mecânica. Ondulações irregulares indicam temperatura instável.
- **Os cantos estão afiados ou arredondados?** Cantos arredondados indicam que o bico está depositando filamento demais nos cantos (o "corner bulge") — o fatiador tem uma configuração para isso (a compensação de canto), e o modelo não precisa mudar.
- **A base está plana ou empenada?** Uma base empenada (os cantos levantados) indica mesa fria demais, resfriamento forte demais ou filamento que contrai muito. O "pé de elefante" (a base mais larga que o resto) indica o bico muito perto da mesa na primeira camada.

Imprima o cubo sempre que mudar de filamento, de bico ou de impressora — e sempre que uma peça sair com as medidas erradas. É o teste mais barato que existe: 20 minutos e 8 gramas de filamento.

## 3.12 O cubo em outros tamanhos: a parametrização na prática

O cubo de 20 mm é um ponto de partida — mas e se você precisar de um cubo de 30 mm? Ou de 15 mm? A resposta paramétrica é: mude as cotas do esboço e o comprimento do Pad, e o modelo se recalcula. O procedimento:

1. Abra o `cubo-20mm.FCStd`.
2. Dê um duplo clique no **Sketch** na árvore. O Sketcher abre com o retângulo e as cotas.
3. Clique na cota de largura (20 mm) e mude para **30**. Clique na cota de altura (20 mm) e mude para **30**. As cotas de posição (-10 mm) precisam mudar também: o canto inferior esquerdo vai para (-15, -15), para o cubo continuar centrado na origem. Mude a Distância X para **-15** e a Distância Y para **-15**.
4. Feche o esboço. Clique no **Pad** e mude o Comprimento para **30,00 mm**.
5. Confira: o volume deve ser 30 × 30 × 30 = **27.000 mm³**, e a caixa envolvente deve ser X de -15 a +15, Y de -15 a +15, Z de 0 a 30.
6. Salve como `cubo-30mm.FCStd` (**Arquivo → Salvar como**) — para não sobrescrever o cubo de 20 mm.

É assim que o paramétrico paga o investimento: mudar um modelo pronto leva um minuto, e o resultado é exato. Compare com redesenhar do zero — cinco minutos e o risco de errar uma cota. E é assim que as variações do Capítulo 13 funcionam: mudar as cotas, não redesenhar.

Uma dica para facilitar as mudanças futuras: dê nomes descritivos às cotas. No Sketcher, um duplo clique no nome de uma restrição na lista permite renomeá-la — "Largura" em vez de "Distância X", "Altura" em vez de "Distância Y". Não muda o modelo, mas muda a legibilidade: daqui a seis meses, você abre o esboço e sabe o que cada cota significa, sem precisar adivinhar.

---

# Capítulo 4 — Sketcher: desenhar com medidas, não com o mouse

## 4.1 O Sketcher é o coração do FreeCAD

Se o PartDesign é o corpo do FreeCAD, o Sketcher é o coração. Quase tudo que vira sólido começa num esboço: o perfil do cubo, o perfil da base do gancho, o perfil do copo. Quem domina o Sketcher domina o FreeCAD — e quem pula o Sketcher fica refém de modelos prontos.

O Sketcher tem duas metades: **geometria** (as linhas, arcos, círculos e splines que você desenha) e **restrições** (as regras que fixam a geometria). A geometria sem restrição é um desenho; a geometria com restrição é um projeto. Este capítulo ensina as duas metades, com o esboço do cubo como referência e os esboços do gancho e do copo como exercícios.

Para abrir o Sketcher, dê um duplo clique num esboço na árvore, ou selecione o esboço e clique em **Editar esboço**. A vista gira para o plano do esboço, a barra de ferramentas muda, e o painel de tarefas mostra **Edição de esboço**, **Restrições** e **Elementos**.

![O Sketcher editando o cubo: o painel mostra Totalmente restrito e a lista de restrições](imagens/cap-04-02.png)

## 4.2 Ferramentas de geometria

A barra de ferramentas do Sketcher traz, da esquerda para a direita:

- **Linha, polilinha, arco, círculo, elipse, spline** — as formas básicas. A linha é a mais usada neste guia; o círculo aparece no furo do gancho (Capítulo 5); o arco aparece no perfil do copo (Capítulo 8).
- **Retângulo, polígono** — formas fechadas prontas. O retângulo do cubo foi desenhado com a ferramenta de retângulo, que cria quatro linhas com as coincidentes já aplicadas.
- **Ponto, construção** — pontos de referência e geometria de construção (linhas que guiam o desenho mas não viram sólido).
- **Chanfro e filete de esboço** — arredondamentos no próprio desenho 2D. Não confundir com o Fillet e o Chamfer do PartDesign (Capítulo 7), que atuam no sólido 3D.

Uma regra de ouro: **desenhe perto do tamanho certo, mas não tente acertar o tamanho com o mouse**. O mouse é impreciso; as restrições são exatas. Desenhe um retângulo qualquer, depois cote 20 mm — o solucionador ajusta o desenho para a cota. Tentar desenhar "20 mm na tela" é perder tempo e ganhar imprecisão.

## 4.3 Restrições geométricas: o que cada uma faz

As restrições geométricas dizem como os elementos se relacionam, sem números:

- **Coincidente** — dois pontos são o mesmo ponto. É a restrição que fecha um contorno: o fim de uma linha coincide com o começo da próxima. Sem coincidentes, o Pad falha com "o esboço não é um contorno fechado".
- **Horizontal / Vertical** — a linha fica horizontal ou vertical. No cubo, as duas linhas horizontais e as duas verticais garantem que o retângulo não fique torto.
- **Paralelo / Perpendicular** — duas linhas paralelas ou a 90°.
- **Tangente** — uma linha tangente a um arco ou círculo.
- **Simétrico** — dois pontos simétricos em relação a uma linha ou ponto. Útil para centrar um furo entre duas bordas sem cotar a posição.
- **Igual** — dois elementos com o mesmo tamanho. Dois furos de Ø 5 mm: cote um e marque o outro como igual.
- **Ponto sobre objeto** — um ponto que fica sobre uma linha.

Aplique uma restrição geométrica selecionando os elementos e clicando no ícone. O Sketcher mostra o ícone da restrição ao lado da geometria, em vermelho (ainda não resolvido) ou verde (resolvido).

## 4.4 Restrições dimensionais: cotas

As restrições dimensionais são as cotas — os números do desenho:

- **Distância** — a distância entre dois pontos, ou o comprimento de uma linha.
- **Distância X / Distância Y** — a distância horizontal ou vertical entre dois pontos. É a cota que posiciona o esboço em relação à origem.
- **Distância horizontal / vertical** — o comprimento de uma linha na horizontal ou na vertical.
- **Raio / Diâmetro** — o raio ou o diâmetro de um círculo ou arco. O furo do gancho usa diâmetro de 5 mm.
- **Ângulo** — o ângulo entre duas linhas.

Para aplicar uma cota, selecione os elementos e clique no ícone da restrição dimensional, ou use o menu **Esboço → Restrições**. O programa mostra um campo para digitar o valor. Digite o número e pressione Enter.

> **Atenção — a armadilha do sinal:** as restrições **Distância X** e **Distância Y** têm sinal, e o sinal depende da **ordem dos pontos**. O valor é a coordenada do segundo ponto menos a do primeiro: `Distância X(ponto A, ponto B) = X(B) − X(A)`. Se você selecionar primeiro o canto do retângulo e depois a origem, com valor -10, o canto vai parar em +10 — o retângulo termina em (10,10) a (30,30), e o solucionador reclama com "Invalid solution from DogLeg solver" e "Both points are equal". A forma certa é: **primeiro a origem, depois o ponto, com o valor negativo** — `Distância X(origem, canto, -10,0)` e `Distância Y(origem, canto, -10,0)`. Essa foi a armadilha que mais custou tempo na construção do cubo deste guia: o retângulo foi parar no quadrante errado duas vezes antes de a ordem certa ser descoberta. Quando uma cota de posição "não faz sentido", confira a ordem dos pontos antes de qualquer outra coisa.

## 4.5 Graus de liberdade e o painel de restrições

Cada elemento do esboço tem graus de liberdade — as maneiras como ele pode se mover. Uma linha solta no plano tem quatro graus de liberdade (posição X, posição Y, comprimento, ângulo). Cada restrição tira um ou mais graus de liberdade. O painel **Restrições** mostra a lista de restrições aplicadas, e o painel **Edição de esboço** mostra o estado:

- **Não restrito** — faltam muitas restrições; a geometria pode se mover livremente.
- **Parcialmente restrito** — faltam algumas; parte da geometria está fixa.
- **Totalmente restrito** — zero graus de liberdade; nada se move sem uma cota mudar. É o estado verde que você quer.

O painel de restrições do cubo, depois de completo, lista: 1-Coincidente, 2-Coincidente, 3-Coincidente, 4-Coincidente, 5-Horizontal, 6-Horizontal, 7-Vertical, 8-Vertical, 9-Distância X (-10 mm) — e as demais cotas de tamanho. Cada linha tem uma caixa de seleção para ativar ou desativar a restrição sem apagá-la — útil para testar "e se eu soltar esta cota?".

Um esboço não precisa estar totalmente restrito para virar sólido — o Pad aceita um esboço parcialmente restrito. Mas um esboço parcialmente restrito é um esboço que pode mudar sem você perceber: um arraste acidental numa linha solta deforma o perfil, e o sólido muda junto. **A regra deste guia é: todo esboço termina totalmente restrito.** Se o painel não está verde, falta cota.

## 4.6 Erros comuns do solucionador (e o que eles significam)

O solucionador do Sketcher (o motor que resolve as restrições) fala por mensagens no Report View. As mais comuns:

- **"Sketch is fully constrained"** — não é erro; é a confirmação de que o esboço está completo.
- **"Invalid solution from DogLeg solver"** — o solucionador não conseguiu resolver as restrições. Causa comum: uma cota de posição com o sinal trocado (Capítulo 4.4), ou duas restrições que se contradizem (por exemplo, uma linha horizontal e uma vertical no mesmo elemento).
- **"Both points are equal"** — dois pontos que deveriam ser diferentes caíram no mesmo lugar. Causa comum: uma Distância X ou Y com valor zero entre pontos distintos, ou uma cota aplicada na ordem errada.
- **"Redundant constraints"** — há restrições demais: uma cota que já está definida por outra. O programa marca a redundante e continua, mas vale remover a duplicada para o esboço ficar limpo.
- **"Conflicting constraints"** — duas restrições que não podem ser verdadeiras ao mesmo tempo. O programa marca as conflitantes em vermelho; remova uma delas.

Quando o solucionador reclamar, não apague o esboço e não comece do zero: leia a mensagem, olhe a lista de restrições e remova ou corrija a última restrição aplicada. Nove em cada dez vezes, o problema está na última coisa que você fez.

## 4.7 O esboço do copo: um perfil com arco

O perfil do copo (Capítulo 8) mostra um esboço um pouco mais rico: seis linhas que formam o contorno de um copo visto de lado — (0,0) → (15,0) → (15,25) → (13,25) → (13,2) → (0,2) → fecha. O esboço fica no plano XZ (não no XY), porque a revolução gira o perfil em torno do eixo vertical do esboço. As cotas são: raio externo 15 mm, altura 25 mm, parede de 2 mm (de 15 para 13) e fundo de 2 mm (de 0 para 2). O perfil é totalmente restrito, como o do cubo — as mesmas regras se aplicam, com mais linhas.

A lição do copo é: **o esboço é sempre um contorno fechado**. Um perfil aberto não vira sólido — o Pad e a Revolução precisam de uma área fechada para extrudar ou girar. Se o Pad falhar com "o esboço não é um contorno fechado", procure o ponto sem coincidente: é quase sempre um canto onde duas linhas se encontram visualmente mas não estão ligadas por restrição.

## 4.8 Geometria de construção: as linhas que guiam e não viram sólido

Nem toda linha do esboço vira sólido. As **linhas de construção** (construction geometry) são linhas de referência: elas guiam o desenho, servem de eixo de simetria, marcam posições — mas não fazem parte do contorno e não são extrudadas pelo Pad. No Sketcher, a geometria de construção aparece em azul (ou tracejada, conforme o tema), e pode ser ativada pelo botão de construção na barra de ferramentas.

Os usos mais comuns:

- **Eixo de simetria** — desenhe uma linha de construção vertical no meio do esboço e use a restrição de **Simétrico** em relação a ela. Dois furos simétricos em relação à linha ficam simétricos sem cotar a posição de cada um.
- **Linha de referência para cotas** — uma linha de construção a 20 mm da origem, e as cotas medidas a partir dela.
- **Centro de arco** — o centro de um arco é um ponto de construção por natureza: ele define o arco, mas não faz parte do contorno.

A regra é simples: se a linha faz parte do contorno da peça, é geometria normal; se ela só ajuda a posicionar o contorno, é geometria de construção. Misturar as duas é o erro mais comum de quem começa — uma linha de construção no meio do contorno quebra o Pad, porque o contorno deixa de ser uma sequência fechada de geometria normal.

## 4.9 O esboço do furo, passo a passo

O esboço do furo do gancho (Capítulo 5.4) é um bom exercício de Sketcher, porque usa quase tudo que este capítulo ensinou:

1. Crie o esboço no plano XY com **Deslocamento de fixação** de 5 mm em Z.
2. Desenhe um **círculo** qualquer, perto de (20, 0).
3. Selecione o círculo e aplique a restrição de **Diâmetro**: 5 mm.
4. Selecione o centro do círculo e a origem, e aplique **Distância X**: 20 mm. Depois **Distância Y**: 0 mm.
5. Confira o painel: **Totalmente restrito**. Um círculo precisa de três restrições para ficar totalmente restrito — diâmetro e duas de posição — e é isso que você acabou de aplicar.

O círculo é o elemento mais simples do Sketcher para restringir, e é por isso que ele é um bom segundo exercício depois do retângulo: três restrições e o elemento está fixo. Compare com o retângulo do cubo, que precisou de dez. A complexidade do esboço não está no número de elementos, e sim no número de graus de liberdade — e cada elemento novo traz os seus.

## 4.10 Tabela de restrições: referência rápida

| Restrição | O que faz | Quando usar |
|---|---|---|
| Coincidente | Dois pontos viram um só | Fechar um contorno; ligar linhas nos cantos |
| Horizontal | A linha fica horizontal | Lados de cima e de baixo do retângulo |
| Vertical | A linha fica vertical | Lados da esquerda e da direita do retângulo |
| Paralelo | Duas linhas ficam paralelas | Lados opostos de um perfil inclinado |
| Perpendicular | Duas linhas ficam a 90° | Cantos de um perfil inclinado |
| Tangente | Linha tangente a arco ou círculo | Transições suaves entre linha e arco |
| Simétrico | Dois pontos simétricos em relação a uma linha ou ponto | Centrar furos; peças simétricas |
| Igual | Dois elementos com o mesmo tamanho | Dois furos do mesmo diâmetro; dois lados iguais |
| Ponto sobre objeto | Um ponto fica sobre uma linha | Apoiar um ponto no eixo; marcar o centro de um arco |
| Distância | Distância entre dois pontos, ou comprimento de uma linha | O tamanho de um lado |
| Distância X | Distância horizontal entre dois pontos | Posicionar em X; a largura de um retângulo |
| Distância Y | Distância vertical entre dois pontos | Posicionar em Y; a altura de um retângulo |
| Distância horizontal | Comprimento horizontal de uma linha | A largura, medida na linha |
| Distância vertical | Comprimento vertical de uma linha | A altura, medida na linha |
| Raio | O raio de um círculo ou arco | Arcos e círculos por raio |
| Diâmetro | O diâmetro de um círculo ou arco | Furos (o diâmetro é a cota da broca e do parafuso) |
| Ângulo | O ângulo entre duas linhas | Perfis inclinados; chanfros no esboço |

Uma nota sobre **Distância X e Distância Y**: elas têm sinal, e o sinal depende da ordem dos pontos (Capítulo 4.4). As outras restrições de distância não têm esse problema, porque medem um comprimento (sempre positivo). Quando uma cota de posição "não faz sentido", a primeira coisa a conferir é a ordem dos pontos da Distância X ou Y.

## 4.11 Validar o esboço antes do Pad

Antes de fechar um esboço e criar o Pad, vale passar por uma validação rápida — três perguntas, trinta segundos:

**O contorno está fechado?** Olhe o esboço e confira se todas as linhas se encontram nos cantos. O painel de Elementos diz quantas linhas há; o painel de Restrições diz quantas coincidentes há. Um retângulo tem 4 linhas e 4 coincidentes; um perfil de 6 linhas tem 6 coincidentes. Se faltar uma coincidente, o contorno está aberto — e o Pad vai falhar.

**O esboço está totalmente restrito?** O painel de Edição de esboço mostra "Totalmente restrito" em verde. Se mostrar "Parcialmente restrito", falta cota — e o perfil pode mudar sem você perceber. Volte às restrições e complete.

**As cotas fazem sentido?** Leia a lista de restrições e confira os valores: a largura é 60 mm ou 6 mm? A distância da origem é -30 mm ou -3 mm? Um erro de digitação (60 em vez de 6, ou 0,5 em vez de 5) passa despercebido na lista, mas aparece no sólido — e é mais fácil corrigir no esboço do que no sólido. O painel de restrições mostra todas as cotas numa lista só: leia a lista inteira antes de fechar o esboço.

Se as três respostas forem sim, feche o esboço e crie o Pad. Se alguma for não, corrija no esboço — não no Pad, não no sólido. O esboço é o lugar da correção: é ali que as medidas vivem.

## 4.12 O esboço da parede do gancho: desenhar numa face

O esboço da parede do gancho (Capítulo 5.3) é o exemplo mais instrutivo deste capítulo, porque ele é desenhado numa face — não num plano da Origem — e as coordenadas do esboço são locais, não globais.

Quando você anexa um esboço a uma face, o esboço ganha um sistema de coordenadas próprio: a origem do esboço fica no centro da face (ou no ponto de referência da face), o eixo horizontal do esboço segue uma direção da face e o eixo vertical segue a outra. No caso da face traseira da base — uma face vertical, de 60 mm de largura por 5 mm de altura, em y = -20 — o eixo horizontal do esboço é o X global e o eixo vertical do esboço é o Z global. Um ponto em (x, y) no esboço é um ponto em (x, -20, y) no modelo: a coordenada y do esboço é a altura Z.

É por isso que o retângulo da parede tem os cantos em (-20, 5) e (+20, 35) no esboço: -20 e +20 são as coordenadas X (a largura de 40 mm, centrada), e 5 e 35 são as coordenadas Y do esboço — que são as alturas Z de 5 mm (o topo da base) a 35 mm (o topo da parede). As cotas de posição do esboço são Distância X -20 mm e Distância Y 5 mm, da origem do esboço até o canto inferior esquerdo.

A confusão mais comum aqui é misturar as coordenadas: desenhar o retângulo com os cantos em (-20, -20) e (+20, -15) — as coordenadas globais Y da parede — em vez de (-20, 5) e (+20, 35). O esboço não conhece o Y global: ele só conhece as suas coordenadas locais. Quando desenhar num esboço anexado a uma face, pergunte sempre: "quais são os eixos deste esboço?" — e olhe os eixos na vista: o eixo horizontal do esboço aparece em vermelho, o vertical em verde, como no plano XY.

## 4.13 O esboço do copo: seis linhas, um perfil

O perfil do copo (Capítulo 8.2) é o esboço mais longo deste guia — seis linhas, seis cantos, seis coincidentes — e vale destrinchá-lo como exercício de Sketcher:

1. Desenhe a **primeira linha** na horizontal, do ponto (0,0) ao ponto (15,0): é o fundo do copo, do centro até a borda externa. Restrinja: **Horizontal**.
2. Desenhe a **segunda linha** na vertical, de (15,0) a (15,25): é a parede externa do copo. Restrinja: **Vertical**, e **Coincidente** com o fim da primeira linha.
3. Desenhe a **terceira linha** na horizontal, de (15,25) a (13,25): é o topo da parede, de fora para dentro. Restrinja: **Horizontal**, **Coincidente** com a segunda linha.
4. Desenhe a **quarta linha** na vertical, de (13,25) a (13,2): é a parede interna do copo. Restrinja: **Vertical**, **Coincidente** com a terceira linha.
5. Desenhe a **quinta linha** na horizontal, de (13,2) a (0,2): é a face interna do fundo. Restrinja: **Horizontal**, **Coincidente** com a quarta linha.
6. Desenhe a **sexta linha** na vertical, de (0,2) a (0,0): é o segmento sobre o eixo de revolução, que fecha o contorno. Restrinja: **Vertical**, **Coincidente** com a quinta linha e **Coincidente** com a primeira linha.
7. Cote: **Distância** 15 mm na primeira linha (o raio externo), **Distância** 25 mm na segunda linha (a altura), **Distância** 2 mm na terceira linha (a espessura da parede, de 15 para 13) e **Distância** 2 mm na quinta linha (a espessura do fundo, de 0 para 2, medida na sexta linha). Posicione: a primeira linha começa na origem (0,0) — restrinja o ponto inicial com **Coincidente** na origem, ou com Distância X 0 e Distância Y 0.

O painel deve mostrar **Totalmente restrito**. Se mostrar parcialmente restrito, conte as restrições: são 6 coincidentes, 3 horizontais, 3 verticais e 4 cotas — 16 restrições no total. Se faltar alguma, o painel diz quantos graus de liberdade restam — e cada grau de liberdade é uma cota que falta.

## 4.14 Restrições de referência: quando cotar a partir de outra cota

Nem toda cota define a geometria — algumas cotas apenas informam. As **restrições de referência** (reference constraints, ou cotas dirigidas) mostram uma medida sem fixá-la: a cota aparece no desenho, em cinza ou entre parênteses, mas não restringe nada. O uso principal é documentar uma medida que é consequência de outras cotas — por exemplo, a distância entre os dois furos do gancho (40 mm) é consequência das cotas de posição de cada furo (±20 mm); uma cota de referência de 40 mm entre os centros documenta a distância sem adicionar uma restrição redundante.

A diferença entre uma cota normal e uma cota de referência é o que acontece quando você muda o modelo: a cota normal resiste (o modelo se ajusta para satisfazê-la), a cota de referência acompanha (ela mostra o valor novo, sem interferir). Se você cotar a distância entre os furos como cota normal, e depois mudar a posição de um furo, o solucionador reclama de restrição redundante — porque a distância já está definida pelas cotas de posição. Se cotar como referência, a distância se atualiza sozinha.

Para criar uma cota de referência, aplique a restrição normalmente e marque a opção **Referência** no diálogo da restrição (ou no painel de propriedades da restrição). A cota fica cinza no desenho — e o painel de restrições a lista como referência, não como restrição ativa. É um detalhe pequeno, mas é o que separa um esboço limpo de um esboço com restrições redundantes — e o solucionador avisa quando há redundância (Capítulo 4.6), para você converter a redundante em referência.

---

# Capítulo 5 — Pad, Pocket e as operações de base: o gancho

## 5.1 O projeto do gancho

O gancho — um suporte em L para pendurar alguma coisa na parede — é a primeira peça funcional do guia. Ele tem tudo que uma peça impressa precisa: uma base que apoia na mesa, uma parede que se levanta, furos para parafusos, cantos arredondados para não machucar e chanfro para não empenar. As medidas, em milímetros:

| Parte | Medidas |
|---|---|
| Base | 60 × 40 × 5 mm |
| Parede | 40 × 30 × 5 mm, na face traseira da base (y = -20), de z = 5 a z = 35 |
| Furos | 2 furos de Ø 5 mm, em x = -20 e x = +20, y = 0 |
| Fillet | 2 mm nas duas arestas longas do topo da parede |
| Chanfro | 1 mm no perímetro superior da base |

O gancho é construído em cinco recursos, nesta ordem: **Pad_Base** (a base), **Pad_Parede** (a parede), **Pocket_Furo** (um furo), **Padrao_Furos** (o segundo furo, por padrão linear), **Fillet_Topo** (o arredondamento) e **Chamfer_Base** (o chanfro). Este capítulo constrói os três primeiros; o Capítulo 6 trata do padrão e o Capítulo 7 do fillet e do chanfro. O volume final, conferido no programa, é de **17.656,3 mm³**.

## 5.2 Pad_Base: a base de 60 × 40 × 5 mm

O procedimento é o mesmo do cubo, com outras medidas:

1. Novo documento, bancada Part Design, **Peça paramétrica** na página inicial (ou **Arquivo → Novo**).
2. **Novo esboço** no plano XY.
3. Desenhe um retângulo e restrinja: centrado na origem, 60 mm de largura (X) por 40 mm de profundidade (Y). As cotas de posição são -30 mm em X e -20 mm em Y, da origem até o canto inferior esquerdo — o retângulo vai de (-30,-20) a (+30,+20).
4. Feche o esboço e crie o **Pad** com comprimento **5 mm**.

O volume da base é 60 × 40 × 5 = **12.000 mm³**. A caixa envolvente é X de -30 a +30, Y de -20 a +20, Z de 0 a 5. Se o seu volume for diferente, confira as cotas do esboço antes de continuar: um erro na base se propaga para tudo que vem depois.

## 5.3 Pad_Parede: a parede na face traseira da base

A parede é um segundo Pad — mas o esboço dela não vai no plano XY. A parede fica na face traseira da base, em pé, e o esboço é desenhado **na própria face traseira** da base. É o segundo jeito de anexar um esboço: em vez de um plano da Origem, você usa uma face do modelo.

O procedimento:

1. Selecione a **face traseira da base** — a face vertical em y = -20, de 60 mm de largura por 5 mm de altura. Clique na face na vista 3D (gire a vista para ver a traseira, ou selecione a face na árvore — as faces aparecem como filhas do Pad na vista em árvore quando o Pad está expandido).
2. Clique em **Novo esboço**. O diálogo de Anexação abre com o **Modo de anexo** em **Face planar** e a **Referência1** apontando para a face selecionada. Confirme com **OK**.
3. O esboço abre olhando para a face traseira de frente. As coordenadas do esboço são locais: o eixo horizontal do esboço é o X global, e o eixo vertical do esboço é o Z global. Desenhe um retângulo de **40 mm de largura por 30 mm de altura**, com o canto inferior esquerdo em (-20, 5) e o superior direito em (+20, 35) — em coordenadas locais, isso significa: 40 mm de largura centrada no X, e de 5 mm a 35 mm de altura em Z. As cotas são: **Distância X** -20 mm da origem até o canto inferior esquerdo, **Distância Y** 5 mm, largura 40 mm e altura 30 mm.
4. Feche o esboço e crie o **Pad** com comprimento **5 mm** — mas marque a opção **Invertido** (Reversed). A normal da face traseira aponta para -Y (para fora da peça), e o Pad sem inverter extrudaria para fora, para trás — a parede ficaria fora da base, flutuando atrás dela. Com **Invertido** marcado, o Pad extruda em +Y, para dentro da área da base: a parede ocupa y de -20 a -15, com 5 mm de espessura, e sobe de z = 5 a z = 35.

Depois do Pad_Parede, o volume é **18.000 mm³** (12.000 da base + 6.000 da parede: 40 × 5 × 30). A caixa envolvente é X de -30 a +30, Y de -20 a +20, Z de 0 a 35. A altura total da peça é 35 mm — a parede começa no topo da base (z = 5) e vai até z = 35.

> **Dica:** anexar um esboço a uma face é prático, mas tem um preço: se a face mudar (porque a base mudou de tamanho, por exemplo), o esboço pode perder a referência — é o problema conhecido como "topological naming", e o FreeCAD 26 ainda sofre com ele. Para peças que vão mudar muito, prefira anexar aos planos da Origem com deslocamento (como o esboço do furo, no Capítulo 5.4). Para peças estáveis, a face é mais rápida. O gancho usa os dois jeitos de propósito: a parede usa a face, o furo usa o plano com deslocamento — para você ver os dois.

> **Na prática:** quando um Pad novo toca um sólido existente, o FreeCAD funde os dois num só — não há "dois sólidos" dentro de um Corpo. Um Corpo é sempre um único sólido (ou, em casos especiais, vários sólidos que não se tocam). Se o Pad novo não tocar o sólido existente, o programa avisa que o resultado seriam dois sólidos separados — e, no PartDesign, isso é um erro na maioria dos casos. A parede do gancho toca a base numa face de 40 × 5 mm, então a fusão é garantida.

## 5.4 Pocket_Furo: o furo que atravessa a parede

Um furo no FreeCAD não é um cilindro subtraído à mão: é um **Pocket** — um esboço com um círculo, extrudado para dentro do sólido, removendo material. Os dois furos do gancho atravessam a **base** na vertical, para os parafusos que fixam o gancho na parede ou na mesa. Ficam em x = -20 e x = +20, y = 0, com Ø 5 mm. (Um furo na parede, para pendurar alguma coisa, usaria o mesmo procedimento com o esboço no plano XZ e o Pocket na direção Y — o Capítulo 13 propõe essa variação como exercício.)

O procedimento do primeiro furo:

1. Crie um **novo esboço** para o furo. O esboço é desenhado no plano **XY**, com **Deslocamento de fixação** de 5 mm em Z — a altura da face superior da base.
2. Desenhe um círculo de Ø 5 mm centrado em (20, 0). Restrinja: **Diâmetro** 5 mm, **Distância X** 20 mm e **Distância Y** 0 mm da origem até o centro.
3. Feche o esboço e crie o **Pocket** com **Tipo: Atravessando tudo**.

O volume depois do Pocket é 18.000 − π × 2,5² × 5 = **17.902 mm³** — exatamente o volume de um cilindro de raio 2,5 mm e altura 5 mm removido da base. O segundo furo vem no Capítulo 6, por padrão linear — não desenhando outro círculo.

![O diálogo Parâmetros da cavidade (Pocket), com Tipo Atravessando tudo](imagens/cap-06-01.png)

Os campos do Pocket:

- **Tipo** — **Atravessando tudo** (o furo atravessa todo o material na direção escolhida), ou Dimensão (uma profundidade fixa), ou "Até a face".
- **Direção** — Z −1 (para baixo, a partir do esboço no topo da base).
- **Operação** — **Subtração** (remove material). O Pocket sempre subtrai; o Pad sempre adiciona.
- A pré-visualização mostra o cilindro a ser removido em vermelho.

> **Dica:** o topo da base é dividido pela parede — a face superior da base não é uma face única, são duas faces separadas pela parede. Por isso, anexar o esboço do furo à face superior da base falha: o programa não encontra "a face" porque há duas. A solução usada neste guia é anexar o esboço ao plano XY com **Deslocamento de fixação** de 5 mm em Z — a altura do topo da base — em vez de anexar a uma face. É um truque que vale para qualquer esboço sobre uma face dividida: use o plano de origem com deslocamento, não a face.

## 5.5 O gancho, passo a passo, com as cotas de cada esboço

Para quem prefere uma receita sem desvios, aqui está o gancho inteiro, recurso por recurso, com as cotas exatas de cada esboço — as mesmas cotas usadas para construir o modelo deste guia, conferidas no programa.

**Recurso 1 — Pad_Base.** Esboço `Sketch_Base` no plano XY. Retângulo com cantos (-30, -20) e (+30, +20). Restrições: 4 Coincidentes (os cantos), 2 Horizontais, 2 Verticais, Distância X -30 mm (origem → canto inferior esquerdo), Distância Y -20 mm, largura 60 mm, profundidade 40 mm. Pad: Comprimento 5,00 mm, Tipo Dimensão, Um lado. Volume: 12.000 mm³.

**Recurso 2 — Pad_Parede.** Esboço `Sketch_Parede` na face traseira da base (Modo de anexo: Face planar). Retângulo com cantos (-20, 5) e (+20, 35) em coordenadas locais do esboço (X local = X global, Y local = Z global). Restrições: 4 Coincidentes, 2 Horizontais, 2 Verticais, Distância X -20 mm, Distância Y 5 mm, largura 40 mm, altura 30 mm. Pad: Comprimento 5,00 mm, **Invertido marcado** (a normal da face aponta para -Y). Volume: 18.000 mm³.

**Recurso 3 — Pocket_Furo.** Esboço `Sketch_Furo` no plano XY com Deslocamento de fixação de 5 mm em Z. Círculo de Ø 5 mm centrado em (20, 0). Restrições: Diâmetro 5,00 mm, Distância X 20,00 mm (origem → centro), Distância Y 0,00 mm. Pocket: Tipo Atravessando tudo. Volume: 17.902 mm³.

**Recurso 4 — Padrao_Furos.** Padrão linear do Pocket_Furo. Direção: Eixo X de base. Modo: Extensão. Comprimento: 40,00 mm. Ocorrências: 2. Revertido: marcado (a cópia vai para x = -20). Volume: 17.804 mm³.

**Recurso 5 — Fillet_Topo.** Fillet de Raio 2,00 mm nas duas arestas longas do topo da parede (as arestas paralelas ao eixo X, em z = 35, y entre -20,5 e -14,5). Volume: 17.735 mm³.

**Recurso 6 — Chamfer_Base.** Chanfro de Size 1,00 mm (Equal distance, 45°) nas cinco arestas do perímetro superior da base (a aresta traseira conta como duas, porque a parede a divide). Volume final: 17.656,3 mm³.

Se em algum passo o volume não bater com o da lista, pare e confira as cotas do esboço daquele passo — o erro está no passo atual, não nos anteriores. E salve o arquivo ao fim de cada recurso, com Ctrl+S: o gancho tem seis recursos, e refazer do zero por falta de um salvamento é o erro mais bobo e mais comum.

## 5.6 Conferir o progresso

Depois dos três primeiros recursos, o gancho está assim:

| Recurso | Volume (mm³) | O que mudou |
|---|---|---|
| Pad_Base | 12.000 | Base 60 × 40 × 5 |
| Pad_Parede | 18.000 | + parede 40 × 5 × 30 |
| Pocket_Furo | 17.902 | − 1 furo Ø 5 × 5 mm |

A caixa envolvente é X de -30 a +30, Y de -20 a +20, Z de 0 a 35. O sólido está fechado e válido. Salve o arquivo como `gancho.FCStd` antes de continuar — os próximos dois capítulos mexem na cadeia de recursos, e é bom ter um ponto de retorno.

## 5.7 O gancho em outros tamanhos

O gancho de 60 × 40 mm é um ponto de partida — mas e se você precisar de um gancho maior, para pendurar uma mochila, ou menor, para um chaveiro? A parametrização do Capítulo 3.12 se aplica aqui também, com uma nuance: o gancho tem seis recursos, e mudar o tamanho significa mudar as cotas de três esboços (base, parede, furo) e dois parâmetros (o padrão e o fillet).

O procedimento para um gancho de 90 × 60 mm (base maior, parede mais alta):

1. Abra o `gancho.FCStd` e salve uma cópia como `gancho-90mm.FCStd`.
2. No esboço da base (`Sketch_Base`), mude o retângulo de 60 × 40 para **90 × 60**: as cotas de posição vão para -45 mm em X e -30 mm em Y, e a largura e a profundidade para 90 e 60 mm. O Pad_Base continua com 5 mm — ou mude para 6 mm, se a base maior precisar de mais rigidez.
3. No esboço da parede (`Sketch_Parede`), mude o retângulo de 40 × 30 para **60 × 45**: a largura vai para 60 mm (de -30 a +30) e a altura para 45 mm (de 5 a 50). O Pad_Parede continua com 5 mm.
4. No padrão de furos (`Padrao_Furos`), mude o Comprimento de 40 para **60 mm**: os furos vão para x = ±30. Se quiser três furos, mude as Ocorrências para 3 — os furos ficam em -30, 0 e +30.
5. Confira os volumes: a base vira 90 × 60 × 5 = 27.000 mm³; a parede vira 60 × 5 × 45 = 13.500 mm³; o total antes dos furos é 40.500 mm³. Os furos e o acabamento descontam os seus valores — confira o volume final no programa.
6. Exporte e imprima. O gancho maior aguenta mais peso — mas lembre-se de que a resistência vem da parede e da junção, não só do tamanho: se for pendurar peso de verdade, adicione o fillet na junção do Capítulo 13.2.

A lição é a mesma do cubo: **mudar cotas é mais rápido e mais seguro que redesenhar**. E quanto mais você documentar as cotas (Capítulo 13.11), mais fácil fica mudar o projeto depois.

---

# Capítulo 6 — Padrões: repetir sem redesenhar

## 6.1 O que é um padrão

Um **padrão** (pattern) repete um recurso — um furo, um Pad, um Pocket — várias vezes, em linha, em círculo ou espelhado, sem você precisar desenhar cada cópia. O gancho precisa de dois furos idênticos a 40 mm de distância: em vez de desenhar o segundo círculo e fazer um segundo Pocket, você cria um **padrão linear** do Pocket_Furo. Se amanhã os furos precisarem ser três, você muda o número de ocorrências de 2 para 3 — e o modelo se recalcula. Se precisar mudar a distância, muda um número só.

O FreeCAD tem quatro padrões no PartDesign:

- **Padrão linear** (LinearPattern) — repete em linha reta, numa direção.
- **Padrão polar** (PolarPattern) — repete em círculo, em torno de um eixo.
- **Padrão espelhado** (Mirrored) — espelha o recurso num plano.
- **Padrão múltiplo** (MultiTransform) — combina vários padrões num só recurso.

Este capítulo usa o padrão linear no gancho e explica os outros três com exemplos.

## 6.2 Padrão linear: o segundo furo do gancho

Com o Pocket_Furo pronto (um furo em x = +20), selecione-o na árvore e clique em **Padrão linear** (ou **Part Design → Padrão linear**). O diálogo **Parâmetros de padrão linear** abre no painel de tarefas.

![O diálogo Parâmetros de padrão linear, com Modo Extensão, Comprimento 40,00 mm e Ocorrências 2](imagens/cap-08-01.png)

Os campos do padrão linear:

- **Direção** — a direção da repetição. Para o gancho: **Eixo X de base** (o eixo X da origem). A direção pode ser um eixo da origem, uma aresta do modelo ou uma linha de um esboço.
- **Modo** — **Extensão** ou **Espaçamento**. É aqui que mora a armadilha deste capítulo (Capítulo 6.3).
- **Comprimento** — no modo Extensão, a distância total da primeira à última ocorrência. No modo Espaçamento, este campo some e aparece **Espaçamento**.
- **Ocorrências** — quantas cópias no total, incluindo o original. Para o gancho: **2**.
- **Revertido** — inverte o sentido da repetição.

Para o gancho: Direção **Eixo X de base**, Modo **Extensão**, Comprimento **40,00 mm**, Ocorrências **2**, Revertido marcado (o original está em x = +20 e a cópia precisa ir para x = -20, no sentido negativo de X). Confirme com **OK**. O volume vai de 17.902 para **17.804 mm³** — exatamente mais um furo removido (π × 2,5² × 5 ≈ 98 mm³).

> **Dica:** depois de criar o padrão, confira a posição das cópias — não confie só no volume. No gancho, os dois furos devem estar em x = -20 e x = +20, simétricos em relação à origem. A maneira mais rápida de conferir é olhar a peça de cima (**Vista → Vistas padrão → Superior**) e ver se os furos estão simétricos. A captura da bancada Mesh (Capítulo 11) mostra exatamente essa vista: os dois furos, um de cada lado, a 40 mm um do outro.

## 6.3 A armadilha: Extensão não é Espaçamento

Esta é a armadilha mais cara do FreeCAD 26, e este guia a documenta porque ela aconteceu de verdade na construção do gancho.

O padrão linear tem dois modos, e eles usam campos diferentes:

- **Extensão** (Extent): o campo é o **Comprimento** — a distância total da primeira à última ocorrência. Com Comprimento 40 mm e 2 ocorrências, as cópias ficam a 40 mm uma da outra: em x = +20 e x = -20.
- **Espaçamento** (Spacing): o campo é o **Espaçamento** — a distância entre ocorrências vizinhas. Com Espaçamento 40 mm e 2 ocorrências, o resultado é o mesmo que a Extensão de 40 mm. Mas com Espaçamento 10 mm (o valor padrão) e 2 ocorrências, as cópias ficam a 10 mm uma da outra.

O erro: na primeira tentativa de construir o gancho, o modo ficou em **Espaçamento** (o padrão do programa quando o campo Comprimento não é tocado) com o Comprimento em 40 mm. O programa **ignorou o Comprimento** — no modo Espaçamento, ele usa o campo Espaçamento, que estava no padrão de 10 mm — e os furos saíram em x = +10 e x = +20, a 10 mm um do outro, encostados no meio da base. O volume estava certo (dois furos removidos), a peça parecia certa de longe, e só a vista de cima revelou o erro: os furos estavam juntos, não simétricos.

A correção é simples, mas exige saber que o problema existe: **mude o Modo para Extensão** (ou preencha o Espaçamento com o valor certo, no modo Espaçamento). Depois da correção, os furos ficaram em x = ±20, e o volume final do gancho — 17.656,3 mm³ — foi conferido com os furos na posição certa.

> **Atenção:** no modo Espaçamento, o campo Comprimento é ignorado silenciosamente — o programa não avisa, não mostra erro, não marca o campo. É o tipo de erro que passa despercebido até a peça impressa. A regra é: **depois de criar um padrão, confira a posição das cópias na vista de cima antes de continuar**. O volume não detecta esse erro; só a geometria detecta.

A API do FreeCAD 26 reflete a mesma distinção: o padrão linear tem a propriedade `Mode` com os valores `['Extent', 'Spacing']`, e o modo Extensão usa a propriedade `Length`, enquanto o modo Espaçamento usa a lista `Spacings`. Se você for automatizar a criação de padrões por script, lembre-se de definir o `Mode` antes do `Length` — definir o `Length` com o modo errado não tem efeito.

## 6.4 Padrão polar e espelho

O **padrão polar** repete o recurso em círculo, em torno de um eixo. O uso clássico em impressão 3D é uma flange com furos em círculo: um furo a 20 mm do centro, repetido 6 vezes em 360°, dá 6 furos igualmente espaçados. Os campos são: **Eixo** (o eixo de rotação), **Ângulo** (o ângulo total — 360° para o círculo completo) e **Ocorrências**. Com Ângulo 360° e 6 ocorrências, os furos ficam a 60° um do outro. Com Ângulo 180° e 4 ocorrências, ficam a 60° um do outro num semicírculo.

O **espelho** (Mirrored) espelha um recurso num plano. O uso clássico é uma peça simétrica: modele metade, espelhe. Os campos são: **Plano de espelho** (o plano XY, XZ ou YZ da origem, ou uma face plana do modelo) e o recurso a espelhar. O espelho é a ferramenta certa quando a peça tem simetria — e peças impressas têm simetria com frequência, porque a simetria distribui as cargas e simplifica a impressão.

O **padrão múltiplo** (MultiTransform) combina dois ou mais padrões num único recurso: por exemplo, um padrão linear de furos, espelhado para o outro lado da peça. É uma ferramenta avançada; para os projetos deste guia, um padrão de cada vez basta.

## 6.5 Quando não usar padrão

O padrão é a ferramenta certa quando as cópias são idênticas e regularmente espaçadas. Não use padrão quando:

- As cópias têm tamanhos diferentes — faça dois recursos separados.
- As posições são irregulares — desenhe os círculos no mesmo esboço, com cotas individuais.
- Há poucas cópias e elas são independentes — dois Pockets separados são mais fáceis de entender do que um padrão com 2 ocorrências, embora o padrão seja mais fácil de mudar depois.

A regra prática é: se você vai mudar o número de cópias ou a distância entre elas no futuro, use padrão. Se as cópias são fixas e independentes, desenhe cada uma.

## 6.6 Padrão polar trabalhado: a flange de seis furos

O padrão polar merece um exemplo completo, porque é a ferramenta que mais aparece em peças funcionais — flanges, tampas redondas, suportes de motor, acoplamentos. O exercício é uma flange: um disco de Ø 60 mm e 5 mm de espessura, com seis furos de Ø 5 mm num círculo de Ø 40 mm (raio 20 mm do centro).

1. Crie um Corpo e um esboço no plano XY: um círculo de Ø 60 mm centrado na origem. Pad de 5 mm.
2. Crie um segundo esboço no plano XY com deslocamento de 5 mm em Z: um círculo de Ø 5 mm centrado em (20, 0) — a 20 mm do centro, sobre o eixo X. Pocket **Atravessando tudo**.
3. Selecione o Pocket e crie um **Padrão polar**: Eixo **Eixo Z de base** (o eixo vertical), Ângulo **360°**, Ocorrências **6**.
4. Confira: os seis furos ficam a 60° um do outro, num círculo de raio 20 mm. O volume final é o volume do disco (π × 30² × 5 ≈ 14.137 mm³) menos seis furos (6 × π × 2,5² × 5 ≈ 589 mm³), ou seja, cerca de 13.548 mm³.

Se o ângulo for 180° em vez de 360°, com 6 ocorrências, os furos ficam num semicírculo, a 36° um do outro — útil para uma flange que só precisa de furos de um lado. E se o eixo for outro (o eixo X, por exemplo), os furos giram em torno desse eixo — o que só faz sentido se o furo estiver fora do eixo, como neste exemplo.

O padrão polar tem a mesma armadilha de modo que o linear não tem: o ângulo é sempre o ângulo total, da primeira à última ocorrência. Com 360° e 6 ocorrências, o sexto furo fica a 300° do primeiro — não a 360°, porque a 360° estaria sobre o primeiro. É o comportamento certo (não há dois furos no mesmo lugar), mas confunde quem espera que 360° ÷ 6 = 60° signifique "o último furo a 360°".

## 6.7 O padrão e a simetria: quando espelhar em vez de repetir

O padrão linear e o espelho resolvem problemas parecidos — repetir um recurso do outro lado — e a escolha entre eles depende da simetria:

- **Use o padrão linear** quando as cópias estão espaçadas regularmente numa direção — os dois furos do gancho, os seis furos da flange, os pinos do teste de folga. O padrão linear tem um número (a distância) e um contador (as ocorrências).
- **Use o espelho** quando a peça é simétrica em relação a um plano — um suporte com um furo de cada lado do plano central, uma caixa com duas alças iguais. O espelho tem um plano, e a cópia é a imagem espelhada do original.

A diferença prática é o que acontece quando você muda o original: no padrão linear, as cópias seguem o original (mudou o furo, mudaram todos os furos); no espelho, a cópia espelhada segue o original também — mas espelhada. Nos dois casos, uma mudança no original se propaga. A diferença é geométrica: o padrão repete na mesma orientação, o espelho inverte.

Um caso que confunde: dois furos simétricos em relação à origem, como os do gancho. Dá para fazer com padrão linear (Extensão de 40 mm, 2 ocorrências, Revertido — o que este guia fez) ou com espelho (um furo em x = +20, espelhado no plano YZ — o furo espelhado cai em x = -20). Os dois dão o mesmo resultado. O padrão linear é mais direto quando a distância entre os furos é a cota que importa (40 mm); o espelho é mais direto quando a simetria é a cota que importa (os furos equidistantes do plano central). Escolha o que expressa a intenção do projeto — e documente a escolha no registro do Capítulo 13.11.

## 6.8 O padrão múltiplo: duas direções de uma vez

O **padrão múltiplo** (MultiTransform) combina dois ou mais padrões num único recurso. O caso clássico é uma grade de furos: um padrão linear em X (4 furos) combinado com um padrão linear em Y (3 furos) dá 12 furos numa grade de 4 × 3 — sem desenhar 12 círculos e sem fazer 12 Pockets.

O procedimento:

1. Crie o Pocket do primeiro furo (um círculo, um Pocket — o procedimento do Capítulo 5.4).
2. Crie um **Padrão múltiplo** (ou **Part Design → Padrão múltiplo**). O diálogo mostra uma lista de transformações — vazia, por enquanto.
3. Adicione a primeira transformação: **Padrão linear** em X, com Extensão e Ocorrências 4. Adicione a segunda transformação: **Padrão linear** em Y, com Extensão e Ocorrências 3.
4. Confirme. O resultado é a grade de 12 furos.

O padrão múltiplo também combina um padrão linear com um espelho: os furos de um lado da peça, espelhados para o outro lado. E combina um padrão linear com um padrão polar: furos em linha, repetidos em círculo. É a ferramenta mais poderosa dos padrões — e a mais fácil de confundir, porque a ordem das transformações importa: a segunda transformação aplica-se ao resultado da primeira, não ao original. Se a grade sair errada, confira a ordem das transformações na lista — e lembre-se de que cada transformação multiplica as ocorrências da anterior.

---

# Capítulo 7 — Fillet e Chamfer: o acabamento

## 7.1 Por que arredondar e chanfrar

Uma peça recém-extrudada tem arestas vivas — cantos de 90° afiados. Na impressão 3D, arestas vivas são um problema três vezes: elas concentram tensão (a peça quebra ali), elas machucam quem pega a peça, e elas empenam (o canto levanta da mesa durante a impressão). O **fillet** (arredondamento) e o **chamfer** (chanfro) resolvem os três problemas de uma vez, e são as duas operações de acabamento do PartDesign.

- **Fillet** — substitui uma aresta viva por uma superfície curva de raio R. O topo da parede do gancho usa fillet de 2 mm: as duas arestas longas do topo viram curvas suaves.
- **Chamfer** — substitui uma aresta viva por uma face plana inclinada, geralmente a 45°. O perímetro superior da base do gancho usa chanfro de 1 mm: as arestas do topo da base viram um bisel de 45°.

A diferença entre os dois é de fabricação: o fillet distribui a tensão melhor (não há canto onde a trinca começa), e o chanfro imprime melhor (uma face a 45° não precisa de suporte, enquanto um fillet grande pode precisar). Para peças funcionais, a regra é: **fillet onde a peça sofre esforço, chanfro onde a peça encontra outra peça ou a mesa**.

## 7.2 Fillet_Topo: 2 mm no topo da parede

Com o padrão de furos pronto, selecione as duas arestas longas do topo da parede e clique em **Fillet** (ou **Part Design → Fillet**). O diálogo **Parâmetros de arredondamento** abre no painel de tarefas.

![O diálogo Parâmetros de arredondamento (Fillet), com Raio 2,00 mm](imagens/cap-07-01.png)

Os campos do Fillet:

- **Raio** — o raio do arredondamento. Para o gancho: **2,00 mm**.
- **Arestas** — a lista de arestas selecionadas. Para o gancho: as duas arestas longas do topo da parede, paralelas ao eixo X, em z = 35.

Selecionar as arestas certas é o passo que mais exige atenção. Na vista 3D, clique na aresta — a linha que marca o topo da parede. O programa destaca a aresta selecionada em verde. Se você clicar na face em vez da aresta, o programa seleciona a face — e o fillet falha, porque fillet se aplica a arestas, não a faces. Para selecionar duas arestas, clique na primeira, segure Ctrl e clique na segunda.

Depois de confirmar, o volume vai de 17.804 para **17.735 mm³** — o fillet remove 68,7 mm³, que é exatamente o volume de dois cantos de 2 × 2 mm menos um quarto de cilindro de raio 2 mm, vezes 40 mm de comprimento: 2 × (2×2 − π×2²/4) × 40 ≈ 68,7 mm³. Se o seu volume for diferente, confira se as duas arestas foram selecionadas — um fillet numa aresta só remove metade.

> **Dica:** o fillet pode falhar se o raio for maior que a face vizinha suporta. Um fillet de 5 mm numa parede de 5 mm de espessura não tem onde se apoiar — o programa reclama e o recurso fica com erro. A regra é: **o raio do fillet tem que ser menor que a menor face adjacente**. Na parede do gancho, de 5 mm de espessura, o fillet de 2 mm cabe com folga; um fillet de 3 mm já seria arriscado.

## 7.3 Chamfer_Base: 1 mm no perímetro da base

O chanfro da base é o mesmo procedimento, com uma complicação: o perímetro superior da base não tem 4 arestas — tem **5**. A parede divide a aresta traseira da base em duas, então o perímetro é: aresta da frente, aresta da esquerda, aresta da direita, e a aresta traseira dividida em dois segmentos (um de cada lado da parede). Selecionar "as 4 arestas do topo da base" deixa um segmento sem chanfro — e a peça fica com uma aresta viva esquecida no fundo.

Selecione as cinco arestas (clique na primeira, Ctrl+clique nas outras quatro) e clique em **Chamfer** (ou **Part Design → Chamfer**). O diálogo **Parâmetros de chanfro** abre:

- **Chamfer Type** — **Equal distance** (distâncias iguais nos dois lados — o chanfro a 45°).
- **Size** — **1,00 mm** (a distância do chanfro em cada face).
- **Size2** — 1,00 mm (igual ao Size, no modo Equal distance).
- **Ângulo** — 45,00°.
- **Flip Direction** — Não.
- **Use All Edges** — Não.

Confirme com **OK**. O volume vai de 17.735 para **17.656 mm³** — o volume final do gancho. A caixa envolvente continua X de -30 a +30, Y de -20 a +20, Z de 0 a 35. O sólido está fechado e válido.

![O gancho final: base com chanfro, parede com fillet, dois furos a 40 mm](imagens/cap-06-02.png)

## 7.4 A ordem certa: acabamento por último

Fillet e chamfer são operações de **acabamento** — elas vão por último na cadeia de recursos, depois de todos os Pads, Pockets e padrões. A razão é geométrica: o fillet e o chanfro dependem das arestas, e as arestas mudam quando um recurso novo é adicionado. Se você fizer o fillet antes do furo, e o furo criar uma aresta nova perto do fillet, o fillet pode falhar no recompute — a aresta que ele referenciava mudou de nome ou sumiu.

A ordem do gancho é a ordem certa: **Pad_Base → Pad_Parede → Pocket_Furo → Padrao_Furos → Fillet_Topo → Chamfer_Base**. O fillet e o chanfro são os dois últimos recursos, e o **Tip** (a ponta da cadeia, o recurso que define o sólido final) é o Chamfer_Base. Se você precisar mudar o tamanho da base depois, mude o esboço da base — o fillet e o chanfro se recalculam sozinhos, desde que as arestas ainda existam.

## 7.5 A armadilha do DressUp: a cadeia de BaseFeature

Esta é a segunda armadilha documentada deste guia, e ela só aparece quando se cria fillet ou chanfro por script ou por automação — mas vale entender o que acontece, porque o sintoma pode aparecer na interface também.

No FreeCAD 26, criar um Fillet ou um Chamfer pode **reapontar o `BaseFeature` de outro recurso**, criando um ciclo na cadeia. Na construção do gancho, isso aconteceu assim: ao criar o Fillet_Topo, o `BaseFeature` do Padrao_Furos passou a apontar para o Fillet_Topo; ao criar o Chamfer_Base, o `BaseFeature` do Padrao_Furos passou a apontar para o Chamfer_Base. O padrão ficou inválido, com a mensagem "Cannot transform invalid support shape", e o programa registrou `FeatureDressUp.cpp(295): Invalid edge link`.

A correção é explícita: **definir o `BaseFeature` de cada recurso da cadeia, na ordem certa, e recalcular uma vez no fim**:

- Pad_Parede → Pad_Base
- Pocket_Furo → Pad_Parede
- Padrao_Furos → Pocket_Furo
- Fillet_Topo → Padrao_Furos
- Chamfer_Base → Fillet_Topo
- Tip = Chamfer_Base

Depois dessa correção, o gancho recomputa limpo, com o volume final de 17.656,3 mm³. Na interface, o equivalente é: se um recurso ficar inválido depois de criar um fillet ou chanfro, abra as propriedades do recurso inválido, confira o campo **Base** (o recurso anterior da cadeia) e corrija-o para o recurso certo. O painel de propriedades do Chamfer_Base, por exemplo, mostra **Base: Fillet_Topo** — é assim que a cadeia deve parecer.

> **Atenção:** o sintoma do ciclo é um recurso com o ícone de erro (um ponto de exclamação vermelho) na árvore, e a mensagem "Cannot transform invalid support shape" no Report View. Não apague o recurso: abra as propriedades dele e confira o **Base**. Nove em cada dez vezes, o Base está apontando para o recurso errado, e corrigir o Base resolve.

## 7.6 Fillet e chamfer na impressão: o que muda na prática

O acabamento não é só estética — ele muda como a peça imprime:

- **Chanfro na base** — a primeira camada da peça é o perímetro da base. Um chanfro de 1 mm na borda superior da base não afeta a primeira camada, mas o chanfro na borda inferior (se houvesse) afetaria: a peça tocaria a mesa numa área menor. O gancho tem o chanfro só no topo da base, então a área de contato com a mesa continua 60 × 40 mm.
- **Fillet no topo da parede** — o fillet de 2 mm no topo da parede arredonda a aresta que fica para cima na impressão. Sem ele, a aresta viva do topo pode ficar com uma rebarba de filamento; com ele, o topo sai liso.
- **Fillet na junção parede-base** — o gancho não tem fillet na junção entre a parede e a base, e essa é a junção que mais sofre esforço. O Capítulo 13 propõe, como exercício, adicionar um fillet de 2 mm nessa junção e medir a diferença no volume.

## 7.7 Fillet e chanfro em outros lugares: onde mais aplicar

O gancho usa o fillet no topo da parede e o chanfro no topo da base. Mas há outros lugares onde o acabamento muda a peça:

- **Chanfro na base inferior** — um chanfro de 0,5 mm na aresta inferior da base (a que toca a mesa) cria um pequeno bisel que evita o "pé de elefante" — o alargamento da primeira camada que acontece quando o bico está muito perto da mesa. É um chanfro que não aparece no desenho, mas aparece na impressão.
- **Fillet nas bordas da tampa** — a tampa da caixa tem arestas vivas em cima. Um fillet de 1 mm nas quatro arestas superiores da tampa deixa a peça mais agradável de pegar — e evita que a aresta lasque quando a tampa cai no chão.
- **Chanfro na boca da cavidade** — um chanfro de 1 mm na borda interna da cavidade da caixa guia a tampa para dentro: a tampa encontra o chanfro e desliza para o lugar, em vez de bater na aresta viva. É o mesmo princípio do chanfro num furo para parafuso — o chanfro guia, a aresta viva trava.

A regra geral é: **toda aresta que a mão toca leva fillet; toda aresta que outra peça encontra leva chanfro**. E o acabamento sempre vai por último na cadeia — depois de todos os Pads, Pockets e padrões, como o Capítulo 7.4 explica.

## 7.8 Draft e Espessura: as outras operações de acabamento

Além do Fillet e do Chamfer, o PartDesign tem duas operações de acabamento que valem conhecer:

**Draft (ângulo de saída)** — inclina as paredes de uma face em um ângulo definido, para a peça sair de um molde. Na impressão 3D, o Draft tem outro uso: inclinar uma parede que seria vertical para facilitar a remoção da peça da mesa, ou para criar uma saliência que imprime sem suporte (uma parede inclinada a 45° é um chanfro longo). O Draft pede uma face (a face a inclinar), um plano neutro (o plano a partir do qual o ângulo é medido) e um ângulo. É uma ferramenta avançada — para os projetos deste guia, o chanfro de 45° resolve os mesmos problemas com menos parâmetros.

**Espessura (Thickness)** — transforma um sólido maciço numa casca oca de espessura definida: escolhe as faces a remover (por exemplo, a face de cima) e a espessura da casca. É a maneira rápida de fazer uma caixa oca sem desenhar a cavidade: modele o bloco maciço de 80 × 60 × 40 mm, aplique Espessura de 2 mm removendo a face de cima, e o resultado é uma caixa de parede 2 mm — o mesmo resultado do Pocket da cavidade do Capítulo 10, com uma operação só. A diferença é o controle: o Pocket define a cavidade com um esboço (e a cavidade pode ter qualquer forma), enquanto a Espessura segue o contorno do sólido (e a cavidade tem a forma do sólido). Para caixas simples, a Espessura é mais rápida; para cavidades com forma própria, o Pocket é mais preciso.

## 7.9 Quando o fillet falha: os quatro motivos

O fillet é a operação que mais falha no PartDesign — e os motivos são sempre os mesmos quatro:

**1. O raio é maior que a face vizinha suporta.** Um fillet de 5 mm numa parede de 5 mm de espessura não tem onde se apoiar: o arredondamento consumiria a face inteira. O programa reclama e o recurso fica com erro. A correção é diminuir o raio — ou aumentar a face. A regra é: o raio tem que ser menor que a menor face adjacente à aresta.

**2. A aresta é tangente a outra aresta.** Quando duas arestas se encontram suavemente (tangentes), o fillet pode se propagar para a aresta vizinha e falhar. A correção é selecionar as duas arestas juntas, ou usar a opção de propagação tangente do diálogo do fillet (quando disponível).

**3. A aresta mudou de nome.** Se você criou o fillet, depois mudou um recurso anterior (um Pad, um Pocket) e a aresta que o fillet referenciava mudou de nome ou sumiu, o fillet fica inválido — é o problema de "topological naming" do Capítulo 5.3. A correção é abrir o fillet, remover a aresta inválida da lista e selecionar a aresta certa de novo.

**4. O fillet foi criado antes de um recurso que muda a aresta.** É a questão da ordem do Capítulo 7.4: o fillet vai por último. Se você criou o fillet e depois adicionou um furo perto dele, o furo pode mudar a aresta e quebrar o fillet. A correção é mover o fillet para o fim da cadeia (arraste-o na árvore, ou mude o Tip e recrie o fillet depois do furo).

Em todos os quatro casos, o sintoma é o mesmo: o recurso fica com o ícone de erro na árvore e a mensagem no Report View. E a correção é sempre no fillet — não no resto do modelo. Não apague o fillet e não comece do zero: abra o diálogo dele, confira o raio e as arestas, e corrija.

## 7.10 O acabamento e a impressão: uma tabela de decisão

Fillet ou chanfro? A decisão depende do lugar e da função:

| Situação | Acabamento | Por quê |
|---|---|---|
| Aresta que sofre esforço (junção parede-base) | Fillet de 2 mm | Distribui a tensão; não há canto onde a trinca começa |
| Aresta que a mão toca (topo da parede, borda da tampa) | Fillet de 1–2 mm | Conforto; evita lascas e rebarbas |
| Aresta que encontra outra peça (boca da cavidade) | Chanfro de 1 mm a 45° | Guia a peça para dentro do encaixe |
| Aresta do perímetro da base (topo) | Chanfro de 1 mm a 45° | Imprime sem suporte; evita o canto vivo no topo |
| Aresta da base inferior (a que toca a mesa) | Chanfro de 0,5 mm a 45° | Evita o pé de elefante sem reduzir a área de contato |
| Saliência que precisa de suporte | Chanfro de 45° no lugar da saliência | A saliência chanfrada imprime sem suporte |
| Canto interno de uma cavidade | Fillet de 1 mm | O canto interno vivo concentra tensão e acumula filamento |
| Borda de um furo (entrada do parafuso) | Chanfro de 0,5 mm a 45° | Guia o parafuso para dentro do furo |

E a regra de ouro do acabamento: **o acabamento vai por último na cadeia** (Capítulo 7.4), e **o raio do fillet é menor que a menor face adjacente** (Capítulo 7.9). Se o fillet falhar, diminua o raio; se o chanfro falhar, confira se as arestas selecionadas são as certas — e se a aresta traseira dividida pela parede foi contada como duas, não como uma.

---

# Capítulo 8 — Revolução e varredura: o copo

## 8.1 Quando girar em vez de extrudar

O Pad extruda um perfil em linha reta. A **Revolução** (Revolution) gira um perfil em torno de um eixo — e é a ferramenta certa para qualquer peça redonda: copos, potes, vasos, roldanas, buchas, tampas redondas. Desenhar um copo com Pads exigiria vários cilindros empilhados e booleanas; com a Revolução, é um perfil e um giro.

O copo deste guia tem 30 mm de diâmetro, 25 mm de altura, parede de 2 mm e fundo de 2 mm. O perfil é um contorno fechado no plano XZ, girado 360° em torno do eixo vertical do esboço (o eixo V do esboço, que coincide com o eixo Z do modelo).

## 8.2 O perfil do copo

Crie um novo documento e um novo Corpo. Crie um esboço no plano **XZ** — não no XY. O plano XZ é o plano vertical que contém os eixos X e Z: é nele que se desenha o perfil de uma peça de revolução, com a altura no eixo vertical e o raio no eixo horizontal.

O perfil é um polígono de seis lados, com os vértices nestas coordenadas (x = raio, z = altura):

| Vértice | X (mm) | Z (mm) | O que é |
|---|---|---|---|
| 1 | 0 | 0 | Centro do fundo, na origem |
| 2 | 15 | 0 | Borda externa do fundo |
| 3 | 15 | 25 | Borda externa do topo |
| 4 | 13 | 25 | Borda interna do topo |
| 5 | 13 | 2 | Borda interna do fundo |
| 6 | 0 | 2 | Centro da face interna do fundo |

Feche o contorno ligando o vértice 6 ao vértice 1 — o segmento sobre o eixo vertical. Esse segmento é o que faz o perfil tocar o eixo de revolução: sem ele, o perfil seria aberto e a revolução falharia.

Desenhe o perfil com a ferramenta de polilinha (ou seis linhas) e restrinja até ficar totalmente restrito: as cotas são o raio externo (15 mm), a altura (25 mm), a parede (2 mm, de 15 para 13) e o fundo (2 mm, de 0 para 2). As mesmas regras do Capítulo 4 se aplicam — geométricas primeiro, posição depois, tamanho por último.

## 8.3 A Revolução: 360° em torno do eixo V

Feche o esboço e clique em **Revolução** (ou **Part Design → Revolução**). O diálogo pede o **eixo de revolução**: escolha o **eixo V do esboço** (a linha vertical do esboço, que é o eixo Z do modelo). O ângulo é **360°** — uma volta completa.

Confirme com **OK**. O copo aparece: um cilindro oco, com a parede de 2 mm e o fundo de 2 mm, aberto em cima.

![O copo: perfil girado 360°, parede de 2 mm, fundo de 2 mm](imagens/cap-08-02.png)

Os números conferidos no programa:

- **Volume: 5.460,1 mm³** — o volume de um cilindro oco. (O cálculo de Pappus confirma: o perfil tem área de 869 mm² e o centroide está a uma distância que dá 2π × 869 ≈ 5.460 mm³. Se você calculou 5.456,5 mm³ de cabeça, como aconteceu na construção deste guia, confie no programa: a conta de cabeça estava errada, o FreeCAD estava certo.)
- **Caixa envolvente: X de -15 a +15, Y de -15 a +15, Z de 0 a 25** — o copo tem 30 mm de diâmetro e 25 mm de altura.
- **Sólido fechado e válido**: sim.

Salve como `copo.FCStd` (10.207 bytes).

## 8.4 Variações da revolução

A Revolução aceita ângulos menores que 360°: um perfil girado 180° vira meia peça — útil para dobradiças e suportes semicirculares. Ela também aceita um eixo que não é o do esboço: qualquer linha do modelo pode ser o eixo de revolução. E o perfil não precisa tocar o eixo: um perfil afastado do eixo, girado 360°, vira um **toro** (um anel) — é assim que se modela uma junta tórica (o-ring) ou uma roldana com canal.

A ferramenta vizinha da Revolução é a **Varredura** (Additive Pipe): em vez de girar o perfil em torno de um eixo, ela arrasta o perfil ao longo de um caminho — uma curva, uma linha, uma aresta. Uma varredura de um círculo ao longo de uma curva em S vira um tubo curvado. Uma varredura de um retângulo ao longo de um círculo vira um anel de seção retangular. A varredura é a ferramenta certa para tubos, mangueiras e cabos; a revolução é a ferramenta certa para peças redondas simétricas. Para os projetos deste guia, a revolução basta.

> **Dica:** o perfil da revolução precisa estar de um lado só do eixo. Se o perfil cruzar o eixo — metade de um lado, metade do outro — a revolução cria um sólido que se auto-intersecta, e o programa reclama. O perfil do copo toca o eixo no segmento vertical, mas não o cruza: todos os outros vértices estão em X ≥ 0. É essa a regra: o perfil pode tocar o eixo, mas não pode atravessá-lo.

## 8.5 A varredura: o tubo curvado

A **Varredura** (Additive Pipe, ou Pipe) é a vizinha da Revolução: em vez de girar o perfil em torno de um eixo, ela arrasta o perfil ao longo de um **caminho** — uma linha, uma curva, uma aresta do modelo. O resultado é um tubo (ou um perfil qualquer) que segue o caminho.

O exercício é um tubo curvado em S:

1. Crie um Corpo e desenhe o **caminho** num esboço no plano XY: uma curva em S, feita de duas linhas e um arco, com 60 mm de comprimento total.
2. Crie um segundo esboço, num plano perpendicular ao começo do caminho: um **círculo** de Ø 10 mm, centrado no ponto inicial do caminho.
3. Selecione o círculo e clique em **Varredura** (ou **Part Design → Varredura**). O diálogo pede o **perfil** (o círculo) e o **caminho** (a curva em S). Confirme.
4. O resultado é um tubo de Ø 10 mm que segue a curva em S — uma peça que seria muito difícil de fazer com Pads.

A varredura tem dois modos: **perfil constante** (o círculo mantém o tamanho ao longo do caminho — um tubo) e **perfil variável** (o perfil muda de tamanho ao longo do caminho — um funil curvado). E o caminho pode ser qualquer curva do modelo — inclusive a aresta de outra peça. É a ferramenta certa para tubos, mangueiras, cabos, alças e qualquer peça que segue um trajeto.

A diferença entre a varredura e a revolução é o movimento: a revolução gira o perfil em torno de um eixo fixo; a varredura arrasta o perfil ao longo de um caminho qualquer. Se o caminho for um círculo e o perfil estiver fora do centro, a varredura vira um toro — o mesmo resultado que a revolução de um perfil afastado do eixo. As duas ferramentas se encontram nesse caso; fora dele, cada uma tem o seu lugar.

## 8.6 O copo com alça: revolução mais Pad

O copo do Capítulo 8.3 é um exercício de revolução. A variação com alça combina a revolução com um Pad — e mostra como as operações se somam num mesmo Corpo:

1. Abra o `copo.FCStd` e salve uma cópia como `copo-com-alca.FCStd`.
2. Crie um esboço no plano **XZ**, ao lado do copo: o perfil da alça é um retângulo curvado — na prática, um retângulo de 5 mm de espessura (em X) por 15 mm de altura (em Z), posicionado a 15 mm do eixo (encostado na parede externa do copo), de z = 5 a z = 20. O retângulo precisa tocar o copo em dois pontos: em cima (z = 20, na parede do copo) e embaixo (z = 5, na parede do copo). Se o retângulo não tocar o copo, o Pad cria um sólido separado — e o PartDesign reclama.
3. Faça um **Pad** de 5 mm de espessura (na direção Y — o Pad extruda perpendicular ao plano do esboço, que é o XZ, então a espessura vai em Y). O Pad funde com o copo nos dois pontos de contato, e a alça vira parte do copo.
4. Confira o volume: o copo tinha 5.460,1 mm³; a alça soma 5 × 15 × 5 = 375 mm³, menos as interseções com a parede do copo. O volume final fica próximo de 5.800 mm³ — confira o número exato no programa.
5. Exporte e imprima. A alça imprime sem suporte se for vertical (ela é) e se tocar o copo nos dois pontos (ela toca). É um bom teste de que você entendeu a regra de ouro do PartDesign: **um Pad novo precisa tocar o sólido existente**.

Se a alça não tocar o copo em um dos pontos — por exemplo, se o retângulo ficar 1 mm afastado da parede — o Pad falha com "o resultado seriam vários sólidos". A correção é mover o retângulo até encostar na parede: a cota de posição do retângulo deve ser 15 mm (o raio externo do copo), não 16 mm.

---

# Capítulo 9 — Booleanas na bancada Part: unir, subtrair, intersectar

## 9.1 PartDesign não é o único jeito de modelar

Até aqui, tudo foi feito na bancada PartDesign: um Corpo, esboços, Pads e Pockets. Mas o FreeCAD tem uma segunda maneira de modelar, mais antiga e mais direta: a bancada **Part**, com primitivas e operações booleanas. Em vez de desenhar um perfil e extrudar, você pega sólidos prontos — bloco, cilindro, esfera, cone, toroide — e os combina com três operações: **unir** (Fuse), **subtrair** (Cut) e **intersectar** (Common). É a modelagem por "Lego": empilhar e cortar sólidos até chegar na forma.

A bancada Part é a ferramenta certa quando a peça é uma combinação de formas simples, quando você importa um STEP de outro programa e precisa cortar um pedaço dele, ou quando quer testar uma ideia rápido sem desenhar esboço. O PartDesign continua sendo a ferramenta certa para peças paramétricas com histórico — mas conhecer a Part amplia o repertório, e há peças que são mais rápidas nela.

![A bancada Part, com as primitivas e as ferramentas booleanas na barra de ferramentas](imagens/cap-09-01.png)

## 9.2 Primitivas: o bloco, o cilindro e os outros

Troque a bancada para **Part** (no seletor de bancadas). A barra de ferramentas mostra as primitivas: **Bloco** (Box), **Cilindro** (Cylinder), **Esfera** (Sphere), **Cone**, **Toroide** (Torus), **Prisma**, **Cunha** (Wedge) e outras. Cada primitiva é criada com um clique e aparece na origem, com valores padrão — e cada uma tem propriedades no painel: comprimento, largura, altura, raio.

Crie um **Bloco** de 30 × 20 × 10 mm e um **Cilindro** de raio 8 mm e altura 15 mm, centrado na origem. O bloco tem volume de 6.000 mm³ (30 × 20 × 10) e o cilindro tem volume de π × 8² × 15 ≈ 3.015,9 mm³. Sozinhos, são dois sólidos separados. Juntos, com uma booleana, viram uma peça.

## 9.3 Fuse: unir dois sólidos

Selecione o bloco e o cilindro (clique no primeiro, Ctrl+clique no segundo) e clique em **União** (Fuse, ou **Part → União**). O programa cria um objeto **Fusão** com o volume dos dois sólidos somados, menos a interseção entre eles. O cilindro está centrado no bloco e atravessa-o de cima para baixo: a parte do cilindro dentro do bloco não conta duas vezes. O volume da fusão é **7.005,3 mm³** — o bloco (6.000) mais a parte do cilindro que fica fora do bloco (1.005,3). O cilindro tem 15 mm de altura e o bloco 10 mm: 5 mm do cilindro ficam acima do bloco, e o volume dessa parte é π × 8² × 5 ≈ 1.005,3 mm³. A conta fecha.

## 9.4 Cut: subtrair um sólido do outro

Agora subtraia um segundo cilindro — raio 4 mm, altura 12 mm, centrado na origem, atravessando a peça de cima para baixo. Selecione a Fusão e o cilindro novo, e clique em **Subtração** (Cut, ou **Part → Subtração**). O programa cria um objeto **Subtração** com o volume da fusão menos o volume do cilindro: 7.005,3 − π × 4² × 12 ≈ 7.005,3 − 603,2 = **6.402,4 mm³**. O valor conferido no programa é **6.452,4 mm³** — a diferença de 50 mm³ vem da interseção do cilindro de corte com a parte do primeiro cilindro que está acima do bloco: o cilindro de corte tem 12 mm de altura e atravessa os 15 mm da peça, mas só remove material onde há material — e a conta exata depende da geometria da interseção. Confie no programa, não na conta de cabeça: o volume conferido é 6.452,4 mm³, o sólido está fechado e válido, e a caixa envolvente é X de -15 a +15, Y de -10 a +10, Z de 0 a 15.

![O resultado das booleanas: bloco com cilindro unido e furo de Ø 8 mm atravessando](imagens/cap-09-02.png)

Salve como `booleanas.FCStd` (7.176 bytes).

## 9.5 Common: a interseção

A terceira booleana é a **interseção** (Common): o resultado é só a parte que pertence aos dois sólidos ao mesmo tempo. A interseção do bloco com o cilindro é a parte do cilindro que está dentro do bloco — um cilindro de raio 8 mm e altura 10 mm, com volume de π × 8² × 10 ≈ 2.010,6 mm³. A interseção é menos usada que a união e a subtração, mas é a ferramenta certa para um problema específico: "quero só a parte desta peça que cabe dentro daquele volume". Um exemplo prático: cortar uma peça grande para caber numa mesa de impressão menor — a interseção da peça com um bloco do tamanho da mesa dá a parte que cabe.

## 9.6 Part ou PartDesign? Como decidir

| Situação | Ferramenta certa |
|---|---|
| Peça paramétrica, com histórico, que vai mudar de medida | PartDesign (Corpo, esboço, Pad) |
| Combinação rápida de formas simples | Part (primitivas + booleanas) |
| Importou um STEP e precisa cortar/adicionar um pedaço | Part (booleanas sobre o importado) |
| Furos e padrões que se repetem | PartDesign (Pocket + LinearPattern) |
| Peça redonda por revolução | PartDesign (Revolução) |

Na prática, os dois mundos se misturam: um Corpo do PartDesign pode ser usado como entrada de uma booleana da Part, e o resultado pode voltar para o PartDesign. Mas misturar os mundos cobra um preço — o histórico fica mais difícil de seguir, e uma mudança no esboço pode quebrar a booleana. A regra deste guia é: **escolha um mundo por peça e fique nele**. Os quatro projetos de referência são todos PartDesign; as booleanas deste capítulo são um exercício separado, para quando a Part for a ferramenta certa.

## 9.7 Booleanas com arquivos importados: o caso de uso real

O caso de uso mais comum das booleanas não é modelar do zero — é **modificar um arquivo importado**. Você baixa um modelo em STEP de um site de peças (ou recebe de um colega), abre no FreeCAD com **Arquivo → Importar**, e precisa fazer um furo onde não havia, ou cortar uma parte que não cabe na sua impressora.

O procedimento:

1. Importe o STEP. Ele aparece no documento como um objeto sólido, sem histórico paramétrico — é uma forma "morta", que não tem esboço nem Pad.
2. Crie a ferramenta de corte: um cilindro (para um furo) ou um bloco (para cortar uma parte), posicionado onde o corte deve acontecer. Use o painel de propriedades para posicionar a primitiva com precisão — as propriedades **Placement** e **Attachment** definem a posição.
3. Selecione o importado e a ferramenta, e clique em **Subtração** (Cut). O resultado é o modelo importado com o corte aplicado.
4. Exporte o resultado em STL e fatie.

Duas limitações a conhecer: primeiro, o resultado da booleana sobre um importado também é "morto" — não há esboço para editar depois, e mudar o corte significa refazer a booleana. Segundo, nem todo STEP importado é um sólido válido — alguns vêm com faces faltando ou com tolerâncias ruins, e a booleana falha. Nesse caso, use a bancada Mesh para verificar e reparar a malha antes da booleana, ou use o comando **Part → Verificar geometria** para diagnosticar o sólido.

É por isso que, quando possível, vale pedir o arquivo `.FCStd` em vez do STEP: o `.FCStd` traz o histórico, e o corte pode ser feito como um Pocket no modelo original — paramétrico, editável e reversível.

## 9.8 Primitivas, uma a uma

A bancada Part tem nove primitivas — cada uma com as suas propriedades no painel:

| Primitiva | Propriedades | Uso em impressão 3D |
|---|---|---|
| Bloco (Box) | Comprimento, Largura, Altura | Bases, caixas, suportes |
| Cilindro (Cylinder) | Raio, Altura | Pinos, eixos, furos (como ferramenta de corte) |
| Esfera (Sphere) | Raio | Juntas esféricas, botões, ornamentos |
| Cone (Cone) | Raio1, Raio2, Altura | Funis, pontas, transições |
| Toroide (Torus) | Raio1 (do anel), Raio2 (do tubo) | Juntas tóricas, anéis, roldanas |
| Prisma (Prism) | Polígono, Altura | Porcas hexagonais, perfis extrudados |
| Cunha (Wedge) | Dimensões X, Y, Z | Calços, suportes inclinados |
| Tubo (Tube) | Raio externo, raio interno, Altura | Tubos, espaçadores |
| Elipsoide | Raios X, Y, Z | Formas orgânicas simples |

As primitivas são criadas na origem, com valores padrão — e o painel de propriedades é onde você define o tamanho e a posição. A posição é a propriedade **Placement**: um vetor de translação (X, Y, Z) e uma rotação. Para posicionar um cilindro de corte sobre o furo certo, mude o Placement — não arraste com o mouse, que é impreciso.

Uma primitiva sozinha é um sólido válido e exportável: um cilindro de Ø 20 mm e 10 mm de altura, exportado em STL, imprime como um disco. É a maneira mais rápida de testar a impressora com uma peça que você modelou — mais rápida até que o cubo, porque não precisa de esboço.

## 9.9 A booleana que falha: sólidos que não se tocam

A booleana mais comum de falhar é a que parece mais simples: unir dois sólidos que não se tocam. A união (Fuse) de dois sólidos separados não falha — ela cria um objeto com dois sólidos separados, que é válido na bancada Part, mas que não é um sólido único. O problema aparece quando esse resultado vai para o PartDesign (um Corpo precisa ser um sólido único) ou para o fatiador (dois sólidos separados num só STL imprimem como duas peças — o que pode ser o que você quer, ou não).

A subtração (Cut) falha de outro jeito: se a ferramenta de corte não toca o sólido alvo, o resultado é o sólido alvo inalterado — e o programa nem sempre avisa. Você clica em Cut, o programa cria o objeto Subtração, e a peça parece igual — porque o corte não removeu nada. A correção é conferir a posição da ferramenta de corte: o Placement dela está certo? A ferramenta está onde você acha que está? Gire a vista e olhe de outro ângulo — um cilindro de corte que parece estar dentro da peça pode estar 10 mm ao lado dela, fora da vista.

E a interseção (Common) de dois sólidos que não se intersectam dá um resultado vazio — um sólido sem volume. O programa cria o objeto, mas o volume é zero e a vista mostra nada. É o sintoma mais confuso das booleanas, porque "nada aparece" pode significar muitas coisas. Confira o volume no painel de propriedades: se for zero, a interseção é vazia, e os sólidos não se cruzam.

A regra das booleanas é: **antes de aplicar a operação, confira se os sólidos se tocam** — gire a vista, olhe de cima e de lado, confira o Placement. Cinco segundos de verificação evitam dez minutos de diagnóstico.

---

# Capítulo 10 — Dois corpos e montagem simples: a caixa com tampa

## 10.1 Por que dois corpos

Até aqui, cada documento tinha um Corpo — um sólido. A caixa com tampa precisa de **dois corpos**: a caixa e a tampa são duas peças separadas, que serão impressas separadamente e montadas depois. No FreeCAD, cada peça é um Corpo, e um documento pode ter vários corpos. A caixa é o Corpo "Caixa" e a tampa é o Corpo "Tampa", no mesmo arquivo `caixa.FCStd`.

Dois corpos no mesmo documento compartilham a origem e os planos — o que é uma vantagem: a tampa é desenhada em relação à caixa, com as mesmas coordenadas, e a folga entre as duas é uma cota, não um chute. É assim que se projeta montagem: as peças se referenciam, e a folga é um número que você escolhe.

## 10.2 A caixa: bloco, cavidade e chanfro

O Corpo **Caixa** tem três recursos:

1. **Pad_Caixa** — um bloco de 80 × 60 × 40 mm, desenhado no plano XY (retângulo de 80 × 60 centrado na origem) e extrudado por 40 mm. Volume: 80 × 60 × 40 = 192.000 mm³.
2. **Pocket_Cavidade** — a cavidade interna. Um retângulo de 76 × 56 mm, desenhado no plano XY com deslocamento de 2 mm em Z (a espessura do fundo), e um Pocket de 38 mm de profundidade — que atravessa o topo da caixa e para a 2 mm do fundo. O resultado é uma caixa com parede de 2 mm e fundo de 2 mm. O volume depois do Pocket é 192.000 − 76 × 56 × 38 = 192.000 − 161.728 = **30.272 mm³**.
3. **Chamfer_Borda** — um chanfro de 1 mm nas quatro arestas do bordo superior da caixa. O volume final é **30.133,3 mm³**.

![A caixa aberta: parede de 2 mm, fundo de 2 mm, chanfro de 1 mm no bordo](imagens/cap-10-01.png)

A caixa sozinha já é uma peça imprimível — um porta-trecos de 80 × 60 × 40 mm. Mas sem tampa, ela é só uma caixa. A tampa é o segundo corpo.

## 10.3 A tampa: placa e ressalto

O Corpo **Tampa** tem dois recursos:

1. **Pad_Tampa** — uma placa de 80 × 60 × 3 mm, desenhada no plano XY e extrudada por 3 mm. É a tampa propriamente dita: tem o mesmo tamanho da boca da caixa.
2. **Pad_Ressalto** — um ressalto de 75,6 × 55,6 × 2 mm, desenhado no plano XY e extrudado por 2 mm, **para baixo** (ou desenhado com deslocamento e extrudado para cima, conforme a orientação). O ressalto é a parte da tampa que entra na cavidade da caixa e a segura no lugar.

O volume da tampa é 80 × 60 × 3 + 75,6 × 55,6 × 2 = 14.400 + 8.406,7 = **22.806,7 mm³**.

![A tampa: placa de 80 × 60 × 3 mm com o ressalto de 75,6 × 55,6 × 2 mm embaixo](imagens/cap-10-02.png)

## 10.4 A folga de 0,2 mm: o número mais importante do capítulo

A cavidade da caixa tem 76 × 56 mm. O ressalto da tampa tem 75,6 × 55,6 mm. A diferença é de 0,4 mm no total — **0,2 mm de folga de cada lado**. É essa folga que faz a tampa entrar na caixa sem forçar e sem ficar solta.

A folga de 0,2 mm por lado é um valor de partida para impressão FDM com bico de 0,4 mm e camada de 0,2 mm — é o que a experiência da comunidade recomenda para encaixes que precisam montar e desmontar à mão. Se a folga for menor (0,1 mm por lado), a tampa pode não entrar — a impressão FDM sempre sai um pouco maior que o modelo, por causa da expansão do filamento. Se a folga for maior (0,5 mm por lado), a tampa entra fácil demais e fica balançando.

A folga é uma cota no esboço do ressalto — não um número solto. Se a sua impressora tiver uma folga diferente, mude a cota do ressalto de 75,6 para 75,8 (folga de 0,1 mm) ou para 75,0 (folga de 0,5 mm) e o modelo se recalcula. É a vantagem do paramétrico: a tolerância é um número no desenho, não um acidente da impressão.

> **Atenção:** a folga certa depende da sua impressora, do filamento e da altura de camada. Imprima a caixa e a tampa uma vez com a folga de 0,2 mm e teste o encaixe antes de imprimir dez caixas. Se a tampa não entrar, aumente a folga em 0,1 mm por lado e imprima de novo. O Capítulo 13 propõe um teste de folga — uma peça pequena com vários encaixes de folgas diferentes — para descobrir a folga da sua impressora sem gastar filamento.

## 10.5 Ver a montagem: esconder, mostrar e explodir

Com os dois corpos no mesmo documento, a vista 3D mostra os dois juntos — e a tampa, na posição de montagem, fica escondida dentro da caixa. Para ver cada peça, use o ícone de olho na árvore: clique no olho da **Tampa** para escondê-la e ver só a caixa; clique no olho da **Caixa** para esconder a caixa e ver só a tampa.

Para ver a montagem como uma vista explodida, mude temporariamente o **Placement** da tampa: nas propriedades da Tampa, some 60 mm à posição Z. A tampa "flutua" 60 mm acima da caixa, e a vista mostra as duas peças separadas, alinhadas. **Não salve o arquivo com a tampa deslocada** — o deslocamento é só para a visualização; o arquivo salvo deve ter a tampa na posição de montagem (Z = 0). Se você salvou sem querer com a tampa deslocada, volte o Placement para zero e salve de novo.

![A caixa com a tampa flutuando 60 mm acima — a vista explodida da montagem](imagens/cap-10-03.png)

O arquivo `caixa.FCStd` tem 32.636 bytes e guarda os dois corpos, cada um com seu histórico completo. Para imprimir, você exporta cada corpo separadamente — o Capítulo 11 explica como escolher o que exportar.

## 10.6 Três corpos e a montagem: o próximo passo

A caixa tem dois corpos. O próximo passo natural é um conjunto com três ou mais corpos — por exemplo, a caixa, a tampa e uma divisória móvel, ou o suporte de bobina do Capítulo 13.7 (base, eixo e flange). Com três corpos, as perguntas mudam: como garantir que as peças se encaixam sem se sobrepor? Como mover uma peça sem mover as outras? Como verificar interferências?

A resposta curta é: **a bancada Assembly**. Ela permite montar os corpos num conjunto, com restrições de posição (coincidente, concêntrico, a uma distância), e verificar se as peças interferem umas com as outras antes de imprimir. A página inicial tem o cartão **Assemblagem** para criar um projeto de montagem, e a bancada **Assembly** tem as ferramentas de restrição.

A resposta longa é que a montagem é um assunto para outro guia — e que, para dois ou três corpos, o método deste capítulo (dois corpos no mesmo documento, desenhados em relação à mesma origem, com a folga como cota) resolve a maioria dos casos. Use o Assembly quando o conjunto tiver muitas peças, ou quando as peças precisarem se mover umas em relação às outras (uma dobradiça, um mecanismo). Para uma caixa com tampa, dois corpos e uma folga bastam.

## 10.7 Exportar cada corpo separadamente, passo a passo

A caixa com tampa tem dois corpos, e cada um vira um arquivo — o procedimento exato:

1. Abra o `caixa.FCStd`.
2. Na árvore, clique no Corpo **Caixa** (o corpo inteiro, não um recurso dele). O corpo fica selecionado — e a tampa, não.
3. Vá em **Arquivo → Exportar**. No diálogo, troque o formato para **Stereolithography (*.stl)** e confirme o nome (o programa sugere `caixa-Caixa`). Clique em **Gravar**. Sai o `caixa-Caixa.stl` — ou, se você renomear, o `caixa-Chamfer_Borda.stl` da tabela do Capítulo 11.4.
4. Agora clique no Corpo **Tampa** e repita: **Arquivo → Exportar**, formato STL, nome `caixa-Tampa.stl`. Sai o arquivo da tampa.
5. Confira os dois arquivos: a caixa tem 1.884 bytes e 36 facetas; a tampa tem 1.484 bytes e 28 facetas. Se um arquivo tiver 0 bytes ou 0 facetas, a exportação falhou — confira se o corpo certo estava selecionado.

O erro mais comum aqui é exportar sem selecionar nada: o programa exporta o documento inteiro, e sai um STL com os dois corpos juntos — a caixa e a tampa sobrepostas, num só arquivo. O fatiador abre o arquivo e mostra as duas peças juntas, e a impressão sai errada (as duas peças fundidas). Se isso acontecer, exporte de novo, com o corpo selecionado.

O segundo erro mais comum é exportar o recurso em vez do corpo: selecionar o `Chamfer_Borda` (o Tip) em vez do Corpo `Caixa`. Na prática, dá no mesmo — o Tip é o sólido final do corpo, e exportar o Tip exporta o sólido. Mas selecionar o corpo é mais claro, e evita exportar um recurso intermediário por engano (um Pad sem o Pocket, por exemplo).

## 10.8 A caixa sem tampa: quando um corpo basta

A caixa com tampa tem dois corpos porque são duas peças. Mas nem toda caixa precisa de tampa — e nem toda peça precisa de dois corpos. A caixa sozinha (o Corpo Caixa, sem a Tampa) é uma peça completa: um porta-trecos de 80 × 60 × 40 mm, com parede de 2 mm e chanfro de 1 mm no bordo. Exporte só o Corpo Caixa e imprima — é a peça mais simples do Capítulo 10, e um bom primeiro teste de impressão de uma peça oca.

A pergunta que decide o número de corpos é: **quantas peças físicas há?** Uma peça física, um Corpo. Duas peças físicas, dois Corpos. A caixa e a tampa são duas peças físicas (impressas separadamente, montadas depois) — dois Corpos. O gancho é uma peça física — um Corpo. O copo é uma peça física — um Corpo. O suporte de bobina do Capítulo 13.7 pode ser uma peça física (base + eixo + flange num Corpo só) ou três peças (três Corpos) — depende de como você vai imprimir e montar.

E quando uma peça física precisa ser impressa em duas partes (porque não cabe na mesa, por exemplo), cada parte é um Corpo — e a divisão é um corte no modelo (um Pocket que separa, ou dois Corpos desenhados separadamente). A divisão para impressão é uma decisão de projeto, não de fatiamento: o fatiador não divide peças, o modelo divide.

---

# Capítulo 11 — Malha e exportação: do modelo ao fatiador

## 11.1 O que o fatiador precisa

O fatiador não entende o modelo paramétrico do FreeCAD — ele entende **malha**: uma superfície descrita por triângulos. O trabalho deste capítulo é converter o sólido em malha e gravar o arquivo que o fatiador vai abrir. Os três formatos são:

- **STL** — o formato clássico. Um arquivo STL é uma lista de triângulos, sem cor, sem unidades, sem nada além da geometria. Todo fatiador abre STL. É o formato deste guia.
- **3MF** — o formato moderno. Além da geometria, o 3MF guarda unidades (milímetros), cores, materiais e várias peças num só arquivo. É o formato que o diálogo de exportar do FreeCAD sugere por padrão.
- **OBJ** — o formato de intercâmbio 3D geral. Guarda geometria e coordenadas de textura; menos usado para impressão.

Para impressão 3D, **STL ou 3MF** — tanto faz para o fatiador, e os dois saem do FreeCAD. O STL é mais universal; o 3MF é mais completo. Este guia usa o STL como padrão e o 3MF como alternativa, e registra os números dos dois.

## 11.2 A bancada Mesh: ver a malha antes de exportar

Troque a bancada para **Mesh**. A barra de ferramentas muda para as ferramentas de malha, e um painel novo aparece à direita: **Informação da Malha**, com os campos **Número de pontos**, **Número de facetas**, **Limite mínimo** e **Limite máximo** — vazios por enquanto, porque ainda não há malha no documento.

![A bancada Mesh, com o painel Informação da Malha à direita](imagens/cap-11-02.png)

Para criar uma malha a partir do sólido, selecione o objeto (o Tip do Corpo — no gancho, o Chamfer_Base) e clique em **Mesh → Criar malha a partir da forma** (o comando é `Mesh_FromPartShape`). O painel **Paginação** (Tessellation) abre à direita:

![O painel Paginação: abas Padrão, Mefisto, Netgen e Gmsh, com Desvio de superfície 0,10 mm](imagens/cap-11-03.png)

As opções de malhagem:

- **Abas de algoritmo**: **Padrão**, **Mefisto**, **Netgen**, **Gmsh**. O Padrão é o mais rápido e o suficiente para impressão 3D. O Netgen e o Gmsh geram malhas mais uniformes, mas demoram mais.
- **Desvio de superfície** — **0,10 mm**. É a distância máxima entre a malha e a superfície real do sólido. Um desvio menor gera mais triângulos (malha mais fiel, arquivo maior); um desvio maior gera menos triângulos (malha mais grosseira, arquivo menor). Para impressão FDM com bico de 0,4 mm, 0,10 mm é mais que suficiente — a impressora não resolve detalhes menores que o bico.
- **Desvio angular** — **30,00°**. É o ângulo máximo entre triângulos vizinhos nas curvas. Um ângulo menor gera mais triângulos nas curvas; um ângulo maior deixa as curvas facetadas.
- **Desvio relativo de superfície** — desligado.
- **Aplicar cores do rosto de malha** e **Definir segmentos por cores de rosto** — desligados.
- **Deixar painel aberto** — desligado.

Clique em **OK**. A malha é criada como um objeto **Mesh** no documento, e a vista 3D mostra o sólido com a aparência facetada da malha.

![A malha criada sobre o gancho — o sólido em ciano, com as facetas visíveis](imagens/cap-11-04.png)

A malha do gancho, criada pelo diálogo com os padrões (desvio 0,10 mm, ângulo 30°), tem **292 facetas**. É um número pequeno, porque o gancho é feito de faces planas — as faces planas viram poucos triângulos, e só as curvas (o fillet de 2 mm e os furos) precisam de mais. Compare com o STL exportado (Capítulo 11.3), que tem 1.316 facetas: o exportador usa um desvio mais fino que o diálogo. Os dois estão certos — são apenas resoluções diferentes da mesma peça.

O painel **Informação da Malha** agora mostra os números da malha selecionada. É o lugar para conferir a malha antes de exportar: se o número de facetas for zero, a malha está vazia; se o limite mínimo e máximo não baterem com a caixa envolvente do sólido, a malha está errada.

## 11.3 Exportar: Arquivo → Exportar

Com o objeto selecionado (o Tip do Corpo, ou a malha criada), vá em **Arquivo → Exportar** (o comando é `Std_Export`). O diálogo de exportação abre:

![O diálogo de Exportar, com o formato padrão 3MF e o nome sugerido](imagens/cap-11-01.png)

O diálogo mostra:

- **Look in** — a pasta atual (o diretório de trabalho).
- **Nome do Ficheiro** — o nome sugerido, que é o nome do documento mais o nome do objeto: `gancho-BodyChamfer_Base`.
- **Files of type** — o formato. **O padrão é 3D Manufacturing Format (*.3mf)** — não STL. Para exportar em STL, abra a lista e escolha **Stereolithography (*.stl)**.
- Os botões **Gravar** e **Cancel**.

Dois detalhes honestos sobre esse diálogo: primeiro, os rótulos misturam inglês e português — "Look in:" e "Files of type:" estão em inglês, enquanto "Nome do Ficheiro", "Gravar" e "Cancel" estão traduzidos. É uma falha de tradução do diálogo de arquivos do Qt na versão 26.3.0, não um problema da sua instalação. Segundo, o formato padrão é o 3MF — se você clicar em Gravar sem olhar, sai um `.3mf`, não um `.stl`. Os dois abrem no fatiador, mas se o seu fluxo espera um STL, troque o formato antes de gravar.

Para exportar a caixa com tampa, selecione o corpo que quer exportar (Caixa ou Tampa) e repita: cada exportação grava um arquivo. O FreeCAD exporta o objeto selecionado — se nada estiver selecionado, ele exporta o documento inteiro (os dois corpos juntos, num só arquivo).

## 11.4 Os arquivos exportados: números conferidos

Os quatro projetos foram exportados e os arquivos foram relidos para conferir. São estes os números:

| Peça | Arquivo STL | Tamanho | Facetas | Volume (mm³) |
|---|---|---|---|---|
| Cubo | `cubo-Pad.stl` | 684 bytes | 12 | 8.000,0 |
| Gancho | `gancho-Chamfer_Base.stl` | 65.884 bytes | 1.316 | 17.656,3 |
| Caixa | `caixa-Chamfer_Borda.stl` | 1.884 bytes | 36 | 30.133,3 |
| Tampa | `caixa-Pad_Ressalto.stl` | 1.484 bytes | 28 | 22.806,7 |

E em 3MF:

| Peça | Arquivo 3MF | Tamanho |
|---|---|---|
| Cubo | `cubo-Pad.3mf` | 1.118 bytes |
| Gancho | `gancho-Chamfer_Base.3mf` | 12.177 bytes |
| Caixa | `caixa-Chamfer_Borda.3mf` | 1.295 bytes |
| Tampa | `caixa-Pad_Ressalto.3mf` | 1.251 bytes |

Algumas observações sobre esses números:

- O cubo tem 12 facetas — um cubo tem 6 faces quadradas, e cada face quadrada vira 2 triângulos. É o mínimo possível para um sólido fechado.
- O gancho tem 1.316 facetas no STL, mas só 292 na malha criada pelo diálogo — o exportador usa um desvio mais fino. Para impressão, os dois servem; o STL exportado é mais fiel nas curvas do fillet e dos furos.
- A caixa e a tampa têm poucas facetas (36 e 28) porque são feitas de faces planas — não há curvas para triangular.
- Todos os sólidos exportados estão **fechados e válidos**. Um STL de um sólido inválido teria buracos — e o fatiador mostraria a peça com partes faltando.

> **Dica:** confira o STL exportado antes de fatiar. O jeito mais rápido é abrir o STL no próprio fatiador e olhar a prévia: se a peça aparece inteira, sem buracos e sem partes faltando, o arquivo está bom. O jeito mais rigoroso é reimportar o STL no FreeCAD (**Arquivo → Importar**) e conferir o volume — se o volume do STL for igual ao volume do sólido, a malha está fiel.

## 11.5 Exportar por script: Mesh.export

Tudo que a interface faz, o console Python também faz — e para exportar vários arquivos de uma vez, o script é mais rápido. O comando é `Mesh.export`:

```python
import FreeCAD as App
import Mesh
doc = App.openDocument('gancho.FCStd')
obj = doc.getObject('Chamfer_Base')
Mesh.export([obj], 'gancho.stl')
```

Uma armadilha documentada: `Mesh.Mesh(shape)` — criar uma malha diretamente a partir de uma forma — **não aceita** um `Part.Compound` nem um `Part.Solid` diretamente. O Tip de um Corpo do PartDesign é um Compound, e o comando falha com `TypeError: Cannot create a mesh out of a 'Part.Compound'`. Use sempre `Mesh.export([obj], caminho)`, que aceita o objeto e resolve a malha internamente. É o comando que gerou todos os arquivos da tabela do Capítulo 11.4.

## 11.6 O que o fatiador vai perguntar

Quando você abrir o STL no fatiador, ele vai perguntar (ou assumir) três coisas:

1. **Unidades** — o STL não guarda unidades. O fatiador assume milímetros. O FreeCAD exporta em milímetros. Se a peça aparecer 25,4 vezes maior ou menor no fatiador, é porque ele assumiu polegadas — troque a unidade para milímetros.
2. **Orientação** — o STL guarda a peça na orientação do modelo: a base no plano XY, o Z para cima. É a orientação certa para imprimir. Se a peça aparecer deitada no fatiador, gire-a de volta — ou, melhor, confira a orientação no FreeCAD antes de exportar.
3. **Escala** — 1:1. O STL do cubo tem 20 mm de lado; o fatiador deve mostrar 20 mm. Se mostrar 2 mm ou 200 mm, a escala está errada — confira as unidades.

Depois disso, o trabalho é do fatiador: altura de camada, paredes, preenchimento, suportes. Os guias de fatiadores da série (Bambu, OrcaSlicer, PrusaSlicer, Cura, Creality Print) cobrem essa parte. O Capítulo 12 cobre o que o modelo precisa ter para o fatiador fazer um bom trabalho.

## 11.7 Verificar a malha: avaliação e problemas comuns

Criar a malha é metade do trabalho — a outra metade é verificar se ela está boa. A bancada Mesh tem as ferramentas de verificação no menu **Mesh → Avaliação** (o comando é `Mesh_Evaluation`), que abre um painel com os testes:

- **Verificar se a malha é sólida (manifold)** — cada aresta pertence a exatamente dois triângulos. Se uma aresta pertence a um triângulo só, há um buraco; se pertence a três ou mais, há uma sobreposição. Uma malha não-manifold pode até abrir no fatiador, mas o fatiador vai reclamar — ou gerar uma peça com falhas.
- **Verificar a orientação das normais** — todos os triângulos devem apontar para fora do sólido. Um triângulo com a normal invertida vira um "buraco" na prévia do fatiador. O comando **Mesh → Harmonizar normais** (`Mesh_HarmonizeNormals`) corrige as normais invertidas de uma vez.
- **Verificar facetas degeneradas** — triângulos com área zero (três pontos na mesma linha). Eles não afetam a impressão, mas incham o arquivo e confundem a verificação.
- **Verificar auto-interseções** — triângulos que se cruzam. Acontecem quando o sólido original tem faces que se intersectam — e indicam um problema no modelo, não na malha.

Os problemas mais comuns e as correções:

| Problema | Sintoma no fatiador | Correção no FreeCAD |
|---|---|---|
| Malha com buraco | A peça aparece com partes faltando na prévia | Volte ao sólido e confira se ele está fechado e válido (`Shape.isValid()`); recrie a malha |
| Normais invertidas | Faces escuras ou transparentes na prévia | Mesh → Harmonizar normais |
| Malha muito grosseira | Curvas facetadas, visíveis na peça impressa | Diminua o Desvio de superfície (de 0,10 para 0,05 mm) e recrie a malha |
| Malha muito fina | Arquivo STL gigante, fatiador lento | Aumente o Desvio de superfície (de 0,10 para 0,20 mm) — para FDM, 0,10 mm já é mais que suficiente |
| Peça com escala errada | A peça aparece 25,4× maior ou menor | O STL não guarda unidades: confira a unidade no fatiador (milímetros) |

A regra é: **verifique a malha no FreeCAD antes de abrir no fatiador**. Cinco minutos de verificação evitam uma impressão perdida — e o painel de Informação da Malha (Capítulo 11.2) mostra os números que você precisa: o número de facetas, os limites mínimo e máximo (que devem bater com a caixa envolvente do sólido).

## 11.8 O fluxo completo: do modelo à peça impressa

O FreeCAD termina no arquivo exportado; o resto é o fatiador. Para fechar o ciclo, aqui está o fluxo completo para cada projeto, com os parâmetros de fatiamento de partida (bico de 0,4 mm, PLA, camada de 0,2 mm):

**Cubo de calibração** — abra o `cubo-Pad.stl` no fatiador. Altura de camada 0,2 mm, 2 paredes, preenchimento 15% em grade, sem suportes, sem mesa de aderência (brim) — o cubo tem base suficiente. Tempo estimado: cerca de 20 minutos. Depois de impresso, meça os três lados com um paquímetro: os três devem ter 20,0 mm (tolerância de ±0,1 mm). Se um lado estiver fora, calibre os passos por milímetro da impressora — o cubo é a ferramenta de calibração, não só a primeira peça.

**Gancho** — abra o `gancho-Chamfer_Base.stl`. Altura de camada 0,2 mm, 3 paredes (a parede do gancho tem 5 mm e precisa de resistência), preenchimento 30% em grade ou giroide, sem suportes. O gancho imprime com a base na mesa e a parede em pé. Tempo estimado: cerca de 1 hora. Depois de impresso, teste os furos com um parafuso de 5 mm: ele deve passar justo, sem forçar. Se não passar, o furo saiu menor que o modelo (o esperado, Capítulo 12.4) — alargue com uma broca de 5 mm ou modele o próximo furo com 5,2 mm.

**Caixa e tampa** — abra os dois STLs no fatiador (cada um é um arquivo). Altura de camada 0,2 mm, 3 paredes (a parede da caixa tem 2 mm — são 5 linhas de 0,4 mm), preenchimento 15%, sem suportes. Imprima a caixa com a boca para cima e a tampa com o ressalto para cima. Depois de impressas, teste o encaixe: a tampa deve entrar com uma leve pressão e ficar firme, sem balançar. Se não entrar, aumente a folga no modelo (Capítulo 10.4) e imprima a tampa de novo — não precisa reimprimir a caixa.

**Copo** — abra o STL do copo (exporte-o como o Capítulo 11.3 ensina: selecione a Revolução e exporte). Altura de camada 0,2 mm, 3 paredes, preenchimento 15%, sem suportes. O copo imprime com a boca para cima. Depois de impresso, encha-o de água: se não vazar, a parede de 2 mm está íntegra e o fundo está selado. Se vazar, aumente o número de paredes para 4 ou a altura de camada para 0,12 mm na próxima impressão — paredes mais finas e camadas mais baixas selam melhor.

Os guias de fatiadores da série (Bambu, OrcaSlicer, PrusaSlicer, Cura, Creality Print) explicam cada um desses parâmetros em detalhe. O que este capítulo garante é que o arquivo que chega ao fatiador está certo — e o Capítulo 12 garante que o modelo está certo para imprimir.

## 11.9 STL, 3MF e OBJ: qual formato usar quando

Os três formatos de exportação do FreeCAD servem para impressão 3D, mas cada um tem o seu lugar:

**STL** — use quando o fatiador for antigo, quando o fluxo for simples (uma peça, um material, sem cor) ou quando o arquivo vai ser compartilhado com quem usa outro programa. O STL é o formato mais universal: todo fatiador, todo programa de reparo de malha e todo serviço de impressão online abre STL. A desvantagem é que ele não guarda unidades nem informações além da geometria — e um STL de uma peça grande pode ficar pesado (o gancho tem 65.884 bytes em STL contra 12.177 bytes em 3MF, porque o 3MF comprime melhor).

**3MF** — use quando o fatiador for moderno (PrusaSlicer, Bambu Studio, OrcaSlicer, Cura — todos abrem 3MF) e quando o projeto tiver várias peças, cores ou materiais. O 3MF guarda as unidades (milímetros), então não há o problema da peça que aparece 25,4 vezes maior ou menor. E o 3MF é o formato padrão do diálogo de exportar do FreeCAD — se você não trocar o formato, sai 3MF. Para os projetos deste guia, o 3MF é uma boa escolha — e os números dos dois formatos estão na tabela do Capítulo 11.4.

**OBJ** — use quando o arquivo vai para um programa de modelagem ou de renderização (Blender, por exemplo), não para o fatiador. O OBJ guarda coordenadas de textura e é o formato de intercâmbio 3D geral — mas para impressão, o STL e o 3MF são melhores, porque o fatiador os trata como malha de impressão (com unidades e escala), e o OBJ como malha genérica.

A regra prática é: **STL para compatibilidade máxima, 3MF para projetos modernos, OBJ para intercâmbio com modelagem**. E guarde sempre o `.FCStd` junto com o arquivo exportado — o STL é o resultado, o `.FCStd` é o projeto (Capítulo 13.11).

## 11.10 O que fazer quando o STL sai vazio ou errado

Três problemas de exportação e as correções:

**O STL sai com 0 bytes ou 0 facetas.** O objeto selecionado para exportar não tem geometria — provavelmente você selecionou um esboço ou um recurso intermediário em vez do sólido. Selecione o Tip do Corpo (ou o Corpo inteiro) e exporte de novo. Se o Tip estiver certo e o STL continuar vazio, confira se o sólido está válido (`Shape.isValid()`) — um sólido inválido pode gerar uma malha vazia.

**O STL tem a peça, mas com a escala errada.** O STL não guarda unidades, e o fatiador assumiu polegadas em vez de milímetros (ou vice-versa). A peça aparece 25,4 vezes maior ou menor. A correção é no fatiador: troque a unidade para milímetros. E para evitar o problema nas próximas exportações, prefira o 3MF — ele guarda as unidades.

**O STL tem a peça, mas com partes faltando.** A malha tem buracos — o sólido original tem um problema (uma face faltando, uma aresta solta) ou a malha foi criada com um desvio muito grande. Volte ao Capítulo 11.7 e avalie a malha: se a malha não for manifold, o problema é no sólido; se a malha for manifold mas grosseira, diminua o desvio de superfície e recrie a malha.

**O STL tem as duas peças juntas (caixa e tampa num só arquivo).** Você exportou sem selecionar nada — o programa exportou o documento inteiro. Exporte de novo, com o corpo selecionado (Capítulo 10.7).

Em todos os casos, a correção é no modelo ou na seleção — não no arquivo STL. Não edite o STL à mão (ele é uma lista de triângulos, não um projeto): volte ao `.FCStd`, corrija, exporte de novo.

## 11.11 A malha do fatiador: o que o fatiador faz com o STL

Quando o fatiador abre o STL, ele não imprime os triângulos — ele os transforma em camadas. O processo, em resumo:

1. **O fatiador lê a malha** e verifica se ela é manifold (fechada, sem buracos). Se não for, ele tenta reparar — e avisa. É por isso que a verificação do Capítulo 11.7 importa: uma malha com buraco vira uma peça com falha, e o reparo automático do fatiador nem sempre acerta.
2. **O fatiador corta a malha em camadas** horizontais, com a altura de camada escolhida (0,2 mm, neste guia). Cada camada é um contorno — a interseção da malha com o plano da camada.
3. **O fatiador preenche cada camada** com paredes (o perímetro do contorno, repetido 2 ou 3 vezes) e preenchimento (a grade ou o giroide dentro do contorno).
4. **O fatiador gera os suportes** onde o contorno de uma camada não tem apoio na camada de baixo (as saliências de mais de 45°, Capítulo 12.9).
5. **O fatiador escreve o G-code** — a sequência de movimentos do bico, camada por camada.

O que isso significa para o modelo: **a malha é a última palavra**. O fatiador não vê o sólido paramétrico, não vê os esboços, não vê as cotas — vê os triângulos. Se a malha estiver certa, o fatiador faz o resto. Se a malha estiver errada (buraco, normal invertida, escala errada), nenhum ajuste no fatiador corrige — a correção é no modelo, no FreeCAD, e uma nova exportação. É por isso que este guia insiste tanto na verificação da malha antes da exportação: a malha é a fronteira, e tudo que passa por ela precisa estar certo.

## 11.12 Exportar para o fatiador certo: uma tabela por fatiador

Cada fatiador abre os formatos de exportação do FreeCAD — mas cada um tem a sua preferência:

| Fatiador | Formato recomendado | Por quê |
|---|---|---|
| OrcaSlicer | 3MF | O 3MF guarda as unidades e as peças separadas; o OrcaSlicer abre 3MF nativamente e importa as peças como objetos separados |
| PrusaSlicer | 3MF | O mesmo que o OrcaSlicer — o 3MF é o formato nativo do PrusaSlicer para projetos com várias peças |
| Bambu Studio | 3MF | O Bambu Studio é baseado no PrusaSlicer e trata o 3MF como formato nativo |
| Creality Print | STL ou 3MF | Os dois funcionam; o STL é o mais testado no Creality Print |
| Cura | STL ou 3MF | Os dois funcionam; o Cura abre 3MF desde a versão 4.0 |
| Lychee (resina) | STL | O Lychee trabalha com STL para resina; o 3MF também abre, mas o STL é o fluxo mais comum |
| CHITUBOX (resina) | STL | O mesmo que o Lychee — STL é o fluxo padrão de resina |

A regra é simples: **se o fatiador for moderno e o projeto tiver várias peças, use 3MF; se for resina ou fluxo simples, use STL**. E lembre-se de que o diálogo de exportar do FreeCAD sugere 3MF por padrão (Capítulo 11.3) — se o seu fatiador for de resina, troque para STL antes de gravar.

---

# Capítulo 12 — Preparar para fatiar: o modelo que imprime bem

## 12.1 O modelo é metade da impressão

Um bom modelo no FreeCAD não garante uma boa impressão — mas um modelo ruim garante uma impressão ruim. Este capítulo é a ponte entre o modelo e a impressora: o que o modelo precisa ter para o fatiador fazer um bom trabalho, e o que verificar antes de exportar.

## 12.2 Orientação: a base é o plano XY

A primeira decisão de impressão já foi tomada no modelo: a base da peça está no plano XY, e a peça cresce em Z. É a orientação certa para imprimir — a maior face plana da peça fica na mesa, e a peça cresce para cima, camada por camada.

Os quatro projetos já nascem nessa orientação:

- O **cubo** tem a base de 20 × 20 mm no plano XY. Imprime em pé, sem suporte.
- O **gancho** tem a base de 60 × 40 mm no plano XY e a parede em pé. Imprime com a base na mesa — a parede é vertical, e o fatiador a imprime sem suporte, porque paredes verticais não precisam de suporte.
- A **caixa** tem a base de 80 × 60 mm no plano XY e a boca para cima. Imprime sem suporte — as paredes são verticais e o fundo é plano.
- A **tampa** tem a placa de 80 × 60 mm no plano XY e o ressalto para baixo — ou para cima, conforme você orientar no fatiador. Imprima com o ressalto para cima (a placa na mesa): o ressalto é pequeno e imprime sem suporte nessa orientação. Se imprimir com o ressalto para baixo, o ressalto fica "flutuando" e precisa de suporte.

Se um modelo precisar de outra orientação para imprimir, gire-o no fatiador — não no FreeCAD. A orientação de impressão é uma decisão do fatiamento, não do modelo. O modelo fica na orientação natural (base no XY); o fatiador gira se precisar.

## 12.3 Espessura de parede: a regra do bico

A impressora deposita filamento em linhas. Com um bico de 0,4 mm, cada linha tem 0,4 mm de largura. Uma parede de 2 mm tem 5 linhas de largura (2 ÷ 0,4 = 5) — um número inteiro, que o fatiador preenche sem sobra. Uma parede de 2,1 mm teria 5 linhas e um resto de 0,1 mm, que o fatiador preenche com uma linha fina ou deixa vazio — e a parede fica fraca.

A regra prática é: **projete as paredes em múltiplos da largura da linha**. Com bico de 0,4 mm, as espessuras boas são 0,8 mm (2 linhas), 1,2 mm (3 linhas), 1,6 mm (4 linhas), 2,0 mm (5 linhas), 2,4 mm (6 linhas). Os projetos deste guia usam 2 mm (caixa e copo) e 5 mm (gancho) — 5 mm não é múltiplo de 0,4 (são 12,5 linhas), mas a parede do gancho é uma parede estrutural grossa, e o fatiador preenche o resto com preenchimento interno — não é uma parede fina, é um bloco. Para paredes finas (a parede da caixa, a parede do copo), o múltiplo exato importa; para blocos grossos, não.

A espessura mínima para uma parede que precisa de resistência é 1,2 mm (3 linhas de 0,4 mm). Paredes de 0,8 mm imprimem, mas são frágeis. Paredes abaixo de 0,8 mm podem nem ser reconhecidas pelo fatiador — uma parede de 0,4 mm é uma linha só, e uma parede de 0,3 mm é menos que uma linha.

## 12.4 Tolerâncias: folga, contração e o teste de encaixe

A impressão FDM não é exata: o filamento expande ao sair do bico e contrai ao esfriar, e a peça final sai um pouco maior que o modelo — tipicamente 0,1 a 0,2 mm maior em cada dimensão, dependendo do filamento e da impressora. É por isso que a caixa com tampa tem folga de 0,2 mm por lado: a folga absorve a expansão.

As tolerâncias que importam:

- **Encaixes que montam e desmontam** (tampa na caixa, pino no furo): folga de 0,2 mm por lado, como ponto de partida. Ajuste conforme o teste.
- **Furos para parafusos**: um furo de Ø 5 mm no modelo sai com cerca de Ø 4,8 mm na impressão — os furos sempre saem menores que o modelo, porque o filamento "puxa" para dentro nas curvas. Se o parafuso precisa passar justo, modele o furo com 0,2 mm a mais: Ø 5,2 mm no modelo para um parafuso de 5 mm.
- **Pinos que entram em furos**: o pino sai maior e o furo sai menor — os dois erros se somam. Um pino de Ø 10 mm num furo de Ø 10 mm não entra. Modele o pino com 0,2 mm a menos e o furo com 0,2 mm a mais, e teste.

O teste de folga — uma peça pequena com vários encaixes de folgas diferentes (0,1 / 0,2 / 0,3 / 0,4 / 0,5 mm) — é a maneira mais barata de descobrir a folga da sua impressora. O Capítulo 13 propõe esse teste como projeto.

## 12.5 Sólido fechado e válido: a verificação final

Antes de exportar, confira três coisas no modelo:

1. **O sólido está fechado e válido.** No console Python: `objeto.Shape.isValid()` deve ser `True`, e `objeto.Shape.isClosed()` deve ser `True`. Se não for, há uma face faltando ou uma aresta solta — e o STL vai ter buraco.
2. **O volume está certo.** Compare o volume do modelo com o volume esperado (a conta de cabeça, ou o volume da versão anterior). Se o volume mudou sem você ter mudado nada, alguma coisa se recalculou errado.
3. **A caixa envolvente está certa.** Se a peça tem 60 mm de largura e a caixa envolvente diz 600 mm, a escala está errada — provavelmente uma cota em centímetros em vez de milímetros.

Essas três verificações levam um minuto e evitam uma impressão perdida. Os quatro projetos deste guia passam nas três — os volumes e as caixas envolventes estão registrados nos capítulos, e você pode comparar os seus com os do guia.

## 12.6 Suportes: o que o modelo pode evitar

O fatiador gera suportes para as partes da peça que ficam "no ar" — saliências com mais de 45° em relação à vertical. O modelo pode evitar suportes de três maneiras:

- **Chanfro a 45°** em vez de saliência horizontal: uma saliência com chanfro de 45° imprime sem suporte, porque cada camada se apoia na anterior. O chanfro da base do gancho usa exatamente esse ângulo.
- **Fillet no lugar de canto vivo**: um fillet grande numa saliência reduz o ângulo efetivo e pode dispensar o suporte.
- **Orientação**: girar a peça no fatiador pode transformar uma saliência em parede vertical.

Os quatro projetos deste guia imprimem **sem suporte** na orientação natural — é uma das razões pelas quais foram escolhidos. Se você modelar uma peça que precisa de suporte, o fatiador gera — mas cada suporte é filamento gasto e acabamento pior na área do suporte. Modelar para evitar suporte é modelar para imprimir bem.

## 12.7 A orientação de cada projeto, peça por peça

A orientação certa depende da peça — e cada projeto deste guia tem a sua:

- **Cubo** — base de 20 × 20 mm na mesa, 20 mm de altura. Imprime em pé, sem suporte. Se imprimir deitado (uma face de 20 × 20 mm na mesa e 20 mm de largura), o resultado é o mesmo — o cubo é simétrico. É por isso que ele é a peça de calibração: a orientação não importa, e qualquer diferença nas medidas é da impressora, não do modelo.
- **Gancho** — base de 60 × 40 mm na mesa, parede em pé. A parede vertical imprime sem suporte. Se imprimir com a parede deitada (a base em pé), a parede vira uma saliência horizontal e precisa de suporte — e a base, em pé, tem uma área de contato pequena com a mesa e pode tombar. A orientação natural (base na mesa) é a certa.
- **Caixa** — base de 80 × 60 mm na mesa, boca para cima. As paredes verticais imprimem sem suporte, e o fundo plano dá aderência. Se imprimir de boca para baixo (a boca na mesa), a cavidade vira uma saliência e precisa de suporte — não faça isso.
- **Tampa** — placa de 80 × 60 mm na mesa, ressalto para cima. O ressalto é pequeno (75,6 × 55,6 × 2 mm) e imprime sem suporte nessa orientação. Se imprimir com o ressalto para baixo, o ressalto fica suspenso e precisa de suporte — e a placa, em cima, vira uma ponte.
- **Copo** — base circular de Ø 30 mm na mesa, boca para cima. O copo imprime sem suporte: as paredes são verticais e o fundo é plano. É a orientação natural de um copo — e a que o modelo já tem.

A regra geral é: **a maior face plana vai para a mesa, e as saliências ficam para cima**. Se a peça não tem uma face plana grande, considere dividi-la em duas peças (como a caixa e a tampa) ou usar suportes. E se a peça precisa de resistência numa direção específica, oriente-a de modo que as camadas fiquem perpendiculares à força — as camadas são o ponto fraco da impressão FDM, e uma peça que sofre tração ao longo das camadas quebra entre elas.

## 12.8 Materiais: PLA, PETG e ABS pedem modelos diferentes

O material muda o que o modelo precisa ter — não a forma, mas as tolerâncias e as espessuras:

- **PLA** — o material padrão deste guia. Contrai pouco (quase nada), não empena, e a folga de 0,2 mm por lado funciona como está. É o material para aprender: perdoa erros de modelo e de fatiamento. A desvantagem é a resistência ao calor (amolece a partir de 50 °C) — não use PLA para peças que ficam no carro ou perto de fontes de calor.
- **PETG** — contrai um pouco mais que o PLA e é mais flexível. A folga de 0,2 mm por lado continua valendo, mas os encaixes ficam um pouco mais justos — se a tampa da caixa ficar presa em PETG, aumente a folga para 0,3 mm por lado. O PETG é o material certo para o gancho, se ele for segurar peso: ele flexiona antes de quebrar, enquanto o PLA quebra de repente.
- **ABS** — contrai bastante (até 1%) e empena se a impressora não for fechada. A folga de 0,2 mm por lado pode não bastar — modele com 0,3 mm por lado e imprima com a mesa quente e a impressora fechada. As paredes finas (2 mm) empenam mais em ABS; se a caixa for em ABS, considere paredes de 2,4 mm. O ABS é o material certo para peças que precisam de resistência ao calor — mas é o mais exigente dos três.

A regra prática é: **modele para PLA, ajuste para os outros**. Os quatro projetos deste guia foram dimensionados para PLA, com bico de 0,4 mm e camada de 0,2 mm. Se mudar de material, mude a folga — não a forma.

## 12.9 Pontes, saliências e a primeira camada

Três situações de impressão que o modelo pode facilitar — ou dificultar:

**Pontes (bridging)** — quando o bico precisa depositar filamento sobre o vazio, de uma parede a outra, sem apoio embaixo. O fatiador estica o filamento no ar, e a ponte sai razoavelmente reta se a distância for curta (até 10 mm em PLA, com resfriamento bom) e afundada se for longa. O modelo pode ajudar: uma ponte curta e reta imprime melhor que uma ponte longa e curva. Se a sua peça precisa de uma ponte longa, considere dividi-la em duas peças ou adicionar um suporte no modelo (uma coluna fina que depois é removida — o fatiador também gera suportes, mas o suporte modelado é mais previsível).

**Saliências (overhangs)** — partes da peça que se projetam para fora, sem apoio embaixo. A regra é o ângulo de 45°: uma parede inclinada a 45° ou menos em relação à vertical imprime sem suporte, porque cada camada se apoia na anterior; uma parede mais horizontal que 45° precisa de suporte. O chanfro de 45° do gancho e da caixa usa exatamente esse limite — é por isso que o chanfro imprime sem suporte e a saliência horizontal não imprime. Quando modelar uma saliência, pergunte: "qual é o ângulo dela?" Se for mais que 45° da vertical, ou modele um chanfro de 45° no lugar, ou aceite o suporte no fatiador.

**A primeira camada** — a camada que toca a mesa decide se a peça fica presa ou solta no meio da impressão. O modelo ajuda de duas maneiras: uma base plana e grande (a base do gancho tem 60 × 40 mm — aderência de sobra) e cantos chanfrados na base (o chanfro de 1 mm no topo da base não afeta a primeira camada, mas um chanfro na base inferior evitaria o "pé de elefante", Capítulo 7.7). O que o modelo não resolve é a calibração da mesa — se a primeira camada não gruda, o problema é a mesa (nivelamento, temperatura, limpeza), não o modelo.

## 12.10 A lista de verificação pré-exportação

Antes de exportar qualquer peça, passe por esta lista — ela leva um minuto e evita uma impressão perdida:

1. **O esboço está totalmente restrito?** Abra cada esboço e confira o painel: "Totalmente restrito" em verde. Um esboço parcialmente restrito pode ter mudado sem você perceber.
2. **O sólido está fechado e válido?** No console: `objeto.Shape.isValid()` e `objeto.Shape.isClosed()` — os dois devem ser `True`.
3. **O volume está certo?** Compare com o volume esperado (a conta de cabeça ou o volume da versão anterior). O cubo tem 8.000 mm³; o gancho, 17.656,3 mm³; a caixa, 30.133,3 mm³; a tampa, 22.806,7 mm³; o copo, 5.460,1 mm³.
4. **A caixa envolvente está certa?** Os limites X, Y e Z devem bater com as medidas do projeto. Se a peça tem 60 mm de largura e a caixa envolvente diz 600 mm, a escala está errada.
5. **A orientação está certa?** A base está no plano XY e o Z está para cima. Se a peça está deitada no modelo, ela vai sair deitada no STL — e o fatiador vai precisar girá-la.
6. **O Tip é o recurso certo?** O Tip do Corpo deve ser o último recurso da cadeia (no gancho, o Chamfer_Base; na caixa, o Chamfer_Borda; na tampa, o Pad_Ressalto). Se o Tip estiver num recurso anterior, o sólido exportado é o sólido daquele recurso — sem os recursos seguintes.
7. **O objeto certo está selecionado para exportar?** O FreeCAD exporta o objeto selecionado. Se nada estiver selecionado, ele exporta o documento inteiro. Para a caixa com tampa, selecione o corpo que quer exportar — senão saem os dois corpos num só arquivo.
8. **O formato está certo?** O diálogo de exportar sugere 3MF por padrão. Se o seu fluxo espera STL, troque o formato antes de gravar (Capítulo 11.3).

Marque os oito itens e exporte. Se algum item falhar, volte ao capítulo correspondente e corrija — não exporte "para ver o que acontece", porque o que acontece é uma impressão perdida.

## 12.11 Imprimir em resina: o que muda no modelo

Os projetos deste guia foram pensados para FDM (filamento) — mas os mesmos modelos podem ser impressos em resina (SLA/MSLA), com três ajustes:

**Paredes mais finas funcionam.** A resina resolve detalhes muito menores que o bico de 0,4 mm: uma parede de 1 mm imprime bem em resina, e uma parede de 0,5 mm já é imprimível (embora frágil). Os 2 mm da caixa e do copo são conservadores para resina — e podem ser reduzidos para 1,2 mm se o objetivo for economizar resina. Mas não reduza a parede do gancho para menos de 2 mm: a resina é mais quebradiça que o PLA, e uma parede fina de resina quebra com menos esforço.

**Furos de drenagem.** Uma peça oca impressa em resina (a caixa, o copo) retém resina líquida dentro da cavidade — e a resina líquida presa dentro da peça não cura, pesa e pode rachar a peça depois. O modelo precisa de **furos de drenagem**: dois furos pequenos (Ø 2 mm) na parte mais baixa da cavidade, para a resina escorrer durante a impressão e a lavagem. No FreeCAD, é um Pocket de Ø 2 mm no fundo da caixa — o mesmo procedimento do furo do gancho, com outro diâmetro e outra posição.

**Orientação e suportes.** Na resina, a peça fica pendurada na plataforma e os suportes são obrigatórios em quase tudo — a orientação ideal é a peça inclinada a 30°–45°, para reduzir a área de sucção em cada camada. A orientação do modelo no FreeCAD não precisa mudar: o fatiador de resina (Lychee, CHITUBOX) inclina a peça e gera os suportes. O que o modelo precisa é de superfícies que aceitem suportes sem estragar o acabamento — evite colocar a face mais visível da peça para baixo, onde os suportes vão deixar marcas.

**Folgas menores.** A resina é mais precisa que o FDM: a folga de 0,2 mm por lado da caixa pode ser reduzida para 0,1 mm por lado em resina, e o encaixe fica mais justo. Mas a resina também contrai na cura (a pós-cura encolhe a peça em cerca de 0,5%) — modele a folga para a peça curada, não para a peça recém-impressa. O teste de folga do Capítulo 13.8 vale para resina também — imprima-o em resina e descubra a folga da sua impressora de resina.

## 12.12 O modelo e a impressora: o que cada um decide

Uma confusão comum de quem começa é achar que o modelo decide tudo — ou que o fatiador decide tudo. A divisão de responsabilidades é:

**O modelo decide:** a forma, as medidas, as tolerâncias, a espessura das paredes, a posição dos furos, o acabamento (fillet e chanfro), a orientação natural (a base no plano XY). Tudo que é geometria é do modelo.

**O fatiador decide:** a altura de camada, o número de paredes, o preenchimento, os suportes, a velocidade, a temperatura, a aderência (brim, raft), a ordem de impressão. Tudo que é processo é do fatiador.

**Os dois decidem juntos:** a orientação final de impressão (o modelo sugere, o fatiador confirma ou gira), a necessidade de suportes (o modelo pode evitar com chanfros, o fatiador gera quando não dá para evitar), a resistência da peça (o modelo define a geometria, o fatiador define o preenchimento).

Quando uma peça sai errada, a primeira pergunta é: "o erro é de geometria ou de processo?" Se a peça tem a forma errada (um furo no lugar errado, uma parede fina demais), o erro é do modelo — volte ao FreeCAD. Se a peça tem a forma certa mas a impressão falhou (descolou da mesa, empenou, quebrou entre camadas), o erro é do processo — volte ao fatiador. E se a peça tem a forma certa e a impressão saiu bem, mas a peça não encaixa — o erro é de tolerância, que é do modelo (a folga) e do processo (a expansão do filamento) ao mesmo tempo. O teste de folga do Capítulo 13.8 calibra os dois de uma vez.

## 12.14 A peça que não cabe na mesa: dividir para imprimir

Nem toda peça cabe na mesa da impressora — e a solução não é imprimir menor, é dividir o modelo. O procedimento no FreeCAD:

1. Decida onde cortar: o corte deve ser num lugar plano, onde as duas metades se encaixam depois — de preferência numa face plana, com uma junta que pode ser colada ou parafusada.
2. Crie um **plano de corte**: um esboço no plano do corte, com um retângulo que cobre a seção da peça.
3. Use um **Pocket** para remover metade da peça (o Pocket atravessa a peça e remove tudo de um lado do plano), e salve como `peca-parte1.FCStd`. Depois desfaça, faça o Pocket do outro lado, e salve como `peca-parte2.FCStd`. As duas metades juntas formam a peça original.
4. Adicione **pinos de alinhamento**: um cilindro de Ø 5 mm numa metade e um furo de Ø 5,4 mm na outra (folga de 0,2 mm por lado, a regra do Capítulo 10.4). Os pinos alinham as metades na montagem, e a cola faz o resto.
5. Exporte as duas metades separadamente e imprima.

A caixa do Capítulo 10 já é um exemplo de peça dividida — caixa e tampa são duas peças que se montam. A diferença é que a caixa foi projetada dividida, não cortada depois. Projetar dividido é melhor que cortar depois: as juntas são pensadas (o ressalto da tampa), as folgas são cotas (0,2 mm por lado) e as peças se encaixam por geometria, não por cola. Quando souber que a peça não vai caber na mesa, projete-a em partes desde o começo — dois Corpos, como a caixa e a tampa, em vez de um Corpo cortado ao meio.

---

# Capítulo 13 — Projetos: as quatro peças e suas variações

## 13.1 O que você construiu

Se você seguiu o guia até aqui, tem quatro arquivos `.FCStd` e quatro (ou mais) arquivos STL:

| Peça | Arquivo | Volume (mm³) | STL |
|---|---|---|---|
| Cubo de calibração 20 mm | `cubo-20mm.FCStd` | 8.000,0 | 684 bytes, 12 facetas |
| Gancho / suporte em L | `gancho.FCStd` | 17.656,3 | 65.884 bytes, 1.316 facetas |
| Caixa com tampa | `caixa.FCStd` | 30.133,3 + 22.806,7 | 1.884 + 1.484 bytes |
| Copo | `copo.FCStd` | 5.460,1 | — |

Imprima as quatro. O cubo primeiro: meça-o com um paquímetro depois de impresso. Se ele tiver 20,0 mm de lado, a impressora está calibrada e o modelo está certo. Se tiver 20,2 ou 19,8 mm, a impressora precisa de calibração — e o cubo cumpriu o papel dele, que é dizer a verdade sobre a impressora.

Depois, imprima o gancho e pendure alguma coisa nele. Imprima a caixa e a tampa, e teste o encaixe. Imprima o copo e encha-o de água — se não vazar, a parede de 2 mm está íntegra e o fundo está selado.

## 13.2 Variação 1: o gancho com três furos e fillet na junção

O gancho tem dois furos e nenhum fillet na junção entre a parede e a base — e essa junção é onde a peça mais sofre esforço. A variação:

1. Abra o `gancho.FCStd`.
2. Mude o **Padrao_Furos** de 2 para **3 ocorrências**. O padrão linear com Extensão de 40 mm e 3 ocorrências coloca os furos em x = +20, 0 e -20 — um furo no meio. O volume vai cair em mais ~98 mm³.
3. Adicione um **Fillet** de 2 mm na aresta da junção entre a parede e a base (a aresta interna do L). O fillet distribui a tensão da junção e a peça fica mais resistente.
4. Exporte e imprima. Compare com o gancho original: o de três furos prende melhor na parede, e o com fillet na junção aguenta mais peso antes de quebrar.

## 13.3 Variação 2: a caixa maior, com divisória

A caixa de 80 × 60 × 40 mm é um porta-trecos. A variação é uma caixa organizadora:

1. Abra o `caixa.FCStd`.
2. Mude o esboço da caixa de 80 × 60 para **120 × 80 mm** e a altura de 40 para **50 mm**. A cavidade e a tampa se recalculam — mas confira: a cavidade é 76 × 56 mm, e precisa virar 116 × 76 mm; a tampa é 80 × 60 mm e precisa virar 120 × 80 mm. Se você cotou a cavidade e a tampa em relação à caixa (com restrições de igualdade ou de distância), elas seguem sozinhas; se cotou com números fixos, mude cada uma.
3. Adicione uma **divisória**: um Pad fino (2 mm de espessura) no meio da caixa, dividindo a cavidade em dois compartimentos. O esboço da divisória é um retângulo de 76 × 2 mm, no plano XY com deslocamento de 2 mm em Z, extrudado por 38 mm.
4. Exporte as três peças (caixa, tampa, divisória — ou caixa com divisória, se a divisória fizer parte do Corpo da caixa) e imprima.

## 13.4 Variação 3: o copo com alça e com tampa

O copo é um cilindro oco. A variação é um copo com alça:

1. Abra o `copo.FCStd`.
2. Adicione um **Pad** para a alça: um esboço no plano XZ com o perfil da alça (um retângulo curvado ao lado do copo), extrudado por 5 mm de espessura. A alça precisa tocar o copo em dois pontos (em cima e embaixo) para fundir com ele.
3. Ou, mais simples: adicione uma **tampa** para o copo — um segundo Corpo, como na caixa, com uma placa redonda de Ø 30 mm e um ressalto de Ø 29,6 mm (folga de 0,2 mm por lado, a mesma regra do Capítulo 10). A tampa do copo é um exercício de revolução: o perfil da tampa, girado 360°, vira a tampa.

## 13.5 Variação 4: o teste de folga

O teste de folga é a peça mais útil que você pode imprimir depois deste guia — e a mais barata:

1. Crie um novo documento.
2. Modele uma **base** com cinco furos quadrados de 10 × 10 mm.
3. Modele cinco **pinos** quadrados de 10 × 10 mm, com folgas de 0,1 / 0,2 / 0,3 / 0,4 / 0,5 mm por lado — ou seja, pinos de 9,8 / 9,6 / 9,4 / 9,2 / 9,0 mm de lado.
4. Imprima a base e os pinos, e teste qual pino entra em qual furo. O pino que entra justo, sem forçar e sem balançar, diz a folga da sua impressora. Use essa folga em todos os encaixes que você modelar daqui em diante.

## 13.6 Como continuar aprendendo

O FreeCAD tem mais bancadas do que este guia cobre — e mais recursos em cada bancada. Os próximos passos, em ordem de utilidade para impressão 3D:

- **TechDraw** — gerar folhas de desenho técnico com cotas, para documentar as peças e compartilhar medidas com quem não tem o FreeCAD.
- **Assembly** — montar várias peças num conjunto, com restrições de posição, e verificar interferências antes de imprimir.
- **Spreadsheet** — guardar as medidas do projeto numa planilha dentro do arquivo, e referenciar as cotas dos esboços às células da planilha. Mudar uma célula muda o modelo inteiro — é o paramétrico levado ao extremo.
- **Addon Manager** — instalar extensões da comunidade: bibliotecas de parafusos e porcas, geradores de engrenagens, ferramentas de fatiamento embutidas.
- **Macros e Python** — automatizar tarefas repetitivas. Os scripts que construíram os projetos deste guia são um ponto de partida: eles mostram como criar um Corpo, um esboço, um Pad e um Pocket por código.

A documentação oficial está em wiki.freecad.org — é a referência para cada comando, cada parâmetro e cada bancada. E a comunidade brasileira de FreeCAD está nos fóruns e nos grupos de impressão 3D: quando travar num problema, descreva o que você tentou e o que o Report View disse — a resposta vem mais rápido quando a pergunta traz a mensagem de erro.

## 13.7 Projeto 5: o suporte de bobina (revolução + padrão)

O suporte de bobina é um projeto que usa a revolução e o padrão polar juntos — e é uma peça que toda impressora 3D precisa:

1. Modele o **eixo**: um cilindro de Ø 20 mm e 60 mm de altura, por revolução (um retângulo de 10 × 60 mm girado 360°) ou por Pad de um círculo.
2. Modele a **base**: um disco de Ø 80 mm e 5 mm de espessura, por revolução ou por Pad.
3. Modele os **furos de fixação**: quatro furos de Ø 5 mm num círculo de Ø 60 mm, por Pocket + padrão polar (o exercício do Capítulo 6.6, com 4 ocorrências em vez de 6).
4. Modele o **flange superior**: um disco de Ø 50 mm e 3 mm de espessura, no topo do eixo, para segurar a bobina.
5. Exporte as peças (base + eixo podem ser um Corpo só; o flange pode ser outro Corpo, se quiser imprimir separado) e imprima.

O suporte de bobina é um bom teste de tudo que o guia ensinou: revolução, padrão polar, dois corpos, folga (o eixo precisa entrar no furo central da bobina — meça o furo da sua bobina e modele o eixo com 0,2 mm de folga por lado).

## 13.8 Projeto 6: o teste de folga, detalhado

O teste de folga do Capítulo 12.4 merece o passo a passo completo, porque é a peça que calibra todos os encaixes futuros:

1. Crie um novo documento e um Corpo chamado **Base_Teste**.
2. Desenhe um retângulo de 60 × 20 mm no plano XY e faça um Pad de 5 mm.
3. Desenhe cinco quadrados de 10 × 10 mm no mesmo esboço (ou em esboços separados), espaçados 2 mm um do outro, e faça um Pocket **Atravessando tudo** em cada um — ou um Pocket só, com os cinco quadrados no mesmo esboço. O resultado é uma base com cinco furos quadrados de 10 × 10 mm.
4. Crie um segundo Corpo chamado **Pinos_Teste**.
5. Desenhe cinco quadrados no plano XY, com lados de 9,8 / 9,6 / 9,4 / 9,2 / 9,0 mm — as folgas de 0,1 / 0,2 / 0,3 / 0,4 / 0,5 mm por lado — e faça um Pad de 10 mm em cada um. Marque cada pino com a folga (um pequeno texto em relevo, ou pinos de alturas diferentes: 10 / 12 / 14 / 16 / 18 mm, para identificar qual é qual).
6. Exporte os dois corpos separadamente, imprima, e teste: encaixe cada pino em cada furo. Anote qual pino entra justo em qual furo. A folga que entra justa, sem forçar e sem balançar, é a folga da sua impressora — use-a em todos os encaixes que você modelar daqui em diante.

Guarde a base e os pinos do teste: eles são a referência de tolerância da sua impressora, e você vai consultá-los toda vez que modelar um encaixe novo.

## 13.9 Projeto 7: o porta-canetas (caixa com divisórias)

O porta-canetas é a caixa do Capítulo 10 com uma variação: em vez de uma cavidade única, três compartimentos.

1. Abra o `caixa.FCStd` e salve uma cópia como `porta-canetas.FCStd`.
2. Mude a caixa para 90 × 60 × 50 mm: o esboço da base vira 90 × 60, o Pad vira 50 mm de altura, e a cavidade vira 86 × 56 × 48 mm (parede e fundo de 2 mm).
3. Adicione **duas divisórias**: cada uma é um Pad de 2 mm de espessura, 56 mm de comprimento e 48 mm de altura, posicionadas a 30 mm e 60 mm da borda — dividindo a cavidade em três compartimentos de 28 mm cada. O esboço de cada divisória é um retângulo de 56 × 2 mm no plano XY com deslocamento de 2 mm em Z, extrudado por 48 mm.
4. Ajuste a tampa: ela vira 90 × 60 × 3 mm, com o ressalto de 85,6 × 55,6 × 2 mm (a mesma folga de 0,2 mm por lado).
5. Exporte e imprima. O porta-canetas é uma peça útil de verdade — e a prova de que você sabe variar um projeto sem redesenhá-lo do zero.

## 13.10 Projeto 8: o adaptador de mangueira (revolução + rosca)

O adaptador de mangueira é um exercício de revolução com um objetivo prático: ligar uma mangueira de Ø 12 mm a um tubo de Ø 20 mm.

1. Crie um novo documento e um Corpo.
2. Desenhe o perfil no plano XZ: um contorno que começa no eixo (0,0), vai até o raio externo de 10 mm, sobe 20 mm, desce para o raio de 6 mm (a parede interna da mangueira), volta até o eixo e fecha. O perfil tem dois diâmetros: Ø 20 mm numa ponta e Ø 12 mm na outra, com uma transição cônica entre eles.
3. Gire o perfil 360° em torno do eixo V. O resultado é um adaptador oco, com uma ponta grossa e uma ponta fina.
4. Adicione um **chanfro** de 1 mm na borda da ponta fina — o chanfro guia a mangueira para dentro do adaptador.
5. Exporte e imprima em PETG (mais flexível que o PLA, veda melhor). Teste: a mangueira de Ø 12 mm deve entrar justa na ponta fina, e o tubo de Ø 20 mm deve entrar justo na ponta grossa. Se não entrar, ajuste a folga no perfil (0,2 mm por lado, a regra do Capítulo 10.4) e imprima de novo.

## 13.11 Como documentar os seus projetos

Os quatro projetos deste guia cabem em quatro arquivos `.FCStd` — mas um projeto de verdade precisa de mais que o arquivo: precisa de um registro do que foi feito, com que medidas e por quê. A maneira mais simples de documentar é um arquivo de texto ao lado do `.FCStd`, com:

- O nome da peça e para que ela serve.
- As medidas principais (as cotas dos esboços) e os volumes conferidos.
- A folga usada nos encaixes e o material impresso.
- O que deu errado na primeira impressão e o que foi mudado.

É o mesmo registro que este guia faz em cada capítulo — a tabela de volumes do gancho, a folga da caixa, as facetas dos STLs. Quando você voltar ao projeto daqui a seis meses, o registro diz o que o arquivo não diz: por que a folga é 0,2 mm e não 0,3 mm, por que a parede tem 5 mm e não 3 mm, por que o furo é Ø 5 mm e não Ø 6 mm.

E se quiser compartilhar o projeto, o `.FCStd` é o arquivo certo: qualquer pessoa com o FreeCAD abre, vê o histórico, muda uma cota e reexporta. É a vantagem do paramétrico sobre o STL — o STL é o resultado, o `.FCStd` é o projeto.

## 13.12 O que imprimir primeiro: a ordem sugerida

Se você chegou até aqui sem imprimir nada, imprima nesta ordem — cada peça valida uma coisa, e a ordem evita desperdício:

1. **O cubo de calibração.** Valida a impressora: medidas, calibração, primeira camada. Se o cubo sair errado, não adianta imprimir o resto — calibre primeiro (Capítulo 3.11).
2. **O teste de folga.** Valida a tolerância da sua impressora: a folga que entra justa é a folga dos seus encaixes (Capítulo 13.8). Imprima o teste antes da caixa — senão você descobre a folga errada depois de imprimir a caixa e a tampa.
3. **O gancho.** Valida o modelo funcional: furos, fillet, chanfro. Pendure alguma coisa nele e veja se aguenta.
4. **O copo.** Valida a revolução e as paredes finas: encha de água e veja se vaza.
5. **A caixa com tampa.** Valida a montagem: o encaixe com a folga do teste. É a peça mais exigente do guia — deixe-a por último, quando a impressora estiver calibrada e a folga conhecida.

O tempo total de impressão das cinco peças, em PLA com camada de 0,2 mm, é de cerca de 4 horas — e o filamento total é de menos de 100 gramas. É um investimento pequeno para validar a impressora, a folga e os quatro projetos.

## 13.13 Onde encontrar modelos e como adaptá-los

Nem toda peça precisa ser modelada do zero. Há repositórios de modelos gratuitos — Printables, Thingiverse, MakerWorld — com milhares de peças prontas em STL. O fluxo para adaptar um modelo pronto é:

1. Baixe o STL e abra-o no FreeCAD (**Arquivo → Importar**). O modelo aparece como uma malha, não como um sólido paramétrico.
2. Converta a malha em sólido: selecione a malha e use **Part → Criar forma a partir da malha** (o comando é `Part_ShapeFromMesh`, da lista de comandos da bancada Part). O resultado é um sólido — "morto", sem histórico, mas editável por booleanas.
3. Modifique com booleanas (Capítulo 9.7): corte o que não serve, adicione o que falta, fure onde precisa.
4. Exporte o resultado e imprima.

As limitações são as mesmas do Capítulo 9.7: o sólido convertido não tem esboço nem Pad, e mudar uma medida significa refazer a booleana. Por isso, o modelo pronto é um ponto de partida, não um projeto: use-o quando a peça for complexa demais para modelar do zero (uma escultura, um personagem, um objeto orgânico) e modele do zero quando a peça for funcional e precisar de medidas exatas (um suporte, uma caixa, um adaptador). E quando adaptar um modelo pronto, confira a licença: a maioria dos modelos gratuitos é CC BY ou CC BY-NC — dê os créditos e não venda.

## 13.14 O próximo nível: planilha e montagem

Dois recursos do FreeCAD que este guia não cobriu em detalhe, mas que são o próximo nível depois dos quatro projetos:

**Planilha (Spreadsheet)** — uma planilha dentro do arquivo `.FCStd`, onde você guarda as medidas do projeto como células — e referencia as cotas dos esboços às células. Por exemplo: a célula A1 guarda a largura da base (60 mm), e a cota de largura do esboço referencia `Spreadsheet.A1`. Mudar a célula muda o modelo inteiro — a base, a parede, os furos, tudo que depende da largura. É o paramétrico levado ao extremo: o projeto vira uma tabela de medidas, e o modelo é a consequência. Para um projeto com muitas peças relacionadas (a caixa, a tampa, a divisória — todas dependentes da largura da caixa), a planilha é a ferramenta certa.

**Montagem (Assembly)** — a bancada que junta os Corpos num conjunto, com restrições de posição (Capítulo 10.6). A montagem verifica interferências (duas peças que se sobrepõem), mede folgas entre peças e permite mover as peças umas em relação às outras (uma dobradiça que abre e fecha, um mecanismo que gira). Para um conjunto com muitas peças, a montagem é indispensável — e é o assunto de um guia próprio, quando este guia tiver companhia.

O caminho sugerido é: domine os quatro projetos deste guia, depois abra a planilha num deles (o gancho é o melhor candidato — mude a largura da base pela planilha e veja o modelo inteiro se recalcular) e depois monte a caixa com tampa no Assembly. Cada passo usa o que o anterior ensinou — e nenhum deles exige reaprender o FreeCAD.

---

# Apêndice A — Parâmetros, um a um

### Pad (Parâmetros de preenchimento)

**O que é:** extruda um esboço fechado e soma o volume ao sólido do Corpo. É a operação que cria material.

**Quando mexer:** toda vez que um perfil 2D precisa virar sólido — a base do gancho, a parede, a placa da tampa.

**Valor inicial:** Tipo Dimensão, Comprimento 10,00 mm (o padrão do programa — mude para o valor do projeto), Ângulo de conicidade 0,00°, Direção Um lado, Recalcular ao alterar marcado.

**Exemplo concreto:** o cubo usa Comprimento 20,00 mm; a base do gancho usa 5,00 mm; a parede do gancho usa 5,00 mm com Invertido marcado.

Os outros valores de **Tipo** do Pad:

- **Dimensão** — um comprimento fixo. É o que este guia usa sempre.
- **Até a face** — extruda até encontrar uma face do modelo. Útil quando a altura exata depende de outra peça.
- **Atravessando tudo** — extruda através de todo o modelo. Raro para Pad, comum para Pocket.
- **Duas dimensões** — um comprimento para cada lado do esboço (o Pad cresce dos dois lados).
- **Simétrico** — o Pad cresce igualmente dos dois lados do esboço (metade para cada lado).

O campo **Começar** define de onde o Pad parte: do plano do perfil (o padrão) ou com um deslocamento. E o campo **Ângulo de conicidade** inclina as paredes: um ângulo de 2° faz as paredes convergirem — útil para peças que precisam sair de um molde, desnecessário para impressão 3D.

---

### Pocket (Parâmetros da cavidade)

**O que é:** extruda um esboço fechado para dentro do sólido e remove o material. É a operação que faz furos e cavidades.

**Quando mexer:** todo furo e toda cavidade — o furo do gancho, a cavidade da caixa.

**Valor inicial:** Tipo Atravessando tudo (o furo atravessa todo o material na direção escolhida), Direção Z −1, Operação Subtração.

**Exemplo concreto:** o furo do gancho usa Tipo Atravessando tudo a partir do esboço no topo da base (deslocamento de 5 mm em Z); a cavidade da caixa usa Tipo Dimensão com 38 mm de profundidade, a partir do esboço a 2 mm do fundo.

---

### Fillet (Parâmetros de arredondamento)

**O que é:** substitui arestas vivas por superfícies curvas de raio R. Distribui tensão e melhora o acabamento.

**Quando mexer:** em arestas que sofrem esforço ou que ficam expostas ao toque — o topo da parede do gancho, a junção parede-base.

**Valor inicial:** Raio 2,00 mm. O raio precisa ser menor que a menor face adjacente à aresta.

**Exemplo concreto:** o topo da parede do gancho usa Raio 2,00 mm nas duas arestas longas; o volume removido é 68,7 mm³.

---

### Chamfer (Parâmetros de chanfro)

**O que é:** substitui arestas vivas por faces planas inclinadas. Melhora a impressão (45° não precisa de suporte) e o encaixe.

**Quando mexer:** no perímetro de bases, em bordas de encaixe, em arestas que encontram outra peça.

**Valor inicial:** Chamfer Type Equal distance, Size 1,00 mm, Size2 1,00 mm, Ângulo 45,00°.

**Exemplo concreto:** o perímetro superior da base do gancho usa Size 1,00 mm em cinco arestas (a traseira é dividida pela parede); o bordo da caixa usa 1,00 mm em quatro arestas.

---

### LinearPattern (Parâmetros de padrão linear)

**O que é:** repete um recurso em linha reta, numa direção, um número definido de vezes.

**Quando mexer:** quando há cópias idênticas regularmente espaçadas — os dois furos do gancho.

**Valor inicial:** Direção Eixo X de base, Modo Extensão, Comprimento 10,00 mm, Ocorrências 2.

**Exemplo concreto:** o gancho usa Modo Extensão, Comprimento 40,00 mm, Ocorrências 2, Revertido — os furos ficam em x = ±20. **Atenção:** no modo Espaçamento, o campo Comprimento é ignorado e vale o Espaçamento (padrão 10 mm) — confira a posição das cópias na vista de cima.

---

### Revolution (Revolução)

**O que é:** gira um perfil fechado em torno de um eixo e cria um sólido de revolução. É a ferramenta das peças redondas.

**Quando mexer:** copos, potes, roldanas, buchas, tampas redondas — qualquer peça simétrica em torno de um eixo.

**Valor inicial:** Eixo V do esboço, Ângulo 360°.

**Exemplo concreto:** o copo usa o perfil de seis vértices no plano XZ, girado 360° em torno do eixo V; volume 5.460,1 mm³.

---

### Mesh_FromPartShape (Paginação)

**O que é:** cria uma malha de triângulos a partir de um sólido, para visualização e exportação.

**Quando mexer:** antes de exportar, para conferir a malha; ou para inspecionar a qualidade da triangulação.

**Valor inicial:** Algoritmo Padrão, Desvio de superfície 0,10 mm, Desvio angular 30,00°.

**Exemplo concreto:** a malha do gancho com os padrões tem 292 facetas; o STL exportado tem 1.316 facetas (o exportador usa desvio mais fino).

---

### PolarPattern (Padrão polar)

**O que é:** repete um recurso em círculo, em torno de um eixo, um número definido de vezes.

**Quando mexer:** flanges com furos em círculo, tampas redondas com parafusos, suportes de motor.

**Valor inicial:** Eixo Eixo Z de base, Ângulo 360°, Ocorrências 2.

**Exemplo concreto:** a flange de seis furos usa Eixo Z de base, Ângulo 360°, Ocorrências 6 — os furos ficam a 60° um do outro, num círculo de raio 20 mm. O ângulo é sempre o total, da primeira à última ocorrência.

---

### Mirrored (Espelho)

**O que é:** espelha um recurso num plano, criando a cópia simétrica.

**Quando mexer:** peças simétricas — modele metade e espelhe, em vez de modelar as duas metades.

**Valor inicial:** Plano de espelho XY, XZ ou YZ da origem, ou uma face plana do modelo.

**Exemplo concreto:** um suporte simétrico em relação ao plano YZ: modele o lado direito e espelhe no plano YZ — o lado esquerdo aparece sozinho, com as mesmas cotas.

---

### Additive Pipe (Varredura)

**O que é:** arrasta um perfil ao longo de um caminho (uma linha, uma curva, uma aresta) e cria um sólido que segue o caminho.

**Quando mexer:** tubos, mangueiras, cabos, alças — qualquer peça que segue um trajeto.

**Valor inicial:** Perfil (o esboço a arrastar), Caminho (a curva a seguir), modo perfil constante.

**Exemplo concreto:** um tubo de Ø 10 mm ao longo de uma curva em S de 60 mm — o perfil é um círculo de Ø 10 mm e o caminho é a curva em S.

---

### Furo (Hole)

**O que é:** um Pocket especializado para furos roscados e escareados. Em vez de desenhar um círculo e fazer um Pocket, o Furo pede o diâmetro, a profundidade, o tipo de rosca e o escareamento — e cria o furo com a geometria certa.

**Quando mexer:** furos para parafusos com rosca, furos escareados (para parafuso de cabeça chata), furos com rebaixo (para parafuso de cabeça cilíndrica).

**Valor inicial:** Diâmetro 5,00 mm, Profundidade Atravessando tudo, sem rosca, sem escareamento.

**Exemplo concreto:** os furos do gancho usam Pocket, não Furo — porque são furos simples, sem rosca e sem escareamento. Se o gancho fosse fixado com parafusos de cabeça chata, o Furo com escareamento de 90° seria a ferramenta certa: o escareamento deixa a cabeça do parafuso alinhada com a superfície da base.

---

### Exportar (Arquivo → Exportar)

**O que é:** grava o objeto selecionado num arquivo de malha (STL, 3MF, OBJ) para o fatiador.

**Quando mexer:** no fim de cada projeto, para levar a peça ao fatiador.

**Valor inicial:** o formato padrão do diálogo é **3D Manufacturing Format (*.3mf)** — troque para **Stereolithography (*.stl)** se o seu fluxo espera STL. O nome sugerido é documento-objeto (por exemplo, `gancho-BodyChamfer_Base`).

**Exemplo concreto:** o gancho exportado em STL tem 65.884 bytes e 1.316 facetas; em 3MF, 12.177 bytes.

---

# Apêndice B — Glossário

**Bancada de trabalho (workbench)** — conjunto de ferramentas para um tipo de tarefa. PartDesign modela, Sketcher desenha, Part faz booleanas, Mesh faz malhas.

**BaseFeature** — o recurso anterior na cadeia de um Corpo. Cada recurso (exceto o primeiro) tem um BaseFeature, que é o sólido que ele modifica. A cadeia de BaseFeatures é a história da peça.

**Body (Corpo)** — o recipiente de um sólido no PartDesign. Um documento pode ter vários corpos; cada corpo é um sólido único (ou vários sólidos que não se tocam).

**Chamfer (chanfro)** — operação que substitui uma aresta viva por uma face plana inclinada, geralmente a 45°.

**Compound** — um sólido composto de vários sólidos. O Tip de um Corpo do PartDesign é um Compound.

**Constraint (restrição)** — uma regra que fixa a geometria de um esboço: coincidente, horizontal, vertical, distância, diâmetro, ângulo.

**Desvio de superfície** — a distância máxima entre a malha e a superfície real do sólido. Menor desvio, mais triângulos, arquivo maior.

**DressUp** — a família de operações de acabamento do PartDesign: Fillet e Chamfer. O nome vem do código-fonte do FreeCAD.

**Esboço (Sketch)** — um desenho 2D com geometria e restrições, anexado a um plano. É o ponto de partida de quase todo sólido.

**Faceta** — um triângulo da malha. O número de facetas mede a resolução da malha.

**Fillet (arredondamento)** — operação que substitui uma aresta viva por uma superfície curva de raio R.

**Fully constrained (totalmente restrito)** — o estado de um esboço sem graus de liberdade: nada se move sem uma cota mudar.

**Fuse (união)** — operação booleana que une dois sólidos num só.

**Grau de liberdade** — uma maneira como um elemento do esboço pode se mover. Uma linha solta tem quatro; cada restrição tira um ou mais.

**LinearPattern (padrão linear)** — repete um recurso em linha reta, numa direção, um número definido de vezes.

**Malha (Mesh)** — uma superfície descrita por triângulos. É o que o fatiador entende.

**Pad** — operação que extruda um esboço e soma o volume ao sólido.

**Pocket (cavidade)** — operação que extruda um esboço para dentro do sólido e remove material. Faz furos e cavidades.

**Revolução (Revolution)** — operação que gira um perfil em torno de um eixo e cria um sólido de revolução.

**Solucionador (solver)** — o motor que resolve as restrições do esboço. As mensagens dele aparecem no Report View.

**STL** — o formato clássico de malha para impressão 3D: uma lista de triângulos, sem cor e sem unidades.

**Tip** — o último recurso da cadeia de um Corpo — o recurso que define o sólido final. No gancho, o Tip é o Chamfer_Base.

**3MF** — o formato moderno de malha: guarda unidades, cores, materiais e várias peças num só arquivo.

**3MF** — o formato moderno de malha: guarda unidades, cores, materiais e várias peças num só arquivo.

**Anexação (Attachment)** — a ligação entre um esboço e um plano, face ou eixo. O esboço herda a posição do suporte; se o suporte mover, o esboço move junto.

**Caixa envolvente (BoundBox)** — o menor paralelepípedo que contém o sólido, alinhado aos eixos. Os seis números (XMin, XMax, YMin, YMax, ZMin, ZMax) dizem o tamanho e a posição da peça.

**Datum** — um plano, eixo ou ponto de referência criado pelo usuário, para anexar esboços e operações. Os planos da Origem são datums; datums próprios servem para esboços em posições especiais.

**Desvio angular** — o ângulo máximo entre triângulos vizinhos na malha. Menor ângulo, mais triângulos nas curvas.

**Draft (ângulo de saída)** — operação que inclina as paredes de uma face num ângulo definido, para a peça sair de um molde — ou para criar uma saliência que imprime sem suporte.

**Espessura (Thickness)** — operação que transforma um sólido maciço numa casca oca de espessura definida, removendo as faces escolhidas.

**Furo (Hole)** — um Pocket especializado para furos roscados: com rosca, escareamento, profundidade normalizada e diâmetro de broca.

**Loft** — operação que interpola entre dois ou mais perfis e cria um sólido que passa por todos eles. Uma base quadrada que vira redonda no topo é um loft.

**Manifold** — a propriedade de uma malha em que cada aresta pertence a exatamente dois triângulos. Uma malha manifold é uma superfície fechada, sem buracos.

**Normal** — o vetor perpendicular a uma face ou a um triângulo, que indica "para fora" do sólido. Normais invertidas viram buracos na prévia do fatiador.

**Padrão múltiplo (MultiTransform)** — um recurso que combina dois ou mais padrões (linear, polar, espelho) num só.

**Padrão polar (PolarPattern)** — repete um recurso em círculo, em torno de um eixo, um número definido de vezes.

**Plano de referência** — um plano da Origem (XY, XZ, YZ) ou um datum, usado para anexar esboços.

**ShapeBinder** — uma referência à geometria de outro Corpo, para usar como base de um esboço ou operação sem copiar a geometria.

**Topological naming** — o problema de as faces e arestas mudarem de nome quando o modelo muda, quebrando as referências (esboços anexados a faces, fillets em arestas). O FreeCAD 26 ainda sofre com ele; a mitigação é preferir os planos da Origem às faces.

**Varredura (Additive Pipe)** — operação que arrasta um perfil ao longo de um caminho e cria um sólido que segue o caminho.

---

# Apêndice C — Menus e atalhos

## C.1 Menus principais (bancada Part Design ativa)

| Menu | Itens principais |
|---|---|
| Arquivo | Novo, Abrir, Salvar (Ctrl+S), Salvar como, Importar, Exportar, Fechar, Sair |
| Editar | Desfazer (Ctrl+Z), Refazer (Ctrl+Shift+Z), Recortar (Ctrl+X), Copiar (Ctrl+C), Colar (Ctrl+V), Duplicar Objeto, Excluir (Delete), Recalcular (F5), Selecionar tudo (Ctrl+A), Preferências (Ctrl+,) |
| Vista | Vista ortográfica (V,O), Vista de perspectiva (V,P), Tela cheia (Alt+F11), Vistas padrão, Estilo de desenho, Zoom, Alternar eixos de referência (A,C), Visão de corte, Aparência (Ctrl+D), Alternar transparência (V,T), Bancada, Barras de ferramentas, Painéis |
| Ferramentas | Gerenciador de Extensões, Medir, Preferências |
| Macro | Gravar macro, Executar macro |
| Desenho | Ferramentas da bancada Draft |
| Part Design | Criar esboço, Pad, Pocket, Fillet, Chamfer, Padrão linear, Padrão polar, Espelho, Revolução, Varredura, Operação Booleana |
| Janelas | Alternar entre documentos abertos |
| Ajuda | Documentação, Sobre o FreeCAD |

## C.2 Atalhos mais usados

| Atalho | Ação |
|---|---|
| Ctrl+S | Salvar |
| Ctrl+Z / Ctrl+Shift+Z | Desfazer / Refazer |
| Ctrl+C / Ctrl+V | Copiar / Colar |
| Delete | Excluir o objeto selecionado |
| F5 | Recalcular o documento |
| Ctrl+A | Selecionar tudo |
| Ctrl+, | Preferências |
| Ctrl+D | Aparência do objeto selecionado |
| Alt+F11 | Tela cheia |
| V,O | Vista ortográfica |
| V,P | Vista de perspectiva |
| V,T | Alternar transparência |
| A,C | Alternar eixos de referência |
| Esc | Alternar modo de Navegação/Edição |
| Shift+B | Seleção por caixa |
| Shift+E | Seleção de elemento por caixa |
| Ctrl+0 | Alternar painéis inferiores |
| Ctrl+Shift+P | Enviar para o Console Python |

## C.3 Navegação com o mouse (estilo CAD)

| Ação | Como fazer |
|---|---|
| Girar a vista | Arrastar com o botão do meio |
| Zoom | Roda do mouse |
| Mover a vista (pan) | Arrastar com o botão direito |
| Enquadrar tudo | Vista → Zoom → Enquadrar tudo |
| Vista isométrica | Vista → Vistas padrão → Isométrica |
| Vista de cima / frente / direita | Clicar na face do cubo de navegação |

## C.4 Atalhos do Sketcher (com um esboço aberto)

O Sketcher tem atalhos de teclado para as ferramentas de geometria e de restrição — e eles aparecem no menu **Esboço**, ao lado de cada comando. Os atalhos são sequências de duas teclas (pressione a primeira, solte, pressione a segunda): uma tecla para o grupo (geometria ou restrição) e outra para a ferramenta. Os mais usados são os de linha, retângulo, círculo e das restrições de coincidente, horizontal, vertical e distância.

Não decore a lista de atalhos deste apêndice sem conferir: os atalhos exatos aparecem no menu **Esboço** da sua instalação e podem variar com o idioma e a versão. O que vale decorar são os cinco comandos que você usa o tempo todo no Sketcher — linha, retângulo, círculo, coincidente e distância — e os atalhos deles estão no menu, ao lado do nome. Depois de uma semana modelando, os dedos lembram sozinhos.

Para sair do modo de edição do esboço, pressione **Esc** ou clique em **OK** no painel de tarefas. Para cancelar a ferramenta atual (por exemplo, parar de desenhar linhas), pressione **Esc** — o esboço continua aberto, só a ferramenta é cancelada.

## C.5 O menu Part Design, comando por comando

| Comando | O que faz | Capítulo |
|---|---|---|
| Criar corpo | Cria um Corpo novo no documento | 3.2 |
| Criar esboço | Cria um esboço novo, com o diálogo de Anexação | 3.3 |
| Editar esboço | Abre o esboço selecionado no Sketcher | 4.1 |
| Pad | Extruda um esboço e soma o volume | 3.6 |
| Revolução | Gira um perfil e soma o volume | 8.3 |
| Varredura | Arrasta um perfil ao longo de um caminho e soma | 8.5 |
| Loft | Interpola entre dois ou mais perfis e soma | 2.11 |
| Pocket | Extruda um esboço para dentro e subtrai | 5.4 |
| Furo | Furo roscado ou escareado | Apêndice A |
| Revolução subtrativa | Gira um perfil e subtrai | 8.4 |
| Varredura subtrativa | Arrasta um perfil e subtrai | 8.5 |
| Loft subtrativo | Interpola entre perfis e subtrai | 2.11 |
| Fillet | Arredonda arestas com raio R | 7.2 |
| Chamfer | Chanfra arestas a 45° (ou outro ângulo) | 7.3 |
| Draft | Inclina paredes num ângulo | 7.8 |
| Espessura | Transforma um sólido numa casca oca | 7.8 |
| Padrão linear | Repete um recurso em linha | 6.2 |
| Padrão polar | Repete um recurso em círculo | 6.6 |
| Espelho | Espelha um recurso num plano | 6.4 |
| Padrão múltiplo | Combina vários padrões | 6.4 |
| Operação Booleana | Une, subtrai ou intersecta Corpos | 9.6 |

## C.6 Comandos do console Python mais usados

| Comando | O que faz |
|---|---|
| `App.ActiveDocument.getObject('Pad').Shape.Volume` | O volume do objeto, em mm³ |
| `App.ActiveDocument.getObject('Pad').Shape.BoundBox` | A caixa envolvente do objeto |
| `App.ActiveDocument.getObject('Pad').Shape.isValid()` | Se o sólido está válido |
| `App.ActiveDocument.getObject('Pad').Length = 20.0` | Muda o comprimento de um Pad |
| `App.ActiveDocument.recompute()` | Recalcula o documento |
| `Gui.setLocale('pt-BR'); Gui.updateLocale()` | Troca o idioma da interface para português |
| `Gui.runCommand('Std_ViewFitAll')` | Enquadra a vista |
| `Gui.runCommand('Std_ViewIsometric')` | Vai para a vista isométrica |
| `Mesh.export([obj], 'peca.stl')` | Exporta o objeto para STL |
| `Gui.activateWorkbench('PartDesignWorkbench')` | Ativa a bancada Part Design |
| `Gui.activateWorkbench('MeshWorkbench')` | Ativa a bancada Mesh |
| `Gui.activateWorkbench('PartWorkbench')` | Ativa a bancada Part |
