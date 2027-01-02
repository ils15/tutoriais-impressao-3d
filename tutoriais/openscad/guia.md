---
title: "OpenSCAD — Guia Completo"
subtitle: "Modelagem por código, gratuita e open-source, para impressão 3D"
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

**Versão coberta: OpenSCAD 2026.12-RC2** — publicada em 1º de janeiro de 2027. Tudo o que está aqui foi visto, clicado e fotografado no OpenSCAD 2026.12-RC2 rodando em Linux, a partir do AppImage oficial. A versão é o ponto de partida deste guia, então vale repetir: **as telas, os menus e os valores deste guia são os da 2026.12-RC2**. Se você está numa versão mais nova, os conceitos continuam valendo — primitivas, CSG, módulos, parâmetros, exportação — mas os nomes de menu, a posição dos botões e alguns valores padrão podem diferir.

Por que a 2026.12-RC2 e não a versão estável? Quando este guia foi escrito, a última versão estável numerada ainda era a **2021.01**, publicada em 31 de janeiro de 2021. Seis anos sem uma estável nova. Nesse meio tempo o projeto não parou: os snapshots de desenvolvimento saíram quase todos os dias, e foi neles que nasceu o motor **Manifold** — muito mais rápido que o antigo CGAL —, a exportação de **3MF** colorido e dezenas de recursos que a 2021.01 não tem. A série 2026.11-RC0 (novembro de 2026), 2026.11-RC1 (dezembro de 2026) e 2026.12-RC2 (1º de janeiro de 2027) é a formalização desse trabalho: são *release candidates*, versões de teste da próxima estável, e é o que o site oficial distribui hoje. Para um guia que precisa durar, a RC2 é a escolha certa: ela é o OpenSCAD que o leitor vai baixar, e a estável final 2026.12, quando sair, terá a mesma interface. As diferenças entre a RC2 e a 2021.01 que importam para impressão 3D estão marcadas no texto quando aparecem.

O OpenSCAD é gratuito e de código aberto, sob a licença GPLv2, sem conta, sem assinatura e sem recurso pago. Tudo o que este guia usa — a modelagem por código, o Customizador, a exportação de STL e 3MF, a biblioteca BOSL2 — é gratuito e funciona sem login.

**Como saber qual versão você tem:** abra o menu **Ajuda → Sobre** — a janela mostra o nome e a versão exata, por exemplo `OpenSCAD version 2026.12-RC2`. A barra de status, embaixo da tela, mostra a mesma informação em resumo (`OpenSCAD 2026.12-RC2 (git 6d93c0a8)`), com o hash do commit do código-fonte. Se a sua versão for a 2021.01, tudo o que este guia ensina continua funcionando — as primitivas, a CSG, os módulos e a exportação de STL são iguais — mas três coisas vão diferir: o motor padrão é o CGAL (o Manifold não existe na 2021.01), a exportação de 3MF não existe, e a interface é em inglês (a tradução para o português chegou nos snapshots da série 2026). Se puder, baixe a RC2: é o que o site oficial distribui hoje, e é o que este guia fotografou.

**Projetos de referência: quatro peças reais e imprimíveis, construídas ao longo dos capítulos.** Não há peça de exemplo decorativa neste guia: cada capítulo constrói uma parte de um projeto que você pode imprimir no fim. O fio condutor é o seguinte:

- **O cubo de calibração de 20 mm** (Capítulos 3 e 12) — a primeira peça de qualquer pessoa que modela para impressão 3D. Um cubo de 20 × 20 × 20 mm. Volume de 8.000,0 mm³. Serve para calibrar a impressora e para aprender o ciclo completo: unidades em milímetros, escrever o código, pré-visualizar, renderizar, exportar. É também a peça que mostra a diferença entre pré-visualização e renderização — e este guia mostra as duas, com os arquivos lidos de volta.
- **O suporte em L** (Capítulos 5, 6, 7 e 12) — a peça funcional do guia. Base de 60 × 40 × 5 mm, parede de 40 × 5 × 30 mm, dois furos de Ø 5 mm. Volume final de 17.823,2 mm³, 100 triângulos, zero arestas não interligadas. É aqui que aparecem a CSG, as transformações, os módulos e o Customizador — e os números reais da verificação, incluindo a surpresa do facetamento padrão, que deixa os furos menores do que o desenho pede.
- **O vaso** (Capítulo 8) — um perfil girado 360° em torno de um eixo: 30 mm de diâmetro, 25 mm de altura, parede de 2 mm e fundo de 2 mm. Volume de 5.456,2 mm³. É a demonstração do `rotate_extrude`, a ferramenta que transforma um desenho 2D em peça redonda sem um único cubo — e a prova de que modelar por código é, muitas vezes, desenhar um perfil e girar.
- **A caixa com tampa** (Capítulo 10) — dois corpos no mesmo arquivo, com folga de 0,2 mm por lado entre o ressalto da tampa e a boca da caixa. Caixa de 80 × 60 × 40 mm com parede de 2 mm; tampa de 80 × 60 × 3 mm com ressalto de 75,6 × 55,6 × 2 mm. Volumes de 30.272,0 mm³ e 22.806,7 mm³. É o projeto que ensina a pensar em montagem e tolerância, não só em forma.

Todos os valores — medidas, volumes, contagens de triângulos, resultados das verificações — foram conferidos no programa e estão registrados nos capítulos. Nenhum número deste guia foi inventado: quando um valor aparece, ele foi lido na tela do OpenSCAD 2026.12-RC2 ou no arquivo que o programa gerou.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem nunca modelou por código. Os Capítulos 1 e 2 situam você no programa e na interface em português. O Capítulo 3 constrói o cubo e ensina o ciclo de trabalho do OpenSCAD: escrever, pré-visualizar (F5), renderizar (F6), exportar. Os Capítulos 4 a 6 ensinam as primitivas, a CSG e as transformações — o vocabulário inteiro da modelagem por código. O Capítulo 7 abre as variáveis, os módulos e o Customizador: é aqui que o modelo vira paramétrico. Os Capítulos 8 e 9 tratam do 2D que vira 3D, do texto e da importação. O Capítulo 10 constrói a caixa com tampa. O Capítulo 11 instala a biblioteca BOSL2 e mostra o que ela acrescenta. O Capítulo 12 reúne os doze problemas mais comuns, com a causa e a correção. O Capítulo 13 reúne os quatro projetos com variações para você praticar. O Apêndice A explica os parâmetros um a um, para consulta rápida. O Apêndice B é a referência rápida da linguagem. O Apêndice C é a ponte entre o modelo e a impressão.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

**Como consultar depois de ler:** o guia foi escrito para ser lido uma vez e consultado muitas. O Capítulo 12 é a consulta de problemas (procure o sintoma). O Apêndice A é a consulta de parâmetros (procure o ajuste). O Apêndice B é a consulta de linguagem (procure o comando). O Apêndice C é a consulta de impressão (procure a decisão do fatiador). E o Glossário, no fim, é a consulta de termos (procure a palavra). Se você lembrar onde procurar, não precisa lembrar o conteúdo — e é para isso que os apêndices existem: para que o guia continue útil depois que a leitura termina.

> **Dica:** o OpenSCAD é gratuito e de código aberto, sob a licença GPLv2. Não há conta, não há assinatura, não há recurso pago: tudo o que este guia usa — modelagem por código, Customizador, exportação de STL e 3MF, a biblioteca BOSL2 — vem instalado ou se instala de graça, e funciona sem login. O programa é mantido pelos OpenSCAD Developers e por uma comunidade mundial, e o código-fonte está aberto. Isso tem uma consequência prática para você: se um dia quiser automatizar uma tarefa repetitiva, o OpenSCAD tem uma interface de linha de comando completa — o mesmo modelo pode ser renderizado e exportado por script, sem abrir a janela. Este guia mostra o caminho pela interface; quando um passo for mais fácil por linha de comando, ele diz isso.

---

# Capítulo 1 — Começando

## 1.1 O que é o OpenSCAD

O OpenSCAD é um programa de modelagem 3D em que você não desenha o modelo: você **escreve o modelo**. Em vez de clicar e arrastar vértices com o mouse, você digita um texto — um pequeno programa — que descreve a peça, e o OpenSCAD constrói a geometria a partir desse texto. Um cubo de 20 mm é uma linha:

```
cube([20, 20, 20]);
```

Um suporte com dois furos é um parágrafo: dois cubos unidos, menos dois cilindros. Uma caixa com tampa é uma página. E quando você muda um número no texto — a largura de 60 para 80, o diâmetro do furo de 5 para 6 — o modelo inteiro se reconstrói, na hora, com a mudança aplicada em todos os lugares que dependem daquele número. Isso é **modelagem paramétrica**, e é o motivo pelo qual o OpenSCAD existe.

O programa nasceu em 2010, no hackerspace Metalab de Viena, pelas mãos de Clifford Wolf e Marius Kintel, dentro do movimento RepRap — as primeiras impressoras 3D caseiras. A ideia era simples e radical: se a peça é um programa, ela pode ser versionada, compartilhada, gerada em série e ajustada por quem não sabe desenhar, bastando trocar os parâmetros. Quinze anos depois, o OpenSCAD continua sendo a ferramenta de referência para esse jeito de modelar. Ele não tenta ser um CAD de clicar: ele é um **compilador de sólidos**.

Por dentro, o OpenSCAD trabalha com **CSG** — *Constructive Solid Geometry*, geometria sólida construtiva. Tudo o que você modela é uma combinação de sólidos primitivos (cubo, esfera, cilindro) com três operações: **união** (juntar), **diferença** (subtrair) e **intersecção** (manter só o que é comum). Não há malha editável, não há vértice para arrastar, não há esboço para cotar. Há texto, operações e sólidos. O Capítulo 5 explica a CSG em detalhe; por enquanto, basta guardar a imagem: você constrói como quem monta com blocos e corta com furadeiras, só que os blocos e as furadeiras são linhas de código.

> **Na prática:** se você já modelou em FreeCAD, Blender ou Tinkercad, esqueça o mouse por um capítulo. No OpenSCAD, o mouse serve para girar a vista, dar zoom e clicar nos menus — nunca para criar geometria. Quem cria geometria é o texto. A recompensa vem no Capítulo 7: quando o modelo é paramétrico, trocar a largura da peça é trocar um número, e não redesenhar nada.

## 1.2 O que você precisa

Quase nada. O OpenSCAD roda em Windows, macOS e Linux, e roda bem em computador modesto: o requisito real é uma placa de vídeo com suporte a OpenGL — qualquer placa dos últimos quinze anos serve — e memória suficiente para o modelo. Os modelos deste guia renderizam em menos de um segundo num computador comum; os tempos exatos, medidos nesta máquina, estão nos capítulos.

Você precisa também de um fatiador — PrusaSlicer, OrcaSlicer, Cura ou Bambu Studio — para transformar o STL exportado em G-code. Este guia termina onde o fatiador começa: o Apêndice C faz a ponte. E precisa de uma impressora, ou de acesso a uma, para imprimir as peças de referência. Nada aqui exige filamento especial: PLA comum, bico de 0,4 mm e camada de 0,2 mm bastam para tudo.

Não é preciso saber programar. O OpenSCAD usa uma linguagem própria, pequena e declarativa: são poucas dezenas de comandos, e este guia apresenta cada um no momento em que ele é necessário. Se você já escreveu uma fórmula numa planilha, já sabe o suficiente para começar. Se você programa em outra linguagem, vai reconhecer tudo — variáveis, funções, laços `for`, condicionais `if` — com uma sintaxe própria, mas familiar. O Apêndice B reúne a linguagem inteira numa referência rápida.

> **Atenção:** o OpenSCAD não tem unidades. Um `cube([20, 20, 20])` tem 20 unidades de lado — e a convenção universal, neste guia e em toda a comunidade de impressão 3D, é que **1 unidade = 1 milímetro**. O arquivo STL também não guarda unidade nenhuma: o fatiador lê os números e interpreta como milímetros. Se você modelar em centímetros por engano — `cube([2, 2, 2])` achando que são 2 cm — o fatiador vai entender 2 mm e a peça sairá dez vezes menor. O Capítulo 3 fixa essa convenção com o cubo de calibração, e o Capítulo 12.2 mostra o erro acontecendo e a correção.

## 1.3 Baixar e instalar

Baixe o OpenSCAD sempre do site oficial, **openscad.org** — nunca de sites que reempacotam o programa. Na página de downloads há duas opções: a **versão estável** e os **snapshots de desenvolvimento** (as versões de teste, com os recursos mais novos). A 2026.12-RC2, coberta por este guia, é um *release candidate*: está na página de downloads, na seção de lançamentos, e também na página de releases do projeto no GitHub (`github.com/openscad/openscad/releases`).

No **Linux**, há três caminhos. O mais direto é o **AppImage** oficial: um único arquivo que roda sem instalar nada. Baixe o arquivo `OpenSCAD-2026.12-RC2-x86_64.AppImage` (84.331.000 bytes — confira o tamanho depois do download; se vier diferente, baixe de novo), dê permissão de execução e rode:

```
chmod +x OpenSCAD-2026.12-RC2-x86_64.AppImage
./OpenSCAD-2026.12-RC2-x86_64.AppImage
```

O segundo caminho é o repositório da sua distribuição (`sudo apt-get install openscad` no Debian/Ubuntu, `pacman -S openscad` no Arch, `yum install openscad` no Fedora) — mas atenção: o repositório costuma trazer a versão estável antiga (a 2021.01), não a RC2. O terceiro caminho são os pacotes de snapshot do OpenSUSE Build Service, que acompanham o desenvolvimento dia a dia. Para acompanhar este guia, use o AppImage da RC2.

No **Windows**, baixe o instalador de 64 bits (`OpenSCAD-2026.12-RC2-x86-64-Installer.exe`) ou o `.zip` portátil, e rode o instalador. No **macOS**, baixe o `.dmg` universal (Intel e Apple Silicon) e arraste o aplicativo para a pasta Aplicativos. O programa não pede conta, não pede licença e não instala nada além dele mesmo.

> **Atenção:** o AppImage da RC2 precisa de duas bibliotecas do sistema que nem todo Linux tem instalado: `libEGL.so.1` e `libOpenGL.so.0`. Se, ao rodar, aparecer `error while loading shared libraries: libEGL.so.1: cannot open shared object file`, instale os pacotes `libegl1` e `libopengl0` da sua distribuição (`sudo apt-get install libegl1 libopengl0` no Debian/Ubuntu) e tente de novo. É o único pré-requisito que o AppImage não traz dentro dele — e a única instalação que este guia pede fora do próprio OpenSCAD.

**Verificar o download.** A página de releases do GitHub publica, para cada arquivo, um `.sha256` com o hash oficial. Para a RC2, o hash do AppImage é:

```
8c1e4849a5602a6a1aa40a0a7cf255a275f998afe7f54bf9ccfe87d6065271f5
```

Confira com `sha256sum OpenSCAD-2026.12-RC2-x86_64.AppImage`. Se o hash conferir, o arquivo é o oficial, byte a byte. Guarde o AppImage baixado: se a sua máquina for reinstalada, é ele que você vai rodar de novo, sem baixar nada.

## 1.4 A primeira abertura: a janela, o editor e o idioma

Na primeira abertura, o OpenSCAD mostra uma janela dividida em três partes: à esquerda, o **editor de código**; à direita, a **janela de visualização 3D**; embaixo, o **console**. Não há tela de boas-vindas, não há projeto de exemplo aberto, não há assistente de configuração. A janela abre vazia, esperando o seu primeiro `cube()`.

![A primeira abertura do OpenSCAD 2026.12-RC2 em português, com o cubo de 20 mm pré-visualizado: editor à esquerda, viewport à direita, console embaixo](imagens/cap-01-01.png)

A interface segue o **idioma do sistema operacional**: se o seu sistema está em português, os menus abrem em português — **Arquivo, Editar, Design, Vista, Janela, Ajuda**. Não há um seletor de idioma dentro do programa. No Linux, se o sistema estiver em inglês e você quiser a interface em português, dá para forçar o idioma na hora de lançar, com a variável de ambiente `LC_ALL`:

```
LC_ALL=pt_BR.UTF-8 ./OpenSCAD-2026.12-RC2-x86_64.AppImage
```

(Se o seu sistema não tiver o locale `pt_BR.UTF-8` gerado, gere com `sudo localedef -i pt_BR -f UTF-8 pt_BR.UTF-8`.) A tradução para o português brasileiro existe e cobre os menus principais, mas é **parcial**: alguns itens ficam em inglês — `Open File...`, `New Window`, `Save a Copy...` — e o console continua em inglês sempre. Este guia usa os nomes em português quando existem, e avisa quando o item só existe em inglês. Se a sua interface estiver em inglês, não se preocupe: os atalhos de teclado são os mesmos, e os nomes em inglês aparecem entre parênteses quando a diferença importa.

> **Dica:** o OpenSCAD guarda as suas preferências — esquema de cores, motor de renderização, tamanho do cache — num arquivo de configuração na sua pasta pessoal, e as carrega em toda abertura. Isso significa que uma preferência ajustada uma vez fica ajustada para sempre, em todos os arquivos. Mas também significa que, se você abrir o OpenSCAD em outro computador, vai encontrar tudo no padrão de novo: as preferências são do computador, não da conta — até porque não existe conta.

## 1.5 O que o OpenSCAD não faz (e o que faz no lugar)

O OpenSCAD não esculpe, não desenha à mão livre e não edita malhas. Não há ferramenta de empurrar vértice, não há pincel, não há extrusão por arraste. Se você precisa de um personagem, de uma escultura orgânica ou de um modelo vindo de um escaneamento 3D, o OpenSCAD não é a ferramenta — use o Blender (há um guia completo dele nesta mesma coleção) e importe o resultado, se precisar.

O que o OpenSCAD faz — e faz melhor que qualquer CAD de clicar — é **peça funcional paramétrica**: suportes, caixas, tampas, adaptadores, gabaritos, peças de reposição, organizadores, engrenagens, roscas. Peças definidas por medidas, com furos alinhados, paredes com espessura certa e encaixes com folga calculada. Peças que precisam existir em dez tamanhos diferentes. Peças que outra pessoa precisa ajustar sem redesenhar. É por isso que o OpenSCAD é a ferramenta padrão de quem publica modelos no Printables e no Thingiverse com o botão "Customize" — o arquivo `.scad` *é* o modelo, e os parâmetros *são* a customização.

O OpenSCAD também não fatia. Ele entrega um STL (ou 3MF) e o fatiador faz o resto. Ele não simula resistência, não calcula peso e não estima tempo de impressão — o fatiador mostra tudo isso quando importa o arquivo. A divisão de trabalho é limpa: o OpenSCAD define a forma, o fatiador define como imprimir a forma.

## 1.6 A comunidade e a ajuda

O OpenSCAD tem uma comunidade grande e antiga, e quase tudo o que você vai precisar já foi perguntado e respondido. Os três lugares que importam:

- **O manual oficial** (`en.wikibooks.org/wiki/OpenSCAD_User_Manual`) — a referência completa da linguagem, com exemplos para cada comando. É a fonte primária deste guia: quando um comando aparece aqui, o comportamento descrito é o do manual.
- **A cheatsheet** (`openscad.org/cheatsheet/`) — uma única página com a linguagem inteira, para consulta rápida. O Apêndice B é uma versão comentada dela, em português, focada em impressão 3D.
- **O fórum e a lista de discussão** (`forum.openscad.org`) — para dúvidas que o manual não resolve. Pergunte com o código mínimo que reproduz o problema: a comunidade responde melhor a dez linhas que reproduzem o erro do que a um arquivo de trezentas linhas.

E dois lugares que valem para quem modela para impressão 3D, especificamente:

- **O Printables e o Thingiverse** — os repositórios de modelos onde o OpenSCAD é a ferramenta padrão de publicação paramétrica. Procure por "OpenSCAD" ou "Customizer" e abra os arquivos `.scad` dos modelos: são aulas de código real, com parâmetros anotados, módulos bem nomeados e o `assert()` nas regras. Baixe um, mude um parâmetro no Customizador, exporte — é o exercício mais rápido deste guia.
- **O repositório do OpenSCAD no GitHub** (`github.com/openscad/openscad`) — o código-fonte, os *releases* (de onde sai o AppImage) e a lista de problemas conhecidos. Quando o console mostrar um erro que o manual não explica, a busca nos *issues* do repositório resolve: o erro já aconteceu com alguém, e a resposta está lá — ou no fórum, com o mesmo texto.

O programa também tem ajuda embutida: o menu **Ajuda** abre a cheatsheet, o manual e a janela **Sobre**, que mostra a versão exata que você está rodando — confira lá se a sua é a 2026.12-RC2 antes de começar o Capítulo 3.

![A janela Sobre do OpenSCAD, com a versão 2026.12-RC2](imagens/cap-01-02.png)

## 1.7 O que vem instalado: exemplos e bibliotecas

O OpenSCAD já vem com uma coleção de **exemplos** (menu **Arquivo → Exemplos**): pastas `Basics`, `Advanced`, `Functions` e `Parametric`, com dezenas de arquivos `.scad` prontos para abrir, pré-visualizar e estudar. São o melhor material de leitura depois deste guia: cada exemplo é um programa pequeno e completo, e todos rodam sem instalar nada. Abra o `Basics/logo.scad` — o logotipo do OpenSCAD em código — e pressione F5: é a primeira vez que você vai ver um modelo nascer de um texto.

As quatro pastas têm um propósito cada uma — e a ordem de leitura é a ordem do guia:

- **`Basics`** — as primitivas, as transformações e as operações booleanas, uma por arquivo. É o Capítulo 4, 5 e 6 deste guia em código que funciona: abra um arquivo, leia o código, pressione F5, mude um número, pressione F5 de novo. É o lugar de começar.
- **`Advanced`** — os recursos que o guia cobre nos Capítulos 8 e 9: extrusões, `projection()`, `surface()`, importação. É o lugar de ir depois de dominar o básico.
- **`Functions`** — a linguagem funcional do Apêndice B: recursão, list comprehensions, `search()`, `lookup()`. É o lugar de quem quer escrever código mais curto e mais poderoso — e o lugar de voltar quando o modelo ficar repetitivo.
- **`Parametric`** — modelos com parâmetros e Customizador, como o suporte do Capítulo 7. É o lugar de ver como um modelo profissional se organiza — e o modelo a copiar quando você for escrever o seu.

E um hábito que vale cultivar: **leia um exemplo por dia**. Abra o arquivo, leia o código do começo ao fim, pressione F5, mude um número, pressione F5 de novo. Em um mês, você leu trinta modelos que funcionam — e sabe mais OpenSCAD do que qualquer tutorial ensina. É o conselho do Capítulo 13.7, e ele começa aqui, no primeiro dia.

O que **não** vem instalado são as bibliotecas de terceiros — nem a MCAD (a biblioteca clássica, que foi desembarcada da distribuição na série 2026.11), nem a BOSL2 (a biblioteca moderna, que é o assunto do Capítulo 11). Elas se instalam à parte, numa pasta da sua conta, e este guia mostra como, passo a passo, com verificação. Por enquanto, basta saber que elas existem e que o Capítulo 11 depende delas.

## 1.8 A anatomia de um arquivo .scad

Um arquivo `.scad` tem uma estrutura que se repete em todos os modelos deste guia — e em quase todos os modelos da comunidade. Conhecê-la de cor ajuda a ler qualquer arquivo que você baixar:

```
// 1. Os includes — as bibliotecas que o arquivo usa
include <BOSL2/std.scad>

// 2. Os parâmetros — as variáveis que o Customizador mostra
/* [Base] */
largura_base = 60;   // [40:5:120]
profundidade = 40;   // [20:5:100]
espessura_base = 5;  // [2:1:10]

/* [Furos] */
diametro_furo = 5;   // [3:0.5:10]

// 3. Os módulos — as peças que o arquivo constrói
module base() {
    cube([largura_base, profundidade, espessura_base]);
}

module furos() {
    for (i = [0:1])
        translate([largura_base / 2 + (i - 0.5) * 20, profundidade - 2.5, 0])
            cylinder(h = 10, d = diametro_furo, $fn = 64);
}

// 4. O modelo — a montagem final
difference() {
    base();
    furos();
}
```

As quatro partes, na ordem: **os includes** no topo (sem eles, os módulos da biblioteca não existem); **os parâmetros** (as variáveis com as anotações `// [...]` do Customizador, agrupadas por seção `/* [Nome] */`); **os módulos** (cada peça é um módulo, cada módulo tem um nome claro); **o modelo** (a montagem final, geralmente uma `difference()` ou `union()` de módulos). Um arquivo que segue essa ordem se lê de cima para baixo: o que o modelo usa, o que pode mudar, do que é feito, como se monta.

E uma convenção que vale ouro: **os nomes em português, sem acentos e sem espaços**. `largura_base`, `diametro_furo`, `espessura_parede` — não `largura`, não `L`, não `larguraDaBase`. O nome longo é o comentário que não precisa ser escrito: quem lê `largura_base` sabe o que é, sem procurar. Os modelos deste guia usam nomes em português por esse motivo — e porque o guia é em português.

## 1.9 O que o OpenSCAD não é (e por que isso importa)

Saber o que uma ferramenta não faz é tão importante quanto saber o que ela faz — porque a frustração vem quase sempre de esperar dela o que ela não promete. O OpenSCAD não é:

- **Um CAD de clicar.** Não há arrastar vértices, não há *sketch* com cotas, não há *fillet* clicando numa aresta. Se você precisa de uma forma que só existe desenhando à mão livre — um rosto, um personagem, uma peça orgânica — o OpenSCAD é a ferramenta errada, e o Blender (o outro guia de modelagem desta coleção) é a certa. O OpenSCAD é para formas que se descrevem com números.
- **Um modelador de malhas.** O OpenSCAD não edita malhas: não há "empurrar um vértice", não há "alisar uma superfície". A malha é o resultado, nunca o material de trabalho. Se você precisa consertar um STL baixado — fechar um buraco, remover uma parte — o programa certo é um editor de malhas (o MeshLab, o Blender), não o OpenSCAD. O OpenSCAD importa o STL e corta, une e escala — mas não edita a malha por dentro.
- **Um fatiador.** O OpenSCAD não gera G-code, não decide a camada, não calcula suportes. O trabalho dele termina no STL ou no 3MF — e o do fatiador começa (Apêndice C). Confundir os dois é o erro do Capítulo 12.7: ajustar a folga no fatiador em vez de ajustar no modelo.
- **Um programa de desenho 2D.** O 2D do OpenSCAD existe para virar 3D — para extrusão, rotação e corte. Não é um Illustrator nem um Inkscape: não há curvas de Bézier desenhadas à mão, não há gradientes, não há texto formatado. O 2D do OpenSCAD é um meio, não um fim.

E o que ele é, então? Uma **linguagem de descrição de sólidos** — e, por isso, a ferramenta mais precisa que existe para peças funcionais. Cada medida é um número, cada número é uma variável, cada variável pode ser ajustada sem tocar no resto. É por isso que os modelos do Printables e do Thingiverse com o botão "Customize" são arquivos `.scad`: o arquivo é o modelo, e os parâmetros são a customização. Nenhum CAD de clicar faz isso — porque nenhum CAD de clicar guarda o modelo como texto.

---

# Capítulo 2 — A interface

## 2.1 A primeira impressão: três painéis e uma barra de status

A janela do OpenSCAD tem três painéis, e cada um tem um trabalho. À esquerda fica o **editor**, onde vive o código. À direita fica o **viewport** (a janela 3D), onde vive o modelo. Embaixo fica o **console**, onde vive a conversa do programa com você: o que ele compilou, quanto tempo levou, o que deu errado. Em cima de tudo, a barra de menus e a barra de ferramentas. Embaixo de tudo, a barra de status, com a posição da câmera.

![A interface do OpenSCAD 2026.12-RC2: editor, viewport, console, barra de ferramentas e barra de status](imagens/cap-02-01.png)

Os painéis são redimensionáveis — arraste a borda entre eles — e podem ser ligados e desligados no menu **Janela**: **Editor**, **Console**, **Customizador**, **Log de Erros**, **Animar**, **Lista de Fontes**. Se um dia a sua tela parecer "diferente do guia", a primeira coisa a conferir é o menu **Janela**: nove em cada dez vezes, é só um painel desligado.

O editor é um editor de texto com colorização de sintaxe: números em uma cor, palavras-chave em outra, comentários em outra. Ele tem numeração de linhas, recuo automático, busca e substituição, marcadores (*bookmarks*) e dobra de código. Não é um IDE completo — não há autocompletar nem depurador — mas é o suficiente para arquivos de centenas de linhas, que é o tamanho de um modelo complexo. Para arquivos maiores, nada impede você de editar num editor externo e deixar o OpenSCAD recarregar o arquivo sozinho (menu **Design → Recarga e Pré-visualização Automáticas**): salve no editor externo e o modelo se atualiza na tela.

> **Dica:** o nome do painel ativo e o arquivo aberto aparecem no título da janela — `cubo.scad — OpenSCAD`, por exemplo. Se o arquivo tiver alterações não salvas, o título ganha um asterisco. O OpenSCAD não salva nada sozinho: **Ctrl+S** antes de fechar, sempre.

## 2.2 O editor: onde o modelo nasce

O editor é onde você passa 90% do tempo. Cada arquivo é uma aba — dá para abrir vários modelos ao mesmo tempo e trocar entre eles com **Ctrl+Tab** — e cada aba mostra o nome do arquivo e a numeração de linhas. O código é texto puro, salvo com a extensão `.scad`, que nada mais é que um arquivo de texto comum: dá para abrir no Bloco de Notas, versionar no Git e mandar por e-mail.

Os atalhos do editor são os de qualquer editor de texto, e valem a pena decorar desde o primeiro dia:

| Atalho | O que faz |
|---|---|
| Ctrl+N | Novo arquivo |
| Ctrl+O | Abrir arquivo |
| Ctrl+S | Salvar |
| Ctrl+Shift+S | Salvar como |
| Ctrl+Z / Ctrl+Shift+Z | Desfazer / refazer |
| Ctrl+X / Ctrl+C / Ctrl+V | Recortar / copiar / colar |
| Ctrl+F | Buscar |
| Ctrl+Alt+F | Buscar e substituir |
| Ctrl+D | Comentar a linha (coloca `//` no começo) |
| Ctrl+Shift+D | Descomentar a linha |
| Ctrl+I / Ctrl+Shift+I | Recuar / remover recuo |
| Ctrl+Tab / Ctrl+Shift+Tab | Próxima aba / aba anterior |
| F2 / Shift+F2 | Próximo marcador / marcador anterior |
| Ctrl+F2 | Ligar/desligar marcador na linha |
| Ctrl++ / Ctrl+- | Aumentar / diminuir a fonte do editor |

Dois hábitos valem ouro desde o começo. Primeiro: **comente o código**. Um comentário `//` explica por que aquele número está ali, e daqui a três meses — ou para outra pessoa — ele é a diferença entre "consigo ajustar" e "tenho que reescrever". Os modelos deste guia são todos comentados, e o Capítulo 7 mostra como os comentários viram a interface do Customizador. Segundo: **salve com nomes que dizem o que a peça é** — `suporte-l.scad`, `caixa-80x60.scad` — e não `modelo-final-v2-mesmo.scad`. O OpenSCAD não tem "projeto": cada arquivo é um modelo, e o nome do arquivo é a organização.

## 2.3 O viewport: girar, zoom e os eixos

O viewport mostra o modelo em 3D, com os eixos X (vermelho), Y (verde) e Z (azul) e uma régua graduada. O modelo nasce na origem — o ponto (0, 0, 0) — e cresce para os valores positivos de cada eixo, a menos que você o mova. O cubo de 20 mm do Capítulo 3 ocupa o canto positivo do espaço: de (0, 0, 0) a (20, 20, 20).

A navegação usa o mouse, e só o mouse:

- **Botão esquerdo arrastado:** gira a vista em torno do modelo.
- **Botão direito arrastado:** move a vista (pan).
- **Roda do mouse:** zoom.
- **Ctrl+Shift+V:** enquadra o modelo inteiro na tela (*View All* — use sempre que o modelo "sumir").
- **Ctrl+0 a Ctrl+9:** vistas prontas — Acima, Abaixo, Esquerda, Direita, Frente, Atrás, Diagonal, Centro.

A barra de status, embaixo, mostra a posição exata da câmera: `translate`, `rotate`, `distance` e `fov`. Esses quatro números definem a vista, e o OpenSCAD permite copiá-los (menu **Editar → Copy Viewport Translation/Rotation/Distance/FOV**) para reproduzir a mesma vista depois — inclusive na linha de comando, com `--camera`, como mostra o Capítulo 3.

> **Atenção:** o modelo que você vê no viewport depois de pressionar F5 é uma **pré-visualização** (OpenCSG), não a geometria final. Ela é rápida e ignora alguns detalhes — furos muito pequenos, por exemplo, podem parecer fechados na pré-visualização e aparecer no render. A geometria de verdade só aparece com F6, e só ela vai para o STL. O Capítulo 3.5 mostra a diferença lado a lado, e o Capítulo 12.3 mostra o erro de confiar só na pré-visualização.

Abaixo do viewport fica a **barra de ferramentas 3D**, com os botões de vista (perspectiva/ortogonal, eixos, arestas, réguas) e de projeção. Os mais usados: **View All** (enquadrar), **Reset View** (voltar à vista inicial) e a troca entre **Perspectiva** e **Ortogonal** — a perspectiva é a vista padrão, mais natural; a ortogonal é a vista de desenho técnico, sem distorção de profundidade, melhor para conferir medidas.

## 2.4 O console: o programa fala com você

O console, embaixo, é onde o OpenSCAD conta o que fez. Cada vez que você pressiona F5 ou F6, ele registra as etapas: `Parsing design (AST generation)...`, `Compiling design (CSG Tree generation)...`, `Compiling design (CSG Products generation)...`, `Geometries in cache: 1`, e no fim `Compile and preview finished. Total rendering time: 0:00:00.208`. Esse tempo — dois décimos de segundo para o cubo — é o tempo de compilação, e é a primeira medida de saúde do seu modelo: se um modelo simples leva minutos, alguma coisa está errada (quase sempre um `$fn` alto demais — Capítulo 12.10).

O console também é onde aparecem os **avisos** (*warnings*, em amarelo) e os **erros** (*errors*, em vermelho). Um aviso não impede a compilação — o modelo aparece, mas alguma coisa merece atenção. Um erro impede — o modelo some da tela e o console diz por quê, com o arquivo e a linha. E é onde aparece a saída do comando `echo()`: quando você escreve `echo("largura =", largura);` no código, o valor aparece no console. É a ferramenta de depuração mais usada do OpenSCAD — um `echo()` no lugar certo vale mais que meia hora olhando para o código.

> **Na prática:** quando o modelo não aparece, leia o console antes de mexer no código. Nove em cada dez vezes, a resposta está lá: `WARNING: Ignoring unknown module 'metric_bolt'` diz que você escreveu o nome de um módulo que não existe (ou esqueceu o `include`); `ERROR: Assertion ... failed` diz que um valor violou uma regra da biblioteca. Copie a mensagem exata e procure por ela — a mensagem é a metade da solução.

## 2.5 Os menus, um por um

Os seis menus cobrem tudo o que o programa faz fora do editor. Os nomes abaixo são os da interface em português, com o original em inglês quando o item não foi traduzido.

**Arquivo** — abrir, salvar, exportar e sair. Os itens que importam neste guia: **Novo Arquivo** (Ctrl+N), **Open File...** (Ctrl+O), **Arquivos Recentes**, **Exemplos** (a coleção de modelos prontos), **Recarregar** (Ctrl+R, relê o arquivo do disco), **Salvar** (Ctrl+S), **Salvar Como...** (Ctrl+Shift+S), **Exportar** (o submenu de exportação — STL, 3MF, DXF, SVG, PNG e os demais formatos), **Show Library Folder** (abre a pasta de bibliotecas do usuário) e **Sair** (Ctrl+Q).

![O menu Arquivo do OpenSCAD 2026.12-RC2 em português](imagens/cap-02-02.png)

**Editar** — o editor e a vista: desfazer/refazer, recortar/copiar/colar, recuo, comentários, busca, marcadores, tamanho da fonte e **Preferences** (as preferências, no fim do menu).

**Design** — o coração do programa: compilar e exportar. **Recarregar e Pré-visualizar** (F4), **Pré-visualizar** (F5), **Renderizar** (F6), **3D Print** (F8, envia o modelo para impressão), **Medir Distância** (D) e **Medir Ângulo** (A), **Validar**, os visualizadores de AST e CSG (para depuração avançada) e **Esvaziar Caches**.

![O menu Design do OpenSCAD 2026.12-RC2 em português](imagens/cap-02-03.png)

**Vista** — como o modelo aparece: **Preview** (F9, a pré-visualização OpenCSG), **Thrown Together** (F12), **Show Edges** (Ctrl+1, mostra as arestas), **Show Axes** (Ctrl+2), **Show Scale Markers**, **Show Crosshairs** (Ctrl+3), as vistas prontas (Acima, Abaixo, Esquerda, Direita, Frente, Atrás, Diagonal, Centro), **View All** (Ctrl+Shift+V), **Reset View**, **Zoom In/Out**, **Perspectiva** (o padrão) e **Ortogonal**, e os interruptores das barras de ferramentas.

![O menu Vista do OpenSCAD 2026.12-RC2 em português](imagens/cap-02-04.png)

**Janela** — os painéis: **Editor**, **Console**, **Customizador**, **Log de Erros**, **Animar**, **Lista de Fontes**, **Color List**, **Viewport Control**. É aqui que o Customizador se liga — o painel do Capítulo 7.

**Ajuda** — a cheatsheet, o manual, a biblioteca de exemplos e a janela **Sobre**, com a versão exata.

## 2.6 Preferências: o que ajustar (e o que não mexer)

O menu **Editar → Preferences** abre o diálogo de preferências, com oito abas: **3D View**, **Editor**, **3D Print**, **Advanced**, **Axes**, **Buttons**, **Mouse** e **Dialogs**. Quase tudo pode ficar no padrão. Três ajustes importam para este guia:

- **Advanced → Backend** (o motor de renderização): o padrão da 2026.12-RC2 é **Manifold (new/fast)** — o motor novo, muito mais rápido que o antigo CGAL. Deixe em Manifold. Só mude para CGAL se um modelo específico falhar no Manifold (o Capítulo 12.8 mostra quando isso acontece) — e volte para Manifold depois.
- **Advanced → Normalized CSG tree preview limit**: 100.000 elementos, o padrão. É o tamanho máximo da árvore que a pré-visualização aceita; acima disso, o F5 recusa e pede o F6. Não mexa, a menos que o console peça.
- **3D View → Color scheme**: o esquema de cores do viewport. O padrão é **Cornfield** — o modelo amarelo sobre o fundo creme que você vê em todas as capturas deste guia. Há mais de uma dezena de esquemas (Metallic, Sunset, Tomorrow Night, Nord Dark...); troque se preferir, que nada muda no modelo — só na tela.

![A aba Advanced das Preferências: Backend em Manifold (new/fast)](imagens/cap-02-05.png)

O resto — tamanho do cache (CGAL Cache 100 MB, PolySet Cache 100 MB), fonte da interface (Noto Sans 9), comportamento do mouse — fica no padrão durante todo o guia. O Apêndice A documenta os ajustes que valem a pena conhecer, um a um, com o valor inicial e quando mexer.

> **Dica:** as preferências valem para todos os arquivos e sobrevivem ao fechamento do programa. Se você trocar o motor para CGAL para testar um modelo e esquecer de voltar, todos os modelos seguintes vão renderizar no motor lento — e você vai achar que o OpenSCAD ficou lento "do nada". Quando a renderização ficar lenta sem motivo, a primeira coisa a conferir é o Backend nas Preferências.

## 2.7 Os painéis que ficam escondidos: Animar, Log de Erros e Lista de Fontes

O menu **Janela** tem painéis que o guia usa pouco — e que valem conhecer, porque aparecem quando você menos espera. O **Log de Erros** é o painel que guarda os erros da compilação: quando o console mostra um erro e some depressa, o Log de Erros guarda a mensagem completa, com a linha do código. É o painel para abrir quando o Capítulo 12 não resolveu: a mensagem exata está lá, copiável.

O painel **Animar** controla a animação do modelo: ele varia a variável especial `$t` de 0 a 1 ao longo de um número de quadros, e cada quadro é uma pré-visualização com um `$t` diferente. Um `rotate([0, 0, 360 * $t])` gira a peça uma volta completa ao longo da animação; um `translate([0, 0, 20 * $t])` a levanta 20 mm. O painel tem os controles de reprodução e de exportação dos quadros — e a linha de comando faz o mesmo com `--animate=N` (Capítulo 13.3). Para impressão 3D a animação serve para uma coisa: **visualizar mecanismos** — uma tampa que abre, uma dobradiça que gira, uma engrenagem que engrena — antes de imprimir. Se a animação mostra a tampa batendo na parede, a peça impressa vai bater também.

A **Lista de Fontes** é a lista de todas as fontes que o OpenSCAD enxerga no seu sistema, com o nome exato de cada uma — é de lá que sai o `font = "..."` do Capítulo 9.2. E o **Viewport Control** é o painel que mostra a posição da câmera em números — os mesmos quatro números da barra de status (Capítulo 2.1) — e permite digitá-los. Se você precisar reproduzir a vista de uma captura deste guia, é no Viewport Control que os números vão.

## 2.8 Atalhos de teclado: a referência rápida

O OpenSCAD se usa pelo teclado — o mouse é para girar o modelo e clicar nos menus. Os atalhos que este guia usa, todos verificados na interface em português:

| Atalho | Ação |
|---|---|
| F4 | Recarregar e pré-visualizar |
| F5 | Pré-visualizar (OpenCSG) |
| F6 | Renderizar (CGAL/Manifold) |
| F8 | 3D Print (exportar o STL da pré-visualização) |
| F9 | Preview (alternar a pré-visualização) |
| F12 | Thrown Together (mostrar as operações booleanas juntas) |
| Ctrl+N / Ctrl+O / Ctrl+S | Novo arquivo / Abrir / Salvar |
| Ctrl+Shift+S | Salvar como |
| Ctrl+R | Recarregar o arquivo do disco |
| Ctrl+Q | Sair |
| Ctrl+1 / Ctrl+2 / Ctrl+3 | Show Edges / Show Axes / Show Crosshairs |
| Ctrl+Shift+V | View All (enquadrar o modelo) |
| Ctrl++ / Ctrl+- | Aumentar / diminuir a fonte do editor |
| D / A | Medir distância / Medir ângulo |
| Ctrl+Z / Ctrl+Shift+Z | Desfazer / Refazer |

Os três que valem decorar hoje: **F5** (ver), **F6** (renderizar) e **Ctrl+Shift+V** (enquadrar). Todo o resto se aprende aos poucos — e o menu mostra o atalho ao lado de cada comando, em português, sempre que você precisar dele.

## 2.9 A barra de ferramentas: o que cada botão faz

A barra de ferramentas, entre o menu e os painéis, tem os comandos que você usa a cada minuto — e vale saber o que cada botão faz sem passar o mouse por cima:

- **Novo, Abrir, Salvar** — os três primeiros, como em qualquer programa.
- **Recarregar e Pré-visualizar (F4)** — relê o arquivo do disco e pré-visualiza.
- **Pré-visualizar (F5)** e **Renderizar (F6)** — os dois botões centrais da barra, e os dois mais usados do programa. O F5 é o botão azul (a pré-visualização rápida); o F6 é o botão que demora — e que gera a geometria final.
- **Exportar STL, 3MF, DXF, SVG, PNG** — os botões de exportação, um por formato, na ordem dos formatos que o guia usa.
- **Desfazer / Refazer** — o histórico de edição do código.
- **Medir** — a régua (D) e o transferidor (A), para medir no modelo.
- **Vista** — os botões de vista (Acima, Diagonal, View All) e de projeção (Perspectiva/Ortogonal).

A barra é personalizável: **Editar → Preferences → Toolbar** permite ligar e desligar os grupos de botões. O padrão do guia é a barra completa — e os botões que você não usa ficam ali, sem atrapalhar, até o dia em que você precisa deles.

## 2.10 O esquema de cores: Cornfield, Nord Dark e os outros

O viewport tem quinze esquemas de cor — e o padrão, **Cornfield**, é o das capturas deste guia: o modelo amarelo sobre o fundo creme, com os eixos coloridos. A lista completa, na aba **3D View** das Preferências: Cornfield (o padrão), Metallic, Sunset, Stardust, BeforeDawn, Nature, Daylight Gem, Nocturnal Gem, DeepOcean, Solarized, Tomorrow, Tomorrow Night, ClearSky, Nord Dark e Nord Light.

O esquema não muda o modelo — muda só a tela. E a escolha é de conforto, não de certo e errado: o **Tomorrow Night** e o **Nord Dark** são os favoritos de quem trabalha à noite (fundo escuro, modelo claro); o **Daylight Gem** e o **ClearSky** são os de quem trabalha com luz forte na tela. Troque quando quiser — a mudança é imediata, sem reiniciar o programa, e não afeta o STL. As capturas deste guia usam o Cornfield justamente por ser o padrão: é o que você vê quando abre o programa pela primeira vez.

## 2.11 O editor: realce, recuo e atalhos de edição

O editor do OpenSCAD é um editor de código com realce de sintaxe: os comandos ficam numa cor, os números noutra, os comentários noutra, as strings noutra. O realce não é decoração — é a primeira verificação do código: um comando escrito errado não ganha a cor do comando, e o erro salta aos olhos antes do F5. Se uma linha inteira ficou da cor dos comentários, há um `//` perdido na linha; se uma string não fechou, o resto do arquivo fica da cor da string.

O recuo é livre — o OpenSCAD não exige recuo — mas o recuo certo é o que mostra a estrutura: um nível de recuo por nível de aninhamento. Uma `difference()` com os filhos recuados mostra, de relance, o que é a peça e o que são as ferramentas de corte. O editor não recua sozinho: recue você, com Tab, e o código fica legível — e legível é o que faz um modelo durar (Capítulo 1.8).

Os atalhos de edição são os de qualquer editor: **Ctrl+Z** desfaz, **Ctrl+Shift+Z** refaz, **Ctrl+F** procura, **Ctrl+G** vai para a linha. E dois que valem conhecer: **Ctrl+D** duplica a linha (para repetir um `translate()` com uma mudança) e **Ctrl+/** comenta e descomenta a linha — o atalho da depuração do Capítulo 7.7, quando você quer desligar um sólido sem apagá-lo. A fonte do editor aumenta com **Ctrl++** e diminui com **Ctrl+-**, na hora, sem abrir as preferências — e o tamanho da fonte é o ajuste mais feito do editor, porque o código pequeno cansa a vista e o código grande não cabe na tela.

---

# Capítulo 3 — O primeiro modelo: o cubo de 20 mm

## 3.1 A unidade: milímetros, não metros

Antes do primeiro `cube()`, uma convenção que decide se a sua peça sai do tamanho certo ou dez vezes menor: **no OpenSCAD, 1 unidade = 1 milímetro**. Não há configuração de unidade no programa — não existe um seletor "mm/cm/m" como no FreeCAD — e não há unidade no arquivo STL. Há apenas números, e a comunidade inteira de impressão 3D lê esses números como milímetros. O fatiador faz o mesmo: ele importa o STL e interpreta cada unidade como 1 mm.

Isso significa duas coisas. Primeiro: escreva as medidas em milímetros, sempre. Um cubo de 20 mm é `cube([20, 20, 20])` — e não `cube([2, 2, 2])`. Segundo: quando um modelo chega no fatiador com o tamanho errado, o problema quase nunca é o fatiador — é a unidade que você assumiu ao modelar. O Capítulo 12.2 mostra esse erro acontecendo, com a correção.

> **Dica:** se você modela peças que também existem em polegadas — um suporte para um tubo de 1/2", por exemplo — converta na hora de escrever: 1 polegada = 25,4 mm. Escreva `tubo_d = 12.7;` (meia polegada) e use a variável no resto do código. Nunca misture unidades no mesmo arquivo: escolha milímetros e fique neles até o fim.

## 3.2 Criar o cubo e medir 20 mm

Abra o OpenSCAD, crie um arquivo novo (**Arquivo → Novo Arquivo**, ou Ctrl+N) e digite — ou copie — esta linha:

```
cube([20, 20, 20]);
```

Três coisas para notar. Primeiro: o ponto e vírgula no fim é obrigatório — cada instrução termina com `;`, como numa frase. Sem ele, o console reclama. Segundo: os colchetes `[20, 20, 20]` são uma **lista** com as três medidas: largura (X), profundidade (Y) e altura (Z). Terceiro: por padrão o cubo nasce com um canto na origem e cresce para os valores positivos — ele ocupa o espaço de (0, 0, 0) a (20, 20, 20). Se você quiser o cubo centrado na origem, escreva `cube([20, 20, 20], center = true);` — aí ele ocupa de (−10, −10, −10) a (10, 10, 10).

Pressione **F5** (ou **Design → Pré-visualizar**). O viewport mostra o cubo amarelo, com os eixos e a régua ao redor. O console registra a compilação:

```
Parsing design (AST generation)...
Compiling design (CSG Tree generation)...
Compiling design (CSG Products generation)...
Geometries in cache: 1
Geometry cache size in bytes: 856
CGAL Polyhedrons in cache: 0
CGAL cache size in bytes: 0
Compiling design (CSG Products normalization)...
Normalized tree has 1 elements!
Compile and preview finished.
Total rendering time: 0:00:00.208
```

Duzentos e oito milissegundos. Guarde esse número: é o tempo de referência de um modelo trivial. Quando um modelo seu levar mais de alguns segundos para pré-visualizar, volte aqui e compare — alguma coisa cresceu demais (quase sempre o `$fn`, Capítulo 12.10).

Gire a vista com o botão esquerdo do mouse, dê zoom com a roda e confira: o cubo tem 20 mm em cada direção — a régua do viewport marca 20 no fim de cada aresta. Salve o arquivo como `cubo20.scad` (**Arquivo → Salvar**, Ctrl+S). O arquivo `.scad` é o seu modelo: texto puro, com uma linha.

![O editor com cube([20, 20, 20]); e o cubo pré-visualizado no viewport](imagens/cap-03-01.png)

> **Na prática:** o F5 é o botão que você mais vai pressionar neste guia — e na vida. Escrever uma linha, F5, olhar; escrever outra linha, F5, olhar. O ciclo é curto de propósito: o OpenSCAD recompila em frações de segundo, e o erro aparece na hora, com a linha exata. Não escreva trinta linhas sem pré-visualizar: escreva três, F5, confira, continue. É o hábito que separa quem modela rápido de quem depura devagar.

## 3.3 F5 e F6: pré-visualização e renderização

O F5 e o F6 fazem coisas diferentes, e confundir os dois é o erro mais comum de quem começa. O **F5 (Pré-visualizar)** usa o motor OpenCSG: ele mostra o modelo depressa, mas com aproximações. Ele serve para *ver* — para conferir a forma enquanto você escreve. O **F6 (Renderizar)** usa o motor Manifold (ou CGAL): ele calcula a geometria exata, sólido por sólido, e produz o modelo de verdade. Ele serve para *exportar* — e demora mais, porque calcula tudo.

A diferença aparece em três lugares. Primeiro, na **velocidade**: o F5 do cubo levou 0,208 s; o F6 do mesmo cubo leva cerca de meio segundo. Num modelo complexo, o F5 continua rápido e o F6 pode levar minutos. Segundo, na **aparência**: a pré-visualização mostra o modelo com as faces translúcidas nas operações de diferença (o furo aparece "vazado" antes de ser cortado, e o corte aparece como uma sombra); o render mostra o sólido final, opaco, sem truques. Terceiro, no **resultado**: o F5 não produz nada exportável — o botão de exportar STL fica desabilitado até o F6 rodar, e o STL exportado é sempre o do último F6.

Pressione **F6** agora (ou **Design → Renderizar**). O console muda de tom: `Rendering Polygon Mesh using Manifold...` e no fim `Total rendering time: 0:00:00.0xx`. O cubo na tela parece o mesmo — mas agora ele é um sólido calculado, não uma pré-visualização.

![O cubo renderizado com F6: a geometria final, pronta para exportar](imagens/cap-03-02.png)

A regra de bolso é simples: **F5 enquanto escreve, F6 quando for exportar**. E nunca exporte sem um F6 imediatamente antes — se você mudou o código depois do último F6, o STL exportado é o do modelo antigo, e o fatiador vai imprimir a versão errada. O OpenSCAD avisa: se o código mudou desde o último render, o item de exportação pede o F6 primeiro.

> **Atenção:** a pré-visualização (F5) pode mentir em dois casos: furos muito pequenos podem parecer fechados, e interseções de sólidos que só se tocam numa aresta podem parecer unidas. Nos dois casos, o F6 mostra a verdade. Se um detalhe parecer estranho no F5, pressione F6 antes de decidir que está errado — e se parecer certo no F5, pressione F6 antes de decidir que está certo. O Capítulo 12.3 documenta os dois casos com o suporte em L.

## 3.4 Salvar: o arquivo .scad

O modelo é o arquivo `.scad`, e só ele. Não há "projeto", não há banco de dados, não há arquivo binário escondido: o texto que você vê no editor é o modelo inteiro. Isso tem três consequências práticas.

Primeiro: **o `.scad` é o backup**. Copie o arquivo e você copiou o modelo. Mande por e-mail e a outra pessoa tem o modelo exato, com os parâmetros e os comentários. Segundo: **o `.scad` é versionável**. Ele funciona no Git como qualquer texto: dá para ver o que mudou entre duas versões, voltar atrás e trabalhar em equipe sem conflito binário. Terceiro: **o `.scad` é o original** — o STL é um derivado. Se você perder o `.scad` e ficar só com o STL, dá para imprimir a peça, mas não dá para mudar a largura dela: o STL não guarda parâmetros, só triângulos. Guarde o `.scad` como quem guarda o negativo da foto.

O OpenSCAD não tem salvamento automático. Crie o hábito: **Ctrl+S** depois de cada mudança que funciona. E quando for experimentar uma variação arriscada, salve uma cópia antes (**Arquivo → Save a Copy...**): `suporte-l-v2.scad`, `suporte-l-furo6.scad`. O custo é um arquivo a mais; o benefício é nunca perder a versão que funcionava.

## 3.5 Exportar o cubo: STL, 3MF e a armadilha da escala

Com o F6 feito, exporte o cubo: **Arquivo → Exportar → Export as STL...** (ou o botão **STL** na barra de ferramentas). O programa abre o diálogo de arquivo; escolha a pasta e o nome — `cubo20.stl` — e confirme. O STL gerado tem 684 bytes em binário (ou cerca de 1,5 KB em ASCII, o padrão do OpenSCAD) e 12 triângulos: 6 faces, 2 triângulos por face.

![O diálogo de exportação de STL](imagens/cap-03-03.png)

O STL é o formato que o fatiador lê, e é o formato padrão da impressão 3D: uma lista de triângulos, sem cor, sem unidade, sem parâmetros. O OpenSCAD exporta STL em ASCII por padrão; para binário (menor e mais rápido de ler), passe `--export-format binstl` na linha de comando, ou aceite o ASCII — o fatiador lê os dois.

> **Atenção:** a exportação precisa do **F6** — não do F5. Se você tentar exportar depois de só pré-visualizar (F5), o console diz `ERROR: Nothing to export! Try rendering first (press F6)` e o diálogo nem abre. A pré-visualização não gera geometria exportável: só o render (F6) produz o sólido que vai para o STL. É o erro mais comum de quem começa — e o mais fácil de corrigir: pressione F6, espere o console dizer `Rendering finished.`, e exporte. Além do STL, o menu **Exportar** oferece:

| Formato | Para que serve |
|---|---|
| STL (.stl) | O padrão da impressão 3D — é o que o fatiador lê |
| 3MF (.3mf) | O sucessor do STL: guarda cor, unidade e vários objetos |
| OFF (.off) | Geometria para outros programas de CAD |
| AMF (.amf) | Outro formato de fabricação aditiva, com cor e material |
| DXF (.dxf) | Desenho 2D, para corte a laser e CNC |
| SVG (.svg) | Desenho 2D vetorial |
| PNG (.png) | Imagem da vista atual |
| CSG (.csg) | A árvore CSG do modelo, em texto |
| OBJ (.obj) | Malha com cor, para outros programas 3D |
| PDF (.pdf) | Desenho 2D em PDF |

O 3MF merece atenção: ele guarda a **unidade** (milímetros) dentro do arquivo, então o fatiador não precisa adivinhar — e guarda **cor** e **vários objetos** num arquivo só. Na 2026.12-RC2, a exportação de 3MF (inclusive colorido, via Manifold) funciona direto do menu. Se o seu fatiador aceita 3MF — PrusaSlicer, OrcaSlicer, Bambu Studio e Cura aceitam — prefira o 3MF ao STL: ele elimina a armadilha da escala de uma vez.

**A armadilha da escala.** Importe o `cubo20.stl` no seu fatiador e confira o tamanho: tem que dizer 20 × 20 × 20 mm. Se disser 20 × 20 × 20, acabou — o ciclo está fechado: código, F5, F6, STL, fatiador, 20 mm. Se disser 0,02 mm, 2000 mm ou qualquer outra coisa, o problema é a unidade que o fatiador assumiu (Capítulo 12.2). Não ajuste a escala no fatiador para "compensar": ajuste o modelo, no código, até o STL sair com os números certos. O fatiador é o juiz, não o corretor.

## 3.6 O ciclo de trabalho: escrever, ver, renderizar, exportar, verificar

O ciclo completo do OpenSCAD para impressão 3D tem cinco passos, e este guia vai repeti-lo em todos os projetos:

1. **Escrever** — o código no editor, com medidas em milímetros e comentários dizendo o porquê.
2. **Ver** — F5, a pré-visualização rápida, para conferir a forma.
3. **Renderizar** — F6, a geometria exata, para produzir o sólido final.
4. **Exportar** — STL (ou 3MF) pelo menu Exportar.
5. **Verificar** — ler o arquivo de volta e conferir medidas e volume.

O passo 5 é o que separa este guia dos tutoriais que param no passo 4. Verificar é abrir o STL exportado e confirmar que ele tem o tamanho e o volume que o código promete — e este guia faz isso com todos os projetos, lendo os arquivos de volta. Para o cubo, a verificação é trivial e, por isso mesmo, é o lugar de aprender o método:

```
cubo20.stl: 12 triângulos, volume 8.000,0 mm³,
caixa 20,00 x 20,00 x 20,00 mm, arestas não-manifold: 0
```

Volume 8.000 mm³ — 20 × 20 × 20, exato. Caixa envolvente 20 × 20 × 20 mm — exato. Zero arestas não-manifold — a malha é fechada, sem buracos: cada aresta pertence a exatamente dois triângulos, que é a definição de uma malha imprimível. Quando um desses três números divergir do esperado, há um erro no modelo — e os Capítulos 5, 7 e 12 mostram como encontrá-lo.

Há três formas de verificar, e vale conhecer as três — porque cada uma responde a uma pergunta diferente:

- **O próprio OpenSCAD** — abra um arquivo novo, escreva `import("cubo20.stl");`, pressione F5 e confira a forma e o tamanho na régua. É a verificação mais rápida: dez segundos, sem sair do programa. A pergunta que ela responde é: *o arquivo tem a forma certa?*
- **O fatiador** — importe o STL e leia as três medidas e o volume que ele mostra. É a verificação que importa para a impressão: o fatiador é o próximo passo do arquivo, e se ele lê o tamanho errado, a impressão sai errada. A pergunta que ela responde é: *o fatiador entendeu o arquivo?*
- **Um verificador de malha** — um programa que lê o STL e conta os triângulos, calcula o volume e procura arestas não-manifold. É a verificação mais completa: ela diz se a malha é fechada, e fecha a conta do volume contra o cálculo de cabeça. A pergunta que ela responde é: *a malha está sã?*

Este guia usou as três — e todos os números citados (volumes, triângulos, caixas envolventes, arestas não-manifold) vêm da terceira, a mais exigente. O método é o mesmo para todos os projetos: exportar, ler de volta, comparar com a conta de cabeça. Quando o número não bate, o modelo tem um erro — e o guia conta onde estava. O furo do suporte em L (Capítulo 5.4) e o facetamento dos furos (Capítulo 4.5) foram encontrados exatamente assim: o volume lido não era o volume calculado, e a diferença apontou o erro.

> **Dica:** você não precisa de um programa externo para verificar o STL: o próprio OpenSCAD lê o arquivo de volta com `import("cubo20.stl");` — abra um arquivo novo, escreva essa linha, pressione F5 e confira a forma e o tamanho na régua. E o fatiador mostra o volume da peça ao importar. A verificação leva dez segundos e evita a surpresa de descobrir o erro com a impressão já na metade.

## 3.7 O cubo de calibração: imprimir o primeiro teste

O cubo de 20 mm não é só um exercício: é o **cubo de calibração**, a primeira impressão de qualquer impressora. Fatie o `cubo20.stl` com o seu perfil padrão — PLA, bico 0,4 mm, camada 0,2 mm, sem suportes — e imprima. Depois, meça com um paquímetro: cada lado tem que ter 20,0 mm (tolerância de ±0,2 mm numa impressora calibrada). Se medir 20,4 mm, a impressora está com sobre-extrusão ou a correia folgada; se medir 19,6 mm, há sub-extrusão ou retração demais. O cubo não mente: ele é a régua da sua impressora.

Guarde o `cubo20.scad` e o `cubo20.stl`: eles são a referência contra a qual todos os outros modelos deste guia serão medidos. E guarde o hábito: **escrever, F5, F6, exportar, verificar**. É o ciclo inteiro, e ele cabe numa linha de código.

## 3.8 O que o console diz (e como ler)

O console, embaixo da tela, é o lugar onde o OpenSCAD fala com você — e ele fala sempre, mesmo quando tudo dá certo. Depois de um F5, o console mostra algo assim:

```
Compiling design (CSG Tree generation)...
Normalized tree has 1 elements!
Compile and preview finished. Total rendering time: 0:00:00.024
```

Três linhas, três informações: o programa compilou o desenho (a árvore CSG), a árvore tem 1 elemento (o cubo), e a pré-visualização levou 24 milissegundos. Depois de um F6, o console mostra o render completo — e, se houver um `echo()`, os valores que você pediu:

```
ECHO: "largura_base =", 60
```

As mensagens têm três níveis, e vale saber distinguir:

- **ECHO:** — é o seu `echo()` falando. Não é erro: é informação que você pediu. Leia os valores e confira as contas.
- **WARNING:** — é um aviso: o programa continuou, mas algo não saiu como esperado. `WARNING: Ignoring unknown module 'metric_bolt'` significa que um módulo não existe — e a peça que ele faria não foi construída. `WARNING: The file 'x.png' couldn't be opened` significa que o arquivo não foi encontrado. Um WARNING nunca é "só um aviso": é um modelo incompleto ou errado, com o programa avisando.
- **ERROR:** — é um erro: a compilação parou. `ERROR: Assertion ... failed` é um `assert()` que falhou. `ERROR: Current top level object is empty` é um modelo que não gerou geometria nenhuma — o arquivo só tem variáveis, ou o `surface()` não achou a imagem. Com um ERROR, não há modelo: o viewport fica vazio e o STL não sai.

> **Na prática:** leia o console a cada F5 — não só quando algo dá errado. O tempo de renderização diz se o modelo está ficando pesado (`Total rendering time: 0:00:00.024` no cubo, segundos num modelo com `minkowski()`); o tamanho da árvore diz se o modelo está ficando complexo (`Normalized tree has 1 elements!` no cubo, centenas num modelo com `for` de vinte furos). E quando o modelo sair errado, o console é o primeiro lugar a olhar — nove em cada dez vezes, a resposta está lá, com o nome do problema escrito.

---

# Capítulo 4 — Primitivas 2D e 3D

## 4.1 O vocabulário: poucos comandos, infinitas peças

Toda peça do OpenSCAD é feita com um vocabulário pequeno: **oito primitivas** (quatro 2D e quatro 3D), **três operações booleanas** (Capítulo 5) e **seis transformações** (Capítulo 6). Este capítulo apresenta as oito primitivas — o que cada uma faz, que parâmetros aceita e quando usar. Não decore: consulte. O Apêndice B tem a mesma lista em formato de referência rápida.

A primeira regra das primitivas: **toda medida é um número em milímetros, e todo parâmetro tem um nome**. Você pode escrever `cube(20)` — um cubo de 20 mm de lado — ou `cube([20, 20, 20])` — o mesmo cubo, com as três medidas explícitas. Pode escrever `cylinder(h = 10, r = 5)` — com os parâmetros nomeados — ou `cylinder(10, 5)` — na ordem. Os dois funcionam; o nomeado é mais legível, e este guia usa o nomeado sempre que a ordem não é óbvia. Um código que você entende daqui a seis meses vale mais que um código curto.

## 4.2 As primitivas 2D: círculo, quadrado, polígono e texto

As primitivas 2D desenham formas planas, no plano XY. Sozinhas, elas não imprimem nada — uma forma 2D não tem espessura — mas são a matéria-prima do Capítulo 8, onde viram sólidos por extrusão, e do Capítulo 9, onde viram texto e corte a laser. Na pré-visualização, elas aparecem em verde, planas sobre o plano XY.

```
circle(r = 10);
translate([30, 0]) square([20, 15]);
translate([60, 0]) polygon(points = [[0, 0], [18, 0], [9, 16]]);
translate([85, -2]) text("3D", size = 12);
```

![As quatro primitivas 2D: círculo, quadrado, polígono e texto](imagens/cap-04-01.png)

**`circle(raio | d = diâmetro)`** — o círculo. Use `r` para o raio ou `d` para o diâmetro — nunca os dois. `circle(r = 10)` é um círculo de 20 mm de diâmetro, centrado na origem. É a primitiva mais usada do 2D: furos, discos, perfis redondos, tudo começa nela. O número de lados do círculo depende do facetamento (`$fn`, `$fa`, `$fs` — Capítulo 4.5): com o padrão, um círculo de 20 mm tem cerca de 32 lados, e parece redondo na tela e na impressão.

**`square(tamanho, center)`** — o quadrado e o retângulo. `square(20)` é um quadrado de 20 × 20 mm; `square([20, 15])` é um retângulo de 20 × 15 mm. Com `center = true`, ele fica centrado na origem; sem, nasce com um canto na origem — igual ao cubo. É o perfil de bases, tampas e paredes.

**`polygon([pontos])`** — o polígono livre. Você dá a lista de pontos e ele liga um ao outro, na ordem. `polygon(points = [[0, 0], [18, 0], [9, 16]])` é um triângulo. É a primitiva do perfil sob medida: qualquer forma plana que não é círculo nem retângulo é um polígono. Os pontos têm que formar um contorno fechado e sem auto-interseção — se o polígono se cruzar, o resultado é indefinido e o console avisa.

**`text(texto, size, font, ...)`** — o texto. `text("3D", size = 12)` escreve "3D" com 12 mm de altura, no plano XY. Os parâmetros úteis: `size` (a altura da letra), `font` (o nome da fonte — "Liberation Sans" é o padrão), `halign` (`"left"`, `"center"`, `"right"`), `valign` (`"baseline"`, `"top"`, `"center"`, `"bottom"`), `spacing` (o espaço entre letras) e `direction` (`"ltr"`, `"rtl"`, `"ttb"`, `"btt"`). O Capítulo 9 usa o texto para gravar nomes e marcas nas peças.

## 4.3 As primitivas 3D: esfera, cubo, cilindro e poliedro

As primitivas 3D são os blocos de construção. Quatro comandos, e tudo o mais é combinação deles.

```
sphere(r = 10);
translate([30, 0, 0]) cube([18, 18, 18]);
translate([65, 0, 0]) cylinder(h = 18, r1 = 10, r2 = 6);
translate([95, 0, 0]) polyhedron(
    points = [[0, 0, 0], [18, 0, 0], [9, 16, 0], [9, 5, 14]],
    faces = [[0, 1, 2], [0, 3, 1], [1, 3, 2], [2, 3, 0]]);
```

![As quatro primitivas 3D: esfera, cubo, cilindro e poliedro](imagens/cap-04-02.png)

**`sphere(raio | d = diâmetro)`** — a esfera. `sphere(r = 10)` é uma esfera de 20 mm de diâmetro, centrada na origem. É a primitiva mais cara em triângulos: com o facetamento padrão, uma esfera de 20 mm tem centenas de faces. Use-a para cantos arredondados (via `minkowski`, Capítulo 6), botões e formas orgânicas — nunca como "cilindro achatado", que é o trabalho do cilindro.

**`cube(tamanho, center)`** — o cubo e o paralelepípedo. `cube(20)` é um cubo de 20 mm; `cube([60, 40, 5])` é uma placa de 60 × 40 × 5 mm. É a primitiva mais usada do guia inteiro: bases, paredes, tampas, caixas. Com `center = true`, centra na origem; sem, nasce com um canto na origem. Dois cubos e uma diferença fazem um suporte; três cubos e duas diferenças fazem uma caixa.

**`cylinder(h, r | d, center)`** — o cilindro e o cone. `cylinder(h = 18, r = 10)` é um cilindro de 20 mm de diâmetro e 18 mm de altura. Com `r1` e `r2` (ou `d1` e `d2`), vira um tronco de cone: `cylinder(h = 18, r1 = 10, r2 = 6)` tem 20 mm embaixo e 12 mm em cima. Com `center = true`, centra na altura. O cilindro é o furo (Capítulo 5), o eixo, o pino e a coluna — e o seu facetamento é o assunto do Capítulo 4.5.

**`polyhedron(pontos, faces, convexity)`** — o poliedro livre. Você dá os pontos (vértices) e as faces (listas de índices dos pontos, em ordem anti-horária vista de fora), e ele constrói o sólido. É a primitiva do sólido sob medida — uma pirâmide, uma cunha, um sólido que não é cubo, esfera nem cilindro. É também a mais fácil de errar: se uma face estiver com os índices na ordem errada (horária em vez de anti-horária), o sólido fica com a face invertida e o render falha. Use-a quando precisar; quando não precisar, prefira as outras três.

## 4.4 `center = true`: onde a peça nasce

Toda primitiva nasce num lugar padrão, e esse lugar muda o resto do código. O cubo e o quadrado nascem com um canto na origem; a esfera, o círculo e o cilindro nascem centrados na origem. Essa diferença é a fonte de metade dos erros de posicionamento de quem começa: você translada um cubo achando que ele está centrado, e ele está deslocado de metade do tamanho.

O parâmetro `center = true` resolve: `cube([20, 20, 20], center = true)` centra o cubo na origem, e `cylinder(h = 10, d = 5, center = true)` centra o cilindro na altura. A regra deste guia é simples: **centre tudo o que for simétrico** (cilindros de furo, esferas, peças que giram) e **deixe no canto o que for empilhado** (bases, paredes, caixas — que nascem no chão, em Z = 0, e crescem para cima). O suporte em L do Capítulo 5 usa as duas convenções: a base nasce no canto (Z = 0, no chão) e os cilindros dos furos nascem centrados (para atravessar a parede dos dois lados).

> **Exemplo:** um furo no meio de uma placa de 60 × 40 × 5 mm. A placa nasce no canto: `cube([60, 40, 5])`. O furo é um cilindro de Ø 5 mm que atravessa a placa na vertical: `translate([30, 20, -1]) cylinder(h = 7, d = 5);` — centrado em X = 30 e Y = 20 (o meio da placa), começando 1 mm abaixo dela (Z = −1) e com 7 mm de altura (1 mm de folga em cima e embaixo, para garantir que o corte atravesse). A folga de 1 mm é um hábito: cilindros de corte que terminam *exatamente* na face do sólido deixam faces coincidentes, e faces coincidentes são a fonte de erros de renderização (Capítulo 12.8). Corte sempre 1 mm além.

## 4.5 `$fn`, `$fa` e `$fs`: quantos lados tem um círculo

Um círculo perfeito não existe no OpenSCAD: todo círculo é um polígono com muitos lados, e toda esfera é um poliedro com muitas faces. Três variáveis especiais controlam quantos lados:

- **`$fn`** — o número de lados, exato. `$fn = 64` num cilindro dá 64 lados. Se `$fn` for zero (o padrão), o programa calcula sozinho a partir de `$fa` e `$fs`.
- **`$fa`** — o ângulo mínimo por lado, em graus. O padrão é **12°**: um círculo tem no mínimo 360/12 = 30 lados. Diminuir o `$fa` arredonda mais; aumentar, facetiza mais.
- **`$fs`** — o tamanho mínimo do lado, em milímetros. O padrão é **2 mm**: nenhum lado de curva tem menos de 2 mm. Num círculo pequeno, é o `$fs` que manda — um cilindro de Ø 5 mm tem circunferência de 15,7 mm, e 15,7/2 dá 8 lados. É por isso que os furos do suporte em L saem octogonais no padrão — e é por isso que o volume medido (17.823,2 mm³) é maior que o ideal (17.803,7 mm³): o furo poligonal remove menos material que o furo circular.

A regra prática: **deixe o padrão enquanto modela, e ajuste só no fim, só onde importa**. Para um furo de parafuso que precisa ter o diâmetro certo, escreva `cylinder(h = 10, d = 5, $fn = 64);` — 64 lados, erro de diâmetro desprezível. Para uma esfera decorativa, o padrão basta. E nunca coloque `$fn = 200` em tudo: o tempo de renderização cresce com o número de faces, e um `$fn` alto num modelo grande é o motivo mais comum de renderização lenta (Capítulo 12.10). O Apêndice A documenta as três variáveis com os valores usados neste guia.

![O mesmo cilindro com $fn = 6, 12 e 64: hexágono, dodecágono e círculo aparente](imagens/cap-04-03.png)

> **Atenção:** `$fn`, `$fa` e `$fs` são variáveis *especiais* — o cifrão faz parte do nome, e elas valem para tudo o que está dentro do escopo onde foram definidas. Escrever `$fn = 64;` no começo do arquivo muda todos os cilindros e esferas do arquivo; escrever `cylinder(h = 10, d = 5, $fn = 64);` muda só aquele cilindro. Prefira o parâmetro local ao global: um `$fn` global alto deixa o arquivo inteiro lento, e um `$fn` local alto deixa só o furo preciso.

## 4.6 polyhedron: o poliedro livre

Há formas que nenhuma primitiva descreve — uma pirâmide de base quadrada, uma cunha, um tetraedro. Para elas existe o `polyhedron()`: você dá os **vértices** (a lista de pontos) e as **faces** (a lista de faces, cada uma com os índices dos vértices, em ordem) — e o OpenSCAD constrói o sólido.

```
// pirâmide de base 20 x 20 mm e altura 20 mm
polyhedron(
    points = [[0, 0, 0], [20, 0, 0], [20, 20, 0], [0, 20, 0], [10, 10, 20]],
    faces = [[0, 1, 2, 3], [0, 1, 4], [1, 2, 4], [2, 3, 4], [3, 0, 4]]
);
```

Os cinco pontos: os quatro cantos da base (Z = 0) e o ápice (10, 10, 20). As cinco faces: a base `[0, 1, 2, 3]` e os quatro triângulos laterais, cada um com dois cantos da base e o ápice. O volume é 2.666,7 mm³ — um terço da base (400 mm²) vezes a altura (20 mm), exatamente o volume de uma pirâmide — e a malha tem 6 triângulos, zero arestas não-manifold. É o `polyhedron()` verificado neste guia.

A regra que não pode ser quebrada: **as faces têm que estar em ordem consistente** — todos os triângulos com os vértices no mesmo sentido (horário ou anti-horário, vistos de fora), de modo que as normais apontem para fora. Se uma face estiver invertida, o sólido fica com a face "para dentro" e o render falha — ou o sólido sai com um buraco. A maneira de conferir é o F6: se o sólido renderizar e exportar sem erro, as faces estão certas. Se o console reclamar de "non-manifold" ou o STL sair vazio, inverta a ordem dos vértices da face suspeita.

> **Na prática:** o `polyhedron()` é a última primitiva que você vai usar — e a mais poderosa. Use-o para as formas que não existem nas primitivas: cunhas, pirâmides, chanfros irregulares, adaptadores com faces inclinadas. E lembre: um `polyhedron()` com poucos vértices é mais fácil de verificar que um com muitos — se a forma tiver mais de vinte vértices, vale desenhar o perfil 2D e usar `linear_extrude()` (Capítulo 8) em vez de listar vértices à mão.

---

# Capítulo 5 — CSG: union, difference, intersection

## 5.1 As três operações

Toda peça do OpenSCAD é uma combinação de três operações. São só três — e com elas dá para fazer qualquer sólido que uma impressora 3D consiga imprimir:

- **`union()`** — junta dois ou mais sólidos num só. É a cola.
- **`difference()`** — subtrai um ou mais sólidos do primeiro. É a furadeira, a fresa e a serra.
- **`intersection()`** — mantém só o que é comum a todos os sólidos. É o molde.

A sintaxe é a mesma nas três: a operação recebe os sólidos como "filhos", entre chaves. Na `difference()`, o **primeiro** filho é o sólido que fica, e os demais são os que cortam. Na `union()` e na `intersection()`, a ordem não importa — todos os filhos participam por igual.

```
union() {
    cube([20, 20, 20]);
    translate([12, 12, 0]) cube([20, 20, 20]);
}

difference() {
    cube([20, 20, 20]);
    translate([10, 10, -1]) cylinder(h = 22, d = 12);
}

intersection() {
    cube([20, 20, 20]);
    translate([10, 10, 10]) sphere(r = 14);
}
```

![CSG: union (dois cubos viram um sólido), difference (o cilindro vira furo) e intersection (só o que é comum)](imagens/cap-05-02.png)

O resultado da `union()` acima é um sólido só, em forma de "L" deitado: os dois cubos se sobrepõem num quadrado de 8 × 8 mm, e a união funde tudo. O resultado da `difference()` é um cubo com um furo redondo de Ø 12 mm atravessando de cima a baixo. O resultado da `intersection()` é o pedaço do cubo que está dentro da esfera — um cubo de cantos arredondados, com as faces abauladas. Três operações, três peças diferentes, a partir dos mesmos blocos.

> **Dica:** pense em CSG como marcenaria. A `union()` é colar duas tábuas. A `difference()` é furar com a furadeira — e a broca (o cilindro) some no processo, só fica o furo. A `intersection()` é cortar com a serra seguindo o molde — só fica o que estava dentro do molde. Se você já furou uma tábua, já sabe `difference()`; o resto é sintaxe.

## 5.2 A peça: base, parede e dois furos

O suporte em L é a peça funcional do guia: uma base que se apoia na mesa, uma parede vertical que se apoia na base, e dois furos na parede para parafusar alguma coisa. As medidas:

- **Base:** 60 × 40 × 5 mm — uma placa deitada no chão (Z = 0 a 5).
- **Parede:** 40 × 5 × 30 mm — uma placa em pé, na borda de trás da base (Y = 35 a 40, Z = 5 a 35), centrada na largura (X = 10 a 50).
- **Furos:** dois furos de Ø 5 mm na parede, a 20 mm de altura (Z = 20), em X = 20 e X = 40 — ou seja, a 10 mm de cada borda da parede.

A peça inteira é uma `difference()` de uma `union()`: primeiro junta a base e a parede, depois subtrai os dois cilindros. É o padrão de construção de quase toda peça funcional: **uma união para montar, uma diferença para furar**.

## 5.3 A base e a parede: dois cubos

A base nasce no canto: `cube([60, 40, 5])` ocupa de (0, 0, 0) a (60, 40, 5). A parede precisa nascer em pé, na borda de trás: ela tem 40 mm de largura (X), 5 mm de espessura (Y) e 30 mm de altura (Z), e o seu canto inferior é o ponto (10, 35, 5) — 10 mm da borda esquerda da base, encostada na borda de trás (Y = 35, porque a base vai até Y = 40 e a parede tem 5 mm), apoiada sobre a base (Z = 5). Em código:

```
union() {
    cube([60, 40, 5]);                    // base
    translate([10, 35, 5]) cube([40, 5, 30]); // parede
}
```

O `translate([10, 35, 5])` move a parede do canto da origem para o lugar dela. Sem ele, a parede nasceria em cima da base, no canto (0, 0, 5) — e o suporte ficaria torto. A conta do posicionamento é sempre a mesma: **onde está o canto do sólido, e para onde ele tem que ir**. Desenhe no papel antes de escrever: um retângulo 60 × 40 para a base, um retângulo 40 × 5 para a parede, com as cotas. O código é a transcrição do desenho.

## 5.4 Os furos: cortar com cilindros

Os furos são dois cilindros que atravessam a parede no eixo Y — da frente para trás. Cada cilindro tem Ø 5 mm e 10 mm de comprimento (a parede tem 5 mm; 10 mm dá 2,5 mm de folga de cada lado, para garantir o corte). O centro do furo fica a 20 mm de altura (Z = 20) e no meio da espessura da parede (Y = 37,5).

O cilindro nasce na vertical (ao longo de Z). Para deitá-lo ao longo de Y, gira-se 90° em torno de X: `rotate([90, 0, 0])`. E para atravessar a parede dos dois lados com folga, centra-se o cilindro: `center = true`. O código completo do furo:

```
translate([20, 37.5, 20]) rotate([90, 0, 0]) cylinder(h = 10, d = 5, center = true);
```

Lê-se de dentro para fora: o cilindro nasce, gira 90° em torno de X (fica deitado ao longo de Y), e então é movido para (20, 37,5, 20). A ordem das transformações importa — e é a fonte do erro mais comum deste capítulo, documentado no 12.5: `translate() rotate()` não é a mesma coisa que `rotate() translate()`. A regra é: **a transformação mais próxima do sólido acontece primeiro**. Aqui, o `rotate` está mais perto do cilindro, então o cilindro gira primeiro e depois é movido. Se a ordem fosse invertida, o cilindro seria movido primeiro e depois girado em torno da origem — e pararia num lugar completamente diferente.

O arquivo completo do suporte:

```
// Suporte em L — base 60 x 40 x 5 mm, parede 40 x 5 x 30 mm,
// dois furos de 5 mm de diâmetro na parede.
difference() {
    union() {
        cube([60, 40, 5]);                    // base
        translate([10, 35, 5]) cube([40, 5, 30]); // parede
    }
    // furos na parede (eixo Y, através dos 5 mm da parede):
    // o cilindro é girado para o eixo Y e centrado na parede (y = 37,5).
    translate([20, 37.5, 20]) rotate([90, 0, 0]) cylinder(h = 10, d = 5, center = true);
    translate([40, 37.5, 20]) rotate([90, 0, 0]) cylinder(h = 10, d = 5, center = true);
}
```

Pressione F5. O suporte aparece: a base dourada, a parede em pé, os dois furos vazados — na pré-visualização, os furos aparecem como cilindros translúcidos dentro da parede, e o corte como uma sombra verde. Pressione F6: os furos ficam vazados de verdade.

![O suporte em L pré-visualizado: base, parede e os dois furos](imagens/cap-05-01.png)

## 5.5 O resultado: medir e conferir

Exporte com F6 e **Arquivo → Exportar → Export as STL...** — `suporte-l.stl` — e leia o arquivo de volta:

```
suporte-l.stl: 100 triângulos, volume 17.823,2 mm³,
caixa 60,00 x 40,00 x 35,00 mm, arestas não-manifold: 0
```

A caixa envolvente é 60 × 40 × 35 mm — a base (60 × 40 × 5) mais a parede (30 mm acima da base): 5 + 30 = 35. Correto. O volume é 17.823,2 mm³. A conta ideal seria 18.000,0 mm³ (base 12.000 + parede 6.000) menos dois furos de Ø 5 mm × 5 mm de profundidade: cada furo ideal remove π × 2,5² × 5 = 98,2 mm³, e dois furos removem 196,3 mm³ — o ideal seria 17.803,7 mm³. O medido é 19,5 mm³ maior. Por quê?

Porque o furo não é um círculo: com o facetamento padrão (`$fa = 12°`, `$fs = 2 mm`), um cilindro de Ø 5 mm tem **8 lados** — a circunferência de 15,7 mm dividida pelo lado mínimo de 2 mm dá 8. O furo é um octógono, e um octógono tem menos área que o círculo: 17,68 mm² contra 19,63 mm². Cada furo remove 88,4 mm³ em vez de 98,2 mm³, e os dois juntos removem 176,8 mm³ em vez de 196,3 mm³. A diferença de 19,5 mm³ é exatamente essa. Não é erro de modelo: é o facetamento padrão. E é por isso que o Capítulo 4.5 existe: para um furo de parafuso que precisa ter o diâmetro certo, escreva `$fn = 64` no cilindro do furo — aí o furo fica redondo de verdade, e o volume fica 17.803,9 mm³, a 0,2 mm³ do ideal.

> **Na prática:** 19,5 mm³ num suporte de 17.823 mm³ é 0,1% — irrelevante para a impressão. Um parafuso M5 passa num furo octogonal de 5 mm sem notar a diferença. Mas o princípio importa: **o OpenSCAD mostra o que o facetamento faz, e o volume medido é a prova**. Quando um dia um furo sair apertado demais na impressão, a primeira hipótese é o facetamento — e a correção é um `$fn` no cilindro, não uma lima na peça.

## 5.6 Unir, subtrair, intersectar: quando usar cada um

- **`union()`** — sempre que a peça é a soma de partes: base + parede, caixa + ressalto, flange + tubo. Se duas partes se sobrepõem, a união funde: não fica costura, não fica parede interna. Duas partes que só se tocam numa face ou numa aresta também se unem — mas cuidado: sólidos que se tocam só numa aresta podem dar erro de renderização no CGAL (o Manifold tolera melhor; Capítulo 12.8). Quando possível, sobreponha as partes em 0,1 mm em vez de encostar face com face.
- **`difference()`** — sempre que falta material: furos, rasgos, rebaixos, interiores ocos. O primeiro filho é a peça; os demais são as ferramentas de corte. Uma diferença pode ter dezenas de ferramentas — o suporte tem duas, a caixa do Capítulo 10 tem uma, um painel de conectores pode ter vinte.
- **`intersection()`** — raramente, mas insubstituível quando aparece: chanfros por corte, peças que são "o que sobra" de dois sólidos, lentes e formas abauladas. Se você nunca usou, não se preocupe: a maioria das peças funcionais usa só `union()` e `difference()`.

E as três podem se aninhar: uma `difference()` dentro de uma `union()`, uma `union()` dentro de uma `difference()`. A caixa com tampa do Capítulo 10 é uma `difference()` (a caixa menos o interior) dentro de nada — e a tampa é uma `union()` (a placa mais o ressalto). O suporte paramétrico do Capítulo 7 é uma `difference()` de uma `union()` com um `for` dentro. A árvore CSG cresce com o modelo, e o console mostra o tamanho dela a cada compilação (`Normalized tree has N elements!`).

## 5.7 render() e convexity: quando a pré-visualização engasga

A pré-visualização (F5) usa o OpenCSG, que desenha as operações booleanas na tela sem calculá-las de verdade — por isso é rápida. O preço é que ela precisa saber quantas vezes um raio de visão pode atravessar o modelo: esse número é o **`convexity`**. Num modelo simples, o padrão (`convexity = 1`) basta. Num modelo com muitas intersecções — um `difference()` com vinte furos, um `intersection()` de formas curvas — a pré-visualização pode mostrar artefatos: furos que piscam, faces que somem e voltam quando você gira o modelo. O erro não está no modelo: está na pré-visualização.

A correção é o comando `render()`, que força o cálculo da geometria naquele trecho — o F6 em miniatura, só para aquela parte:

```
render(convexity = 10)
difference() {
    cube([60, 40, 5]);
    for (i = [0:19]) translate([3 + i * 3, 20, 0]) cylinder(h = 10, d = 2);
}
```

O `render()` resolve os artefatos, e custa tempo: o trecho renderizado demora o tempo de um F6. Use-o só onde a pré-visualização engasga — e tire-o quando o modelo estiver pronto, ou o F5 fica tão lento quanto o F6. O `convexity` é o número de vezes que um raio atravessa o sólido: 1 para um cubo, 2 para um tubo oco, 10 para um modelo com muitos furos. O valor exato não precisa ser calculado: 10 resolve quase tudo, e o console avisa quando precisa de mais.

> **Na prática:** se a pré-visualização mostra o modelo "piscando" ao girar, não é bug do programa e não é erro do modelo — é `convexity`. Envolva o trecho suspeito em `render(convexity = 10)` e o artefato some. Se o F6 já renderiza certo, o modelo está certo: a pré-visualização é só a pré-visualização, e o Capítulo 3.5 mostra a diferença entre as duas.

## 5.8 A ordem das operações importa

As operações booleanas não são comutativas — a ordem em que você as escreve muda o resultado. Três regras valem decorar:

**Na `difference()`, o primeiro filho é a peça.** Tudo o que vem depois é ferramenta de corte. Trocar a ordem — colocar o cilindro do furo antes do cubo da base — corta o cubo do cilindro, e o resultado é um cilindro furado pelo cubo, não uma base furada. Se a peça sumiu depois de uma `difference()`, a primeira coisa a conferir é a ordem dos filhos.

**Na `union()`, a ordem não importa — mas a sobreposição, sim.** Duas partes que se tocam só numa face ou numa aresta se unem, mas a junção é frágil no render: o CGAL, em especial, pode reclamar de sólidos que se tocam só numa aresta (Capítulo 12.8). Sobreponha as partes em 0,1 mm em vez de encostar face com face: a união fica sólida, e 0,1 mm não aparece na impressão.

**O aninhamento é a ordem.** Uma `difference()` dentro de uma `union()` corta só a parte de dentro; uma `union()` dentro de uma `difference()` corta a soma das partes. O suporte paramétrico do Capítulo 7 é uma `difference()` de uma `union()` com um `for` dentro — e a ordem é: primeiro une a base com a parede, depois corta os furos. Se a ordem fosse inversa — cortar os furos da base e da parede separadamente, depois unir — o resultado seria o mesmo, mas o código seria mais longo e mais frágil. A regra: **monte primeiro, corte depois**. É o hábito que mantém a árvore CSG legível — e legível é o que faz um modelo durar.

---

# Capítulo 6 — Transformações

## 6.1 Mover, girar, espelhar, escalar

As primitivas nascem num lugar fixo — o cubo no canto da origem, a esfera no centro — e as **transformações** as colocam onde você quer, do jeito que você quer. São seis, e este capítulo usa cinco delas:

| Transformação | O que faz | Exemplo |
|---|---|---|
| `translate([x, y, z])` | Move o sólido | `translate([10, 35, 5]) cube([40, 5, 30]);` |
| `rotate([x, y, z])` | Gira em torno dos eixos X, Y, Z (em graus) | `rotate([90, 0, 0]) cylinder(h = 10, d = 5);` |
| `rotate(a, [x, y, z])` | Gira `a` graus em torno do eixo `[x, y, z]` | `rotate(45, [0, 0, 1]) cube(20);` |
| `scale([x, y, z])` | Estica ou encolhe em cada eixo | `scale([1, 0.6, 1.8]) cube([15, 15, 15]);` |
| `mirror([x, y, z])` | Espelha num plano | `mirror([1, 0, 0]) cube(20);` |
| `multmatrix(m)` | Aplica uma matriz 4×4 qualquer | Para casos especiais (Apêndice B) |

A sintaxe é sempre a mesma: a transformação vem antes do sólido, e vale para tudo o que está dentro das chaves — um sólido ou um grupo inteiro. `translate([30, 0, 0]) cube([15, 15, 15]);` move um cubo; `translate([30, 0, 0]) { cube([15, 15, 15]); sphere(r = 5); }` move o cubo e a esfera juntos.

```
cube([15, 15, 15]);
translate([30, 0, 0]) cube([15, 15, 15]);
translate([60, 0, 0]) rotate([0, 0, 45]) cube([15, 15, 15]);
translate([90, 0, 0]) scale([1, 0.6, 1.8]) cube([15, 15, 15]);
translate([120, 0, 0]) mirror([1, 0, 0]) rotate([0, 0, 45]) cube([15, 15, 15]);
```

![Transformações: o mesmo cubo original, movido, girado 45°, escalado e espelhado](imagens/cap-06-01.png)

## 6.2 `translate`: a mais usada

O `translate()` move o sólido de um lugar para outro, sem girar e sem deformar. É a transformação que você mais vai escrever — quase todo sólido tem um `translate()` na frente. A conta é sempre: **para onde vai o ponto de referência do sólido**. Para um cubo que nasce no canto, o ponto de referência é o canto (0, 0, 0); para um cilindro centrado, é o centro.

Um erro comum é transladar "de cabeça": escrever `translate([10, 35, 5])` quando a parede deveria ir para (10, 35, 5) *a partir do lugar onde ela já está*. Não: o `translate()` é absoluto, não relativo. Ele move o sólido da origem para o ponto dado — sempre. Se a parede já foi movida uma vez, um segundo `translate()` move a partir da origem de novo, não a partir da posição atual. Para mover em passos, some os vetores num único `translate()`, ou aninhe: `translate([10, 0, 0]) translate([0, 35, 0]) ...` — que é a mesma coisa que `translate([10, 35, 0])`, porque translações se somam.

## 6.3 `rotate`: girar sem sair do lugar — ou saindo

O `rotate([x, y, z])` gira o sólido em torno dos três eixos, **nessa ordem**: primeiro em torno de X, depois de Y, depois de Z — e sempre em torno da **origem**, não em torno do centro do sólido. Essa é a segunda fonte de erros de posicionamento: `rotate([0, 0, 45]) cube([15, 15, 15]);` gira o cubo 45° em torno da origem, e como o cubo nasce no canto (de (0,0,0) a (15,15,15)), ele gira como uma porta — o canto fica na origem e o resto varre um arco. O resultado é um cubo girado, mas deslocado.

Para girar um sólido em torno do **próprio centro**, o truque é: mova o sólido para a origem (centrado), gire, e mova de volta. Ou use `center = true` na primitiva e gire direto:

```
translate([60, 0, 0]) rotate([0, 0, 45]) cube([15, 15, 15], center = true);
```

Aqui o cubo nasce centrado na origem, gira 45° em torno do próprio centro, e só então é movido para X = 60. A ordem — girar primeiro (perto do sólido), mover depois (longe do sólido) — é a mesma regra do Capítulo 5.4: **a transformação mais próxima do sólido acontece primeiro**.

Os ângulos são sempre em **graus**, nunca em radianos. `rotate([90, 0, 0])` é um quarto de volta em torno de X. Para girar em torno de um eixo arbitrário, use a segunda forma: `rotate(45, [0, 0, 1])` gira 45° em torno do eixo Z — o mesmo que `rotate([0, 0, 45])`, mas explícito.

> **Dica:** quando um modelo "saiu do lugar" depois de um `rotate()`, a causa é quase sempre a ordem das transformações. Releia a linha de dentro para fora: o que está mais perto do sólido acontece primeiro. Se o `translate()` está mais perto do sólido que o `rotate()`, o sólido é movido primeiro e girado depois — em torno da origem, não do lugar onde ele parou. Inverta a ordem e o modelo volta para o lugar.

## 6.4 `scale` e `mirror`: esticar e espelhar

O `scale([x, y, z])` multiplica as medidas do sólido em cada eixo: `scale([1, 0.6, 1.8]) cube([15, 15, 15]);` faz um paralelepípedo de 15 × 9 × 27 mm. É útil para adaptar uma peça pronta — um suporte desenhado para um tubo de 20 mm virar suporte para um tubo de 25 mm é um `scale()` — mas use com moderação: escalar também escala as paredes, os furos e as folgas, e uma peça escalada em 1,5× tem paredes 1,5× mais grossas. Para mudar uma medida sem mudar as outras, mude a variável (Capítulo 7), não a escala.

O `mirror([x, y, z])` espelha o sólido num plano: `mirror([1, 0, 0])` espelha no plano YZ (inverte o X). É a ferramenta das peças simétricas: modele um lado, espelhe, una. E é a ferramenta das peças "mão esquerda / mão direita": um suporte espelhado é outro suporte, sem redesenhar nada. Atenção: espelhar inverte a orientação das faces — o OpenSCAD corrige isso sozinho no render, mas na pré-visualização o modelo espelhado pode aparecer com as normais invertidas (o Capítulo 12.8 explica).

## 6.5 `color`: ver melhor, não imprimir colorido

O `color()` pinta o sólido na tela — e só na tela. `color("red") cube(20);` mostra o cubo vermelho no viewport; `color([1, 0, 0])` é o mesmo vermelho em RGB; `color("#FF0000")` é o mesmo em hexadecimal; `color("red", 0.5)` deixa o cubo meio transparente. A cor **não** vai para o STL (o STL não guarda cor) — mas **vai** para o 3MF, que guarda cor por objeto. É por isso que o suporte paramétrico do Capítulo 7 tem um parâmetro `cor`: no STL ele não faz diferença, no 3MF ele pinta a peça.

Use a cor para **organizar a vista**: a base de uma cor, a parede de outra, as ferramentas de corte de outra — e o modelo fica legível antes mesmo de renderizar. No suporte em L, `color("gold")` na base e na parede e nada nos cilindros de corte deixa claro o que é peça e o que é ferramenta. E use a transparência (`color("red", 0.3)`) para ver um sólido dentro do outro — um pino dentro de um furo, por exemplo — sem precisar cortar a peça.

## 6.6 `hull` e `minkowski`: a casca e o inchamento

Duas operações que não são booleanas, mas se comportam como transformações de forma — e resolvem dois problemas que as primitivas sozinhas não resolvem:

- **`hull()`** — a casca convexa: envolve dois ou mais sólidos com a menor "pele" que contém todos, como um elástico esticado ao redor deles. `hull()` de duas esferas é um cilindro com as pontas arredondadas — um "osso". É a ferramenta dos suportes orgânicos, das alças e das ligações suaves entre duas partes.
- **`minkowski()`** — a soma de Minkowski: "incha" um sólido com outro. `minkowski()` de um cubo com uma esfera de raio 3 é o cubo com todos os cantos arredondados em 3 mm. É a ferramenta do arredondamento — mas é cara: o tempo de renderização cresce muito, e num modelo grande pode levar minutos. Use para o arredondamento final, numa peça só, e nunca dentro de um `for`.

```
hull() {
    translate([0, 0, 0]) sphere(r = 8);
    translate([25, 0, 0]) sphere(r = 8);
}
translate([45, 0, 0]) minkowski() {
    cube([16, 16, 16]);
    sphere(r = 3);
}
```

![hull (a casca que envolve as duas esferas) e minkowski (o cubo inchado pela esfera, com cantos arredondados)](imagens/cap-06-02.png)

> **Atenção:** o `minkowski()` é a operação mais lenta do OpenSCAD. Um `minkowski()` de um cubo com uma esfera de raio 3 e `$fn` padrão leva segundos; com `$fn = 64`, leva minutos. A alternativa para cantos arredondados é a biblioteca BOSL2 — `cuboid([40, 30, 20], rounding = 3)` faz o mesmo em milissegundos (Capítulo 11). Guarde o `minkowski()` para quando a BOSL2 não resolver — e nunca o coloque dentro de um laço.

## 6.7 resize: o tamanho exato, custe o que custar

O `scale()` multiplica as medidas por um fator — e você precisa saber o fator. O `resize()` faz o inverso: você diz o **tamanho final** que quer, e ele calcula o fator sozinho. `resize([30, 0, 0])` estica o sólido até ter 30 mm no eixo X — e o `0` significa "não mexer neste eixo":

```
// Uma esfera de raio 10 vira um elipsoide de 30 mm de comprimento.
resize([30, 0, 0]) sphere(r = 10);
```

A esfera de 20 mm de diâmetro vira um elipsoide de 30 × 19,9 × 19,9 mm — o X esticado para 30 mm, o Y e o Z intactos (19,9 mm, não 20, por causa do facetamento da esfera — Capítulo 4.5). O `resize()` foi verificado neste guia: o STL exportado tem 6.169,3 mm³ e zero arestas não-manifold.

O uso real do `resize()` é o **modelo baixado com o tamanho errado**: você importa um STL de 45 mm que precisa ter 60 mm, e não quer calcular o fator (60/45 = 1,333...). `resize([60, 0, 0])` resolve — e `resize([60, 60, 60])` escala os três eixos para 60 mm. Mas atenção: o `resize()` com valores nos três eixos **distorce** o modelo se as proporções originais forem diferentes — um modelo de 45 × 30 × 20 mm redimensionado para 60 × 60 × 60 mm vira um cubo achatado, não um modelo maior. Para escalar sem distorcer, use `resize()` com o valor num eixo só, ou calcule o fator com `scale()`.

> **Na prática:** o `resize()` é o atalho da adaptação — importar, medir, redimensionar para o tamanho que precisa. E é a ferramenta da correção de escala: o STL que chegou em polegadas (Capítulo 12.2) pode ser corrigido com `resize()` em vez de `scale()` — `resize([25.4 * 20, 0, 0])` estica o eixo X para o tamanho certo, sem você calcular o fator.

## 6.8 multmatrix: a transformação de uma vez só

O `translate()`, o `rotate()` e o `scale()` são transformações separadas — e, quando uma peça precisa das três, você aninha os três comandos. O `multmatrix()` faz as três de uma vez: ele recebe uma **matriz 4 × 4** — a mesma matriz que os programas de CAD usam por dentro para representar qualquer transformação — e aplica a matriz ao sólido.

```
// O cubo de 20 mm, movido 10 mm no eixo X — a mesma coisa que translate([10, 0, 0]).
multmatrix([[1, 0, 0, 10], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])
    cube([20, 20, 20]);
```

A matriz tem quatro linhas e quatro colunas: as três primeiras colunas são a rotação e a escala, a quarta coluna é a translação (o `10` na primeira linha é o deslocamento em X). O resultado foi verificado neste guia: o cubo de 20 mm, movido 10 mm em X, com 8.000,0 mm³ e zero arestas não-manifold — idêntico ao `translate([10, 0, 0])`.

Você quase nunca vai escrever um `multmatrix()` à mão — a matriz é difícil de ler e fácil de errar. Ele existe para dois usos: **importar transformações de outros programas** (um arquivo que guarda a posição de uma peça como matriz) e **combinar transformações calculadas** (quando a rotação e a translação vêm de uma conta, e a matriz é o resultado da conta). Para o uso do dia a dia, `translate()`, `rotate()` e `scale()` são mais legíveis — e legibilidade é o que faz um modelo durar.

## 6.9 color(): a cor vai para o 3MF

O `color()` pinta um sólido — e a cor é mais que decoração: ela identifica as peças no modelo e, quando o arquivo é exportado como 3MF, **a cor vai junto** para o fatiador.

```
color("red") cube([20, 20, 20]);
translate([30, 0, 0]) color("#1D4ED8") cube([20, 20, 20]);
```

O primeiro cubo é vermelho (`color("red")` usa o nome da cor, em inglês); o segundo é azul, pelo código hexadecimal `#1D4ED8` — o azul de Exemplo da identidade visual deste guia. A cor também aceita um vetor `[r, g, b, a]` com valores de 0 a 1 — `color([1, 0, 0, 0.5])` é um vermelho com 50% de transparência — e o quarto valor (`a`, o alfa) deixa o sólido translúcido no viewport, para ver o que está dentro dele (o mesmo efeito do modificador `%`, Capítulo 7.7).

A cor foi verificada neste guia: os dois cubos exportados como 3MF geram um arquivo de 1.975 bytes cujo conteúdo inclui as duas cores — `#FF0000FF` (o vermelho, com o alfa `FF` = opaco) e `#1D4ED8FF` (o azul). O fatiador que lê o 3MF mostra as peças nas cores certas — e, numa impressora com troca de filamento (AMS, MMU), cada cor pode virar um filamento diferente. No STL, a cor não vai: o formato não guarda cor, e os dois cubos chegam no fatiador sem cor. É mais um motivo para preferir o 3MF quando o fatiador aceita (Capítulo 3.5).

> **Na prática:** use a cor para identificar as peças do modelo — a base em cinza, a parede em azul, os furos em vermelho — e o modelo fica legível na tela sem você precisar girar. E use a cor para documentar: uma captura com as peças coloridas mostra a estrutura do modelo melhor que uma captura amarela. Mas lembre: a cor não muda a geometria — um cubo vermelho e um cubo amarelo têm o mesmo STL.

---

# Capítulo 7 — Variáveis, módulos, funções e o Customizador

## 7.1 Variáveis: um número, um nome

Até aqui, todas as medidas estavam escritas diretamente no código: `cube([60, 40, 5])`. Funciona — até a primeira vez que você precisa mudar a largura da base e descobre que o número 60 aparece em cinco lugares. A solução é a **variável**: um nome para um número.

```
largura_base = 60;
profundidade_base = 40;
espessura_base = 5;

cube([largura_base, profundidade_base, espessura_base]);
```

Agora, mudar a base é mudar uma linha — e todos os lugares que usam `largura_base` mudam juntos. É a diferença entre um modelo e um **modelo paramétrico**: no primeiro, cada medida é um número solto; no segundo, cada medida tem um nome, e as medidas se relacionam. A parede do suporte, por exemplo, tem 40 mm de largura porque a base tem 60 mm e sobram 10 mm de cada lado: `largura_parede = largura_base - 20;`. Mude a base para 80 e a parede vai para 60, sozinha.

Três regras das variáveis no OpenSCAD. Primeira: **uma variável só pode receber um valor por escopo** — se você escrever `x = 10;` e depois `x = 20;` no mesmo nível, o segundo valor vence e o primeiro é ignorado (o console avisa). Não há "mudar o valor depois": há "definir o valor certo". Segunda: **variáveis são avaliadas na ordem de uso, não na ordem de escrita** — o OpenSCAD resolve as dependências sozinho. Terceira: **o nome diz o que a variável é** — `largura_base`, não `l`; `diametro_furo`, não `d`. O código é lido por gente, e o nome é a documentação.

> **Dica:** comece todo modelo pelas variáveis. Antes do primeiro `cube()`, escreva o bloco de parâmetros: as medidas principais, as espessuras, os diâmetros, as folgas. É o "painel de controle" do modelo — e é exatamente o que o Customizador vai mostrar no Capítulo 7.5. Um modelo que começa pelas variáveis termina paramétrico; um modelo que começa pelos números termina congelado.

## 7.2 Módulos: dar nome a um pedaço do modelo

Um **módulo** é um pedaço do modelo com nome — uma função que constrói geometria. O suporte em L tem dois módulos naturais: a base e a parede. Com módulos, o modelo fica legível:

```
module base() {
    cube([largura_base, profundidade_base, espessura_base]);
}

module parede() {
    translate([(largura_base - 40) / 2, profundidade_base - 5, espessura_base])
        cube([40, 5, 30]);
}

difference() {
    union() {
        base();
        parede();
    }
    // furos...
}
```

Módulos aceitam **parâmetros**: `module furo(x, z, d = 5)` constrói um furo de diâmetro `d` na posição (`x`, `z`) — e `d = 5` é o valor padrão, usado quando você não passa nada. Chamar `furo(20, 20)` faz um furo de Ø 5 mm em (20, 20); chamar `furo(40, 20, 6)` faz um furo de Ø 6 mm em (40, 20). O módulo é a ferramenta da repetição com variação: dez furos iguais são dez chamadas ao mesmo módulo, não dez cópias do mesmo código.

Módulos também aceitam **filhos**: tudo o que está entre as chaves de uma chamada de módulo vira `children()` dentro dele. É assim que se escreve um módulo "caixa com tampa" que recebe a peça dentro, ou um módulo "suporte" que recebe o que vai ser suportado. O Apêndice B documenta `children()` com exemplos; por enquanto, basta saber que existe.

## 7.3 Funções: calcular, não construir

Uma **função** calcula um número (ou uma lista, ou uma string) — não constrói geometria. A diferença para o módulo é essa: o módulo faz sólidos, a função faz valores.

```
function area_circulo(r) = PI * r * r;
function folga_total(paredes) = paredes * 0.2;
function volume_caixa(c, l, a) = c * l * a;
```

`PI` é uma constante do OpenSCAD (3,14159...). Funções podem chamar funções, usar `let()` para variáveis locais e condicionais com `? :`. O uso mais comum é a **conta que se repete**: a folga de 0,2 mm por lado aparece em todo encaixe deste guia, e `folga_total(2)` diz 0,4 mm sem você precisar lembrar. O segundo uso é a **tabela**: uma função que recebe um nome e devolve as medidas — `medidas("M5")` devolve `[5, 4.2, 8]`, e o modelo inteiro usa a tabela, não os números soltos.

O terceiro uso é o mais poderoso — e o menos óbvio: a função que **decide**. Uma função com condicional devolve um valor diferente conforme o parâmetro, e o modelo se adapta sozinho:

```
function espessura_parede(uso) = uso == "estrutural" ? 3 : uso == "decorativa" ? 1.2 : 2;
function diametro_furo(parafuso) = parafuso == "M3" ? 3.2 : parafuso == "M4" ? 4.2 : parafuso == "M5" ? 5.2 : 6.2;
```

`espessura_parede("estrutural")` devolve 3; `espessura_parede("decorativa")`, 1,2; qualquer outra coisa, 2. E `diametro_furo("M5")` devolve 5,2 — o furo de Ø 5,2 mm para um parafuso M5 (0,2 mm de folga no diâmetro, a mesma regra do Capítulo 10.3 aplicada ao furo). A cadeia de `? :` é o `if` das funções — e a tabela de furos é o lugar onde ela mais vale: um furo escrito como `cylinder(h = 10, d = diametro_furo("M5"))` nunca erra o diâmetro, porque o diâmetro vem da tabela, não da memória.

E uma regra de higiene: **funções calculam, módulos constroem**. Se um bloco de código devolve um número, é uma função; se devolve um sólido, é um módulo. Misturar os dois — um módulo que calcula e constrói ao mesmo tempo — é o começo da confusão: o módulo fica longo, a conta fica escondida, e ninguém mais entende o que ele faz. Separe: a função calcula a folga, o módulo usa a folga. É a mesma separação que o Capítulo 1.8 pede para o arquivo inteiro — parâmetros, módulos, modelo — aplicada a cada pedaço do código.

## 7.4 `for` e `if`: repetição e condição

O **`for`** repete um sólido — ou um módulo — com um parâmetro que muda. Os seis furos em fila do Capítulo 5.4, escritos com `for`, são três linhas em vez de seis cilindros copiados:

```
difference() {
    cube([70, 20, 5]);
    for (i = [0 : 5])
        translate([10 + i * 10, 10, -1]) cylinder(h = 7, d = 5);
}
```

`for (i = [0 : 5])` faz `i` valer 0, 1, 2, 3, 4, 5 — e o cilindro é construído seis vezes, em X = 10, 20, 30, 40, 50, 60. O intervalo `[0 : 5]` tem passo 1; `[0 : 2 : 10]` tem passo 2 (0, 2, 4, 6, 8, 10); `[0, 15, 30]` é uma lista explícita. O `for` também itera sobre listas de pontos, de nomes e de vetores — e pode aninhar: `for (x = [0:10:50], y = [0:10:30])` faz uma grade inteira de furos com duas linhas.

![for: seis furos em fila, sem copiar e colar o cilindro](imagens/cap-07-02.png)

O **`if`** constrói ou não, conforme uma condição. O suporte paramétrico do Capítulo 7.6 tem um `if (mostrar_base)`: se o parâmetro for verdadeiro, a base aparece; se for falso, só a parede é construída. É a ferramenta das variantes: um modelo com e sem tampa, com e sem furos, com e sem suporte — sem duplicar o arquivo.

```
if (mostrar_base)
    cube([largura_base, profundidade_base, espessura_base]);
```

E o **`let()`** define variáveis locais dentro de uma expressão: `let (raio = d / 2) circle(r = raio);`. Use-o quando uma conta aparece no meio de uma expressão e merece um nome.

> **Atenção:** o `for` do OpenSCAD não é um laço de programação comum: ele não "executa" seis vezes em sequência — ele **gera** seis sólidos de uma vez, como uma lista. Não há variável que muda de valor durante o laço, não há `i++`, não há `break`. Se você vem de Python ou C, esqueça o laço imperativo: o `for` do OpenSCAD é uma compreensão de lista, e o `i` é um valor, não um contador. O Capítulo 12.6 mostra o erro clássico de quem tenta usar o `for` como contador.

## 7.5 O Customizador: o modelo vira um painel

O **Customizador** (*Customizer*) é o painel que transforma as variáveis do seu arquivo em controles — sliders, campos numéricos, caixas de seleção e listas — para quem não sabe (ou não quer) editar código. Ele se liga no menu **Janela → Customizador**, e aparece como um painel à direita da janela. Para ele funcionar, basta escrever os parâmetros no formato certo:

- Um comentário `/* [Nome da seção] */` abre uma seção no painel.
- Uma variável com um comentário `// [min:passo:max]` vira um slider com campo numérico.
- Uma variável com um comentário `// [opção1, opção2, opção3]` vira uma lista suspensa.
- Uma variável booleana (`true`/`false`) vira uma caixa de seleção.

O suporte paramétrico do guia usa os três:

```
/* [Parâmetros da base] */
largura_base = 60;      // [40:5:120]
profundidade_base = 40; // [30:5:80]
espessura_base = 5;     // [3:1:10]

/* [Parâmetros da parede] */
altura_parede = 30;     // [15:5:60]
espessura_parede = 5;   // [3:1:10]

/* [Furos] */
diametro_furo = 5;      // [3:0.5:10]
quantidade_furos = 2;   // [0:1:4]
altura_furos = 20;      // [10:1:50]

/* [Opções] */
mostrar_base = true;
cor = "gold";           // [gold, silver, red, blue]
```

![O Customizador com o suporte paramétrico: sliders, listas e caixas de seleção](imagens/cap-07-01.png)

Mova o slider de `largura_base` para 80 e o modelo se reconstrói na hora — a base cresce, a parede recentraliza (porque a posição dela é calculada a partir da largura), os furos se reposicionam. Troque `cor` para `red` e o modelo fica vermelho. Desmarque `mostrar_base` e a base some, deixando só a parede. É o mesmo arquivo, o mesmo código — só os parâmetros mudaram. E é assim que um modelo vira um produto: quem baixa o `.scad` não precisa entender o código para ajustar a peça ao seu tamanho — basta mover os sliders.

O Customizador tem três controles no topo: **Pré-visualização Automática** (reconstrói o modelo a cada mudança — deixe ligado), **Mostrar Detalhes** (mostra os valores exatos) e o seletor de **conjunto de parâmetros** — dá para salvar um conjunto de valores com nome ("M5", "M6", "parede alta") e trocar entre eles com um clique. Os conjuntos podem ser exportados como arquivo `.json` (`-p` na linha de comando) e aplicados sem abrir a janela — o Capítulo 13.3 usa isso para gerar dez variantes de uma peça com um script.

> **Na prática:** o Customizador é o motivo pelo qual o OpenSCAD domina os repositórios de modelos paramétricos. Quando você publicar um modelo, publique o `.scad` com os parâmetros anotados: quem baixar vai ajustar a peça no painel, sem tocar no código — e vai imprimir a variante certa na primeira tentativa. Um modelo sem anotações é um modelo que só você sabe ajustar; um modelo anotado é um modelo que qualquer pessoa ajusta.

## 7.6 O suporte paramétrico, completo

Juntando variáveis, módulo, `for`, `if` e Customizador, o suporte em L vira um modelo paramétrico completo — o mesmo arquivo, quatro peças diferentes conforme os parâmetros:

```
difference() {
    union() {
        if (mostrar_base)
            color(cor) cube([largura_base, profundidade_base, espessura_base]);
        translate([(largura_base - 40) / 2, profundidade_base - espessura_parede, espessura_base])
            color(cor) cube([40, espessura_parede, altura_parede]);
    }
    for (i = [0 : quantidade_furos - 1])
        translate([largura_base / 2 + (i - (quantidade_furos - 1) / 2) * 20,
                   profundidade_base - espessura_parede / 2,
                   altura_furos])
            rotate([90, 0, 0])
                cylinder(h = espessura_parede + 4, d = diametro_furo, center = true);
}
```

Com os valores padrão (base 60 × 40 × 5, parede 30 mm, 2 furos de Ø 5 mm), o STL exportado tem exatamente os mesmos números do suporte do Capítulo 5: 100 triângulos, volume 17.823,2 mm³, caixa 60 × 40 × 35 mm, zero arestas não-manifold. É a prova de que o modelo paramétrico e o modelo fixo são a mesma peça — só muda a forma de ajustar.

Repare num detalhe: a posição dos furos é calculada — `largura_base / 2 + (i - (quantidade_furos - 1) / 2) * 20` — e não escrita. Com 2 furos, eles ficam em `largura_base/2 − 10` e `largura_base/2 + 10`, ou seja, centrados na base, 20 mm um do outro. Com 4 furos, ficam em −30, −10, +10 e +30 em torno do centro. Com 0 furos, o `for` não gera nada e a parede fica lisa. **A conta substitui a lista**: em vez de escrever quatro posições, escreva a regra que gera as posições. É o hábito que faz um modelo paramétrico de verdade.

## 7.7 Depuração: echo, assert e os modificadores

Quando um modelo sai errado, a pergunta é sempre a mesma: o programa calculou o que eu achei que ele calculou? Três ferramentas respondem — e as três são mais rápidas que olhar para o código:

**`echo()`** escreve valores no console. Coloque um `echo()` depois de cada conta que você desconfia:

```
largura_base = 60;
echo("largura_base =", largura_base);
echo("posição da parede =", (largura_base - 40) / 2);
echo("volume da base =", largura_base * 40 * 5);
```

O console mostra `ECHO: "largura_base =", 60` e os demais valores — e você confere a conta sem imprimir nada. O `echo()` aceita vários valores de uma vez, e aceita texto: `echo("atenção: a parede está em", x);`. É a ferramenta de depuração mais usada do OpenSCAD, e a mais subestimada: um `echo()` no lugar certo vale mais que meia hora olhando para o código.

**`assert()`** é o `echo()` que para tudo: se a condição falhar, a compilação para com a sua mensagem — antes de exportar, antes de imprimir:

```
assert(espessura_parede >= 1.2, "parede fina demais para o bico de 0,4 mm");
assert(diametro_furo > 0, "o diâmetro do furo tem que ser positivo");
assert(altura_parede > espessura_base, "a parede tem que ser mais alta que a base");
```

Coloque um `assert()` em cada regra que você já errou uma vez: ele transforma um erro silencioso (uma peça impressa errada) num erro barulhento (um console vermelho antes de imprimir). Os modelos deste guia usam `assert()` nas regras de tolerância — e o Capítulo 12 mostra os erros que ele teria evitado.

**Os modificadores** (`*`, `!`, `#`, `%`) mostram e escondem sólidos na tela, sem mudar o código. Um `*` na frente de um sólido o desabilita — ele some da pré-visualização e do render, como se não existisse. Um `!` mostra *só* aquele sólido — todo o resto some, e você vê a peça isolada. Um `#` destaca o sólido em vermelho translúcido — para ver onde ele está dentro do modelo. Um `%` o deixa transparente — para ver o que está dentro dele. O uso clássico: o furo não aparece? Coloque um `#` no cilindro do furo e veja onde ele está — nove em cada dez vezes, ele está no lugar errado, e o `#` mostra onde.

```
* cube(20);          // este cubo não existe mais (desabilitado)
! cube(20);          // só este cubo aparece
# translate([5, 0, 0]) cube(20);   // este cubo aparece em destaque
% cube(20);          // este cubo aparece transparente
```

> **Na prática:** depure em camadas. Primeiro, o `echo()` nas contas. Depois, o `#` nos sólidos que você desconfia. Depois, o `!` para isolar a peça suspeita. Por último, o `assert()` para garantir que o erro não volta. E lembre: os modificadores são para depuração — tire-os antes de exportar. Um `*` esquecido na frente do cubo da base exporta um modelo sem base, e o fatiador não avisa.

## 7.8 Conjuntos de parâmetros: o JSON e a linha de comando

O seletor de conjuntos do Customizador (Capítulo 7.5) salva os valores num arquivo `.json` — e esse arquivo é a ponte entre a janela e a linha de comando. O formato é simples:

```json
{
  "fileFormatVersion": "1",
  "parameterSets": {
    "Largo": {
      "largura_base": 100,
      "diametro_furo": 6,
      "quantidade_furos": 4
    },
    "Estreito": {
      "largura_base": 50,
      "diametro_furo": 4,
      "quantidade_furos": 1
    }
  }
}
```

Cada conjunto é um nome ("Largo", "Estreito") com os valores das variáveis — só as que mudam; as outras ficam com o valor do código. Para gerar as duas variantes sem abrir a janela, a linha de comando lê o arquivo com `-p` e escolhe o conjunto com `-P`:

```
openscad -p params.json -P Largo -o suporte-largo.stl suporte-parametrico.scad
openscad -p params.json -P Estreito -o suporte-estreito.stl suporte-parametrico.scad
```

O resultado foi verificado neste guia: o conjunto "Largo" gera um suporte de 100 × 40 × 35 mm, com 25.735,5 mm³; o "Estreito", um de 50 × 40 × 35 mm, com 15.945,3 mm³ — ambos com zero arestas não-manifold. O mesmo arquivo, dois STLs, dois comandos — e nenhuma edição no código.

E o fluxo completo é: **ajuste no Customizador, salve o conjunto, exporte o `.json`, gere as variantes na linha de comando**. O `.json` é texto, versiona com Git junto com o `.scad` (Capítulo 13.8), e é a forma de publicar uma família de peças: quem baixar o modelo recebe o `.scad` e o `.json` com os conjuntos prontos — e gera a variante que precisa sem tocar no código.

---

# Capítulo 8 — Do 2D ao 3D: linear_extrude e rotate_extrude

## 8.1 Extrusão: dar espessura a um desenho

Há peças que não nascem de cubos e cilindros: nascem de um **perfil** — um desenho 2D — que ganha volume. Um suporte em forma de gota, uma letra, um vaso, uma engrenagem: todos são perfis extrudados. O OpenSCAD tem duas extrusões:

- **`linear_extrude()`** — empurra o perfil 2D numa direção, como uma massa de modelar saindo de um molde. O perfil vira um sólido com a forma do perfil e a altura que você der.
- **`rotate_extrude()`** — gira o perfil 360° em torno de um eixo, como um oleiro gira o barro. O perfil vira um sólido de revolução: vasos, copos, potes, buchas.

As duas aceitam qualquer forma 2D — `circle()`, `square()`, `polygon()`, `text()`, `import()` de DXF — e devolvem um sólido 3D. São a ponte entre o Capítulo 4 (o 2D) e o resto do guia (o 3D).

## 8.2 `linear_extrude`: reto, torcido e cônico

```
linear_extrude(height = 12) square([18, 18]);
translate([30, 0, 0]) linear_extrude(height = 12, twist = 90) square([18, 18]);
translate([60, 0, 0]) linear_extrude(height = 12, scale = 0.5) circle(r = 10);
```

![linear_extrude: o mesmo perfil, reto, torcido 90° e cônico (escala 0,5)](imagens/cap-08-02.png)

O primeiro sólido é um quadrado de 18 × 18 mm extrudado a 12 mm de altura — um paralelepípedo. O segundo é o mesmo quadrado, mas **torcido** 90° ao longo da altura (`twist = 90`): vira uma coluna helicoidal — e é assim que se faz uma rosca simplificada, um misturador ou uma peça decorativa. O terceiro é um círculo extrudado com **escala** 0,5 no topo: vira um tronco de cone — e é assim que se faz um funil, um bocal ou uma tampa cônica.

Os parâmetros do `linear_extrude()`: `height` (a altura, obrigatória), `center` (centra na altura), `convexity` (para a pré-visualização de formas com furos), `twist` (a torção em graus ao longo da altura), `slices` (quantas fatias a torção tem — mais fatias, torção mais suave), `scale` (a escala no topo — um número ou um vetor `[x, y]`). E o `twist` tem uma regra: ele só funciona bem com `slices` alto o suficiente — `twist = 90, slices = 20` dá uma torção suave; sem `slices`, a torção fica facetada.

O `scale` merece atenção, porque ele aceita dois formatos: um número (`scale = 0.5` encolhe o topo pela metade nos dois eixos) ou um vetor (`scale = [0.5, 1]` encolhe só em X). O segundo formato é o da **cunhagem**: um perfil retangular com `scale = [0.5, 1]` vira uma cunha — largo embaixo, estreito em cima, só num eixo. E o `scale` pode ser maior que 1: `scale = 2` dobra o topo — um funil invertido, ou uma trombeta. Combinado com o `twist`, o `scale` faz a rosca cônica (Capítulo 8.5): um perfil que gira e encolhe ao mesmo tempo é uma rosca que aperta.

E o `center`: `linear_extrude(height = 12, center = true)` centra a extrusão na altura — metade para cima, metade para baixo. É o parâmetro da simetria: uma placa que precisa ficar centrada na origem usa `center = true` em vez de `translate([0, 0, -6])`. A regra é a mesma do Capítulo 4.4 — centre o que é simétrico, deixe no chão o que é empilhado — e a extrusão centrada é a que gira bem: um `rotate_extrude()` de um perfil centrado não precisa de `translate()` para voltar à origem.

> **Dica:** o `linear_extrude()` é a ferramenta do texto 3D (Capítulo 9) e do corte a laser: desenhe o perfil em 2D, extruda com a espessura do material, exporte. E é a ferramenta das peças planas com contorno complexo — um suporte em forma de gota é um `polygon()` extrudado, não dez cubos unidos. Quando a forma é plana e o contorno é o que importa, desenhe o contorno e extruda.

## 8.3 O vaso: um perfil girado

O vaso é a demonstração do `rotate_extrude()`: um perfil 2D — metade da seção do vaso — girado 360° em torno do eixo Y (o eixo vertical do perfil). O perfil é um polígono com seis pontos:

```
$fn = 96;
rotate_extrude()
    polygon(points = [[0, 0], [15, 0], [15, 25], [13, 25], [13, 2], [0, 2]]);
```

Lê-se o perfil de fora para dentro: (0, 0) é o centro do fundo; (15, 0) é a borda externa do fundo; (15, 25) é a borda externa do topo; (13, 25) é a borda interna do topo — 2 mm de parede; (13, 2) é a borda interna do fundo — 2 mm de fundo; (0, 2) é o centro do fundo interno. Girando esse perfil em torno do eixo Y, nasce um vaso de 30 mm de diâmetro, 25 mm de altura, parede de 2 mm e fundo de 2 mm — oco por dentro, aberto em cima.

Três detalhes. Primeiro: o perfil **tem que tocar o eixo** (o ponto (0, 0) e o ponto (0, 2)) — se o perfil não encostar no eixo, o giro deixa um furo no meio, como um donut. Segundo: o `$fn = 96` no começo do arquivo dá 96 lados ao círculo do giro — com o padrão (30 lados), o vaso ficaria visivelmente facetado, com as paredes em gomos. Terceiro: o perfil é desenhado no plano XY e girado em torno do eixo Y — o eixo vertical do vaso é o Y do perfil, que vira o Z do sólido. Confuso no começo; desenhe o perfil no papel, com o eixo Y na vertical, e o sólido nasce certo.

![O vaso: perfil 2D girado 360°, Ø 30 mm, 25 mm de altura, parede de 2 mm](imagens/cap-08-01.png)

Exporte com F6 e leia de volta:

```
vaso.stl: 768 triângulos, volume 5.456,2 mm³,
caixa 30,00 x 30,00 x 25,00 mm, arestas não-manifold: 0
```

A caixa é 30 × 30 × 25 mm — exato. O volume é 5.456,2 mm³: o cilindro externo (π × 15² × 25 = 17.671,5 mm³) menos o vazio interno (π × 13² × 23 = 12.214,5 mm³) dá 5.457,0 mm³ no ideal — e o medido é 0,8 mm³ menor, pelo facetamento do `$fn = 96` (o polígono de 96 lados tem área ligeiramente menor que o círculo). É o mesmo efeito do Capítulo 5.5, em escala menor: quanto maior o `$fn`, menor a diferença.

## 8.4 Variar o perfil: copo, pote e bucha

O mesmo `rotate_extrude()`, com outro perfil, faz outra peça — sem mudar nada além dos pontos:

- **Copo:** o mesmo perfil do vaso, com a parede de 3 mm e a altura de 80 mm — `[[0, 0], [15, 0], [15, 80], [12, 80], [12, 3], [0, 3]]`.
- **Pote com tampa:** o perfil com uma boca mais larga que o corpo — `[[0, 0], [15, 0], [15, 20], [18, 22], [18, 25], [15, 25], [15, 22], [13, 20], [13, 2], [0, 2]]` — e a tampa é outro `rotate_extrude()` com o perfil invertido.
- **Bucha de parede:** o perfil com dentes — um polígono com degraus — girado com `$fn = 32`, para os dentes ficarem marcados.

A lição do capítulo é essa: **no `rotate_extrude()`, a peça é o perfil**. Desenhe o perfil certo e o sólido nasce certo. E o perfil é 2D — dá para desenhar no papel, medir com régua e transcrever ponto a ponto. É a forma mais rápida de modelar qualquer peça redonda.

> **Na prática:** o vaso imprime bem em modo espiral (*vase mode*) no fatiador: uma única parede, sem preenchimento, em espiral contínua. Mas o vaso deste guia tem 2 mm de parede — duas paredes de 0,4 mm — e imprime bem no modo normal também. Se quiser o modo espiral, modele o vaso com parede de 0,4 mm (uma única extrusão) e ative o *vase mode* no fatiador: a peça sai em minutos, com uma superfície lisa e sem costura.

## 8.4 offset: aumentar e diminuir um perfil

O `offset()` é o `scale()` do 2D — mas em vez de multiplicar as medidas por um fator, ele **desloca as bordas** por uma distância fixa. `offset(r = 2)` empurra cada borda 2 mm para fora; `offset(r = -2)` puxa 2 mm para dentro. A diferença parece pequena e muda tudo: um quadrado de 30 × 20 mm com `offset(r = 2)` vira um retângulo de 34 × 24 mm com os cantos arredondados — não um retângulo de 34 × 24 mm com cantos vivos, que seria o resultado do `scale()`.

```
// Um retângulo de 30 x 20 mm, com 2 mm a mais em cada lado e cantos arredondados.
linear_extrude(height = 5) offset(r = 2) square([30, 20], center = true);
```

O resultado foi verificado neste guia: 34 × 24 × 5 mm, 4.056,2 mm³ (menos que os 4.080 mm³ do retângulo perfeito, porque os cantos arredondados tiram um pouco de material), 44 triângulos, zero arestas não-manifold. O `offset()` tem três formas: `offset(r = n)` arredonda os cantos (o deslocamento é um arco), `offset(delta = n)` mantém os cantos vivos (o deslocamento é reto), e `offset(delta = n, chamfer = true)` chanfra os cantos.

O uso real do `offset()` é a **folga de encaixe em 2D**: um perfil que precisa entrar noutro com 0,2 mm de folga usa `offset(delta = -0.2)` — o perfil encolhe 0,2 mm em todas as bordas, uniformemente, sem você recalcular nenhum ponto. E o uso decorativo é o **filete 2D**: um perfil com `offset(r = 2)` ganha cantos arredondados de raio 2 mm — o mesmo efeito do `minkowski()` do Capítulo 6.6, mas em 2D, e sem o custo do `minkowski()`.

> **Atenção:** o `offset()` com valor negativo maior que a menor dimensão do perfil some com o perfil: um quadrado de 4 × 4 mm com `offset(r = -3)` desaparece — não há perfil para deslocar. E o `offset()` só funciona em 2D: aplicado a um sólido 3D, o console reclama. Para "inchar" um sólido 3D, a ferramenta é o `minkowski()` (Capítulo 6.6) — ou a BOSL2 (Capítulo 11).

## 8.5 linear_extrude com twist: a rosca sem biblioteca

O `linear_extrude()` tem um parâmetro que o Capítulo 8.2 só mencionou: o **`twist`** — o ângulo que o perfil gira enquanto sobe. Com `twist = 360`, o perfil dá uma volta completa ao longo da altura — e um triângulo pequeno, girado 360° em 20 mm de altura, vira um filete helicoidal: a rosca, sem biblioteca.

```
// Rosca helicoidal simples: triângulo girado 360° em 20 mm.
linear_extrude(height = 20, twist = 360, slices = 100)
    polygon([[8, 0], [10, 0], [10, 2]]);
```

O triângulo tem 2 mm de base (de raio 8 a raio 10) e 2 mm de altura — é o perfil do filete de uma rosca de Ø 20 mm e passo de 20 mm (uma volta por 20 mm de altura). O resultado foi verificado neste guia: 804 triângulos, 40,4 mm³, caixa de 20,40 × 20,40 × 20,00 mm — os 20,40 mm são o diâmetro do canto externo do triângulo (o ponto (10, 2) está a 10,2 mm do eixo) — e zero arestas não-manifold.

O `slices` é o número de fatias da torção: 100 fatias para uma volta completa dão um filete liso; com `slices = 10`, o filete fica em degraus. E o passo da rosca é a altura dividida pelo número de voltas: `height = 20, twist = 720` dá duas voltas em 20 mm — passo de 10 mm. Para uma rosca de verdade, o filete precisa de um cilindro por baixo (o núcleo da rosca) — uma `union()` do cilindro com o filete — e o passo precisa ser de 2 mm ou mais para o bico de 0,4 mm desenhar o filete (Capítulo 10.6). A BOSL2 (`threaded_rod()`, Capítulo 11.6) faz a rosca completa numa linha — mas o `twist` mostra como ela funciona por dentro: uma extrusão que gira.

---

# Capítulo 9 — Texto, importação e 2D para corte

## 9.1 Texto 3D: gravar o nome na peça

O `text()` do Capítulo 4.2 desenha letras no plano XY. Com um `linear_extrude()`, as letras ganham altura e viram relevo — para gravar o nome da peça, a marca, a data ou um código:

```
linear_extrude(height = 3)
    text("Impressão 3D", size = 12, halign = "left", valign = "baseline");
```

![Texto 3D: "Impressão 3D" extrudado a 3 mm de altura](imagens/cap-09-01.png)

O texto nasce na origem, com a linha de base em Y = 0, crescendo para a direita e para cima. Os parâmetros que importam:

- `size` — a altura da letra, em milímetros. 12 mm é legível de longe; 4 mm é o mínimo para um bico de 0,4 mm (letras menores que 3 mm não imprimem direito — o traço fica mais fino que a linha de extrusão).
- `font` — o nome da fonte instalada no sistema. O padrão é "Liberation Sans". Para usar outra fonte, escreva o nome exato como o sistema a conhece — e confira no menu **Janela → Lista de Fontes**, que mostra todas as fontes que o OpenSCAD enxerga.
- `halign` e `valign` — o alinhamento horizontal (`"left"`, `"center"`, `"right"`) e vertical (`"baseline"`, `"top"`, `"center"`, `"bottom"`). Para centralizar um texto numa peça, use `halign = "center", valign = "center"` e posicione o texto no centro da peça — sem contas.
- `spacing` — o espaço entre as letras, em unidades de `size`. `spacing = 1.2` afasta as letras em 20%.
- `direction` — `"ltr"` (esquerda para a direita, o padrão), `"rtl"`, `"ttb"` (de cima para baixo) e `"btt"`.

Para **gravar** o texto numa peça (em baixo-relevo), use `difference()`: a peça menos o texto extrudado. Para **relevo** (o texto saltando da peça), use `union()`: a peça mais o texto extrudado. Nos dois casos, extruda o texto com 1 mm a mais do que a profundidade desejada, para garantir o corte — o mesmo hábito do Capítulo 4.4.

> **Atenção:** nem toda fonte funciona no OpenSCAD: fontes com contornos muito complexos ou com erros de desenho podem falhar na extrusão, e o console avisa com `WARNING: ...`. Se um texto não extrudar, troque a fonte por uma simples — Liberation Sans, DejaVu Sans, Noto Sans — e tente de novo. E evite acentos em fontes que não os têm: o `text()` usa a fonte do sistema, e uma fonte sem "ã" desenha um quadrado no lugar.

## 9.2 Importar: STL, DXF e SVG

O OpenSCAD importa geometria pronta — de outros programas, de outros modelos, de desenhos 2D — com o comando `import()`. Os formatos de importação 3D são **STL, OFF, AMF e 3MF**; os de 2D são **DXF e SVG**. O arquivo importado vira um sólido (ou uma forma 2D) como qualquer outro: dá para unir, subtrair, mover e escalar.

```
import("suporte-l.stl");
```

Importa o STL do suporte e o coloca na origem — e a partir daí ele é um sólido normal. É assim que o Capítulo 13 monta a cena com os quatro projetos juntos: cada STL importado e movido para o seu lugar. E é assim que se reutiliza um modelo baixado: importa, mede, corta o que não serve, une com a sua peça.

A importação 2D funciona igual, mas o resultado é uma forma plana — que precisa de um `linear_extrude()` para virar sólido:

```
linear_extrude(height = 4) import("disco.dxf");
```

O DXF acima foi gerado pelo próprio OpenSCAD — um `circle(r = 10)` exportado como DXF — e importado de volta, extrudado a 4 mm. O círculo volta como círculo, com as mesmas medidas. É o ciclo completo do 2D: desenhar no OpenSCAD, exportar DXF para o corte a laser, importar o DXF de volta para conferir.

![O círculo exportado como DXF e importado de volta, extrudado a 4 mm](imagens/cap-09-02.png)

Três regras da importação. Primeira: **o caminho é relativo ao arquivo `.scad`** — `import("peca.stl")` procura a peça na mesma pasta do arquivo; `import("../exports/peca.stl")` procura uma pasta acima. Se o programa não achar o arquivo, o console diz `WARNING: Can't open import file`. Segunda: **a unidade é a mesma** — o STL importado chega em milímetros, como o resto. Se o STL veio de um programa que trabalha em polegadas, ele chega 25,4 vezes menor, e a correção é um `scale([25.4, 25.4, 25.4])` na importação. Terceira: **o `convexity` importa para formas com furos** — `import("peca.dxf", convexity = 10)` diz ao programa quantas camadas de furos a forma pode ter; se um furo não aparecer na pré-visualização, aumente o `convexity`.

> **Dica:** o `import()` é a ponte entre o OpenSCAD e o resto do mundo. Um modelo do Thingiverse em STL entra no seu arquivo com uma linha, e vira matéria-prima: corte a base dele, una com o seu suporte, adapte o encaixe. E o `surface()` — primo do `import()` — transforma uma imagem PNG em relevo: uma foto em tons de cinza vira um mapa de alturas, e o OpenSCAD extruda o relevo. É a ferramenta dos litophanes (aquelas placas que mostram a foto contra a luz) — e o Apêndice B documenta a sintaxe.

## 9.3 `projection`: achatar o modelo para o corte

O `projection()` faz o inverso da extrusão: ele **achata** um sólido 3D numa forma 2D — a sombra do modelo no plano XY. `projection(cut = false)` projeta tudo o que o modelo tem em qualquer altura (a silhueta); `projection(cut = true)` corta o modelo no plano Z = 0 e projeta só a seção (o corte). É a ferramenta de quem precisa do desenho 2D de uma peça 3D — para cortar a base a laser, para documentar o perfil, para conferir a seção:

```
// A seção do suporte em L, a 2,5 mm de altura (no meio da base).
projection(cut = true) translate([0, 0, -2.5]) import("suporte-l.stl");
```

O `translate([0, 0, -2.5])` desce o modelo 2,5 mm, de modo que o plano de corte (Z = 0) passe no meio da base — e a projeção devolve o retângulo 60 × 40 mm da base. Exporte a projeção como DXF ou SVG (**Arquivo → Exportar**) e o arquivo vai para o corte a laser com as medidas exatas do modelo.

## 9.4 O 2D para corte: DXF e SVG na prática

O fluxo do corte a laser com OpenSCAD é curto: desenhe o perfil 2D (ou projete o 3D), exporte como DXF ou SVG, mande para a cortadora. O DXF é o formato das cortadoras e das CNCs; o SVG é o formato dos vetores para web e para alguns softwares de corte. Os dois saem do menu **Exportar**, a partir de um modelo 2D — e o OpenSCAD só exporta DXF/SVG de um modelo que seja 2D (se o modelo for 3D, a exportação 2D falha e o console explica).

Um detalhe que economiza material: o OpenSCAD não faz *nesting* (encaixar as peças na chapa para gastar menos material) — isso é trabalho do software da cortadora. O que o OpenSCAD faz é garantir que o desenho tenha as medidas certas: um quadrado de 60 × 40 mm exportado como DXF tem 60 × 40 mm na cortadora, sem escala e sem surpresa. Confira sempre com a régua do software de corte antes de mandar cortar — e se a medida vier errada, o problema é a unidade do DXF (o DXF também não guarda unidade), não o desenho.

---

## 9.5 surface(): da foto ao relevo (litophane)

Há uma última importação — e ela não é de um arquivo de desenho, e sim de uma **imagem**: o comando `surface()` lê uma imagem em tons de cinza e transforma o brilho de cada pixel em altura. Pixel claro vira alto, pixel escuro vira baixo — e a foto vira um relevo. É a técnica do **litophane**: uma placa fina que, segurada contra a luz, mostra a foto em relevo — porque a luz passa mais onde a placa é fina e menos onde é grossa.

```
surface(file = "foto.png", center = true);
```

O arquivo precisa estar na mesma pasta do `.scad` (o caminho é relativo ao arquivo, não ao programa — a mesma regra do DXF, Capítulo 9.4) e precisa ser uma imagem em tons de cinza (PNG, por exemplo). A altura do relevo é proporcional ao brilho: o branco vira o ponto mais alto, o preto vira o chão. O comando foi verificado neste guia com um gradiente de teste: 40 × 40 pixels viraram um relevo de 39 × 39 mm, com 6.550 triângulos e zero arestas não-manifold — e exportado para STL normalmente.

Para um litophane de verdade, o relevo precisa de uma base: sem ela, o relevo é uma casca fina que não imprime. O truque é colocar o `surface()` em cima de um cubo fino — o relevo vira a parte de cima da placa:

```
// litophane: relevo sobre uma base de 1 mm
union() {
    cube([100, 100, 1]);
    translate([0, 0, 1]) surface(file = "foto.png", center = false);
}
```

E o tamanho da placa é o tamanho da imagem em pixels, em milímetros — uma foto de 100 × 100 pixels vira uma placa de 100 × 100 mm. Para uma placa menor, escale a imagem antes (num editor de imagens) ou use `scale()` no relevo: `scale([0.5, 0.5, 1])` corta a placa ao meio, sem tocar na altura. O litophane é o uso mais fotográfico do OpenSCAD — e o único comando deste guia que começa com uma foto em vez de um número.

> **Atenção:** o `surface()` aceita imagens coloridas, mas usa só o brilho — as cores somem. Converta a foto para tons de cinza antes, num editor de imagens, e confira o contraste: uma foto com pouco contraste vira um relevo com pouca altura, e o litophane fica apagado. E o relevo tem o tamanho da imagem em pixels — uma foto de 1.000 × 1.000 pixels vira uma placa de 1.000 × 1.000 mm, que não cabe na mesa. Reduza a imagem para o tamanho da placa que você quer (100 × 100 pixels para uma placa de 100 mm) antes de importar.

## 9.6 O texto como gabarito e etiqueta

O texto 3D do Capítulo 9.1 grava um nome na peça — e o mesmo comando serve para duas coisas que aparecem em todo projeto funcional: **etiquetas** e **gabaritos**.

A **etiqueta** é o texto extrudado na tampa da caixa: `text("M3", size = 8)` extrudado a 1 mm na tampa identifica o conteúdo sem tinta e sem adesivo — e dura o que a peça durar. A regra da etiqueta é a profundidade: 1 mm de extrusão é legível e não enfraquece a peça; 0,5 mm some na primeira camada; 2 mm vira um relevo que acumula sujeira. E a regra da posição é o `halign = "center"` com o `valign = "center"`: o texto centralizado no ponto que você deu, sem você calcular a largura do texto.

O **gabarito** é o texto usado como ferramenta de corte — não como sólido, e sim como furo. O dado do Capítulo 13.2 é o exemplo: cada número é um `text()` extrudado 1,1 mm e subtraído do cubo com `difference()`. O texto cortado fica gravado na peça — e, ao contrário do texto em relevo, não pode ser arrancado nem desgastado. A profundidade do corte é 1 mm: o suficiente para ser legível, sem enfraquecer a parede.

> **Na prática:** o texto é o único comando do OpenSCAD que depende do sistema operacional — da fonte instalada (Capítulo 12.14). Se você mandar o `.scad` para outra pessoa e ela não tiver a fonte "Liberation Sans:style=Bold", o texto sai com outra fonte — ou não sai. Para modelos que vão circular, prefira as fontes que existem em todo sistema (Liberation, DejaVu, Noto) e evite as fontes que só existem no seu computador.

---

# Capítulo 10 — A caixa com tampa: dois corpos e uma tolerância

## 10.1 A peça: uma caixa, uma tampa, uma folga

A caixa com tampa é o projeto de montagem do guia: dois corpos que precisam se encaixar — a caixa, oca, e a tampa, com um ressalto que entra na boca da caixa. As medidas:

- **Caixa:** 80 × 60 × 40 mm por fora, parede de 2 mm, fundo de 2 mm, aberta em cima. O interior tem 76 × 56 × 38 mm.
- **Tampa:** 80 × 60 × 3 mm, com um ressalto de 75,6 × 55,6 × 2 mm embaixo. O ressalto é 0,4 mm menor que o interior da caixa em cada direção — **0,2 mm de folga por lado** — e é essa folga que deixa a tampa entrar e sair sem forçar e sem balançar.

A folga de 0,2 mm por lado é o número mais importante deste capítulo. Peças impressas em FDM não têm a precisão de peças usinadas: a linha de extrusão tem 0,4 mm de largura, a retração do plástico encolhe a peça em décimos, e a primeira camada espalha um pouco. Uma folga de 0,1 mm por lado trava; uma folga de 0,5 mm por lado balança. 0,2 mm por lado é o ponto de partida para PLA com bico de 0,4 mm — e o Capítulo 12.6 mostra como ajustar quando a tampa não entra.

## 10.2 A caixa: subtrair o interior

A caixa é uma `difference()`: um cubo cheio menos um cubo menor, que é o interior oco.

```
difference() {
    cube([80, 60, 40]);
    translate([2, 2, 2]) cube([76, 56, 38]);
}
```

O cubo externo tem 80 × 60 × 40 mm. O cubo interno tem 76 × 56 × 38 mm — 4 mm a menos em X e Y (2 mm de parede de cada lado) e 2 mm a menos em Z (2 mm de fundo) — e nasce em (2, 2, 2): 2 mm de parede na esquerda, na frente e embaixo. A altura do cubo interno é 38 mm, e ele nasce em Z = 2 — então ele termina em Z = 40, exatamente no topo da caixa. O interior é oco e aberto em cima: é uma caixa, não um bloco com tampa.

![A caixa: 80 × 60 × 40 mm, parede de 2 mm, aberta em cima](imagens/cap-10-01.png)

Exporte com F6 e leia de volta:

```
caixa.stl: 28 triângulos, volume 30.272,0 mm³,
caixa 80,00 x 60,00 x 40,00 mm, arestas não-manifold: 0
```

O volume é 30.272,0 mm³: o cubo externo (80 × 60 × 40 = 192.000 mm³) menos o interior (76 × 56 × 38 = 161.728 mm³). Exato, ao décimo. A caixa é o projeto mais simples do guia em código — duas linhas — e o mais exigente em tolerância na impressão: se a parede de 2 mm sair com 2,4 mm (sobre-extrusão), o interior encolhe e a tampa não entra. É por isso que o cubo de calibração do Capítulo 3 existe: calibre a impressora antes de imprimir a caixa.

## 10.3 A tampa: placa e ressalto

A tampa é uma `union()`: uma placa de 80 × 60 × 3 mm mais um ressalto de 75,6 × 55,6 × 2 mm embaixo, centrado na placa.

```
union() {
    cube([80, 60, 3]);
    translate([2.2, 2.2, 3]) cube([75.6, 55.6, 2]);
}
```

O ressalto nasce em (2,2, 2,2, 3): 2,2 mm de cada borda da placa — porque a placa tem 80 mm, o ressalto tem 75,6 mm, e (80 − 75,6) / 2 = 2,2 mm. E 2,2 mm é a folga de 0,2 mm mais a parede de 2 mm: o ressalto encosta no interior da caixa com 0,2 mm de folga de cada lado. A conta da folga é sempre a mesma: **ressalto = interior − 2 × folga**. Interior 76 mm, folga 0,2 mm por lado: ressalto 76 − 0,4 = 75,6 mm. Interior 56 mm: ressalto 56 − 0,4 = 55,6 mm.

Exporte e leia de volta:

```
tampa.stl: 28 triângulos, volume 22.806,7 mm³,
caixa 80,00 x 60,00 x 5,00 mm, arestas não-manifold: 0
```

O volume é 22.806,7 mm³: a placa (80 × 60 × 3 = 14.400 mm³) mais o ressalto (75,6 × 55,6 × 2 = 8.406,7 mm³). Exato. A caixa envolvente é 80 × 60 × 5 mm — a placa de 3 mm mais o ressalto de 2 mm.

## 10.4 O encaixe: conferir antes de imprimir

Antes de imprimir, confira o encaixe na tela: abra um arquivo novo, importe os dois STLs e coloque a tampa sobre a caixa — o ressalto dentro da boca:

```
import("caixa.stl");
translate([100, 0, 0]) import("tampa.stl");
```

![A caixa e a tampa lado a lado, prontas para conferir o encaixe](imagens/cap-10-02.png)

Gire a vista, dê zoom na boca da caixa e confira: o ressalto é visivelmente menor que a boca — 0,4 mm no total, que na tela é quase nada, mas na impressão é a diferença entre entrar e travar. Se quiser ver o encaixe montado, mova a tampa para cima da caixa no código — `translate([2.2, 2.2, 38])` coloca o ressalto dentro da boca, com a placa apoiada no topo — e pré-visualize: a tampa tem que aparecer assentada, sem sobrepor a parede e sem flutuar.

> **Dica:** imprima a tampa primeiro, sozinha, e teste o encaixe na caixa já impressa — ou imprima as duas juntas e teste na hora. Se a tampa entrar com folga demais, diminua a folga para 0,15 mm por lado (ressalto 75,7 × 55,7 mm). Se não entrar, aumente para 0,3 mm (ressalto 75,4 × 55,4 mm). Não mude a caixa: mude só a tampa, que é a peça barata. E anote a folga que funcionou na sua impressora — ela vale para todos os encaixes que você fizer depois.

## 10.5 Imprimir a caixa: orientação e preenchimento

A caixa imprime de pé, com a boca para cima — a orientação em que nasceu no código. Não precisa de suportes: as paredes são verticais e o fundo é plano. O preenchimento pode ser baixo (10% a 15%): a caixa é oca, e o que importa é a parede, não o interior. A tampa imprime com o ressalto para cima — a placa embaixo, o ressalto em cima — também sem suportes.

Uma caixa de 80 × 60 × 40 mm com parede de 2 mm leva cerca de 2 horas em PLA, camada 0,2 mm. Se quiser acelerar, use camada 0,28 mm: a parede de 2 mm vira 7 camadas de 0,28 mm em vez de 10 de 0,2 mm, e a caixa sai mais rápido sem perder resistência. E se a caixa for guardar alguma coisa pesada, suba o preenchimento do fundo para 30%: o fundo de 2 mm é o que sustenta o peso.

## 10.6 A tampa com rosca: o próximo passo

A tampa deste capítulo encaixa por folga. A próxima versão encaixa por rosca — e é o exercício do Capítulo 13: uma tampa com rosca externa e uma caixa com rosca interna, usando a biblioteca BOSL2 (`threaded_rod()` e `threaded_nut()`, Capítulo 11) ou um `linear_extrude()` com `twist` (Capítulo 8.2). A rosca impressa em FDM funciona para tampas de pote e frascos — com passo de 2 mm ou mais, para o bico de 0,4 mm conseguir desenhar o filete. É o projeto que junta tudo o que o guia ensinou: CSG, extrusão, biblioteca e tolerância.

## 10.7 A caixa como organizador: o uso real

A caixa de 80 × 60 × 40 mm é um organizador de bancada: parafusos, porcas, jumpers, conectores. Imprima várias, empilhe com a tampa de uma servindo de base para a outra, e etiquete a tampa com o texto 3D do Capítulo 9 — `text("M3", size = 8)` extrudado a 1 mm na tampa. É o uso real do guia inteiro num objeto só: o modelo paramétrico (Capítulo 7) gera a caixa no tamanho que você precisa, o texto identifica o conteúdo, e a folga de 0,2 mm garante que a tampa abre e fecha mil vezes sem folgar.

## 10.8 A caixa em escala: gerar a família inteira

A caixa do Capítulo 10.2 tem as medidas escritas no código — 80, 60, 40, 2. A versão paramétrica troca os números por variáveis, e a caixa vira uma família: uma caixa para cada tamanho que você precisar, sem reescrever o código.

```
// Caixa paramétrica: os mesmos 80 x 60 x 40 do Capítulo 10, por variáveis.
/* [Medidas externas] */
largura = 80;      // [40:10:200]
profundidade = 60; // [40:10:200]
altura = 40;       // [20:5:100]
/* [Parede] */
espessura = 2;     // [1:0.5:5]

difference() {
    cube([largura, profundidade, altura]);
    translate([espessura, espessura, espessura])
        cube([largura - 2 * espessura, profundidade - 2 * espessura, altura - espessura]);
}
```

Com os valores padrão, o resultado é idêntico ao da caixa do Capítulo 10.2: 30.272,0 mm³, 28 triângulos, zero arestas não-manifold — a mesma caixa, gerada pelas variáveis. E com a linha de comando, a família inteira sai em segundos:

```
openscad -D largura=120 -D profundidade=80 -D altura=60 -o caixa-120.stl caixa-parametrica.scad
```

A caixa de 120 × 80 × 60 mm: 64.672,0 mm³, 28 triângulos, zero arestas não-manifold — verificada neste guia. O `−D` muda as variáveis sem tocar no arquivo (Capítulo 13.3), e cada tamanho é um comando. É assim que se produz um organizador de gaveta completo: meça a gaveta, gere as caixas que cabem nela — três de 120 mm, duas de 80 mm, uma de 60 mm — e imprima a família inteira numa tarde. E a tampa acompanha: o ressalto é `interior − 2 × folga` (Capítulo 10.3), e o interior é `largura − 2 × espessura` — a conta se adapta sozinha a cada tamanho, porque a folga é uma regra, não um número.

---

# Capítulo 11 — Bibliotecas: BOSL2 (e MCAD)

## 11.1 Por que uma biblioteca

O OpenSCAD sozinho resolve quase tudo — mas algumas coisas ele não tem: cantos arredondados com um parâmetro só, parafusos métricos com rosca, porcas, engrenagens, encaixes padronizados. Dá para escrever tudo isso na mão — e os Capítulos 4 a 10 fizeram isso — mas dá trabalho, e o resultado raramente fica tão bom quanto o de uma biblioteca testada por milhares de pessoas. É para isso que existem as bibliotecas: **código pronto, testado e documentado, que você inclui no seu arquivo com uma linha**.

A biblioteca moderna é a **BOSL2** (*Belfry OpenSCAD Library, version 2*), mantida pela comunidade no GitHub (`github.com/BelfrySCAD/BOSL2`). A biblioteca clássica é a **MCAD** (*OpenSCAD MCAD library*), mais antiga e menor, que foi desembarcada da distribuição do OpenSCAD na série 2026.11 — ela continua existindo e funcionando, mas não vem mais junto com o programa. Este capítulo instala a BOSL2, usa três módulos dela e mostra onde ela mora no seu computador. A MCAD aparece no fim, para quem encontrar um modelo antigo que depende dela.

> **Dica:** uma biblioteca não muda o que o OpenSCAD faz — ela muda o quanto você precisa escrever. `cuboid([40, 30, 20], rounding = 3)` faz em uma linha o que levaria um `minkowski()` de minutos (Capítulo 6.6) ou uma dúzia de `union()` e `difference()`. A economia não é de digitação: é de erro. Cada linha que você não escreve é uma linha que não pode estar errada.

## 11.2 Instalar a BOSL2

A instalação tem três passos: baixar, descompactar na pasta de bibliotecas e incluir no arquivo. A pasta de bibliotecas do usuário, no Linux, é:

```
~/.local/share/OpenSCAD/libraries/
```

(No Windows, é `Documents\OpenSCAD\libraries`; no macOS, é `~/Library/Application Support/OpenSCAD/libraries`.) Para abrir a pasta pelo próprio programa, use o menu **Arquivo → Show Library Folder**.

Baixe a versão mais recente da BOSL2 na página de releases do GitHub — quando este guia foi escrito, era a **v2.0.794**, de 20 de dezembro de 2026, no arquivo `BOSL2-2.0.794.zip` (7,6 MB). Descompacte o `.zip` e copie a pasta `BOSL2-2.0.794` para dentro de `libraries/`, renomeando para `BOSL2` (o nome da pasta é o nome que o `include` usa). No fim, a estrutura tem que ser:

```
~/.local/share/OpenSCAD/libraries/
└── BOSL2/
    ├── std.scad
    ├── screws.scad
    ├── threading.scad
    ├── shapes.scad
    └── ...
```

Feche e reabra o OpenSCAD (a lista de bibliotecas é lida na abertura) e teste com o arquivo do Capítulo 11.3. Se o console disser `WARNING: Can't open include file 'BOSL2/std.scad'`, a pasta está no lugar errado: confira o caminho com **Arquivo → Show Library Folder** e mova a pasta para lá.

Para confirmar que a instalação funcionou — sem escrever um modelo inteiro — crie um arquivo com uma linha só e pressione F5:

```
include <BOSL2/std.scad>
cuboid([40, 30, 20], rounding = 3);
```

Se o cubo com os cantos arredondados aparecer no viewport, a biblioteca está instalada e o `include` está certo. Se o console disser `WARNING: Ignoring unknown module 'cuboid'`, o `include` falhou — e o Capítulo 12.4 mostra como diagnosticar. E se aparecer `WARNING: Can't open include file 'BOSL2/std.scad'`, a pasta não está no lugar certo — confira com **Arquivo → Show Library Folder** e compare com a estrutura acima: o erro mais comum é a pasta dupla (`libraries/BOSL2/BOSL2/std.scad`, porque o `.zip` descompactou com uma pasta dentro da outra) ou a pasta com o nome da versão (`libraries/BOSL2-2.0.794/std.scad`, sem renomear). Nos dois casos, o `include <BOSL2/std.scad>` não acha o arquivo — porque ele procura uma pasta chamada exatamente `BOSL2`.

A atualização da biblioteca é o mesmo processo: baixe a versão nova, apague a pasta `BOSL2` antiga e copie a nova no lugar. Os seus modelos não mudam — o `include` é o mesmo, e a BOSL2 mantém compatibilidade entre as versões 2.x. E se um modelo antigo pedir a versão antiga, o Git guarda a versão que você usou: o `.scad` e o `.json` do Capítulo 13.8 versionam juntos, e a versão da biblioteca vai no README.

> **Atenção:** não copie os arquivos da BOSL2 para dentro da pasta do seu modelo, e não edite os arquivos da biblioteca. A biblioteca é uma dependência: se você editar um arquivo dela para "ajustar" um modelo, todos os outros modelos que usam a biblioteca mudam junto — e a próxima atualização da BOSL2 apaga a sua edição. Ajuste no seu arquivo, com os parâmetros do módulo, nunca na biblioteca.

## 11.3 `include` e `use`: trazer a biblioteca para o arquivo

Há duas formas de trazer um arquivo `.scad` para dentro do seu: `include` e `use`. A diferença é o que elas trazem:

- **`include <BOSL2/std.scad>`** — traz tudo: os módulos, as funções **e** as variáveis do arquivo, incluindo o código que está fora de módulos (que é executado). É o que você usa para a BOSL2: o `std.scad` define as constantes e as funções que o resto da biblioteca usa.
- **`use <BOSL2/std.scad>`** — traz só os módulos e as funções, sem executar o resto do arquivo e sem trazer as variáveis. É o que você usa para incluir um arquivo seu que tem variáveis com os mesmos nomes das suas — para não haver conflito.

Na prática: **use `include` para bibliotecas e `use` para os seus próprios arquivos**. O `include` com colchetes angulares (`<...>`) procura o arquivo na pasta de bibliotecas; o `include` com aspas (`"..."`) procura na mesma pasta do arquivo atual. O arquivo do Capítulo 11.4 começa com as duas linhas que todo modelo com BOSL2 tem:

```
include <BOSL2/std.scad>
include <BOSL2/screws.scad>
```

A primeira traz a base da biblioteca (formas, constantes, utilitários). A segunda traz os parafusos e as porcas. Cada parte da BOSL2 é um arquivo separado — `shapes.scad` para as formas, `threading.scad` para as roscas, `metric_screws.scad` para os parafusos antigos (obsoleto, não use), `screws.scad` para os parafusos atuais — e você inclui só o que usa. O `std.scad` é obrigatório: sem ele, nada da biblioteca funciona.

## 11.4 Cantos arredondados com `cuboid()`

O módulo mais usado da BOSL2 é o `cuboid()`: um cubo com cantos arredondados, chanfrados ou com bordas selecionadas — tudo por parâmetro. O teste de instalação deste guia é ele:

```
include <BOSL2/std.scad>
cuboid([40, 30, 20], rounding = 3, edges = "Z");
```

`cuboid([40, 30, 20], rounding = 3, edges = "Z")` é uma caixa de 40 × 30 × 20 mm com as quatro arestas verticais (as arestas "Z") arredondadas em 3 mm. Sem o `edges`, todas as arestas são arredondadas; com `edges = "Z"`, só as verticais. Com `chamfer = 2` em vez de `rounding`, as arestas viram chanfros de 2 mm — e com `rounding` e `chamfer` juntos, dá para misturar.

![BOSL2: cuboid com cantos arredondados (rounding = 3, edges = "Z")](imagens/cap-11-01.png)

Exporte e leia de volta:

```
bosl2-teste.stl: 72 triângulos, volume 23.820,0 mm³,
caixa 40,00 x 30,00 x 20,00 mm, arestas não-manifold: 0
```

O volume é 23.820,0 mm³: a caixa cheia (40 × 30 × 20 = 24.000 mm³) menos os quatro cantos arredondados (180 mm³ no total). O `cuboid()` renderiza em milissegundos — contra os minutos de um `minkowski()` equivalente — e o resultado é uma malha limpa, sem faces coincidentes. É o motivo pelo qual quase todo modelo com BOSL2 começa com `cuboid()` em vez de `cube()`: a peça fica com acabamento profissional sem nenhum trabalho extra.

Os outros módulos de forma da BOSL2 seguem o mesmo padrão: `cyl()` (um cilindro com chanfro e arredondamento), `prism()` (um prisma com o perfil que você der), `rect_tube()` (um tubo retangular), `hexagon()` (um hexágono pronto). Todos aceitam `rounding` e `chamfer`, e todos se combinam com `union()` e `difference()` como qualquer primitiva.

O parâmetro `edges` merece um parágrafo próprio, porque é ele que faz o `cuboid()` valer a pena. O valor é uma string com as arestas que você quer arredondar: `"Z"` arredonda as quatro arestas verticais; `"X"` e `"Y"`, as horizontais; `"ALL"`, todas; `"TOP"` e `"BOT"`, as de cima e as de baixo. E dá para combinar: `edges = ["Z", "TOP"]` arredonda as verticais e as de cima. A regra prática: **arredonde as arestas que a mão toca** — as verticais de uma caixa, as de cima de uma tampa — e deixe vivas as que precisam de precisão — a base, que assenta na mesa, e as faces de encaixe, que precisam de medida exata. Um canto arredondado de 3 mm numa caixa de 40 mm não muda a medida da caixa (a caixa continua com 40 × 30 × 20 mm), mas muda a sensação: a peça deixa de ter quinas vivas e passa a ter acabamento. E na impressão, o canto arredondado tem uma vantagem mecânica: ele não concentra tensão como a quina viva, e a peça quebra menos na queda.

> **Na prática:** o `cuboid()` com `rounding = 3` é o ponto de partida de quase todo modelo com BOSL2 — e o `rounding` de 2 a 3 mm é o valor que funciona para a maioria das peças de bancada. Menos que 1 mm, o arredondamento some na camada de 0,2 mm; mais que 5 mm, o canto vira uma curva que muda a forma da peça. Comece com 3 mm, imprima, segure a peça na mão — e ajuste.

## 11.5 Parafuso e porca: `screw()` e `nut()`

O segundo uso da BOSL2 é o que mais economiza tempo: **parafusos e porcas métricos com rosca de verdade**. O módulo é `screw()`, no arquivo `screws.scad`, e a porca é `nut()`:

```
include <BOSL2/std.scad>
include <BOSL2/screws.scad>
screw("M6,20");
translate([25, 0, 0]) nut("M6");
```

`screw("M6,20")` é um parafuso M6 (diâmetro 6 mm) com 20 mm de comprimento, com a rosca modelada — filete por filete — e a cabeça sextavada. `nut("M6")` é a porca M6 correspondente, com a rosca interna. Os dois juntos têm 2.546 triângulos e volume de 718,9 mm³, e a rosca aparece na tela e na impressão.

![BOSL2: parafuso M6 x 20 com rosca e porca M6, da biblioteca](imagens/cap-11-02.png)

> **Atenção:** a sintaxe da especificação do parafuso é a armadilha deste capítulo. Na BOSL2, a vírgula separa o diâmetro do **comprimento** e o "x" separa o diâmetro do **passo**. `"M6,20"` é um parafuso M6 com 20 mm de comprimento — certo. `"M6x20"` é um parafuso M6 com passo de 20 mm — e o BOSL2 recusa, com o erro `Thread specification is too coarse for the diameter`, porque um passo de 20 mm não cabe num parafuso de 6 mm. Se você vir esse erro, confira a especificação: quase sempre é um "x" onde deveria haver uma vírgula. Para um parafuso M6 com passo fino, escreva `"M6x1"` (diâmetro 6, passo 1 mm) e passe o comprimento em `l = 20`: `screw("M6x1", l = 20)`.

O parafuso e a porca da BOSL2 imprimem — com passo de 1 mm ou mais, para o bico de 0,4 mm conseguir desenhar o filete. Para parafusos menores que M4, a rosca impressa fica frágil: modele o parafuso sem rosca (`screw("M3,10", thread = false)`) e use uma porca de verdade, de metal, no lugar. E para roscas internas em peças — uma porca embutida numa caixa, por exemplo — use `nut_trap_side()` ou `screw_hole()`, que modelam o rasgo e o furo com a folga certa para a porca de metal entrar.

## 11.6 O que mais a BOSL2 tem

A BOSL2 é grande — dezenas de arquivos, centenas de módulos — e este guia usa uma fração dela. O que vale conhecer, além de `cuboid()` e `screw()`:

- **`threaded_rod()` e `threaded_nut()`** (`threading.scad`) — roscas genéricas, com o diâmetro e o passo que você der. É a ferramenta da tampa com rosca do Capítulo 10.6. Verificado neste guia: `threaded_rod(d = 10, l = 20, pitch = 2, $fn = 48)` gera uma barra roscada de Ø 10 mm e 20 mm de comprimento, com passo de 2 mm — e exporta para STL normalmente.
- **`rect_tube()`** (`std.scad`) — um tubo retangular oco: `rect_tube(size = [20, 20], wall = 2, h = 15)` é um tubo de 20 × 20 mm, parede de 2 mm e 15 mm de altura, sem precisar de `difference()` — a parede já vem pronta. Verificado neste guia, junto com o `threaded_rod()` e o `cyl()`: os três juntos têm 4.424 triângulos e 6.339,6 mm³, zero arestas não-manifold.
- **`cyl()`** (`std.scad`) — o cilindro da BOSL2, com cantos arredondados: `cyl(d = 20, h = 10, rounding = 2)` é um cilindro de Ø 20 mm com a borda arredondada em 2 mm. É o cilindro do OpenSCAD com o acabamento que o `cylinder()` não tem.
- **`involute_gear()`** (`gears.scad`) — engrenagens de dentes retos, com o módulo, o número de dentes e a espessura que você der. É a ferramenta das transmissões impressas.
- **`bezier()` e `bezier_curve()`** (`beziers.scad`) — curvas suaves para perfis orgânicos.
- **`attach()` e os âncoras** (`attachments.scad`) — o sistema de fixação da BOSL2: em vez de calcular `translate()` na mão, você "anexa" uma peça à outra por âncoras nomeadas (`TOP`, `BOT`, `LEFT`, `RIGHT`...). É a forma moderna de montar peças na BOSL2, e vale o aprendizado quando os seus modelos passarem de dez peças.
- **`metric_bolt()`** (`metric_screws.scad`) — o parafuso antigo, **obsoleto**: funciona, mas a própria BOSL2 avisa para usar `screws.scad` no lugar. Se você encontrar um modelo antigo que usa `metric_bolt()`, ele continua funcionando — mas escreva os seus com `screw()`.

A documentação da BOSL2 é o site `github.com/BelfrySCAD/BOSL2/wiki` — cada módulo tem uma página com os parâmetros, os valores e um exemplo. Quando precisar de um módulo que este guia não cobre, procure lá primeiro: a chance de ele já existir é alta.

## 11.7 A MCAD: para modelos antigos

A **MCAD** foi a primeira biblioteca do OpenSCAD, e muitos modelos antigos — do Thingiverse, do Printables, de tutoriais de 2015 a 2023 — dependem dela: `include <MCAD/boxes.scad>`, `include <MCAD/nuts.scad>`, `include <MCAD/bearing.scad>`. Na série 2026.11, a MCAD foi removida da distribuição do OpenSCAD — se você abrir um modelo antigo que usa `MCAD/`, o console diz `WARNING: Can't open include file 'MCAD/...'`.

A solução é instalar a MCAD como qualquer biblioteca: baixe o repositório `github.com/openscad/MCAD`, descompacte e copie a pasta `MCAD` para `~/.local/share/OpenSCAD/libraries/`, ao lado da BOSL2. O modelo antigo volta a funcionar sem nenhuma mudança. Para modelos novos, prefira a BOSL2: ela é mantida, documentada e maior — e a MCAD está em modo de manutenção, sem recursos novos.

> **Na prática:** se você baixar um modelo e ele pedir uma biblioteca que você não tem, o console diz o nome do arquivo que falta — `MCAD/boxes.scad`, `BOSL2/std.scad`, `NopSCADlib/...`. Instale a biblioteca pedida, na pasta de bibliotecas, e o modelo abre. Nunca copie o conteúdo da biblioteca para dentro do arquivo do modelo: o arquivo fica gigante, a licença se complica e a atualização da biblioteca não chega no seu modelo.

## 11.8 attach(): montar peças por âncoras, não por contas

O `translate()` exige que você calcule a posição de cada peça — e, num modelo com dez peças, são dez contas, cada uma dependendo das medidas das outras. O sistema de **âncoras** da BOSL2 (o arquivo `attachments.scad`, incluído pelo `std.scad`) troca as contas por nomes: cada sólido tem âncoras nomeadas — `TOP` (o topo), `BOT` (a base), `LEFT`, `RIGHT`, `FRONT`, `BACK`, `CENTER` — e o comando `attach()` gruda uma peça na âncora de outra.

```
// Dois cuboides empilhados: o segundo gruda no topo do primeiro.
include <BOSL2/std.scad>
cuboid([40, 30, 10], anchor = CENTER)
    attach(TOP) cuboid([20, 20, 10], anchor = BOT);
```

O primeiro `cuboid()` é a base (40 × 30 × 10 mm); o segundo é a peça de cima (20 × 20 × 10 mm), com a sua âncora `BOT` grudada na âncora `TOP` da base. O resultado foi verificado neste guia: 16.000,0 mm³ (12.000 + 4.000), caixa de 40 × 30 × 20 mm, zero arestas não-manifold — exatamente a pilha que o `translate()` faria, sem nenhuma conta. Se a base mudar de 10 mm para 15 mm de altura, a peça de cima acompanha sozinha — porque ela não está numa posição calculada, e sim *anexada* ao topo.

As âncoras funcionam em qualquer módulo da BOSL2 que aceite o parâmetro `anchor` — `cuboid()`, `cyl()`, `rect_tube()`, `screw()` — e o `attach()` aceita também um deslocamento (`attach(TOP, overlap = 2)` embute a peça 2 mm na âncora) e uma rotação (`spin = 90` gira a peça anexada). É a forma moderna de montar peças na BOSL2, e vale o aprendizado quando os seus modelos passarem de dez peças: o `attach()` substitui as contas que mais dão erro — as de empilhar, encaixar e alinhar.

---

# Capítulo 12 — Problemas comuns

## 12.0 Antes do fatiador: a lista de verificação

Antes de exportar qualquer peça, passe por esta lista — ela leva um minuto e evita quase todos os problemas deste capítulo:

1. **F6 feito depois da última mudança no código?** Se não, pressione F6.
2. **O console está limpo?** Zero erros, zero avisos que você não entenda.
3. **A caixa envolvente está certa?** Confira as medidas no fatiador ao importar.
4. **O volume faz sentido?** Compare com a conta de cabeça (base + parede − furos).
5. **A malha é fechada?** Zero arestas não-manifold na verificação.
6. **A peça está na origem e deitada na mesa?** Z = 0 embaixo, sem flutuar, sem estar de cabeça para baixo.

Se um item falhar, o problema está neste capítulo — procure o sintoma abaixo.

Este capítulo está organizado por **sintoma** — o que você vê — e não por causa: procure o que está acontecendo com o seu modelo e leia a ficha. Cada ficha tem três partes: **Você vê** (o sintoma, como ele aparece na tela ou na impressão), **Causa provável** (o que quase sempre é) e **Faça** (a correção, passo a passo). As fichas estão na ordem em que os problemas aparecem na vida de quem modela: primeiro os que impedem o modelo de aparecer, depois os de tamanho, depois os de renderização, e por último os de exportação e de biblioteca. Se o seu sintoma não está aqui, leia o console (Capítulo 3.8): a mensagem exata é a metade da solução — e o fórum do Capítulo 1.6 responde à outra metade.

![Um erro de sintaxe no console: o OpenSCAD aponta a linha e o motivo, em vermelho](imagens/cap-12-01.png)

## 12.1 O modelo não aparece no viewport

**Você vê:** o viewport mostra só os eixos e a régua. O editor tem código, o console não mostra erro, mas não há modelo nenhum.

**Causa provável:** o arquivo está vazio de geometria — o código só define variáveis, módulos ou funções, sem chamar nada que construa um sólido. Ou o modelo está fora da vista (muito longe da origem, ou muito pequeno para a distância da câmera).

**Faça:** pressione **Ctrl+Shift+V** (*View All*) para enquadrar o modelo — se ele aparecer, era a vista. Se não aparecer, confira se o arquivo tem pelo menos uma linha que constrói geometria fora de `module` e `function`: um `cube()` solto, uma chamada `base();`. Variáveis e definições de módulo não constroem nada sozinhas — é preciso *chamar* o módulo.

## 12.2 A peça saiu mil vezes menor (ou maior) no fatiador

**Você vê:** o fatiador importa o STL e mostra 0,02 mm, 20.000 mm ou outro tamanho absurdo, em vez de 20 mm.

**Causa provável:** a unidade. O STL não guarda unidade, e o fatiador assumiu uma diferente da sua — ou o modelo foi escrito numa unidade e lido noutra. O caso clássico: modelar em centímetros (`cube([2, 2, 2])` achando que são 2 cm) e o fatiador ler como milímetros (2 mm) — mil vezes menor em volume, dez vezes em cada medida. Ou o inverso: um STL vindo de um programa em polegadas, lido como milímetros, sai 25,4 vezes menor.

**Faça:** confira o tamanho no fatiador ao importar — ele mostra as três medidas. Se estiver 10× menor, o modelo foi escrito em centímetros: multiplique as medidas por 10 no código (ou use `scale([10, 10, 10])` na importação, se o STL é de outro programa). Se estiver 25,4× menor, o STL veio em polegadas: `scale([25.4, 25.4, 25.4])`. E nunca corrija a escala no fatiador: corrija o modelo, para o STL sair certo da próxima vez.

## 12.3 A pré-visualização mostra uma coisa, o render mostra outra

**Você vê:** no F5, o furo parece fechado, ou duas peças parecem unidas; no F6, o furo está aberto, ou as peças estão separadas — ou o inverso.

**Causa provável:** a pré-visualização (OpenCSG) é uma aproximação: ela desenha os sólidos com transparência e nem sempre resolve as interseções exatamente. Furos muito pequenos, paredes muito finas e sólidos que se tocam numa aresta são os casos em que ela mais mente.

**Faça:** confie no **F6**, nunca no F5, para decidir se o modelo está certo. O F5 é para ver a forma enquanto escreve; o F6 é a verdade. E exporte sempre depois de um F6 — o STL é o do último render, não o da última pré-visualização.

## 12.4 O console diz "Ignoring unknown module"

**Você vê:** `WARNING: Ignoring unknown module 'metric_bolt' in file ...` (ou outro nome de módulo) e o modelo sai incompleto — falta a peça que o módulo faria.

**Causa provável:** o módulo não existe com esse nome — ou porque você digitou errado, ou porque ele vive numa biblioteca que não foi incluída. `metric_bolt` vive em `BOSL2/metric_screws.scad` (obsoleto); `screw` vive em `BOSL2/screws.scad`; `cuboid` vive em `BOSL2/std.scad`. Sem o `include` certo, o módulo não existe.

**Faça:** confira o nome do módulo na documentação da biblioteca e o `include` no começo do arquivo. Se o nome está certo e o `include` está certo, confira se a biblioteca está instalada na pasta de bibliotecas (**Arquivo → Show Library Folder**) — e reabra o programa depois de instalar.

## 12.5 O modelo "saiu do lugar" depois de um rotate

**Você vê:** depois de girar um sólido, ele foi parar longe de onde deveria estar — do outro lado da origem, ou fora da tela.

**Causa provável:** a ordem das transformações. O `rotate()` gira em torno da **origem**, não em torno do centro do sólido. Se o sólido foi movido para longe da origem e depois girado, ele gira em torno da origem — como uma porta — e para longe do lugar.

**Faça:** gire primeiro (perto do sólido), mova depois (longe do sólido). A regra é: **a transformação mais próxima do sólido acontece primeiro**. `translate([60, 0, 0]) rotate([0, 0, 45]) cube([15, 15, 15], center = true);` gira o cubo centrado e depois o move — certo. `rotate([0, 0, 45]) translate([60, 0, 0]) cube([15, 15, 15]);` move o cubo e depois gira o conjunto em torno da origem — errado, na maioria dos casos. Se o modelo saiu do lugar, inverta a ordem das duas transformações e pré-visualize de novo.

## 12.6 A tampa não entra na caixa

**Você vê:** a tampa impressa não entra na boca da caixa — ou entra, mas balança.

**Causa provável:** a folga. Com 0,2 mm por lado, a tampa entra numa impressora calibrada; numa impressora com sobre-extrusão (paredes mais grossas que o desenho), 0,2 mm não basta. E o inverso: numa impressora calibrada para menos, 0,2 mm balança.

**Faça:** imprima só a tampa, com folgas diferentes, e teste: 0,15 mm, 0,2 mm, 0,3 mm por lado — três tampas, um teste cada, e anote a que funcionou. A folga é `ressalto = interior − 2 × folga`: para folga de 0,3 mm, o ressalto da caixa de 76 mm é 76 − 0,6 = 75,4 mm. E calibre a impressora com o cubo de 20 mm (Capítulo 3.7) antes de culpar a folga: uma parede de 2 mm que sai com 2,4 mm é sobre-extrusão, não folga errada.

## 12.7 O render demora minutos (ou não termina)

**Você vê:** o F6 roda, o console para em `Rendering Polygon Mesh using Manifold...` e não sai do lugar. Ou o programa trava e precisa ser fechado.

**Causa provável:** excesso de faces. Um `$fn` alto num modelo grande, um `minkowski()` com esfera de raio grande, uma `sphere()` com `$fn = 200` dentro de um `for` de vinte repetições — cada face multiplica o trabalho do motor, e o tempo cresce mais rápido que o número de faces.

**Faça:** reduza o `$fn` onde ele não importa (o padrão basta para quase tudo — Capítulo 4.5), tire o `minkowski()` do laço (faça o arredondamento uma vez, no sólido final), e use a BOSL2 (`cuboid()` com `rounding`) em vez de `minkowski()` para cantos arredondados. E confira o tempo no console: se um modelo simples leva mais de 10 segundos, alguma coisa está com `$fn` alto demais — procure o cilindro ou a esfera culpada.

## 12.8 O render falha: "CGAL error" ou malha inválida

**Você vê:** o F6 termina com erro — `ERROR: CGAL error`, ou o modelo some, ou o STL sai com buracos.

**Causa provável:** geometria inválida — quase sempre sólidos que se tocam só numa aresta ou num ponto, faces coincidentes (duas faces exatamente no mesmo lugar) ou um `difference()` em que a ferramenta de corte termina exatamente na face do sólido, sem atravessar.

**Faça:** três correções, nesta ordem. Primeiro, dê **1 mm de folga** às ferramentas de corte: o cilindro do furo tem que atravessar a parede e sair 1 mm do outro lado — nunca terminar na face. Segundo, **sobreponha** as partes unidas em 0,1 mm em vez de encostar face com face. Terceiro, se o erro persistir, troque o motor: **Editar → Preferences → Advanced → Backend → CGAL** e renderize de novo — o CGAL é mais lento, mas tolera geometrias que o Manifold recusa. Se funcionar no CGAL, o modelo tem um problema de geometria que vale investigar; se falhar nos dois, o problema é o modelo, não o motor.

## 12.9 A biblioteca não é encontrada: "Can't open include file"

**Você vê:** `WARNING: Can't open include file 'BOSL2/std.scad'` e o modelo sai vazio ou incompleto.

**Causa provável:** a biblioteca não está na pasta de bibliotecas, ou está com o nome errado (a pasta tem que se chamar `BOSL2`, não `BOSL2-2.0.794`), ou o programa foi aberto antes da instalação e não releu a lista.

**Faça:** confira o caminho com **Arquivo → Show Library Folder** — a pasta que abre é a pasta certa. Dentro dela tem que haver uma pasta `BOSL2` com o `std.scad` dentro. Se a pasta estiver lá com outro nome, renomeie. Se não estiver, copie de novo. E feche e reabra o OpenSCAD: a lista de bibliotecas é lida na abertura.

## 12.10 O arquivo STL ficou gigante

**Você vê:** o STL exportado tem dezenas de megabytes, e o fatiador demora para abrir — ou trava.

**Causa provável:** excesso de triângulos, quase sempre por `$fn` alto demais num modelo com muitas curvas — uma esfera com `$fn = 128`, vinte cilindros com `$fn = 96`, um `rotate_extrude()` com `$fn = 200`. Cada face vira triângulos no STL, e o arquivo cresce junto.

**Faça:** exporte com o `$fn` do modelo — não aumente o `$fn` global para "deixar redondo". Um cilindro de Ø 5 mm com `$fn = 64` tem 128 triângulos; com `$fn = 16`, tem 32 — e na impressão de 5 mm ninguém vê a diferença. A regra: `$fn` alto só onde o olho vê (a parede externa do vaso, a rosca do parafuso) e padrão no resto. E confira o tamanho do STL antes de mandar para o fatiador: um modelo deste guia tem dezenas de kilobytes; se o seu tem dezenas de megabytes, há um `$fn` alto escondido.

## 12.14 O texto 3D não extruda (ou sai com a fonte errada)

**Você vê:** o `text()` aparece no viewport, mas o `linear_extrude()` do texto não gera nada — ou o texto sai com uma fonte diferente da que você escolheu.

**Causa provável:** a fonte pedida não existe no sistema, e o OpenSCAD usa outra no lugar — ou nenhuma. O `text()` usa as fontes instaladas no sistema operacional, e o nome tem que ser o nome da fonte como o sistema a conhece ("Liberation Sans:style=Bold", por exemplo). Um nome aproximado ("Arial Bold") pode cair numa fonte substituta — ou numa fonte sem os glifos que você precisa (acentos, por exemplo).

**Faça:** abra **Janela → Lista de Fontes** — ela lista todas as fontes que o OpenSCAD enxerga, com o nome exato. Copie o nome de lá para o `font = "..."` do `text()`. E confira os acentos: nem toda fonte tem "ç" e "ã" — se o texto sair com um quadrado no lugar do acento, troque de fonte. O texto deste guia usa "Liberation Sans:style=Bold", que existe em praticamente todo Linux e tem os acentos do português.

## 12.15 A rosca da BOSL2 falha (ou a porca não encaixa)

**Você vê:** o `screw()` da BOSL2 dá erro de `Thread specification is too coarse for the diameter` — ou a porca impressa não gira no parafuso.

**Causa provável:** a sintaxe da especificação de rosca. Na BOSL2, `"M6x20"` significa diâmetro 6 e **passo** 20 — um passo impossível para um parafuso de 6 mm, e o erro é do programa dizendo isso. A forma certa é `screw("M6,20")` — diâmetro 6, **comprimento** 20 — ou `screw("M6x1", l = 20)`, com o passo explícito. A vírgula separa diâmetro e comprimento; o `x` separa diâmetro e passo. É a armadilha mais comum da BOSL2, e este guia a encontrou durante a verificação: o parafuso de teste só funcionou com `"M6,20"`.

**Faça:** use a vírgula para comprimento (`"M6,20"`) e o `x` só quando souber o passo (`"M6x1"`). E se a porca impressa não girar no parafuso: aumente a folga da rosca (o parâmetro de tolerância da `threaded_nut()` ou do `screw()`), ou imprima a porca com camada de 0,12 mm (Capítulo C.5). A rosca impressa é o teste mais exigente de tolerância deste guia — e o mais gratificante quando gira.

## 12.11 A rotina final: do OpenSCAD ao fatiador

Quando o modelo estiver pronto, rode esta rotina — sempre, em todo modelo, antes de exportar:

1. **F6** — renderizar, depois da última mudança no código.
2. **Console limpo** — zero erros, zero avisos que você não entenda.
3. **Fatiador** — importar o STL e conferir as três medidas da caixa envolvente.
4. **Volume** — conferir o volume no fatiador contra a conta de cabeça.
5. **Primeira camada** — conferir no fatiador se a peça está deitada na mesa, sem flutuar.
6. **Imprimir o teste** — uma peça pequena primeiro, a peça inteira depois.

É um minuto por modelo — e é o minuto que separa a peça que imprime na primeira tentativa da peça que imprime na terceira.

## 12.12 O fatiador que você usa: PrusaSlicer, OrcaSlicer, Cura e Bambu Studio

O STL (ou o 3MF) do OpenSCAD entra em qualquer fatiador, sem conversão. PrusaSlicer, OrcaSlicer, Cura e Bambu Studio leem STL e 3MF — e o 3MF é preferível nos quatro, porque guarda a unidade e a cor. Não há configuração especial no fatiador para modelos do OpenSCAD: o modelo chega em milímetros, com a origem no canto inferior, e o fatiador o coloca na mesa como qualquer outro modelo.

Dois detalhes. Primeiro: o OpenSCAD exporta o modelo **na posição em que ele foi modelado** — se você modelou a caixa de pé, ela chega de pé; se modelou deitada, chega deitada. Gire no fatiador se precisar, mas prefira modelar já na orientação de impressão: a peça nasce no código na mesma posição em que vai nascer na mesa. Segundo: o 3MF do OpenSCAD guarda **um objeto por arquivo** (ou vários, se o modelo tiver vários sólidos coloridos) — e o fatiador importa cada objeto como uma peça separada, que dá para mover e configurar individualmente.

## 12.13 O pós-processamento: lixar, colar e pintar

Peças do OpenSCAD são peças funcionais, e o pós-processamento é o mesmo de qualquer impressão FDM: lixar as marcas de suporte (se houver), colar partes com cola de cianoacrilato ou epóxi, pintar com tinta acrílica se a peça for ficar visível. Duas observações para peças paramétricas: primeiro, a folga de 0,2 mm do Capítulo 10 é para peças sem pós-processamento — se você for lixar a tampa, some a espessura da lixa na folga. Segundo, a rosca impressa da BOSL2 funciona melhor com uma passada de lima no primeiro filete — o filete inicial costuma ter uma rebarba que trava a porca.

A lixa merece um parágrafo, porque ela muda as medidas — e as medidas são o assunto deste guia. Uma lixa 220 tira cerca de 0,05 mm por passada numa face de PLA; uma lixa 400, menos ainda. Se você lixar a tampa por fora para tirar as marcas da primeira camada, a tampa fica 0,1 mm menor em cada lado — e a folga de 0,2 mm vira 0,3 mm. É pouco, e a tampa continua entrando — mas se você lixar o ressalto (a parte que encaixa), a folga cresce na medida da lixa, e a tampa balança. A regra: **lixe o que se vê, não o que encaixa**. As faces de encaixe — o ressalto da tampa, o interior da caixa, os furos — não se lixam; se estão ásperas, o problema é a impressão, não a peça, e a correção é na calibração (Capítulo 3.7), não na lixa.

E a colagem: peças grandes demais para a mesa se imprimem em partes e se colam — e o OpenSCAD é a ferramenta certa para dividir: modele a peça inteira, corte-a com uma `difference()` num plano, imprima as duas metades, cole com epóxi. O corte é uma linha no código — `translate([0, 0, -1]) cube([200, 200, 1])` corta a peça no plano Z = 0, por exemplo — e as duas metades saem com as faces planas que a cola precisa. É o uso do `difference()` fora da modelagem: o corte para impressão.

---

# Capítulo 13 — Os projetos

## 13.1 Os quatro projetos, juntos

Os quatro projetos do guia cabem num único arquivo — importando os STLs exportados e movendo cada um para o seu lugar. É a cena final: o cubo, o suporte, o vaso, a caixa e a tampa, juntos, para conferir o conjunto ou para exportar de uma vez.

```
import("cubo20.stl");                                    // cubo de 20 mm
translate([40, 0, 0]) import("suporte-l.stl");           // suporte em L
translate([120, 0, 0]) import("vaso.stl");               // vaso
translate([0, 60, 0]) import("caixa.stl");               // caixa
translate([100, 60, 0]) import("tampa.stl");             // tampa
```

![Os quatro projetos juntos: cubo, suporte em L, vaso, caixa e tampa](imagens/cap-13-01.png)

A cena tem cinco sólidos e serve para três coisas: conferir que todos os projetos usam a mesma escala (o cubo de 20 mm ao lado do suporte de 60 mm dá a referência visual imediata), exportar todos os STLs de uma vez (um F6 e um STL com tudo — útil para imprimir a coleção numa única mesa) e documentar o guia (a imagem acima é a foto de família dos projetos). Se um projeto parecer fora de escala ao lado dos outros, o erro está nele — e a comparação visual é mais rápida que qualquer medida.

Os números finais, todos verificados lendo os STLs de volta:

| Projeto | Medidas (mm) | Volume (mm³) | Triângulos | Tempo F6+STL |
|---|---|---|---|---|
| Cubo de 20 mm | 20 × 20 × 20 | 8.000,0 | 12 | 0,50 s |
| Suporte em L | 60 × 40 × 35 | 17.823,2 | 100 | 0,06 s |
| Vaso | 30 × 30 × 25 | 5.456,2 | 768 | 0,08 s |
| Caixa | 80 × 60 × 40 | 30.272,0 | 28 | 0,08 s |
| Tampa | 80 × 60 × 5 | 22.806,7 | 28 | 0,04 s |

Todos com zero arestas não-manifold — malhas fechadas, imprimíveis. O cubo leva meio segundo porque é o primeiro render da sessão (o programa carrega as bibliotecas); os demais levam menos de um décimo. Esses tempos são de uma máquina comum, com o motor Manifold — no CGAL, os mesmos modelos levariam segundos, e num modelo com `minkowski()`, minutos.

## 13.2 Variações: o que fazer depois

Cada projeto tem variações que ensinam uma técnica nova — e que valem como exercícios. Faça uma por vez, com F5 a cada mudança, e confira o volume no STL exportado:

**O cubo vira um dado.** Seis faces, seis números — com `text()` em cada face e `difference()` para gravar: `linear_extrude(height = 1) text("1", size = 10, halign = "center", valign = "center")` em cada face, girado para o lado certo. O exercício ensina `rotate()` com `translate()` combinados e o `text()` centrado. O dado de 20 mm é também um teste de impressão: as faces gravadas mostram a qualidade da primeira camada.

**O suporte vira um suporte duplo.** Dois suportes em L, espelhados, unidos por uma travessa — `mirror([1, 0, 0])` para o segundo, `union()` para a travessa. O exercício ensina o espelho e a união de peças simétricas. E vira um suporte de prateleira de verdade: dois L e uma travessa sustentam uma tábua.

**O suporte vira um gancho.** A parede do suporte, com um `hull()` de duas esferas no topo, vira um gancho para pendurar — e o `hull()` do Capítulo 6.6 aparece num uso real. O exercício ensina a combinar CSG com `hull()` e a pensar em saliência: o gancho precisa de suporte na impressão, e o Capítulo 12.4 explica por quê.

**O vaso vira um copo.** O perfil do Capítulo 8.3, com a parede de 3 mm e a altura de 80 mm, vira um copo — e com uma alça (um `rotate_extrude()` parcial, com `angle = 180`, ou um tubo curvado por `hull()` de esferas), vira uma caneca. O exercício ensina o `angle` do `rotate_extrude()` (girar menos que 360°) e o `hull()` como tubo.

**A caixa vira um organizador com divisórias.** A caixa do Capítulo 10, com duas divisórias internas — `cube([2, 56, 30])` em X = 26 e X = 52, dentro da `difference()` do interior — vira três compartimentos. O exercício ensina a modelar "por dentro" da caixa e a calcular posições a partir das medidas (a divisória nasce em X = 2 + 76/3, não num número solto).

**A tampa vira uma tampa com rosca.** Com a BOSL2 (`threaded_rod()` e `threaded_nut()`, Capítulo 11), a tampa ganha rosca externa e a caixa ganha rosca interna — e o encaixe por folga vira encaixe por rosca. O exercício ensina a biblioteca de roscas e a tolerância de rosca impressa (passo de 2 mm ou mais, folga de 0,2 mm no diâmetro).

![O suporte paramétrico: a mesma peça, quatro conjuntos de parâmetros diferentes](imagens/cap-13-02.png)

### O dado, passo a passo

A variação mais instrutiva é o dado — porque ela junta tudo: `difference()`, `rotate()`, `translate()` e `text()` com `linear_extrude()`. O código completo, verificado neste guia:

```
// Dado de 20 mm: faces gravadas com text() extrudado 1 mm.
difference() {
    cube([20, 20, 20]);
    // face 1 (topo, Z+)
    translate([10, 10, 19]) linear_extrude(height = 1.1)
        text("1", size = 10, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    // face 6 (base, Z-)
    translate([10, 10, -0.1]) linear_extrude(height = 1.1)
        text("6", size = 10, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    // face 2 (frente, Y+)
    translate([10, 20, 10]) rotate([90, 0, 0]) linear_extrude(height = 1.1)
        text("2", size = 10, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    // face 5 (atrás, Y-)
    translate([10, 0, 10]) rotate([-90, 0, 0]) linear_extrude(height = 1.1)
        text("5", size = 10, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    // face 3 (direita, X+)
    translate([20, 10, 10]) rotate([0, 90, 0]) linear_extrude(height = 1.1)
        text("3", size = 10, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    // face 4 (esquerda, X-)
    translate([0, 10, 10]) rotate([0, -90, 0]) linear_extrude(height = 1.1)
        text("4", size = 10, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
}
```

O truque está em cada face: o texto é extrudado a 1,1 mm e posicionado de modo que 1 mm fique dentro do cubo e 0,1 mm fique para fora — a `difference()` corta só o que está dentro, e o número fica gravado a 1 mm de profundidade. A face 1 está no topo (Z = 19, extrudando para cima); a face 6 está na base (Z = −0,1, extrudando para cima, de fora para dentro); as faces 2 e 5 usam `rotate([±90, 0, 0])` para virar o texto para o eixo Y; as faces 3 e 4 usam `rotate([0, ±90, 0])` para o eixo X. E as faces opostas somam 7 — 1 com 6, 2 com 5, 3 com 4 — como num dado de verdade.

O resultado verificado: 7.853,8 mm³ (o cubo de 8.000 mm³ menos 146,2 mm³ de texto gravado), 1.216 triângulos, caixa de 20 × 20 × 20 mm, zero arestas não-manifold. E o dado é também um teste de impressão: as faces gravadas mostram a qualidade da primeira camada, e os números gravados — em vez de pintados — duram o que o dado durar.

## 13.3 A linha de comando: renderizar sem abrir a janela

O OpenSCAD tem uma interface de linha de comando completa — e é ela que transforma o programa numa ferramenta de produção. Tudo o que a janela faz, a linha de comando faz — sem abrir a janela, sem clicar, sem esperar a interface carregar. Os usos são três: **gerar variantes em lote**, **automatizar a exportação** e **integrar com outros programas**.

A forma básica é: `openscad -o saída.extensão entrada.scad`. A extensão da saída diz o formato: `.stl`, `.3mf`, `.off`, `.amf`, `.dxf`, `.svg`, `.pdf`, `.png`, `.csg`, `.obj`, `.wrl`, `.pov`. O programa renderiza (F6) e exporta, sem abrir a janela:

```
openscad -o cubo20.stl cubo20.scad
openscad -o cubo20.3mf cubo20.scad
openscad -o cubo20.png --imgsize=1200,900 --render cubo20.scad
```

As opções que importam para impressão 3D:

| Opção | O que faz | Exemplo |
|---|---|---|
| `-o arquivo` | Exporta para o arquivo (o formato vem da extensão) | `-o peca.stl` |
| `--export-format binstl` | STL binário em vez de ASCII | `--export-format binstl -o peca.stl` |
| `-D var=valor` | Define uma variável antes de compilar | `-D largura_base=80` |
| `-p params.json` | Lê um conjunto de parâmetros do Customizador | `-p conjunto.json` |
| `-P nome` | Escolhe o conjunto dentro do arquivo de parâmetros | `-P "M6"` |
| `--backend Manifold` | O motor de renderização (Manifold é o padrão) | `--backend CGAL` |
| `--render` | Renderização completa no PNG (o F6 da linha de comando) | `--render -o vista.png` |
| `--preview` | Pré-visualização no PNG (o F5 da linha de comando) | `--preview -o vista.png` |
| `--camera=...` | A posição da câmera no PNG | `--camera=0,0,0,55,0,25,140` |
| `--imgsize=L,A` | O tamanho do PNG | `--imgsize=1200,900` |
| `--viewall --autocenter` | Enquadra o modelo no PNG | `--viewall --autocenter` |
| `--animate=N` | Exporta N quadros de animação (`$t` de 0 a 1) | `--animate=36` |
| `--summary` | Mostra o resumo da renderização (tempo, cache) | `--summary` |

O uso mais poderoso é o **`-D`**: ele muda uma variável sem tocar no arquivo. O suporte paramétrico do Capítulo 7, com `-D`, gera dez variantes sem abrir o editor:

```
for L in 60 80 100 120; do
  openscad -D largura_base=$L -o suporte-$L.stl suporte-parametrico.scad
done
```

Quatro arquivos, quatro larguras, um comando. E com `-p` e `-P`, o mesmo vale para os conjuntos salvos no Customizador: salve um conjunto "M5" e um "M6" no painel, exporte o `.json`, e gere as duas variantes com `openscad -p params.json -P M5 -o peca-m5.stl modelo.scad` e o equivalente para M6. É assim que se produz uma família inteira de peças — dez tamanhos de suporte, cinco tamanhos de caixa — sem abrir a janela dez vezes.

> **Dica:** a linha de comando precisa de um display para o PNG — sem ele, o render de imagem falha com `Can't create OffscreenView: Unable to obtain GL Context`. No Linux sem monitor, rode dentro de um X virtual (`Xvfb :99 -screen 0 2560x1440x24` e `DISPLAY=:99`), com `LIBGL_ALWAYS_SOFTWARE=1` se não houver aceleração 3D. O STL e o 3MF não precisam de display: funcionam em qualquer terminal, inclusive num servidor sem janelas. É por isso que os modelos deste guia foram todos verificados por linha de comando — e é por isso que a verificação é reproduzível: o mesmo comando, na sua máquina, dá o mesmo STL.

## 13.4 O que o guia não cobre — e onde continuar

Este guia cobre o OpenSCAD para impressão 3D — modelagem por código, do cubo à caixa com tampa. Há um OpenSCAD além dele, e vale saber o que ficou de fora:

- **Animação** (`--animate`, `$t`) — o OpenSCAD anima modelos: `$t` vai de 0 a 1 ao longo dos quadros, e um `rotate([0, 0, 360 * $t])` gira a peça. Serve para visualizar mecanismos e para gerar vídeos de montagem. O menu **Janela → Animar** abre o painel de animação.
- **O 2D completo** — o OpenSCAD 2D vai além deste guia: importação de SVG com caminhos complexos, `text()` com fontes externas, `projection()` com corte em modelos curvos. Para corte a laser e CNC, o 2D do OpenSCAD é uma ferramenta completa — e os Capítulos 8.4 (`offset()`), 9.3 (`projection()`) e 9.5 (`surface()`) são a porta de entrada.
- **List comprehensions e recursão** — a linguagem funcional completa: `[for (i = [0:10]) i * i]`, funções recursivas, `search()`, `lookup()`, `concat()`. O Apêndice B lista as funções; o manual tem os exemplos.
- **O motor CGAL em detalhe** — quando o Manifold falha e o CGAL resolve (Capítulo 12.8), e o que o CGAL faz diferente (aritmética exata, Nef polyhedra). Para modelos que o Manifold recusa, o CGAL é a segunda chance.
- **Integração com outros programas** — o OpenSCAD como etapa de um pipeline: um script Python que gera `.scad`, o OpenSCAD que renderiza STL, o fatiador que gera G-code — tudo automático, sem janela. É o uso industrial do programa, e a linha de comando do Capítulo 13.3 é a porta de entrada.

Para continuar, os três recursos do Capítulo 1.6 continuam valendo: o manual oficial, a cheatsheet e o fórum. E os exemplos embutidos (**Arquivo → Exemplos**) são o próximo passo natural: abra um por dia, leia o código, mude um número, pressione F5. É assim que se aprende uma linguagem — lendo código que funciona.

## 13.5 Montar o arquivo final: os cinco projetos numa cena

O arquivo final do guia é a cena do Capítulo 13.1: os cinco STLs importados, cada um no seu lugar. Ele é também um teste de regressão: se um dia você mudar um projeto e a cena mudar junto, a mudança apareceu. Guarde a cena com os STLs, e guarde os `.scad` de cada projeto — a cena importa os STLs, mas os `.scad` são os originais. Se um STL for apagado, a cena quebra — e o console diz qual arquivo falta.

A cena tem uma segunda função, menos óbvia: ela é a **documentação visual do guia**. Uma captura da cena, com os cinco projetos lado a lado, mostra de relance o que o guia ensina — o cubo de 20 mm como referência de escala, o suporte em L como peça funcional, o vaso como peça redonda, a caixa e a tampa como montagem. Quando você mostrar o guia para alguém, mostre a cena: ela diz em uma imagem o que o sumário diz em treze capítulos.

E a cena tem uma terceira função: ela é o **teste de integração**. Cada projeto foi verificado sozinho — mas a cena verifica que todos usam a mesma escala, a mesma unidade e a mesma orientação. Se um projeto tivesse sido modelado em centímetros por engano, ele apareceria na cena dez vezes maior que os outros — e o erro saltaria aos olhos antes de chegar ao fatiador. É por isso que a cena existe: não para imprimir (os cinco projetos juntos são uma coleção, não uma peça), e sim para conferir. Guarde-a na pasta do projeto (Capítulo 13.8), com os STLs e os `.scad` — e regenere-a sempre que um projeto mudar.

## 13.6 O que imprimir primeiro

Imprima nesta ordem — cada peça testa uma coisa, e cada teste prepara o próximo:

1. **O cubo de 20 mm** — calibra a impressora. Meça com o paquímetro: 20,0 mm em cada lado. Se medir 20,4 mm, há sobre-extrusão; se medir 19,6 mm, sub-extrusão; se medir 20,0 mm, a impressora está calibrada. Imprima o cubo em PLA, camada 0,2 mm, sem suportes — e guarde-o: ele é a régua da sua impressora, e o Capítulo 3.7 explica como usá-lo.
2. **O suporte em L** — testa furos e paredes verticais. Passe um parafuso M5 nos furos: tem que entrar sem forçar. Se o parafuso não entrar, o furo saiu menor que Ø 5 mm — e o Capítulo 4.5 explica por quê (o facetamento padrão dá 8 lados ao furo, e o furo poligonal é menor que o furo redondo). Se entrar com folga, o furo saiu maior — e a sobre-extrusão do cubo é a suspeita.
3. **O vaso** — testa paredes curvas e o modo espiral, se quiser. Encha de água: não pode vazar pelas paredes. Se vazar, a parede de 2 mm tem um vazio no meio — e o Capítulo C.3 explica a relação entre a espessura do modelo e a largura da linha. O vaso também testa a aderência da primeira camada: um círculo de Ø 30 mm tem pouca área de contato, e uma mesa mal nivelada solta a peça no meio da impressão.
4. **A caixa e a tampa** — testa a folga de 0,2 mm. A tampa tem que entrar e sair sem forçar e sem balançar. Se não entrar, aumente a folga para 0,3 mm (Capítulo 12.6); se balançar, diminua para 0,15 mm. E imprima a caixa e a tampa na mesma sessão, com o mesmo filamento e as mesmas configurações — a folga foi calculada para as duas saírem iguais.
5. **O parafuso e a porca da BOSL2** — testa a rosca impressa. A porca tem que girar no parafuso sem travar. Imprima com camada de 0,12 mm (Capítulo C.5): a rosca de passo 1 mm tem 8 camadas por filete com 0,12 mm, e 5 com 0,2 mm — e a diferença entre girar e travar está nessas 3 camadas.

Se as cinco passarem, a sua impressora está calibrada, o seu OpenSCAD está verificado e o seu fluxo — escrever, F5, F6, exportar, verificar — está funcionando. O resto é variar os parâmetros.

## 13.7 Depois do guia: o que modelar a seguir

O próximo modelo é o que você precisa — e agora você sabe como começar: pelas variáveis, pelo desenho no papel, pelo código curto com F5 a cada três linhas. Algumas ideias, em ordem de dificuldade:

- **Um suporte para o celular** — o suporte em L, com a parede inclinada 15° e um rasgo para o cabo. Ensina `rotate()` em peça funcional.
- **Um organizador de gaveta** — a caixa do Capítulo 10, com divisórias e com o tamanho da sua gaveta. Ensina o modelo paramétrico de verdade.
- **Uma caixa para eletrônica** — a caixa com tampa, com furos para os conectores e pilares para a placa. Ensina a `difference()` com muitos furos e o `for` para os pilares.
- **Uma engrenagem** — a BOSL2 (`involute_gear()`), com o módulo e o número de dentes que você precisa. Ensina a biblioteca de engrenagens.
- **Uma peça de reposição** — aquela peça quebrada da impressora, do aspirador, do brinquedo. Meça com o paquímetro, modele, imprima, teste, ajuste. É o uso real de tudo o que este guia ensinou — e é o motivo pelo qual o OpenSCAD existe.

O guia termina aqui — e o aprendizado continua na bancada. Cada modelo que você fizer depois deste vai ser mais rápido que o anterior: o primeiro levou um fim de semana, o décimo leva uma hora, o centésimo leva dez minutos. E cada um vai ensinar uma coisa que o guia não ensinou — porque o guia ensina o programa, e só a prática ensina a peça. Guarde este guia na pasta de projetos (Capítulo 13.8), com os `.scad` e os STLs — e volte a ele quando travar: o Capítulo 12, os apêndices e o glossário estão lá para isso.

## 13.8 Organizar os arquivos: a pasta de um projeto

Um projeto do OpenSCAD é uma pasta — e uma pasta organizada é a diferença entre "achar o arquivo em dez segundos" e "refazer o modelo porque o arquivo sumiu". A estrutura que este guia usa, e que vale copiar para os seus projetos:

```
suporte-l/
├── suporte-l.scad          # o modelo (o original)
├── suporte-l.stl           # o STL exportado (o que vai para o fatiador)
├── suporte-l.3mf           # o 3MF, se o fatiador aceitar
├── suporte-l-params.json   # os conjuntos do Customizador (exportados)
├── README.md               # o que é, as medidas, a folga, o material
└── fotos/
    └── suporte-l-impresso.jpg   # a peça impressa, para referência
```

As regras são três. **Primeira:** o `.scad` é o original — o STL é gerado a partir dele, e pode ser gerado de novo. Se você perder o STL, exporta outro; se perder o `.scad`, refaz o modelo. Guarde o `.scad` como se guarda um original: com backup. **Segunda:** o nome do arquivo diz o que a peça é — `suporte-l.scad`, não `teste3.scad`, não `final-v2-agora-vai.scad`. Um nome claro hoje é um arquivo encontrável daqui a um ano. **Terceira:** o README tem as medidas e as decisões — a folga de 0,2 mm, o material (PLA), a camada (0,2 mm), a data da impressão. Quando você voltar ao projeto daqui a seis meses, o README diz o que o `.scad` não diz: *por que* a folga é 0,2 mm e não 0,3 mm.

E uma última: **versione os arquivos**. O `.scad` é texto — e texto versiona bem com Git: cada mudança é um commit, cada commit tem uma mensagem, e qualquer versão pode ser recuperada. O repositório deste guia (`github.com/ils15/tutoriais-impressao-3d`) é a prova: os quatro projetos, com os `.scad` e os STLs, versionados, com o histórico completo. Se você publicar os seus modelos no Printables ou no Thingiverse, publique o `.scad` junto com o STL — quem baixar vai ajustar os parâmetros no Customizador, e o seu modelo vai viver mais que a sua impressora.

---

# Apêndice A — Parâmetros um a um

## A.1 Unidades e escala

### Unidade: milímetros (convenção)

**O que é:** a unidade de medida do modelo. O OpenSCAD não tem unidade configurável: 1 unidade do código é lida como 1 milímetro pelo fatiador, por convenção universal.

**Quando mexer:** nunca — a convenção é fixa. Se um modelo chega no fatiador com o tamanho errado, o erro é de escala no código ou na importação, nunca da unidade.

**Valor inicial:** 1 unidade = 1 mm.

**Exemplo:** `cube([20, 20, 20]);` é um cubo de 20 mm. `cube([2, 2, 2]);` é um cubo de 2 mm — e não de 2 cm.

### STL sem unidade

**O que é:** o arquivo STL não guarda a unidade — só os números. Quem lê o STL decide o que os números significam, e o fatiador decide que são milímetros.

**Quando mexer:** quando importar um STL de outro programa que trabalha em polegadas ou centímetros — aí a correção é um `scale()` na importação, não uma configuração.

**Valor inicial:** milímetros, por convenção.

**Exemplo:** `scale([25.4, 25.4, 25.4]) import("peca-polegadas.stl");` — o STL em polegadas, lido como milímetros.

## A.2 Facetamento: $fn, $fa e $fs

### $fn: número de lados

**O que é:** o número exato de lados de um círculo, cilindro ou esfera. `$fn = 64` dá 64 lados. Quando `$fn` é zero (o padrão), o programa calcula a partir de `$fa` e `$fs`.

**Quando mexer:** quando um círculo precisa ter o diâmetro exato — furos de parafuso, roscas, encaixes redondos. Fora isso, deixe o padrão.

**Valor inicial:** 0 (calculado a partir de `$fa` e `$fs`).

**Exemplo:** `cylinder(h = 10, d = 5, $fn = 64);` — furo de Ø 5 mm com 64 lados, erro de diâmetro desprezível.

### $fa: ângulo mínimo por lado

**O que é:** o ângulo mínimo de cada lado de uma curva, em graus. Um círculo tem no mínimo 360/`$fa` lados.

**Quando mexer:** quase nunca — o padrão serve para quase tudo. Diminua para arredondar mais (peças visíveis), aumente para facetizar de propósito (porcas hexagonais são `$fa` alto na prática).

**Valor inicial:** 12°.

**Exemplo:** `$fa = 6;` no começo do arquivo dá 60 lados mínimos a todos os círculos — e deixa o render mais lento.

### $fs: tamanho mínimo do lado

**O que é:** o comprimento mínimo de cada lado de uma curva, em milímetros. Nenhum lado tem menos que `$fs`.

**Quando mexer:** quase nunca — é o `$fs` que decide o número de lados dos cilindros pequenos. Um cilindro de Ø 5 mm tem 8 lados no padrão porque a circunferência (15,7 mm) dividida por 2 mm dá 8.

**Valor inicial:** 2 mm.

**Exemplo:** `$fs = 0.5;` dá 31 lados ao cilindro de Ø 5 mm — e deixa o render mais lento em todo o arquivo.

## A.3 Renderização

### Backend: Manifold (new/fast)

**O que é:** o motor que calcula a geometria no F6. Manifold é o motor novo (rápido, padrão na 2026.12-RC2); CGAL é o motor antigo (lento, mais tolerante a geometrias inválidas).

**Quando mexer:** quando o F6 falhar no Manifold com erro de geometria — troque para CGAL, renderize, e investigue o modelo (Capítulo 12.8). Volte para Manifold depois.

**Valor inicial:** Manifold (new/fast).

**Exemplo:** **Editar → Preferences → Advanced → Backend → Manifold (new/fast)**. Na linha de comando: `--backend CGAL`.

### CGAL Cache size: 100 MB

**O que é:** a memória reservada para o cache do motor CGAL. Só importa quando o Backend é CGAL.

**Quando mexer:** quase nunca — 100 MB bastam para modelos normais. Aumente se o console disser que o cache estourou.

**Valor inicial:** 100 MB.

**Exemplo:** **Editar → Preferences → Advanced → CGAL Cache size → 100**.

### PolySet Cache size: 100 MB

**O que é:** a memória reservada para o cache de poliedros (o formato interno dos sólidos).

**Quando mexer:** quase nunca — igual ao CGAL Cache.

**Valor inicial:** 100 MB.

**Exemplo:** **Editar → Preferences → Advanced → PolySet Cache size → 100**.

### Normalized CSG tree preview limit: 100000 elementos

**O que é:** o tamanho máximo da árvore CSG que o F5 aceita pré-visualizar. Acima disso, o F5 recusa e pede o F6.

**Quando mexer:** quando o console disser que a árvore passou do limite — aumente com moderação, porque a pré-visualização fica lenta.

**Valor inicial:** 100000 elementos.

**Exemplo:** **Editar → Preferences → Advanced → Normalized CSG tree preview limit → 100000**.

### Force Goldfeather

**O que é:** um modo alternativo da pré-visualização OpenCSG, para placas de vídeo que não lidam bem com o modo padrão. Desligado por padrão.

**Quando mexer:** quando a pré-visualização mostrar artefatos (faces piscando, furos que aparecem e somem) — ligue e teste.

**Valor inicial:** desligado.

**Exemplo:** **Editar → Preferences → Advanced → Force Goldfeather** (checkbox).

## A.4 Vista

### Color scheme: Cornfield

**O que é:** o esquema de cores do viewport — a cor do modelo, do fundo, dos eixos. O padrão Cornfield é o modelo amarelo sobre o fundo creme das capturas deste guia.

**Quando mexer:** quando quiser — não muda o modelo, só a tela. Tomorrow Night e Nord Dark são os favoritos para trabalhar à noite.

**Valor inicial:** Cornfield.

**Exemplo:** **Editar → Preferences → 3D View → Color scheme → Cornfield**.

### Perspectiva / Ortogonal

**O que é:** o tipo de projeção do viewport. Perspectiva é a vista natural, com distorção de profundidade; Ortogonal é a vista de desenho técnico, sem distorção.

**Quando mexer:** use Perspectiva para ver a peça e Ortogonal para conferir medidas — na ortogonal, duas arestas paralelas na tela são paralelas na peça.

**Valor inicial:** Perspectiva.

**Exemplo:** menu **Vista → Perspectiva** / **Vista → Ortogonal**.

### Show Edges: desligado

**O que é:** mostra as arestas do modelo no viewport (Ctrl+1). Ajuda a ver a estrutura da malha — onde estão as faces, onde estão os triângulos.

**Quando mexer:** quando quiser conferir o facetamento — com Show Edges ligado, um cilindro de 8 lados mostra os 8 lados.

**Valor inicial:** desligado.

**Exemplo:** menu **Vista → Show Edges** (Ctrl+1).

### Show Axes: ligado

**O que é:** mostra os eixos X, Y e Z e a régua graduada no viewport (Ctrl+2). É a referência de posição e de medida na tela.

**Quando mexer:** quase nunca — deixe ligado. Desligue só para uma captura limpa.

**Valor inicial:** ligado.

**Exemplo:** menu **Vista → Show Axes** (Ctrl+2).

## A.5 Editor

### Fonte do editor

**O que é:** a fonte e o tamanho do código no editor. O padrão é uma fonte monoespaçada do sistema.

**Quando mexer:** quando o código ficar pequeno demais na tela — **Ctrl++** aumenta, **Ctrl+-** diminui, na hora, sem abrir as preferências.

**Valor inicial:** a fonte monoespaçada do sistema, tamanho padrão.

**Exemplo:** **Editar → Preferences → Editor → Font**.

### Recarregar e Pré-visualizar Automáticas

**O que é:** quando ligado, o OpenSCAD relê o arquivo do disco e pré-visualiza sozinho sempre que o arquivo muda — inclusive quando outro programa o edita.

**Quando mexer:** ligue quando editar o `.scad` num editor externo (VS Code, por exemplo): salve lá e o modelo se atualiza aqui.

**Valor inicial:** desligado.

**Exemplo:** menu **Design → Recarga e Pré-visualização Automáticas** (checkbox).

## A.6 Exportação

### STL: ASCII (padrão) ou binário

**O que é:** o formato do STL exportado. ASCII é texto legível (maior); binário é compacto (menor e mais rápido de ler). O conteúdo é o mesmo.

**Quando mexer:** para arquivos grandes — o binário pode ter um décimo do tamanho. Na interface, o STL sai em ASCII; na linha de comando, `--export-format binstl` exporta binário.

**Valor inicial:** ASCII.

**Exemplo:** `openscad --export-format binstl -o peca.stl peca.scad`.

### 3MF: unidade e cor

**O que é:** o formato sucessor do STL: guarda a unidade (milímetros), a cor e vários objetos num arquivo só. Preferível ao STL quando o fatiador aceita.

**Quando mexer:** sempre que o fatiador aceitar 3MF — PrusaSlicer, OrcaSlicer, Bambu Studio e Cura aceitam.

**Valor inicial:** exportação pelo menu **Arquivo → Exportar → Export as 3MF...**.

**Exemplo:** `openscad -o peca.3mf peca.scad` — e a cor do `color()` vai junto.

### PNG: --imgsize e --camera

**O que é:** o tamanho e a posição da câmera na imagem exportada da vista. `--imgsize=1200,900` dá uma imagem de 1200 × 900; `--camera` dá a posição exata.

**Quando mexer:** quando exportar imagens do modelo para documentar — com `--viewall --autocenter`, o modelo é enquadrado sozinho.

**Valor inicial:** a vista atual, no tamanho da janela.

**Exemplo:** `openscad -o vista.png --imgsize=1200,900 --render --viewall --autocenter modelo.scad`.

## A.7 Customizador

### Conjuntos de parâmetros

**O que é:** um conjunto nomeado de valores dos parâmetros — "M5", "M6", "parede alta" — salvo no Customizador e trocado com um clique.

**Quando mexer:** quando um modelo tem variantes fixas: salve cada variante como um conjunto, em vez de um arquivo separado.

**Valor inicial:** "<padrão do design>" — os valores escritos no código.

**Exemplo:** no painel do Customizador, ajuste os sliders, clique no seletor de conjunto e salve com um nome. Na linha de comando: `openscad -p params.json -P M6 -o peca.stl modelo.scad`.

### Anotação de intervalo: [min:passo:max]

**O que é:** o comentário que transforma uma variável num slider: `largura = 60; // [40:5:120]` dá um slider de 40 a 120, em passos de 5.

**Quando mexer:** em toda variável que o usuário final pode ajustar — é a anotação mais usada do Customizador.

**Valor inicial:** o valor escrito na variável.

**Exemplo:** `diametro_furo = 5; // [3:0.5:10]` — slider de 3 a 10 mm, em passos de 0,5 mm.

### Anotação de lista: [opção1, opção2]

**O que é:** o comentário que transforma uma variável numa lista suspensa: `cor = "gold"; // [gold, silver, red, blue]` dá uma lista com quatro cores.

**Quando mexer:** quando o parâmetro tem poucos valores possíveis — cores, materiais, variantes nomeadas.

**Valor inicial:** o valor escrito na variável.

**Exemplo:** `material = "PLA"; // [PLA, PETG, ABS]` — lista com três materiais.

## A.8 Impressão 3D

### Folga de encaixe: 0,2 mm por lado

**O que é:** a folga entre duas peças que se encaixam — o ressalto é 0,2 mm menor que a boca, de cada lado. É o valor de partida para PLA com bico de 0,4 mm.

**Quando mexer:** quando a tampa não entrar (aumente para 0,3 mm) ou balançar (diminua para 0,15 mm). A folga é `ressalto = interior − 2 × folga`.

**Valor inicial:** 0,2 mm por lado.

**Exemplo:** interior de 76 mm, folga de 0,2 mm: ressalto de 75,6 mm.

### Espessura de parede: 2 mm

**O que é:** a espessura das paredes de caixas e peças ocas. 2 mm são 5 linhas de 0,4 mm — resistente o suficiente para a maioria dos usos, sem gastar filamento demais.

**Quando mexer:** para peças estruturais, suba para 3 mm; para peças decorativas, 1,2 mm (3 linhas) basta.

**Valor inicial:** 2 mm.

**Exemplo:** `translate([2, 2, 2]) cube([76, 56, 38]);` — o interior da caixa de 80 × 60 × 40 mm, com parede de 2 mm.

### $fn de furos: 64

**O que é:** o número de lados dos cilindros de furo. Com 64 lados, um furo de Ø 5 mm tem o diâmetro certo a menos de 0,01 mm.

**Quando mexer:** em todo furo que recebe parafuso, eixo ou pino. No resto do modelo, deixe o padrão.

**Valor inicial:** 0 (padrão: ~8 lados num furo de Ø 5 mm).

**Exemplo:** `cylinder(h = 10, d = 5, $fn = 64);` — furo redondo de verdade.

## A.9 Exportação: o que cada formato guarda

| Formato | O que guarda | Quando usar |
|---|---|---|
| STL (ASCII) | Só os triângulos | O padrão universal — todo fatiador lê |
| STL (binário) | Só os triângulos, compacto | Arquivos grandes (`--export-format binstl`) |
| 3MF | Triângulos + unidade + cor + vários objetos | Sempre que o fatiador aceitar — é o melhor formato |
| OFF | Triângulos | Troca com outros programas de malha |
| AMF | Triângulos + cor + material | O antecessor do 3MF, pouco usado hoje |
| OBJ | Triângulos | Troca com programas de 3D em geral |
| DXF | Desenho 2D | Corte a laser e CNC (só de modelos 2D) |
| SVG | Desenho 2D vetorial | Corte e documentação (só de modelos 2D) |
| PNG | A imagem do viewport | Documentação e capturas |
| PDF | O desenho 2D | Documentação e corte (só de modelos 2D) |
| CSG | A árvore de operações | Depuração — o `.csg` mostra como o modelo foi construído |

A regra de ouro: **STL para compatibilidade, 3MF para qualidade**. O STL funciona em tudo — e é o formato que este guia usa para verificar os modelos (o verificador lê STL). O 3MF guarda mais — unidade, cor, vários objetos — e é o formato que o fatiador moderno prefere. Exporte os dois: o STL para verificar, o 3MF para imprimir.

---

# Apêndice B — Referência rápida da linguagem

Este apêndice é a cheatsheet oficial (`openscad.org/cheatsheet/`), traduzida e comentada, focada em impressão 3D. Não é um tutorial: é a página para deixar aberta ao lado do editor. Cada item tem a sintaxe e uma linha de uso.

## B.1 Sintaxe

```
variavel = valor;                    // atribuição (o ; é obrigatório)
variavel = cond ? valor_se : valor_senao;   // condicional
function nome(x) = x + x;            // função (calcula um valor)
module nome(parametro) { ... }       // módulo (constrói geometria)
nome();                              // chamada de módulo
include <arquivo.scad>               // traz tudo do arquivo (biblioteca)
use <arquivo.scad>                   // traz só módulos e funções
```

Comentários: `//` até o fim da linha, `/* ... */` em bloco. Um comentário `/* [Nome] */` antes de variáveis abre uma seção no Customizador (Capítulo 7.5).

## B.2 Constantes e operadores

| Item | Significado | Exemplo |
|---|---|---|
| `undef` | Valor indefinido | `x = undef;` |
| `PI` | π ≈ 3,14159 | `area = PI * r * r;` |
| `+ - * /` | Soma, subtração, multiplicação, divisão | `a = b + 2;` |
| `%` | Resto da divisão | `r = 7 % 3; // 1` |
| `^` | Potência | `v = 2 ^ 3; // 8` |
| `< <= == != >= >` | Comparações | `if (d > 5) ...` |
| `&& \|\| !` | E, OU, NÃO (lógicos) | `if (a && b) ...` |

## B.3 Variáveis especiais

| Variável | Significado | Padrão |
|---|---|---|
| `$fn` | Número de lados das curvas (0 = automático) | 0 |
| `$fa` | Ângulo mínimo por lado, em graus | 12° |
| `$fs` | Tamanho mínimo do lado, em milímetros | 2 mm |
| `$t` | Passo da animação (0 a 1) | 0 |
| `$vpr` | Rotação da viewport (graus) | — |
| `$vpt` | Translação da viewport | — |
| `$vpd` | Distância da câmera | — |
| `$vpf` | Campo de visão da câmera | — |
| `$children` | Número de filhos de um módulo | — |
| `$preview` | `true` no F5, `false` no F6 | — |

`$preview` é útil para mostrar um detalhe só na pré-visualização — por exemplo, uma marca de corte que não vai para o STL: `if ($preview) color("red") cube(1);`.

## B.4 Caracteres modificadores

Os modificadores são colocados na frente de um sólido, e valem para a depuração — não vão para o STL:

| Caractere | Efeito |
|---|---|
| `*` | Desabilita: o sólido some da pré-visualização e do render |
| `!` | Mostra só: só este sólido aparece (o resto some) |
| `#` | Destaca: o sólido aparece em vermelho translúcido (debug) |
| `%` | Transparente: o sólido aparece translúcido, como fundo |

```
* cube(20);          // este cubo não existe mais (desabilitado)
! cube(20);          // só este cubo aparece
# translate([5,0,0]) cube(20);   // este cubo aparece em destaque
% cube(20);          // este cubo aparece transparente
```

## B.5 2D

| Comando | Sintaxe | Uso |
|---|---|---|
| `circle` | `circle(r \| d = ...)` | Círculo |
| `square` | `square(tamanho, center)` | Quadrado/retângulo |
| `polygon` | `polygon([pontos])` | Polígono livre |
| `text` | `text(texto, size, font, halign, valign, spacing)` | Texto |
| `import` | `import("arquivo.dxf", convexity)` | Importar DXF/SVG |
| `projection` | `projection(cut)` | Achatar um 3D em 2D |

## B.6 3D

| Comando | Sintaxe | Uso |
|---|---|---|
| `sphere` | `sphere(r \| d = ...)` | Esfera |
| `cube` | `cube(tamanho, center)` | Cubo/paralelepípedo |
| `cylinder` | `cylinder(h, r \| d, center)` | Cilindro |
| `cylinder` | `cylinder(h, r1 \| d1, r2 \| d2, center)` | Tronco de cone |
| `polyhedron` | `polyhedron(pontos, faces, convexity)` | Poliedro livre |
| `import` | `import("arquivo.stl", convexity)` | Importar STL/OFF/AMF/3MF |
| `linear_extrude` | `linear_extrude(height, center, twist, slices, scale)` | Extrusão reta |
| `rotate_extrude` | `rotate_extrude(angle, convexity)` | Extrusão por rotação |
| `surface` | `surface(file = "imagem.png", center, convexity)` | Relevo de imagem |

## B.7 Transformações

| Comando | Sintaxe | Uso |
|---|---|---|
| `translate` | `translate([x, y, z])` | Mover |
| `rotate` | `rotate([x, y, z])` | Girar em torno dos eixos |
| `rotate` | `rotate(a, [x, y, z])` | Girar `a` graus em torno do eixo |
| `scale` | `scale([x, y, z])` | Esticar/encolher |
| `resize` | `resize([x, y, z], auto)` | Redimensionar para o tamanho exato |
| `mirror` | `mirror([x, y, z])` | Espelhar |
| `multmatrix` | `multmatrix(m)` | Matriz 4×4 |
| `color` | `color("nome", alpha)` | Cor (vai para o 3MF) |
| `color` | `color("#rrggbb")` / `color([r, g, b, a])` | Cor por código |
| `offset` | `offset(r \| delta, chamfer)` | Aumentar/diminuir um perfil 2D |
| `hull` | `hull()` | Casca convexa |
| `minkowski` | `minkowski()` | Inchar um sólido com outro |

## B.8 Operações booleanas

| Comando | Uso |
|---|---|
| `union()` | Junta os filhos num sólido só |
| `difference()` | O primeiro filho menos os demais |
| `intersection()` | Só o que é comum a todos os filhos |
| `render()` | Força o render de um trecho (`render(convexity)`) |

## B.9 Controle de fluxo

```
for (i = [0 : 5]) ...              // i = 0, 1, 2, 3, 4, 5
for (i = [0 : 2 : 10]) ...         // i = 0, 2, 4, 6, 8, 10
for (i = [10, 20, 30]) ...         // i = 10, 20, 30
for (x = [0:10:50], y = [0:10:30]) ...   // grade (aninhado)
intersection_for (i = [0 : 5]) ... // intersecção das repetições
if (condicao) ... else ...          // condicional
let (a = 1, b = 2) ...             // variáveis locais
```

Listas por compreensão (geram listas, não sólidos):

```
[for (i = [0 : 5]) i * i]                    // [0, 1, 4, 9, 16, 25]
[for (i = [0 : 5]) if (i > 2) i]             // [3, 4, 5]
[for (i = [0 : 5]) let (q = i * i) q]        // com variável local
[for (a = [1, 2], b = [10, 20]) a + b]       // produto cartesiano
```

## B.10 Funções úteis

| Função | O que faz | Exemplo |
|---|---|---|
| `concat(a, b)` | Junta listas | `concat([1, 2], [3]) // [1, 2, 3]` |
| `lookup(x, tabela)` | Interpola numa tabela | `lookup(1.5, [[0, 0], [2, 10]]) // 7.5` |
| `str(...)` | Junta valores num texto | `str("M", 6) // "M6"` |
| `chr(n)` / `ord(c)` | Caractere ↔ código | `chr(65) // "A"` |
| `search(texto, lista)` | Procura numa lista | `search("b", ["a", "b"])` |
| `version()` / `version_num()` | A versão do OpenSCAD | `version() // [2026, 12, 0]` |
| `parent_module(n)` | O módulo que chamou o atual | — |
| `is_undef/is_bool/is_num` | Testes de tipo | `is_num(5) // true` |
| `is_string/is_list` | Testes de tipo | `is_list([1]) // true` |
| `echo(...)` | Escreve no console | `echo("largura =", 60);` |
| `assert(cond, msg)` | Para se a condição falhar | `assert(d > 0, "diâmetro inválido");` |
| `children([n])` | Os filhos de um módulo | `children(0);` |
| `assign(...)` | Variáveis locais (antigo, use `let`) | — |

## B.11 Matemática

| Função | O que faz |
|---|---|
| `abs(x)` `sign(x)` | Valor absoluto, sinal (−1, 0, 1) |
| `sin/cos/tan(x)` | Seno, cosseno, tangente (em graus) |
| `asin/acos/atan(x)` | Arco-seno, arco-cosseno, arco-tangente (em graus) |
| `atan2(y, x)` | Arco-tangente de dois argumentos |
| `floor(x)` `round(x)` `ceil(x)` | Para baixo, para o mais próximo, para cima |
| `ln(x)` `log(x)` | Logaritmo natural, logaritmo base 10 |
| `pow(x, y)` `sqrt(x)` `exp(x)` | Potência, raiz quadrada, exponencial |
| `min(a, b)` `max(a, b)` | Mínimo, máximo |
| `norm(v)` `cross(a, b)` | Norma de vetor, produto vetorial |
| `len(v)` | Comprimento de lista ou string |
| `rands(min, max, n, seed)` | Números aleatórios (com semente fixa) |

Atenção: `sin()`, `cos()` e `tan()` usam **graus**, não radianos — `sin(90)` é 1. É o contrário da maioria das linguagens de programação, e é o erro clássico de quem vem de Python ou C.

## B.12 `echo` e `assert`: depurar com o console

O `echo()` é a ferramenta de depuração do OpenSCAD: ele escreve valores no console, e você lê o que o programa calculou — não o que você achou que ele calculou.

```
largura = 60;
echo("largura =", largura);
echo("metade =", largura / 2);
echo("volume da base =", 60 * 40 * 5);
```

O `assert()` é o `echo()` que para tudo: se a condição falhar, a compilação para com a sua mensagem. Use-o para as regras do modelo — as que, se violadas, geram uma peça errada em silêncio:

```
assert(espessura_parede >= 1.2, "parede fina demais para o bico de 0,4 mm");
assert(diametro_furo > 0, "o diâmetro do furo tem que ser positivo");
assert(altura_parede > espessura_base, "a parede tem que ser mais alta que a base");
```

Coloque um `assert()` em cada regra que você já errou uma vez: ele transforma um erro silencioso (uma peça impressa errada) num erro barulhento (um console vermelho antes de imprimir).

## B.13 Exemplos comentados: cinco linhas que ensinam tudo

**Uma grade de furos** — o `for` com duas variáveis (Capítulo 7.3):

```
for (x = [0:10:40], y = [0:10:20])
    translate([x, y, 0]) cylinder(h = 5, d = 3, $fn = 32);
```

Cinco colunas por três linhas, quinze furos de Ø 3 mm, espaçados 10 mm. Sem o `for`, seriam quinze cilindros copiados e colados — e um erro de posição em um deles.

**Uma escada de degraus** — o `for` com uma variável que muda de tamanho:

```
for (i = [0:4])
    translate([i * 10, 0, 0]) cube([10, 20, (i + 1) * 5]);
```

Cinco degraus, cada um 10 mm mais alto que o anterior. A altura é `(i + 1) * 5`: o degrau 0 tem 5 mm, o degrau 4 tem 25 mm.

**Um círculo de furos** — o `for` com seno e cosseno (Capítulo B.11):

```
for (a = [0:60:300])
    translate([20 * cos(a), 20 * sin(a), 0]) cylinder(h = 5, d = 4, $fn = 32);
```

Seis furos num círculo de raio 20 mm, a cada 60°. O `cos()` e o `sin()` usam graus — `cos(60)` é 0,5, não o cosseno de 60 radianos. É o erro clássico de quem vem de outra linguagem (Capítulo B.11).

**Um condicional** — a mesma peça, com ou sem furo:

```
module placa(com_furo = true) {
    difference() {
        cube([40, 30, 5]);
        if (com_furo)
            translate([20, 15, 0]) cylinder(h = 10, d = 6, $fn = 64);
    }
}
placa();            // com furo
translate([50, 0, 0]) placa(com_furo = false);   // sem furo
```

O `if` dentro da `difference()` decide se o cilindro do furo existe — e o parâmetro `com_furo = true` é o valor padrão, usado quando você não passa nada.

**Uma lista por compreensão** — gerar pontos para um polígono (Capítulo B.9):

```
pontos = [for (a = [0:30:330]) [20 * cos(a), 20 * sin(a)]];
polygon(pontos);
```

Doze pontos num círculo de raio 20 mm, a cada 30° — um dodecágono regular, gerado por uma linha, sem escrever doze pares de coordenadas. É o `for` que gera dados, em vez de sólidos.

---

# Apêndice C — Do OpenSCAD ao fatiador

## C.1 A ponte: o que o OpenSCAD entrega e o que o fatiador faz

O OpenSCAD entrega um arquivo de malha — STL ou 3MF — e o fatiador transforma a malha em G-code. A divisão é limpa: o OpenSCAD decide a **forma** (as medidas, os furos, os encaixes); o fatiador decide **como imprimir a forma** (a orientação, as camadas, os suportes, o preenchimento, a temperatura). Nenhum dos dois faz o trabalho do outro — e quando uma peça sai errada, a primeira pergunta é: o erro é da forma (OpenSCAD) ou da impressão (fatiador)?

A resposta está no STL: importe o STL no fatiador e confira as medidas. Se as medidas estão certas e a peça impressa está errada, o erro é de impressão — calibre a impressora (Capítulo 3.7). Se as medidas já estão erradas no fatiador, o erro é do modelo — volte ao código. É por isso que este guia insiste na verificação do STL: ela separa os dois mundos com uma medida.

## C.2 Orientação: a peça nasce na posição de impressão

Modele a peça já na orientação em que ela vai imprimir: a base no chão (Z = 0), a altura no Z, a boca da caixa para cima. O OpenSCAD exporta o modelo na posição em que ele foi modelado, e o fatiador o coloca na mesa nessa mesma posição. Se você modelar a caixa deitada e imprimir de pé, vai girar no fatiador — e a rotação no fatiador é um passo a mais, e um passo que pode ser esquecido.

A regra de orientação para peças funcionais:

- **A maior face plana fica embaixo** — é a primeira camada, e a primeira camada sustenta tudo.
- **Os furos ficam na vertical, quando possível** — um furo vertical imprime redondo; um furo horizontal imprime ovalado (as camadas não fecham o círculo por cima) e precisa de suporte.
- **As saliências ficam para cima** — uma saliência para cima precisa de suporte; uma saliência para baixo (uma ponte) pode imprimir sem suporte se for curta (até ~10 mm).
- **A peça simétrica fica deitada no eixo de simetria** — um suporte em L imprime deitado na base, não em pé na parede.

## C.3 Espessura de parede e preenchimento

A parede do modelo e a parede da impressão são coisas diferentes — e as duas precisam combinar. A parede do **modelo** é a espessura que você desenhou (2 mm na caixa); a parede da **impressão** é quantas linhas de extrusão o fatiador desenha (a "espessura de parede" ou "perímetros" do fatiador). Para a parede do modelo virar parede impressa sem vazios, a espessura do modelo tem que ser um múltiplo da largura da linha: com bico de 0,4 mm e linha de 0,45 mm, uma parede de 2 mm são 4 linhas de 0,45 mm (1,8 mm) mais uma folga — ou 5 linhas (2,25 mm) com sobreposição. O fatiador resolve isso sozinho, mas uma parede de 1,9 mm com linha de 0,45 mm deixa um vazio no meio — e o fatiador avisa com "paredes finas" ou preenche com uma linha solitária.

O preenchimento (*infill*) é a estrutura interna das partes maciças: 10% a 15% basta para peças decorativas; 30% a 50% para peças estruturais; 100% só quando a peça é pequena e precisa de peso — ou quando o modelo é oco e o preenchimento é a parede. Os projetos deste guia usam 15% (cubo e suporte) e 10% (caixa, que é oca por dentro).

## C.4 Suportes: quando precisa e quando não precisa

Uma peça impressa em FDM precisa de suporte onde há saliência — uma parte que fica "no ar", sem nada embaixo. A regra prática é o ângulo de 45°: uma parede inclinada até 45° em relação à vertical se sustenta sozinha; acima de 45°, precisa de suporte. O suporte em L não precisa de suporte (as paredes são verticais, a base é plana). O vaso não precisa (as paredes são verticais). A caixa não precisa (a boca é para cima). A tampa não precisa (o ressalto é para cima).

Quando precisar de suporte, prefira o suporte **em árvore** (*tree supports*, no PrusaSlicer e no OrcaSlicer) ou o suporte **orgânico** (no Bambu Studio): eles tocam a peça em poucos pontos e saem com facilidade. O suporte normal (em grade) é mais resistente, mas marca mais a peça. E modele pensando no suporte: um furo horizontal de Ø 5 mm imprime sem suporte (a ponte de 5 mm se sustenta); um furo horizontal de Ø 20 mm precisa — ou o furo vira um losango, girando o modelo 45° no fatiador.

## C.5 Configurações por projeto

| Projeto | Camada | Preenchimento | Suportes | Observação |
|---|---|---|---|---|
| Cubo de 20 mm | 0,2 mm | 15% | Não | Meça com o paquímetro depois |
| Suporte em L | 0,2 mm | 15% | Não | Furos na vertical, sem suporte |
| Vaso | 0,2 mm (ou modo espiral) | 10% | Não | Parede de 2 mm; modo espiral com parede de 0,4 mm |
| Caixa | 0,2 mm | 10% | Não | Boca para cima |
| Tampa | 0,2 mm | 15% | Não | Ressalto para cima |
| Parafuso M6 | 0,12 mm | 100% | Não | Camada fina para a rosca sair legível |
| Porca M6 | 0,12 mm | 100% | Não | Rosca interna precisa de camada fina |

A camada de 0,12 mm no parafuso e na porca é o detalhe que faz a rosca funcionar: com camada de 0,2 mm, o filete de 1 mm de passo tem 5 camadas — e a rosca fica degrau demais para girar. Com 0,12 mm, são 8 camadas, e a porca gira. É o mesmo princípio do `$fn` no Capítulo 4.5: a resolução tem que combinar com o detalhe.

## C.6 Materiais: PLA, PETG e ABS

Os projetos deste guia foram pensados para **PLA** — o material mais fácil de imprimir, com a menor retração e a melhor precisão dimensional. A folga de 0,2 mm por lado do Capítulo 10 é para PLA. Para **PETG**, some 0,05 mm na folga (o PETG retrai um pouco mais e é mais "grudento" — a tampa entra mais justa). Para **ABS**, some 0,1 mm (a retração do ABS é maior) e imprima com a mesa aquecida e, de preferência, com a impressora fechada — o ABS empena sem câmara aquecida.

A temperatura é do fatiador, não do OpenSCAD — mas a folga é do modelo, e a folga depende do material. Se você trocar de material e a tampa parar de entrar, não é o modelo que mudou: é a retração. Ajuste a folga no parâmetro (Capítulo 7.5) e gere a variante para o material novo — é para isso que o modelo é paramétrico.

## C.7 Como continuar aprendendo

O guia termina, o aprendizado não. Três hábitos para depois da última página:

1. **Um exemplo por dia.** Abra um arquivo de **Arquivo → Exemplos**, leia o código, mude um número, pressione F5. Em um mês, você leu trinta modelos que funcionam — e sabe mais OpenSCAD do que qualquer tutorial ensina.
2. **Um modelo por semana.** Pegue uma necessidade real — um suporte, uma caixa, uma peça quebrada — e modele. O primeiro leva um fim de semana; o décimo leva uma hora.
3. **Publique um modelo.** Suba um `.scad` com os parâmetros anotados (Capítulo 7.5) para o Printables ou o Thingiverse. Quem baixar vai ajustar no Customizador — e os comentários que chegarem vão ensinar o que o guia não ensinou.

E quando travar, volte ao Capítulo 12: o problema que você encontrou já aconteceu com alguém, e a causa provável está lá — com a correção. O OpenSCAD é uma linguagem pequena: em três meses de uso semanal, você conhece todos os comandos. O resto é prática — e peça impressa.

## C.8 O checklist final: antes de apertar "Imprimir"

Copie esta lista e cole na parede, ao lado da impressora. É o resumo do guia inteiro, na ordem em que as coisas acontecem:

**No OpenSCAD:**

1. O arquivo `.scad` está salvo, com um nome que diz o que a peça é (`suporte-l.scad`, não `teste3.scad`).
2. As variáveis estão no topo, com os nomes em português e sem acentos (Capítulo 1.8).
3. O F5 mostra a peça inteira, sem nada faltando e sem nada a mais.
4. O F6 renderiza sem WARNING e sem ERROR — o console diz `Compile and render finished`.
5. O STL foi exportado depois do F6 — nunca depois do F5.
6. O STL foi verificado: as medidas certas, o volume certo, a malha fechada (Capítulo 3.6).

**No fatiador:**

7. O STL foi importado e as três medidas conferem com o projeto.
8. A peça está na orientação certa: a maior face plana embaixo, a boca para cima (Capítulo C.2).
9. A camada é 0,2 mm (0,12 mm para roscas), o preenchimento é 15% (10% para peças ocas).
10. Os suportes estão ligados só onde precisa — e a peça não tem saliência acima de 45° sem suporte.
11. A primeira camada está calibrada: o cubo de 20 mm mediu 20,0 mm no paquímetro (Capítulo 3.7).

**Depois da impressão:**

12. A peça mediu o que o projeto diz — com o paquímetro, não com o olho.
13. Os furos receberam o parafuso, a tampa entrou na caixa, a porca girou no parafuso.
14. Se algo falhou, o Capítulo 12 diz a causa — e o `assert()` do Capítulo 7.7 garante que não volta a falhar.

Se os quatorze passarem, a peça está certa — e o processo que a produziu também. O resto é variar os parâmetros.

## C.9 O que fazer quando a peça sai errada

A peça impressa saiu errada. Antes de mexer no modelo, descubra **onde** está o erro — no modelo, no fatiador ou na impressora. A ordem é essa, e pular um passo é o erro mais comum:

**Primeiro, o modelo.** Importe o STL no fatiador e confira as medidas (Capítulo C.1). Se as medidas estão erradas, o erro é do modelo — volte ao OpenSCAD, confira o volume (Capítulo 3.6) e procure o sintoma no Capítulo 12. Se as medidas estão certas, o modelo está certo — e o problema está depois dele.

**Segundo, o fatiador.** Confira a orientação (a peça está deitada na mesa?), os suportes (há saliência sem suporte?), a camada (0,2 mm ou 0,12 mm para roscas?) e o preenchimento (15% ou 10%?). E confira a pré-visualização do fatiador: ela mostra as camadas, e uma parede que some na pré-visualização vai sumir na impressão — é a parede fina do Capítulo C.3, ou o `$fn` baixo do Capítulo 4.5.

**Terceiro, a impressora.** Meça o cubo de calibração (Capítulo 3.7): se ele mede 20,4 mm, há sobre-extrusão; se mede 19,6 mm, há sub-extrusão; se mede 20,0 mm, a impressora está calibrada — e o erro está no modelo ou no fatiador. A calibração é o passo que separa "a minha impressora imprime mal" de "o meu modelo está errado" — e o cubo de 20 mm é a régua que separa os dois.

E um último conselho: **mude uma coisa de cada vez**. Se a tampa não entra e você aumenta a folga, troca o material e muda a camada ao mesmo tempo, nunca vai saber o que resolveu. Aumente a folga de 0,2 para 0,3 mm, imprima de novo, meça. Se resolveu, era a folga. Se não resolveu, volte a folga para 0,2 mm e mude a próxima coisa. É o mesmo método do Capítulo 12 — um sintoma, uma causa, uma correção — aplicado à impressão.

---

# Glossário

**3MF** — formato de arquivo de malha, sucessor do STL: guarda a unidade, a cor e vários objetos num arquivo só. Preferível ao STL quando o fatiador aceita (Capítulo 3.5).

**Âncora (anchor)** — um ponto nomeado de um sólido da BOSL2 (`TOP`, `BOT`, `LEFT`, `RIGHT`, `FRONT`, `BACK`, `CENTER`) usado pelo `attach()` para montar peças sem calcular posições (Capítulo 11.8).

**Árvore CSG** — a estrutura interna do modelo: a árvore de operações (uniões, diferenças, intersecções) que o OpenSCAD compila antes de renderizar. O console mostra o tamanho dela a cada compilação (Capítulo 5.6).

**BOSL2** — a biblioteca moderna do OpenSCAD (*Belfry OpenSCAD Library, version 2*): cantos arredondados, parafusos, porcas, roscas, engrenagens e o sistema de âncoras (Capítulo 11).

**CGAL** — o motor de renderização antigo do OpenSCAD (lento, tolerante a geometrias inválidas). O padrão da 2026.12-RC2 é o Manifold (Capítulo 2.6).

**CSG** — *Constructive Solid Geometry*: a modelagem por operações booleanas (união, diferença, intersecção) sobre sólidos primitivos (Capítulo 5).

**Customizador** — o painel lateral que transforma as variáveis anotadas do arquivo em sliders, listas e caixas de seleção (Capítulo 7.5).

**DXF** — formato de desenho 2D das cortadoras a laser e das CNCs (Capítulo 9.4).

**F5 / F6** — os atalhos da pré-visualização (OpenCSG, rápida) e da renderização (a geometria final, que vai para o STL) (Capítulo 3.3).

**Facetamento** — a aproximação de curvas por lados retos: `$fn`, `$fa` e `$fs` controlam quantos lados um círculo tem (Capítulo 4.5).

**Folga** — a diferença de medida entre duas peças que se encaixam. O valor de partida deste guia é 0,2 mm por lado, para PLA com bico de 0,4 mm (Capítulo 10.3).

**Furo cego** — um furo que não atravessa a peça. No OpenSCAD, faz-se com um cilindro de corte mais curto que a peça (Capítulo 5.4).

**G-code** — o arquivo de instruções que o fatiador gera para a impressora (Capítulo C.1).

**Litophane** — uma placa fina com um relevo que mostra uma foto contra a luz, feita com `surface()` (Capítulo 9.5).

**Manifold** — o motor de renderização novo do OpenSCAD (rápido, padrão na 2026.12-RC2). Também: uma malha é *manifold* quando é fechada — sem buracos, sem arestas soltas (Capítulo 12.9).

**MCAD** — a biblioteca clássica do OpenSCAD, removida da distribuição na série 2026.11, ainda usada por modelos antigos (Capítulo 11.7).

**Minkowski** — a operação que "incha" um sólido com outro: usada para cantos arredondados, e a mais lenta do OpenSCAD (Capítulo 6.6).

**Módulo (module)** — um bloco de código que constrói geometria e pode ser chamado com parâmetros (Capítulo 7.2).

**Não-manifold** — uma aresta que pertence a mais de dois triângulos (ou a só um): o sinal de uma malha com buraco ou defeito. Um STL imprimível tem zero arestas não-manifold (Capítulo 3.6).

**OpenCSG** — a técnica da pré-visualização (F5): desenha as operações booleanas na tela sem calculá-las (Capítulo 3.3).

**Parâmetro** — uma variável anotada com `// [min:passo:max]` ou `// [opção1, opção2]`, que aparece no Customizador (Capítulo 7.5).

**Poliedro (polyhedron)** — um sólido definido por vértices e faces, para as formas que nenhuma primitiva descreve (Capítulo 4.6).

**Pré-visualização** — a vista rápida do modelo (F5, OpenCSG). Não é a geometria final — essa só aparece com o F6 (Capítulo 3.3).

**Renderização** — o cálculo da geometria final (F6). É o que vai para o STL (Capítulo 3.3).

**STL** — o formato de malha mais comum da impressão 3D: uma lista de triângulos, sem unidade e sem cor (Capítulo 3.5).

**Vase mode (modo espiral)** — o modo do fatiador que imprime uma peça oca com uma única parede contínua, em espiral (Capítulo 8.3).

**Viewport** — a área da janela que mostra o modelo em 3D (Capítulo 2.1).

**Console** — o painel embaixo da tela onde o OpenSCAD mostra o que compilou, os `echo()`, os avisos e os erros (Capítulo 3.8).

**Convexity** — o número de vezes que um raio de visão atravessa o modelo, usado pela pré-visualização; o `render(convexity = 10)` resolve os artefatos de pré-visualização (Capítulo 5.7).

**Escala** — a multiplicação das medidas de um modelo por um fator (`scale()`) ou para um tamanho exato (`resize()`). O STL não guarda unidade, então a escala errada é o erro mais comum de importação (Capítulos 6.7 e 12.2).

**Extrusão** — esticar um perfil 2D numa direção (`linear_extrude`) ou girá-lo em torno de um eixo (`rotate_extrude`) para virar um sólido 3D (Capítulo 8).

**Faceta** — cada lado reto que aproxima uma curva. Um círculo com `$fn = 64` tem 64 facetas (Capítulo 4.5).

**Infill (preenchimento)** — a estrutura interna das partes maciças na impressão: 10% a 15% para peças decorativas, 30% a 50% para peças estruturais (Capítulo C.3).

**Régua (Show Axes)** — a régua graduada e os eixos coloridos do viewport (Ctrl+2), a referência de posição e de medida na tela (Capítulo 2.1).

**Saliência (overhang)** — uma parte da peça que fica "no ar", sem nada embaixo. Acima de 45° em relação à vertical, precisa de suporte (Capítulo C.4).

---

# Como este guia foi verificado

Todo número deste guia foi medido, não estimado — e todo comando foi executado, não copiado da documentação. O método de verificação foi o mesmo para todos os modelos:

1. **O código foi escrito e executado** no OpenSCAD 2026.12-RC2, rodando num Linux com Xvfb, com o motor Manifold (o padrão da versão coberta).
2. **O STL foi exportado** com F6 (na interface) ou com `--export-format binstl` (na linha de comando) — e lido de volta com um verificador independente, que conta os triângulos, calcula o volume e a caixa envolvente, e procura arestas não-manifold.
3. **O volume foi conferido** contra a conta de cabeça (base + parede − furos). Quando o número não batia, o modelo tinha um erro — e o guia conta onde estava (o furo do suporte em L, Capítulo 5.4; o `$fa` dos furos, Capítulo 4.5).
4. **As imagens foram renderizadas** pelo próprio OpenSCAD (a linha de comando, com `--render --viewall --autocenter`) ou capturadas da interface rodando de verdade (Xvfb + `xdotool`). Nenhuma imagem deste guia foi gerada por IA.
5. **As bibliotecas foram instaladas e usadas** — a BOSL2 v2.0.794, instalada na pasta de bibliotecas do usuário, com `cuboid()`, `screw()`, `nut()`, `threaded_rod()`, `rect_tube()`, `cyl()` e `attach()` executados e verificados. A armadilha do `screw("M6x20")` (Capítulo 12.15) foi encontrada durante a verificação, não na documentação.

Os números finais, todos verificados: cubo 8.000,0 mm³; suporte em L 17.823,2 mm³; vaso 5.456,2 mm³; caixa 30.272,0 mm³; tampa 22.806,7 mm³; dado 7.853,8 mm³; parafuso M6 e porca 718,9 mm³. Todos com zero arestas não-manifold. Se você rodar os mesmos comandos na sua máquina, com a mesma versão, vai obter os mesmos números — e se não obtiver, o Capítulo 12 diz onde procurar.

As variações e os comandos avançados também foram verificados, um a um: o dado com as seis faces gravadas (7.853,8 mm³); o relevo de `surface()` (6.550 triângulos, 39 × 39 mm); a pirâmide de `polyhedron()` (2.666,7 mm³); o `offset()` de 2 mm (34 × 24 mm); o `resize()` da esfera (30 × 19,9 × 19,9 mm); o `attach()` da BOSL2 (16.000,0 mm³); o `multmatrix()` (8.000,0 mm³); a rosca helicoidal de `twist` (40,4 mm³); a cor no 3MF (`#FF0000FF` e `#1D4ED8FF` dentro do arquivo); a caixa paramétrica (30.272,0 mm³ no padrão, 64.672,0 mm³ na variante de 120 mm); e os conjuntos de parâmetros por JSON (o "Largo" com 25.735,5 mm³ e o "Estreito" com 15.945,3 mm³, gerados por `-p` e `-P`). Nenhum desses números veio da documentação: todos saíram do programa, lidos de volta dos arquivos que ele gerou.
