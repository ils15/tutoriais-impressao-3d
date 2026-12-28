---
title: "Anycubic Next Slicer — Guia Completo"
subtitle: "Do primeiro fatiamento ao domínio das configurações"
lang: pt-BR
date: 2026-12-28
---

---

# Sobre este guia

Este guia ensina o Anycubic Next Slicer do zero ao domínio das configurações. Ele foi escrito a partir do programa rodando — cada tela, cada valor padrão e cada exemplo deste guia foi verificado na versão **2.0.0.5** (Linux), com a impressora **Anycubic Kobra S1** e bico de 0,4 mm como referência. O texto é original, com linguagem direta e exemplos práticos — não é cópia de nenhum material pago.

O Anycubic Next Slicer é o fatiador oficial da Anycubic para as impressoras Kobra. Ele nasceu do OrcaSlicer — quem já usou OrcaSlicer, PrusaSlicer ou Bambu Studio vai reconhecer a interface. A Anycubic acrescentou o que é próprio das suas impressoras: as abas Home e Workbench, a Anycubic Cloud, a impressão em rede local (LAN), a detecção de "espaguete" por inteligência artificial, o recurso de pular peças durante a impressão, a calibração dinâmica de fluxo e a impressão multicolor com o ACE Pro.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem está começando. Se você já imprime há um tempo, pule direto para o capítulo do assunto que precisa. O Apêndice A explica os parâmetros do programa um a um, para consulta.

**Versão:** este guia foi escrito com o Anycubic Next Slicer **2.0.0.5** (build 20260913145557, Linux, pacote .deb oficial de 13/09/2026). A versão mais recente no Windows e no macOS, na data deste guia, é a **2.0.0.7** (fim de novembro de 2026). As telas e os valores podem mudar um pouco entre versões — quando isso acontecer, o raciocínio deste guia continua valendo, porque os parâmetros têm o mesmo nome e o mesmo papel.

**Licença:** este guia é gratuito, sob licença CC BY-NC-SA 4.0. Você pode baixar, compartilhar e adaptar, desde que dê os créditos, não use para fins comerciais e compartilhe adaptações sob a mesma licença.

**Identidade visual:** este guia usa a identidade visual do Impressão 3D Brasil — a mesma de todos os tutoriais da série (Bambu Studio, OrcaSlicer e os demais). As cores oficiais são navy #101D40, vermelho #DC2626, verde dica #087A2B, âmbar atenção #92400E e azul exemplo #1D4ED8, com ícones Font Awesome 5, caixas Dica/Atenção/Exemplo e fichas como cartões, na fonte Inter. A identidade não varia de um guia para outro: quem lê qualquer tutorial da série reconhece o mesmo visual.

---

# Capítulo 1 — Começando

## 1.1 O que é o Anycubic Next Slicer

O Anycubic Next Slicer é o fatiador oficial da Anycubic: transforma um modelo 3D (`.stl`, `.3mf`, `.step`, `.obj`, `.amf`) em G-code — as instruções que a impressora executa (caminho do bico, filamento, velocidade, temperaturas, suportes).

Ele é um fork do OrcaSlicer, que por sua vez descende do Bambu Studio e do PrusaSlicer — a própria tela *Sobre* do programa diz: "baseado em OrcaSlicer, BambuStudio, PrusaSlicer e SuperSlicer". Na prática, isso significa duas coisas boas: quem vem de outro fatiador se sente em casa em minutos, e os conceitos de fatiamento são os mesmos em todos eles. O que a Anycubic acrescentou é a integração com as impressoras Kobra: perfis prontos para 16 modelos, envio pela nuvem e pela rede local, controle da impressora e do ACE Pro, calibrações próprias e a biblioteca de modelos MakerOnline.

### O que ele faz — e o que ele não faz

O Anycubic Next Slicer **faz**:

- preparar modelos (posicionar, girar, escalar, duplicar, cortar);
- fatiar: gerar o G-code com base nos perfis de impressora, filamento e processo;
- mostrar a prévia, camada por camada, com o tempo e o consumo de cada tipo de linha;
- enviar a impressão (nuvem Anycubic, rede local ou pen drive) e acompanhar o progresso no Workbench;
- gerenciar filamentos e impressão multicolor com o ACE Pro;
- calibrar fluxo, avanço de pressão e temperatura com modelos de teste gerados pelo próprio programa.

O Anycubic Next Slicer **não faz**:

- modelagem 3D — para criar peças, use Fusion 360, FreeCAD, Blender ou Tinkercad;
- conserto automático de modelos quebrados — ele avisa o problema, mas o conserto é feito em outro programa;
- milagres com filamento ruim ou impressora desregulada.

## 1.2 Baixando e instalando

O Anycubic Next Slicer é gratuito e não tem versão paga.

1. Baixe **sempre do site oficial** da Anycubic (portal de downloads) ou da página oficial do programa. Instaladores de outros lugares podem vir adulterados. Atenção: o repositório público da Anycubic no GitHub não distribui os instaladores — os arquivos saem do portal de downloads e da CDN da Anycubic.
2. Escolha a versão do seu sistema:
   - **Windows:** instalador `.exe`, Windows 10 ou superior (64 bits). Versão mais recente: **2.0.0.7**.
   - **macOS:** instalador `.dmg`. Versão mais recente: **2.0.0.7**.
   - **Linux:** pacote `.deb` oficial para Ubuntu 24.04. A versão Linux mais recente é a **2.0.0.5** (13/09/2026) — é a versão usada neste guia. Instale com `sudo dpkg -i AnycubicSlicerNext_linux-v2.0.0.5-*.deb` e resolva as dependências que faltarem com `sudo apt-get install -f`.
3. Na primeira abertura, o programa abre o assistente de configuração (seção 1.4): região, impressora e filamentos.
4. Aceite os componentes extras que o instalador oferecer (plug-in de rede, por exemplo). O login na Anycubic Cloud, quando você for usar, pede o plug-in de rede instalado.

> **Dica:** anote a versão que você instalou (menu do avatar, no canto superior direito, *About*). Antes de atualizar no meio de um projeto importante, anote a versão atual — um perfil pode mudar de comportamento entre versões.

![Tela Sobre do programa, mostrando a versão 2.0.0.5 e a informação de que ele é baseado no OrcaSlicer](imagens/cap-A-03.png)

**Requisitos:** qualquer computador atual fatia normalmente; só a prévia 3D de modelos muito grandes pesa. No Linux, o programa roda com aceleração por software (`LIBGL_ALWAYS_SOFTWARE=1`) se a sua placa de vídeo não tiver driver 3D — funciona, mas a prévia fica mais lenta.

**Atualizações:** o programa avisa quando há versão nova — vale manter atualizado (correções e perfis novos). Na data deste guia, a 2.0.0.7 (Windows/Mac) trouxe novos perfis de PETG High Speed, PETG Translucent e PLA Wood para a Kobra 3 Max, Kobra 3 Max V2, Kobra S1, Kobra S1 Max e Kobra X; otimizou os volumes de purga de PLA e PETG na Kobra X (menos mistura de cores); e corrigiu a temperatura da mesa ao imprimir objetos em sequência e a desaceleração incorreta em pontes e balanços pequenos.

## 1.3 Conta Anycubic: nuvem, rede local ou pen drive?

O login na conta Anycubic é **opcional** para fatiar e para imprimir por pen drive. Ele só é obrigatório para imprimir remotamente e controlar a impressora. A decisão é **como a impressora vai se comunicar com o programa** — e dá para trocar depois, a qualquer momento.

### Com conta, pela nuvem (o padrão)

- Imprima de qualquer lugar, acompanhe pelo aplicativo Anycubic no celular e use a câmera remotamente.
- A impressora precisa de internet, e os arquivos passam pelos servidores da Anycubic.
- É o modo mais cômodo, e é o único que mostra as impressoras na nuvem no Workbench.
- A conta é a mesma do site da Anycubic, do aplicativo Anycubic e da MakerOnline.

### Sem nuvem, só pela rede local (modo LAN)

- O computador e a impressora conversam direto pela sua rede Wi-Fi, sem passar pela nuvem.
- Você perde o acompanhamento remoto, mas nada sai da sua casa.
- Para ativar, na impressora toque em *Configurações → Rede → Modo LAN* (o endereço IP aparece na mesma tela). No programa, vá ao Workbench, aba *LAN Printer*, e clique em *Add Printer* — o programa procura impressoras na rede; se não encontrar, use *Connect by IP* e digite o endereço.
- Só funcionam impressoras na mesma rede local, e só Wi-Fi de 2,4 GHz.
- Atenção: o modo LAN desliga a conexão da impressora com a nuvem — enquanto ele estiver ativo, o aplicativo Anycubic não consegue controlar a impressora remotamente.

### Por pen drive (USB)

- Depois de fatiar, use o menu ao lado do botão de impressão para exportar o arquivo e copiar para o pen drive.
- Não precisa de conta, nem de rede, nem de nuvem. É o caminho mais simples para a primeira impressão.

**O que recomendamos:** privacidade → modo LAN ou pen drive; praticidade e imprimir de fora → nuvem. Comece pelo pen drive na primeira semana, até pegar confiança no fatiamento, e só depois ligue a nuvem ou o modo LAN.

> **Atenção:** no modo nuvem, evite enviar arquivos com informações sensíveis (peças com dados pessoais, projetos sob sigilo). No modo LAN ou por pen drive, esse risco não existe.

## 1.4 O assistente da primeira abertura

Na primeira vez que o programa abre, um assistente guia a configuração inicial. Ele também pode ser aberto depois, em *Help → Setup Wizard* (ou pelo menu *File*, conforme a versão). São quatro telas:

### 1. Get Started

A tela de boas-vindas. Clique em *Get Started* para começar.

### 2. Região

Escolha a região da sua conta: **China** ou **Global**. Fora da China continental, escolha **Global** — é a opção que já vem selecionada.

![Tela de seleção de região do assistente: escolha Global fora da China continental](imagens/cap-01-01.png)

### 3. Programa de melhoria da experiência do cliente

O programa pergunta se você quer participar do programa de envio de dados de uso (*Customer Experience Improvement Program*). Participar ajuda a Anycubic a melhorar o programa; recusar não muda nada no funcionamento. Clique em *Skip* para não participar ou em *Join the Program* para participar.

![Tela do programa de melhoria da experiência: Skip recusa o envio de dados, sem mudar o funcionamento do programa](imagens/cap-01-02.png)

### 4. Seleção da impressora

Aqui está a lista de impressoras Kobra. Por padrão, **todas** as opções de bico vêm marcadas — inclusive modelos que você não tem. Clique em *Clear all* para desmarcar tudo e marque só a sua impressora, com o bico instalado (0,4 mm é o padrão de fábrica). O assistente não continua se nenhuma impressora estiver marcada.

![Lista de impressoras do assistente: por padrão todas vêm marcadas — use Clear all e marque só a sua](imagens/cap-01-03.png)

Neste guia, a impressora de referência é a **Anycubic Kobra S1 com bico de 0,4 mm** — a opção marcada é *Anycubic Kobra S1 0.4 nozzle*.

![A Kobra S1 com bico de 0,4 mm é a impressora de referência deste guia](imagens/cap-01-04.png)

> **Dica:** marque só as impressoras que você realmente tem. Cada impressora marcada cria perfis e listas de filamento — marcar todas deixa as listas enormes e confunde na hora de escolher.

### 5. Seleção de filamentos

A última tela lista os filamentos compatíveis com a impressora escolhida. Por padrão, todos vêm marcados. Deixe marcados os que você usa (PLA, PETG, ABS, TPU, PC, ASA, PA6-CF, PEBA, PET-CF, PLA-CF e outros) e clique em *Finish*.

![Lista de filamentos do assistente, filtrada pela impressora escolhida — aqui, a Kobra S1](imagens/cap-01-05.png)

Pronto: o programa abre na aba *Home*. Tudo isso pode ser mudado depois — impressoras em *Printer*, filamentos em *Filament*, e o assistente pode ser refeito quando você comprar outra impressora.

## 1.5 As impressoras Kobra suportadas

O Anycubic Next Slicer traz perfis prontos para 16 modelos da linha Kobra:

Kobra 1, Kobra 1 Max, Kobra 1 Plus, Kobra 2, Kobra 2 Max, Kobra 2 Neo, Kobra 2 Plus, Kobra 2 Pro, Kobra 3, Kobra 3 Max, Kobra 3 Max V2, Kobra 3 V2, Kobra 4, Kobra S1, Kobra S1 Max e Kobra X.

Os perfis já vêm com mesa, volume de impressão, temperaturas e velocidades certas para cada modelo. Só o Next Slicer tem perfil da **Kobra 4** — outros fatiadores da mesma família, na versão atual, cobrem só a S1, a S1 Max e a X. Se o seu modelo não estiver na lista, comece pelo perfil mais próximo (mesmo tamanho de mesa e mesmo bico) e ajuste depois (Capítulo 3).

## 1.6 A primeira impressão em 10 minutos

Antes de mexer em qualquer configuração, faça uma primeira impressão com os padrões de fábrica — é assim que você descobre se a impressora está bem regulada, sem culpar o fatiador por um problema mecânico.

1. Na aba *Prepare*, clique com o botão direito num ponto vazio da mesa e escolha *Add Handy models → 3DBenchy*. O Benchy é o barquinho de teste mais usado do mundo.
2. Clique em *Slice plate* (canto superior direito).
3. Confira o tempo e o consumo no painel da direita (com a Kobra S1 e PLA Anycubic, o Benchy dá cerca de 38 minutos e 11 g).
4. Exporte para o pen drive pelo menu ao lado do botão de impressão, ou envie pela nuvem/LAN se já estiver configurado.
5. Imprima e observe os primeiros minutos: a primeira camada deve sair com as linhas unidas, sem falhas e sem ondulação.

Se o Benchy sair bom, a impressora está regulada — e você já sabe que os padrões funcionam. Se sair ruim, o Capítulo 11 ajuda a diagnosticar antes de mexer em qualquer parâmetro.

> **Exemplo:** o projeto de demonstração deste guia é um cubo, um cilindro e uma esfera de 25 mm, lado a lado na mesa. Com os padrões da Kobra S1 (perfil *0.20mm Standard @AC KS1*, PLA Anycubic), o fatiamento dá 125 camadas, 23 min 47 s de impressão, 4,70 m de filamento (14,02 g) e custo estimado de 0,28. Você pode reproduzir esse projeto em casa: botão direito na mesa → *Add Primitive → Cube*, depois *Cylinder* e *Sphere*, e o programa arruma as três peças sozinhas na mesa.

## 1.7 Instalando no Linux, passo a passo

A versão Linux é um pacote `.deb` oficial para Ubuntu 24.04. O procedimento:

1. Baixe o `.deb` do portal de downloads da Anycubic (o arquivo se chama algo como `AnycubicSlicerNext_linux-v2.0.0.5-20260913065625.deb`).
2. Instale com `sudo dpkg -i AnycubicSlicerNext_linux-v2.0.0.5-*.deb`.
3. Se o `dpkg` reclamar de dependências faltando, resolva com `sudo apt-get install -f` e repita o passo 2.
4. Rode o programa pelo menu de aplicativos ou pelo comando `AnycubicSlicerNext`.

> **Atenção:** numa instalação mínima, podem faltar bibliotecas de vídeo e de rede (`libglu1-mesa`, `libgtk-3-bin`, `libsoup-2.4-1` e componentes do GStreamer). Se o programa fechar sozinho ao abrir, ou se a prévia 3D ficar preta, instale essas dependências antes de concluir que o programa não funciona no seu sistema.

Se o instalador não rodar na sua distribuição (fora do Ubuntu 24.04), existe um repack não oficial da comunidade (MineTech13/anycubic-slicer-next) em AppImage e Flatpak, construído a partir do `.deb` oficial com verificação de checksum — o aplicativo é idêntico, só muda o empacotamento. Prefira sempre o `.deb` oficial quando ele funcionar no seu sistema.

## 1.8 Glossário rápido

- **Fatiar (slice):** transformar o modelo 3D em camadas e gerar o G-code.
- **G-code:** o arquivo de instruções que a impressora executa.
- **Perfil:** um conjunto de configurações salvo (de impressora, de filamento ou de processo).
- **Mesa (plate):** a área de impressão, com os modelos posicionados.
- **Primeira camada:** a camada que gruda na mesa — a mais importante da impressão.
- **Parede (wall):** o perímetro da peça, as voltas externas de cada camada.
- **Preenchimento (infill):** o miolo da peça, entre as paredes e as tampas.
- **Topo/base (top/bottom shell):** as camadas sólidas que fecham a peça por cima e por baixo.
- **Suporte (support):** o material que sustenta balanços e pontes, removido depois.
- **Brim:** a borda fina ao redor da base, que ajuda a peça a grudar.
- **Raft:** a base grossa impressa sob a peça inteira.
- **Retração:** o filamento puxado para trás ao se deslocar, para não deixar fios.
- **Z-hop:** o bico levantado ao se deslocar, para não raspar na peça.
- **Costura (seam):** o ponto onde cada camada começa e termina.
- **Fluxo (flow ratio):** o ajuste fino de quanto filamento sai.
- **Avanço de pressão (pressure advance):** a compensação da pressão do bico nas mudanças de velocidade.
- **Ironing:** a passada extra do bico quente que alisa o topo.
- **Fuzzy skin:** a textura rugosa e fosca nas paredes externas.
- **ACE Pro:** a unidade de troca automática de filamentos da Anycubic.
- **Torre de purga (prime tower):** a torre ao lado da peça onde o bico limpa a cor anterior.
- **MakerOnline:** a biblioteca de modelos da Anycubic.

## 1.9 O que muda entre versões

O programa evolui rápido. Entre a 2.0.0.5 (Linux, usada neste guia) e a 2.0.0.7 (Windows/Mac), mudaram:

- Novos perfis de PETG High Speed, PETG Translucent e PLA Wood para Kobra 3 Max, Kobra 3 Max V2, Kobra S1, Kobra S1 Max e Kobra X.
- Volumes de purga de PLA e PETG otimizados na Kobra X (menos mistura de cores).
- Correção da temperatura da mesa ao imprimir objetos em sequência.
- Correção da desaceleração incorreta em pontes e balanços pequenos.

Quando uma versão nova sair, leia o registro de atualizações no wiki da Anycubic (wiki.anycubic.com) antes de atualizar — principalmente se a mudança tocar em perfis de filamento ou em purga, que mudam o resultado das suas peças.

## 1.10 Como pedir ajuda

Quando alguma coisa der errado e este guia não resolver:

1. Anote a versão do programa (*About*), a impressora, o filamento e o perfil usados.
2. Fotografe a peça com o defeito — e fotografe a prévia na aba *Preview* (a prévia mostra se o problema está no fatiamento ou na impressora).
3. Descreva o que você já tentou, numa coisa por vez (Capítulo 11).
4. Procure no grupo Impressão 3D Brasil e no wiki da Anycubic — quase todo problema comum já foi resolvido por alguém.

> **Dica:** guarde o arquivo `.3mf` do projeto junto com a peça. Se precisar pedir ajuda, o `.3mf` carrega os modelos e todas as configurações — quem for ajudar vê exatamente o que você fatia, sem adivinhar.

## 1.11 Como este guia foi feito

Cada tela, cada valor padrão e cada exemplo deste guia foi verificado no programa rodando — versão 2.0.0.5 (Linux), com a impressora Anycubic Kobra S1 e bico de 0,4 mm. O projeto de demonstração (cubo, cilindro e esfera de 25 mm) foi fatiado de verdade, e os números da prévia (125 camadas, 23 min 47 s, 4,70 m, 14,02 g) são os números reais do fatiamento — não estimativas.

As capturas de tela são reais, do programa rodando, com legendas dizendo o que olhar. As fotos de peças impressas marcadas como `[ILUSTRAÇÃO:...]` são pendentes — fotografias reais serão acrescentadas nas próximas revisões do guia.

## 1.12 Recursos oficiais

- **Wiki da Anycubic:** wiki.anycubic.com — registro de atualizações do Slicer Next, guia de início rápido e documentação das impressoras Kobra.
- **Portal de downloads da Anycubic:** os instaladores oficiais (Windows, macOS e Linux).
- **MakerOnline:** a biblioteca de modelos da Anycubic, acessível pela aba *Model Library* do programa.
- **Aplicativo Anycubic:** o acompanhamento remoto da impressão (nuvem) e o controle da impressora pelo celular.
- **Comunidade:** o grupo Impressão 3D Brasil e os fóruns de impressão 3D — onde as dúvidas deste guia nasceram.

## 1.13 O que você precisa além do programa

O fatiador é só metade do trabalho. As ferramentas que valem a pena ter:

- **Paquímetro digital:** para medir as peças e calibrar o fluxo e as dimensões (Capítulo 5, seção 5.13). É a ferramenta mais importante depois da impressora.
- **Alicate de corte:** para remover suportes e cortar filamento.
- **Espátula fina:** para soltar as peças da mesa sem forçar.
- **Lixas 220, 400 e 600:** para o acabamento (Capítulo 9, seção 9.9).
- **Cola bastão ou spray de aderência:** para peças que descolam (use com moderação — a mesa limpa resolve na maioria dos casos).
- **Sacos com sílica:** para guardar os rolos (Capítulo 3, seção 3.17).
- **Secador de filamento:** para secar os rolos úmidos (Capítulo 8, seção 8.13).
- **Escova de latão:** para limpar o bico quente.

> **Dica:** compre o paquímetro primeiro. Sem medir, você adivinha — e adivinhar custa filamento.

## 1.14 A história do fatiador: de onde vem o Anycubic Next Slicer

O Anycubic Next Slicer não nasceu do zero — ele é o resultado de uma linhagem de fatiadores de código aberto:

- **Slic3r** (2011, Alessandro Ranellucci) — o primeiro fatiador moderno de código aberto. O *About* do programa o cita nominalmente.
- **PrusaSlicer** — o fork da Prusa, que organizou o Slic3r num programa profissional.
- **SuperSlicer** — o fork com mais ajustes finos e calibrações.
- **Bambu Studio** — o fork da Bambu Lab, que acrescentou a integração com impressoras, nuvem e AMS.
- **OrcaSlicer** — o fork comunitário do Bambu Studio, que manteve o código aberto e acrescentou calibrações e recursos.
- **Anycubic Next Slicer** — o fork da Anycubic, baseado no OrcaSlicer, com os perfis Kobra, a nuvem Anycubic, o Workbench, a detecção de espaguete por IA e o ACE Pro.

Por que isso importa para você: quem já usou qualquer um desses fatiadores reconhece 90% da interface do Next Slicer — os nomes dos parâmetros, as abas e o fluxo são os mesmos. E os conceitos deste guia (altura de camada, fluxo, retração, avanço de pressão) valem para todos eles. Se um dia você trocar de impressora, o que aprendeu aqui acompanha.

## 1.15 O que mudou na versão 2.0

A versão 2.0 (setembro de 2026) foi a maior mudança do Slicer Next até agora. O que ela trouxe:

- **Workbench:** a aba de controle da impressora, com status, arquivos na nuvem e no local, e histórico de impressões.
- **Controles do dispositivo:** detecção de espaguete por IA, calibração, assistência de impressão e atualização de firmware da impressora e das unidades ACE.
- **Perfis de filamento personalizados** sincronizados entre o fatiador, o aplicativo e a impressora.
- **Novos perfis de material** (PETG High Speed, PETG Translucent e PLA Wood chegaram na 2.0.0.7 para Kobra 3 Max, Kobra 3 Max V2, Kobra S1, Kobra S1 Max e Kobra X).
- **Correções:** volumes de purga de PLA/PETG otimizados para a Kobra X (menos sangramento de cor), temperaturas de mesa corrigidas na impressão sequencial de objetos e balanços e saliências pequenas que não disparam mais a desaceleração por engano (2.0.0.7).

Se você usava uma versão 1.x, a interface é a mesma — o que mudou foi o Workbench, a nuvem e os perfis. Os parâmetros de fatiamento não mudaram.

## 1.16 A primeira semana com o programa: o roteiro

Se você está começando do zero, siga este roteiro de uma semana:

- **Dia 1:** instale o programa, passe pelo assistente e imprima o projeto de demonstração (Capítulo 13, seção 13.1). O objetivo é ver uma peça sair — não é acertar tudo.
- **Dia 2:** imprima o cubo de calibração (Capítulo 5, seção 5.13) e meça as dimensões. Ajuste o fluxo se precisar (Capítulo 8, seção 8.20).
- **Dia 3:** imprima o 3DBenchy (Capítulo 13, seção 13.2) e compare com as fotos de referência. Anote os defeitos no diário (Capítulo 8, seção 8.15).
- **Dia 4:** faça a torre de temperatura (Capítulo 8, seção 8.16) com o seu filamento e anote a janela (Capítulo 8, seção 8.19).
- **Dia 5:** imprima o teste de tolerância (Capítulo 13, seção 13.8) e anote a folga certa para os seus encaixes.
- **Dia 6:** imprima uma peça útil — um suporte, um gancho, um organizador (Capítulo 13) — com os parâmetros que você calibrou.
- **Dia 7:** revise o diário, salve os perfis que funcionaram (Capítulo 3, seção 3.12) e escolha o próximo projeto.

Em uma semana, você passa de "nunca imprimi" para "imprimo com perfil calibrado". O resto do guia é para aprofundar — capítulo por capítulo, conforme o problema aparecer.

## 1.17 O que o fatiador não resolve

O fatiador é poderoso — mas há problemas que ele não resolve, e é melhor saber disso antes de gastar horas ajustando parâmetros:

- **Filamento ruim:** filamento úmido, com diâmetro irregular ou vencido não imprime bem com nenhum perfil (Capítulo 8, seção 8.22).
- **Impressora desregulada:** mesa torta, correias frouxas, bico gasto — o fatiador não conserta hardware (Capítulo 11, seção "Quando o problema não está no fatiador").
- **Modelo ruim:** modelo com malha quebrada, paredes finas demais ou balanços impossíveis não imprime bem com nenhum suporte (Capítulo 2, seção 2.17).
- **Expectativa errada:** impressão 3D FDM tem linhas de camada visíveis — se você precisa de uma superfície perfeita, o acabamento é pós-processamento (Capítulo 9), não parâmetro.

A regra: quando a peça sai ruim, pergunte primeiro se o problema é o filamento, a impressora ou o modelo — e só depois mexa no perfil. A maioria das frustrações de quem começa vem de ajustar o perfil para resolver um problema que não é do perfil.

## 1.19 O que fazer quando o programa não abre

Se o Anycubic Next Slicer não abrir ou travar na abertura:

1. **Feche e abra de novo:** a maioria dos travamentos na abertura é passageira — feche o programa e abra de novo.
2. **Confira a configuração:** se o programa trava sempre no mesmo ponto, a configuração pode estar corrompida — apague a pasta de configuração do programa (ela é recriada na próxima abertura) e passe pelo assistente de novo (Capítulo 1, seção 1.4).
3. **Confira o espaço em disco:** o programa precisa de espaço para o cache e os arquivos temporários — se o disco estiver cheio, o programa não abre.
4. **Reinstale:** se nada resolver, desinstale e instale de novo (Capítulo 1, seção 1.2) — os seus perfis ficam na nuvem (Capítulo 3, seção 3.14), se a sincronização estiver ligada.

> **Dica:** antes de apagar a configuração, faça backup dos seus perfis — exporte-os (Capítulo 3, seção 3.12) ou confira se a sincronização com a nuvem está ligada. A configuração apagada leva os perfis junto.

## 1.20 O que é o fatiamento: o passo a passo

O fatiamento é o que o botão *Slice plate* faz — e vale entender o passo a passo:

1. **O modelo é dividido em camadas:** o programa corta o modelo 3D em fatias horizontais, uma por altura de camada (Capítulo 4, seção 4.1).
2. **Cada camada é dividida em linhas:** cada fatia é preenchida com linhas — paredes, preenchimento, topo e base (Capítulo 4, seção 4.2).
3. **As linhas viram comandos:** cada linha vira comandos G-code (Capítulo 4, seção 4.18) — mover o bico, extrudar filamento, aquecer, ventilar.
4. **O suporte é adicionado:** onde há balanços, o programa gera o suporte (Capítulo 6).
5. **O tempo e o consumo são calculados:** o programa soma o tempo de cada linha e o filamento de cada linha — e mostra a estimativa (Capítulo 2, seção 2.19).

O fatiamento leva segundos para peças pequenas e minutos para peças grandes — e o tempo de fatiamento não é o tempo de impressão. Se o fatiamento demorar muito, o modelo pode ser muito detalhado (muitos triângulos) — simplifique o modelo no programa de modelagem.

## 1.21 A comunidade e a ajuda

Você não está sozinho — a comunidade de impressão 3D é grande e prestativa:

- **O grupo Impressão 3D Brasil:** o grupo do Facebook (104 mil membros) e o canal do Telegram são os lugares para perguntar — leve a foto da peça, os parâmetros e o material (Capítulo 11, "Diagnóstico por sintoma").
- **O site impressao3dbr.com.br:** o hub de tutoriais e ferramentas — este guia é um dos tutoriais de lá.
- **A MakerOnline:** a biblioteca de modelos da Anycubic (Capítulo 2, seção 2.7) — modelos prontos para imprimir.
- **O suporte da Anycubic:** para problemas de hardware e firmware (Capítulo 3, seção 3.20) — o suporte oficial é o caminho.

> **Dica:** quando pedir ajuda, leve os dados: foto da peça, foto da primeira camada, material, temperatura, velocidade e o que você já tentou. "Minha peça saiu ruim" não dá para responder — "minha peça de PLA saiu com stringing a 210 °C, retração 0,8 mm, filamento aberto há 2 semanas" dá.

## 1.22 O que vem depois deste guia

Quando você dominar o Anycubic Next Slicer, o próximo passo é a modelagem:

- **Tinkercad:** o programa de modelagem mais simples — gratuito, no navegador, para peças simples (suportes, ganchos, plaquinhas).
- **FreeCAD:** o programa de modelagem gratuito e de código aberto — para peças técnicas, com medidas exatas.
- **Fusion 360:** o programa de modelagem profissional — gratuito para uso pessoal, para peças complexas.
- **Blender:** o programa de modelagem orgânica — gratuito, para miniaturas, personagens e esculturas.

E os outros tutoriais da série — Bambu Studio, OrcaSlicer, PrusaSlicer e Cura — usam a mesma identidade visual (Capítulo 1, seção 1.1) e os mesmos conceitos. Quem domina um fatiador domina todos — e o que muda é a impressora, não o raciocínio.

## 1.23 Glossário: os termos que você vai ouvir

- **Fatiamento:** o processo de cortar o modelo 3D em camadas e gerar o G-code (Capítulo 1, seção 1.20).
- **G-code:** o arquivo de comandos que a impressora executa (Capítulo 4, seção 4.18).
- **Camada (layer):** cada fatia horizontal do modelo — a altura de camada é a espessura de cada fatia (Capítulo 4, seção 4.1).
- **Parede (wall/perimeter):** as linhas que formam o contorno da peça — a parede externa é a superfície visível (Capítulo 4, seção 4.2).
- **Preenchimento (infill):** o interior da peça — a densidade e o padrão do preenchimento (Capítulo 5, seção 5.4).
- **Suporte (support):** a estrutura temporária que sustenta os balanços — removida depois da impressão (Capítulo 6).
- **Brim:** a borda larga ao redor da base da peça, para grudar melhor na mesa (Capítulo 5, seção 5.6).
- **Skirt:** a linha ao redor da peça, para preparar o fluxo antes de imprimir (Capítulo 5, seção 5.6).
- **Raft:** a base de camadas sob a peça, para peças que não grudam na mesa (Capítulo 6, seção 6.2).
- **Stringing:** os fios finos entre as partes da peça — causados por retração insuficiente ou filamento úmido (Capítulo 11, problema 11.4).
- **Warping:** o empenamento das bordas da peça — causado por resfriamento desigual (Capítulo 11, problema 11.2).
- **Ghosting:** as ondulações na superfície perto dos cantos — causadas por vibração (Capítulo 11, problema 11.9).
- **Elephant foot:** a base da peça mais larga que o resto — causada por Z-offset baixo ou mesa quente demais (Capítulo 4, seção 4.4).
- **Z-offset:** a distância entre o bico e a mesa na primeira camada (Capítulo 4, seção 4.20).
- **Retração (retraction):** o movimento do filamento para trás, para não vazar durante o deslocamento (Capítulo 8, seção 8.10).
- **Avanço de pressão (pressure advance):** a compensação da pressão no bico, para os cantos saírem limpos (Capítulo 8, seção 8.9).
- **Fluxo (flow):** a quantidade de filamento extrudado — o *Flow ratio* (Capítulo 8, seção 8.8).
- **Ironing:** a passada do bico quente sobre o topo, para alisar a superfície (Capítulo 9, seção 9.5).
- **Costura (seam):** a marca onde cada camada começa e termina (Capítulo 9, seção 9.4).
- **Torre de purga (prime tower):** a torre ao lado da peça, onde o filamento é purgado na troca de cor (Capítulo 10, seção 10.13).
- **ACE Pro:** a unidade de troca de filamento da Anycubic (Capítulo 3, seção 3.18).
- **Workbench:** a aba de controle da impressora (Capítulo 2, seção 2.6).
- **LAN:** a rede local — a impressão pela rede local, sem nuvem (Capítulo 3, seção 3.5).

---

# Capítulo 2 — Interface: telas, painéis e atalhos

## 2.1 As cinco abas

O topo do programa tem cinco abas. Elas são o mapa do fluxo de trabalho — da esquerda para a direita, é a ordem em que você usa o programa:

- **Home** — a tela inicial: atalhos, modelos recentes e acesso rápido.
- **Prepare** — onde o trabalho acontece: mesa, modelos, impressora, filamento e processo.
- **Preview** — a prévia do fatiamento, camada por camada, com tempo e consumo.
- **Workbench** — impressoras na nuvem e na rede local, arquivos, histórico e controles da impressora.
- **Model Library** — a biblioteca de modelos MakerOnline, para baixar modelos prontos.

![A aba Home, tela inicial do programa](imagens/cap-02-01.png)

## 2.2 Prepare: a mesa e a barra lateral

A aba *Prepare* é dividida em duas partes: a mesa 3D no centro e a barra lateral à esquerda, com três seções — *Printer*, *Filament* e *Process*.

![A aba Prepare: mesa no centro, impressora, filamento e processo na barra lateral](imagens/cap-02-02.png)

### A mesa

A mesa mostra a área de impressão da impressora selecionada, com a grade, o nome do modelo e o tipo de mesa (*Plate Type*). No projeto de demonstração deste guia, a mesa é a *Smooth Plate* (mesa lisa) da Kobra S1.

Para navegar na mesa:

- **Girar a vista:** arraste com o botão esquerdo do mouse.
- **Mover a vista:** arraste com o botão direito (ou com o botão do meio).
- **Zoom:** role a roda do mouse — para cima aproxima, para baixo afasta. (Se a opção *Zoom to mouse position* estiver ligada nas configurações, o zoom centra no cursor.)
- **Centralizar:** pressione `Ctrl + 0` ou use o botão de vista no canto inferior esquerdo.
- **Vistas prontas:** os botões *Top* e *Front*, no canto inferior esquerdo, mostram a mesa de cima e de frente.

> **Dica:** a mesa tem um pequeno controle de eixos no canto inferior esquerdo (X em vermelho, Y em verde, Z em azul). Se você se perder girando a vista, clique em *Top* para voltar à visão de cima.

### A barra lateral

- **Printer** — a impressora e o tipo de mesa (*Plate Type*). O ícone de engrenagem abre as configurações da impressora.
- **Filament** — os filamentos do projeto. O ícone de sincronizar atualiza a lista com a impressora; o `+` adiciona um slot de filamento; o `X` remove o último; o ícone de sliders abre as configurações do filamento.
- **Process** — o perfil de processo (por exemplo, *0.20mm Standard @AC KS1*) e as abas de configuração: *Quality*, *Strength*, *Speed*, *Support*, *Multimaterial* e *Others*. O botão *Advanced* mostra todos os parâmetros; desligado, mostra só os essenciais. As abas *Global* e *Objects* alternam entre configurações para toda a mesa e configurações por objeto.

## 2.3 Os botões da barra superior

Na barra superior, à esquerda do título, ficam os botões de arquivo e edição:

- **File** — abrir, salvar e exportar projetos e modelos.
- **Salvar** (ícone de disquete) — salva o projeto `.3mf`.
- **Desfazer / Refazer** — desfazem e refazem a última ação.
- **Calibration** — abre o menu de calibrações (fluxo, avanço de pressão, temperatura, retração e outros modelos de teste).

No canto superior direito ficam o menu do avatar (login, *Settings* e *About*), o botão **Slice plate** (fatiar) com o menu ao lado, e o botão **Remote Print** (imprimir remotamente) com o seu menu.

## 2.4 O menu de contexto da mesa

Clique com o botão direito num ponto vazio da mesa para abrir o menu de contexto. É por ele que você adiciona modelos ao projeto:

![Menu de contexto da mesa: por aqui entram os modelos e as primitivas](imagens/cap-02-03.png)

- **Add Handy models** — modelos de teste prontos: *XYZ Cube*, *Orca Tolerance Test*, *3DBenchy*, *Autodesk FDM Test*, *Voron Cube*, *Stanford Bunny* e *Orca String Hell*. São os modelos que este guia usa nos exemplos e nas calibrações.

![Modelos prontos do programa: cubo de calibração, Benchy, teste de tolerância e outros](imagens/cap-02-04.png)

- **Add Primitive** — formas básicas: *Cube*, *Cylinder*, *Sphere*, *Cone*, *Disc*, *Torus*, *Text* e *SVG*. O projeto de demonstração deste guia usa cubo, cilindro e esfera.
- **Add** — importar arquivos do computador (`.stl`, `.3mf`, `.step`, `.obj`, `.amf`).

Clicar com o botão direito **sobre um modelo** abre outro menu: mover, girar, escalar, duplicar, espelhar, cortar, dividir e definir o modelo como suporte, entre outras opções.

## 2.5 Preview: o que a impressora vai fazer

Depois de clicar em *Slice plate*, a aba *Preview* abre sozinha. Ela mostra o modelo fatiado, em cores, com o painel *Line Type* à direita: quanto tempo e quanto filamento cada tipo de linha consome — parede interna, parede externa, preenchimento, topo, base, pontes, deslocamentos e retração.

![A prévia do fatiamento com o painel Line Type: cada cor é um tipo de linha, com tempo e consumo](imagens/cap-02-05.png)

No projeto de demonstração (cubo, cilindro e esfera de 25 mm), a prévia mostra:

- **Total:** 4,70 m de filamento (14,02 g), 23 min 47 s de impressão, 125 camadas, 25,00 mm de altura.
- **Preenchimento esparso:** 8 min 17 s (34,7% do tempo) — o maior consumo de tempo.
- **Parede externa:** 4 min 34 s (19,1%).
- **Parede interna:** 3 min 37 s (15,2%).
- **Deslocamentos:** 2 min 37 s (11,0%).

A barra vertical à direita da prévia é o **controle de camada**: arraste para ver uma camada de cada vez. A barra horizontal embaixo controla o avanço dentro da camada. O ícone `</>` abre o **G-code** gerado, linha por linha, para quem quiser inspecionar o que a impressora vai executar.

![A prévia com o controle de camada e o G-code ao lado: cada linha do arquivo gerado pode ser inspecionada](imagens/cap-13-03.png)

> **Dica:** antes de imprimir qualquer peça, passe 30 segundos na prévia. Problemas que saltam aos olhos aqui — suporte faltando, preenchimento estranho, primeira camada incompleta — custam minutos de filamento se forem descobertos na impressora.

## 2.6 Workbench: impressoras, arquivos e histórico

O Workbench é o centro de controle. Ele tem duas abas:

- **Cloud Printer** — as impressoras ligadas à sua conta Anycubic. Sem login, a tela mostra "Login to view my cloud devices" e um botão de login.
- **LAN Printer** — as impressoras da rede local (Capítulo 3).

![O Workbench, com as abas Cloud Printer e LAN Printer](imagens/cap-02-06.png)

No Workbench também ficam os arquivos na nuvem e na impressora, o histórico de impressões e os controles da impressora (temperatura, ventoinhas, detecção de espaguete por IA, assistência de impressão e atualização de firmware). A atualização de firmware da impressora e das unidades ACE também é feita por aqui.

## 2.7 Model Library: modelos prontos da MakerOnline

A Model Library é a biblioteca de modelos da MakerOnline, dentro do programa: procure um modelo, veja os detalhes e envie direto para a mesa. Ela precisa de internet — e de login, para baixar.

> **Atenção:** em redes com proxy ou com TLS interceptado, a Model Library pode falhar ao carregar e mostrar a mensagem "Error performing TLS handshake: An unexpected TLS packet was received". Não é um defeito do programa: a página interna não conseguiu completar a conexão segura. Numa rede normal, ela carrega normalmente. Se o erro aparecer, verifique a conexão e o proxy, ou baixe o modelo pelo navegador e importe o arquivo pela aba *Prepare*.

![A Model Library precisa de internet: numa rede com proxy, ela pode mostrar um erro de TLS em vez dos modelos](imagens/cap-02-07.png)

## 2.8 Atalhos que valem a pena

| Atalho | O que faz |
|---|---|
| `Ctrl + O` | Abrir projeto ou modelo |
| `Ctrl + S` | Salvar o projeto (`.3mf`) |
| `Ctrl + Z` / `Ctrl + Y` | Desfazer / refazer |
| `Ctrl + C` / `Ctrl + V` | Copiar / colar o modelo selecionado |
| `Delete` | Apagar o modelo selecionado |
| `Ctrl + A` | Selecionar todos os modelos da mesa |
| `Ctrl + 0` | Centralizar a vista na mesa |
| `Ctrl + L` | Colocar o modelo no centro da mesa |
| `F5` | Recarregar a página interna (Home, Workbench, Model Library) |
| `Esc` | Fechar diálogo ou cancelar a seleção |

> **Exemplo:** o fluxo mais rápido para uma peça nova é: `Ctrl + O` (abre o arquivo), `Ctrl + L` (centraliza na mesa), *Slice plate*, conferir a prévia e imprimir. Quatro passos, sem tocar no mouse nos menus.

## 2.9 Configurações gerais (Settings)

No menu do avatar (canto superior direito), *Settings* abre as configurações gerais do programa:

- **Language** — idioma da interface (inglês, entre outros).
- **Login region** — região da conta: *Global* ou *China*.
- **Units** — unidades: *Metric (mm, g)*.
- **Default page** — a aba que abre ao iniciar o programa (*Home*).
- **Zoom to mouse position** — o zoom da mesa centra no cursor.
- **Use free camera** — câmera livre na vista 3D.
- **Flushing volumes** — cálculo automático do volume de purga nas trocas de cor (Capítulo 10).
- **Auto backup** — backup automático do projeto (a cada 10 segundos, por padrão).
- **Sync User Preset to Cloud** — sincroniza seus perfis personalizados com a nuvem.

![A janela de configurações gerais: idioma, região, unidades, câmera e backup automático](imagens/cap-A-02.png)

> **Dica:** deixe o *Auto backup* ligado. Ele salva uma cópia do projeto a cada 10 segundos — se o programa fechar de repente, você recupera o trabalho no ponto mais recente.

## 2.10 Manipulando modelos: mover, girar, escalar e cortar

Selecione um modelo na mesa clicando nele. Quatro ferramentas aparecem na barra lateral da mesa (ou no menu de contexto):

- **Mover (Move):** arraste o modelo na mesa, ou digite a posição exata em X, Y e Z. Use *Ctrl + L* para colocar o modelo no centro da mesa.
- **Girar (Rotate):** gire o modelo nos três eixos. Girar é a ferramenta mais importante da preparação — a orientação decide a resistência (Capítulo 5), a necessidade de suporte (Capítulo 6) e o acabamento (Capítulo 9).
- **Escalar (Scale):** mude o tamanho do modelo, em porcentagem ou em milímetros. O cadeado mantém as proporções; destrave-o para escalar um eixo só (por exemplo, achatar uma peça).
- **Espelhar (Mirror):** espelha o modelo num eixo — útil para imprimir pares simétricos (pé esquerdo e direito, por exemplo).

O menu de contexto do modelo (botão direito sobre ele) traz ainda:

- **Duplicar (Clone):** copia o modelo. Com *Auto arrange plate after cloning* ligado (nas configurações), o programa arruma as cópias sozinhas na mesa.
- **Dividir (Split):** divide o modelo em partes (por objeto ou por plano).
- **Cortar (Cut):** corta o modelo num plano — para imprimir peças grandes em duas partes, ou para imprimir uma peça deitada em duas metades com a face de corte na mesa (o que elimina suporte).
- **Definir como suporte:** transforma o modelo em suporte de outro modelo (uso avançado).

> **Exemplo:** uma peça de 300 mm de altura não cabe na Kobra S1 (altura máxima 250 mm). Corte-a ao meio com a ferramenta *Cut*, imprima as duas metades e cole — ou imprima deitada, se o formato permitir. Cortar é melhor que escalar para caber: escalar muda as dimensões e os encaixes deixam de funcionar.

## 2.11 A lista de objetos

À esquerda da mesa, o painel de objetos lista tudo o que está na mesa — cada modelo, com o filamento atribuído. Clique num item da lista para selecioná-lo na mesa. A lista é o jeito mais rápido de selecionar um modelo escondido atrás de outro, e de conferir que cada parte tem o filamento certo (na impressão multicolor, Capítulo 10).

## 2.12 Várias mesas (plates)

O programa trabalha com várias mesas (abas numeradas acima da mesa 3D). Cada mesa é um conjunto de modelos com os mesmos perfis — e cada uma é fatiada e impressa separadamente. Use várias mesas para:

- separar peças por material (uma mesa em PLA, outra em PETG);
- separar peças por perfil (uma mesa em 0,12 mm de detalhe, outra em 0,28 mm rápido);
- organizar uma produção em lotes.

O botão `+` cria uma mesa nova; o botão de arranjo automático distribui os modelos entre as mesas.

## 2.13 Organizar a mesa

- **Arranjar (Arrange):** distribui os modelos na mesa sozinhos, sem sobrepor.
- **Centralizar:** *Ctrl + L* coloca o modelo selecionado no centro.
- **Afastar da borda:** modelos muito perto da borda podem sair da área de impressão — o programa avisa com a peça em vermelho.

> **Atenção:** dois modelos sobrepostos na mesa são impressos um dentro do outro — o programa não avisa sempre. Antes de fatiar, olhe a mesa de cima (*Top*) e confira que nenhum modelo toca o outro.

## 2.14 A barra de ferramentas da mesa

Na lateral da mesa ficam as ferramentas de vista e de medição:

- **Vistas:** *Top* (de cima), *Front* (de frente) e as vistas isométricas.
- **Medir:** a ferramenta de medição mostra distâncias entre pontos do modelo — útil para conferir um furo ou uma parede antes de imprimir.
- **Camadas:** na prévia, o controle de camada e o G-code (seção 2.5).

## 2.15 O arquivo .3mf: o projeto inteiro num arquivo só

O projeto do Anycubic Next Slicer é o arquivo `.3mf`: ele guarda os modelos, as posições, os perfis de impressora, filamento e processo, e as configurações de cada objeto. Salve com *Ctrl + S* e guarde junto com as peças — abrir o `.3mf` depois restaura tudo exatamente como estava, inclusive os ajustes que você fez e esqueceu.

O `.3mf` também guarda a miniatura da mesa (a imagem que aparece na lista de arquivos recentes e no Workbench). É por isso que o arquivo do projeto de demonstração deste guia tem 326 KB: modelos, configurações e miniaturas, tudo junto.

> **Dica:** salve uma cópia do `.3mf` a cada mudança importante de perfil — `projeto-v1.3mf`, `projeto-v2.3mf`. Se um ajuste piorar a peça, você volta ao arquivo anterior em segundos.

## 2.16 Formatos de arquivo: STL, 3MF, STEP e OBJ

O programa abre vários formatos — e cada um guarda informações diferentes:

- **STL:** só a geometria (triângulos). É o formato mais comum, mas não guarda cor, material, posição nem configurações. Se você baixar um modelo em STL, ele abre sem cor e sem escala garantida — confira o tamanho antes de imprimir.
- **3MF:** o formato completo — geometria, cores, materiais, posição na mesa e configurações do projeto. É o formato do projeto do programa (*Ctrl + S* salva em 3MF). Prefira 3MF sempre que disponível.
- **STEP:** o formato de CAD — geometria precisa, com curvas reais em vez de triângulos. O programa converte o STEP em malha ao importar. Use STEP quando o modelo vier de um programa de CAD e você quiser a melhor qualidade de curvas.
- **OBJ:** geometria com cor e textura. Útil para modelos coloridos vindos de outros programas.
- **AMF:** parecido com o 3MF, mas menos usado.

> **Dica:** ao baixar um modelo da internet, prefira 3MF ou STEP. O STL é o mais comum, mas é o que mais dá problema — sem escala, sem cor e sem garantia de que a malha está fechada.

## 2.17 Modelos com problema: malha aberta, normais invertidas e buracos

Nem todo modelo baixado está pronto para imprimir. Os problemas mais comuns:

- **Malha aberta (non-manifold):** a superfície tem buracos — o programa não sabe o que é dentro e o que é fora. O fatiador avisa e tenta reparar; se não conseguir, conserte no programa de modelagem ou num reparador de malha (como o Windows 3D Builder, o Meshmixer ou o PrusaSlicer).
- **Normais invertidas:** as faces apontam para dentro. A peça sai com as paredes invertidas ou com falhas. O programa geralmente corrige sozinho ao importar.
- **Escala errada:** o modelo abre minúsculo ou gigante — o arquivo estava em polegadas ou em outra unidade. Use a ferramenta de escala para corrigir (Capítulo 2, seção 2.10).

Quando o programa avisar que o modelo tem problema, não ignore: fatie e olhe a prévia. Se a prévia mostrar a peça furada ou deformada, conserte o modelo antes de imprimir — nenhum parâmetro de fatiamento conserta uma malha quebrada.

## 2.18 Altura de camada variável (adaptive layers)

Nem toda parte da peça precisa da mesma altura de camada: as curvas e os detalhes pedem camada fina; as paredes retas aceitam camada grossa. A altura de camada variável (*adaptive layer height*) ajusta a altura ao longo da peça — fina onde há detalhe, grossa onde a peça é reta. O resultado: acabamento de camada fina com o tempo de camada grossa.

Para usar: na prévia ou na preparação, ative a altura adaptativa e ajuste a curva — o programa mostra a altura de cada camada num gráfico. Use-a em peças com curvas e detalhes misturados (miniaturas, peças orgânicas, vasos com relevo).

## 2.19 A prévia em detalhe: os modos de visualização

O menu suspenso no topo do painel da prévia muda o que as cores mostram:

- **Line Type (tipo de linha):** cada cor é um tipo de linha — parede interna, parede externa, preenchimento, topo, base, pontes, deslocamentos. É o modo padrão e o mais útil para conferir o que a impressora vai fazer.
- **Speed (velocidade):** as cores mostram a velocidade de cada trecho — azul devagar, vermelho rápido. Use para ver onde a impressão acelera e onde ela freia (cantos, balanços, primeira camada).
- **Flow (fluxo):** as cores mostram o fluxo — útil para conferir se alguma parte está com excesso ou falta de material.
- **Fan Speed (ventoinha):** as cores mostram a velocidade da ventoinha em cada trecho — confira se os balanços e as pontes estão com ventoinha a 100%.
- **Temperature (temperatura):** as cores mostram a temperatura do bico em cada trecho — útil em impressões com troca de temperatura por camada.
- **Layer Time (tempo de camada):** as cores mostram quanto tempo cada camada leva — camadas muito rápidas podem não esfriar direito antes da próxima.

> **Exemplo:** uma peça com balanços deformados: mude a prévia para *Fan Speed* e confira se os balanços estão com a ventoinha a 100%. Se estiverem com 60%, o problema é o resfriamento — não o suporte. Mude para *Speed* e confira se o programa está desacelerando nos balanços (*Slow down for overhangs*). A prévia mostra a causa antes de você imprimir.

## 2.20 O G-code: lendo o que a impressora vai executar

O ícone `</>` na prévia abre o G-code gerado — o arquivo de instruções, linha por linha. Cada linha é um comando: `G1 X104.288 Y114.144 E0.0108` move o bico para uma posição depositando filamento; `M106 S0` desliga a ventoinha; `G1 Z27 F900` sobe o bico.

Você não precisa ler G-code para imprimir bem. Mas ele resolve três dúvidas:

1. **A peça vai imprimir o que eu modelei?** Procure o `EXCLUDE_OBJECT_END` e o `end of layer_num: 125` — o número de camadas e a altura final (25,0 mm) estão no fim do arquivo.
2. **Qual é a temperatura de verdade?** Procure os comandos `M104` (bico) e `M140` (mesa).
3. **Por que a impressão parou?** Se a impressora parar no meio, o G-code mostra em que linha ela estava — e se o arquivo termina com `G1 F12000; present print` (apresentar a impressão), o fatiamento completou.

> **Dica:** nunca edite o G-code à mão, salvo se você souber exatamente o que está fazendo. Um comando errado pode mandar o bico contra a mesa. Se precisar mudar alguma coisa, mude no perfil e fatie de novo.

## 2.21 O histórico de impressões e os arquivos

O Workbench guarda o histórico de impressões: o que foi impresso, quando, em quanto tempo e com quanto filamento. Use o histórico para:

- **Repetir uma peça:** encontre a impressão no histórico e reenvie o arquivo — sem fatiar de novo.
- **Comparar tempos:** o tempo real da impressão contra o tempo estimado da prévia. Se o tempo real for sempre 10% maior que o estimado, some 10% nas suas estimativas.
- **Auditar o filamento:** o histórico soma o consumo por período — é o jeito de saber quanto filamento você usou no mês.

Os arquivos ficam em três lugares:

- **Na nuvem (Anycubic Cloud):** os arquivos enviados pela nuvem, acessíveis de qualquer computador com a sua conta.
- **Na impressora:** os arquivos no armazenamento interno da impressora ou no pen drive espetado nela.
- **No computador:** os arquivos `.3mf` e `.gcode` exportados — guarde-os organizados por projeto.

> **Dica:** o arquivo `.gcode` exportado é o resultado do fatiamento — ele só serve para aquela impressora, aquele filamento e aquele perfil. O arquivo `.3mf` é o projeto — ele serve para refatiar, mudar o perfil e imprimir de novo. Guarde o `.3mf`; o `.gcode` pode ser gerado de novo a qualquer momento.

## 2.22 O fluxo de trabalho completo, do modelo à peça

O fluxo inteiro, numa lista só — cole-a na parede até decorar:

1. **Importe o modelo** (`Ctrl + O` ou arraste o arquivo para a mesa).
2. **Confira o tamanho** — a escala está certa? O modelo cabe na mesa?
3. **Oriente a peça** — gire para minimizar suportes e para o esforço cair ao longo das camadas.
4. **Confira os perfis** — impressora, filamento e processo certos?
5. **Fatie** (*Slice plate*).
6. **Confira a prévia** — camada por camada, tempo e filamento. Algum problema visível? Volte ao passo 3 ou 4.
7. **Exporte ou envie** — pen drive, nuvem ou LAN.
8. **Acompanhe a primeira camada** — se estiver ruim, pare e volte ao passo 4.
9. **Retire a peça, remova o suporte, lixe e confira as medidas.**
10. **Anote no diário** (Capítulo 8, seção 8.15) — o que funcionou e o que não funcionou.

## 2.23 A tela inicial em detalhe

A aba *Home* é a tela que abre ao iniciar o programa (configurável em *Settings → Default page*). Ela reúne:

- **Projetos recentes:** os últimos arquivos `.3mf` abertos, com miniatura da mesa. Clique para reabrir — com todos os modelos e perfis como estavam.
- **Atalhos:** abrir um modelo, criar um projeto novo, abrir a Model Library.
- **Status da impressora:** se você estiver logado e com a impressora conectada, a tela inicial mostra o estado dela — imprimindo, parada ou com erro.

> **Dica:** se a tela inicial parecer vazia ou com erro de carregamento, é a página interna falhando ao carregar (o mesmo problema de rede da Model Library, Capítulo 2, seção 2.7). A aba *Prepare* funciona normalmente — a tela inicial é só um atalho.

## 2.24 A barra de status

Na parte inferior da janela, a barra de status mostra:

- **O nome do projeto** e se há alterações não salvas.
- **A posição do cursor** sobre a mesa (em milímetros).
- **O zoom** da vista atual.
- **O progresso do fatiamento** quando está fatiando.

> **Dica:** se o nome do projeto tiver um asterisco (*), há alterações não salvas — salve com `Ctrl + S` antes de fechar o programa ou de trocar de projeto.

## 2.25 Os atalhos de teclado mais úteis

Os atalhos que valem a pena decorar:

| Atalho | O que faz |
|---|---|
| `Ctrl + O` | Abrir um modelo ou projeto |
| `Ctrl + S` | Salvar o projeto (`.3mf`) |
| `Ctrl + Z` / `Ctrl + Y` | Desfazer / refazer |
| `Ctrl + A` | Selecionar todos os objetos |
| `Ctrl + C` / `Ctrl + V` | Copiar / colar o objeto |
| `Delete` | Excluir o objeto selecionado |
| `M` | Mover o objeto |
| `R` | Girar o objeto |
| `S` | Escalar o objeto |
| `F` | Colocar o objeto na mesa (assentar) |
| `Ctrl + L` | Arrastar a vista (ou o botão do meio do mouse) |
| Roda do mouse | Zoom (botão 4 = aproximar, botão 5 = afastar) |
| `1`–`5` | Mudar a vista (frontal, traseira, superior, etc.) |
| `Ctrl + P` | Fatiar a mesa |

> **Dica:** o atalho `Ctrl + S` salva o projeto — use-o depois de qualquer mudança importante (Capítulo 2, seção 2.24). O programa pergunta antes de fechar com alterações não salvas, mas não confie na pergunta: salve sempre.

## 2.26 A vista da mesa: perspectiva e ortográfica

A vista 3D da mesa pode ser em perspectiva (com profundidade, como o olho vê) ou ortográfica (sem distorção de perspectiva, como um desenho técnico):

- **Perspectiva:** a vista padrão — boa para ver a peça como ela é, girar e inspecionar.
- **Ortográfica:** boa para medir e alinhar — as linhas paralelas ficam paralelas, sem a distorção da perspectiva. Use-a para conferir se as peças estão alinhadas e se os tamanhos estão certos.

Troque a vista no menu de vista (ou com os atalhos de teclado, Capítulo 2, seção 2.25). Para conferir medidas e alinhamento, a ortográfica é mais confiável; para apresentar a peça, a perspectiva é mais bonita.

## 2.27 A lista de objetos em detalhe

A lista de objetos (Capítulo 2, seção 2.8) é mais que uma lista — é o controle da mesa:

- **Visibilidade:** o ícone de olho esconde o objeto da mesa (e da impressão) sem excluí-lo. Use-o para testar uma peça sem as outras.
- **Bloqueio:** o ícone de cadeado trava o objeto — ele não pode ser movido nem editado por acidente. Trave as peças já posicionadas antes de arrumar as outras.
- **Nome:** clique duas vezes no nome para renomear. Nomes claros ("base", "tampa", "gancho") evitam confusão em mesas com muitas peças.
- **Ordem:** a ordem da lista é a ordem de impressão em *By object* (Capítulo 7, seção 7.6) — a primeira peça da lista é impressa primeiro.

> **Dica:** em mesas com muitas peças, use a lista para selecionar — clicar na peça certa na vista 3D, entre dez peças juntas, é difícil. Na lista, um clique seleciona exatamente a peça que você quer.

## 2.28 O zoom e a câmera

A câmera da vista 3D tem três controles:

- **Zoom (roda do mouse):** aproxima e afasta. O zoom vai até o cursor, se *Zoom to mouse position* estiver ligado nas configurações (Capítulo 2, seção 2.6) — senão, o zoom vai até o centro da mesa.
- **Órbita (botão esquerdo arrastando):** gira a vista ao redor da peça.
- **Pan (botão do meio ou `Ctrl + L`):** move a vista sem girar.

> **Dica:** para inspecionar um detalhe pequeno, aproxime o zoom até o detalhe preencher a tela — e use a vista ortográfica (Capítulo 2, seção 2.26) para medir. Para ver a mesa inteira, afaste o zoom até a mesa caber na tela — e use a vista em perspectiva para apresentar a peça.

## 2.29 Os painéis e o layout

A janela do programa tem quatro regiões:

- **A barra superior:** as abas (Home, Prepare, Preview, Workbench, Model Library), o menu do avatar e os botões de fatiar e imprimir (Capítulo 2, seção 2.2).
- **A barra lateral esquerda:** os perfis de impressora, filamento e processo, e as abas de configuração (Quality, Strength, Speed, Support, Multimaterial, Others).
- **A mesa (centro):** a vista 3D, com os modelos, a barra de ferramentas da mesa e a lista de objetos.
- **A barra de status (embaixo):** o nome do projeto, a posição do cursor e o progresso do fatiamento (Capítulo 2, seção 2.24).

> **Dica:** se a janela parecer pequena demais, maximize-a — o programa foi feito para tela cheia. Em telas pequenas, a barra lateral pode ser recolhida para dar mais espaço à mesa.

## 2.30 O menu Arquivo

O menu *File* (Arquivo) reúne as operações de arquivo:

- **New Project:** cria um projeto vazio.
- **Open Project:** abre um projeto `.3mf` (Capítulo 2, seção 2.14).
- **Open:** abre um modelo (`.stl`, `.step`, `.obj`, `.amf`) na mesa atual.
- **Save / Save As:** salva o projeto (Capítulo 2, seção 2.24).
- **Export:** exporta o G-code fatiado (`.gcode`) ou o modelo (`.stl`, `.3mf`).
- **Import:** importa configurações (perfis de impressora, filamento e processo) de um arquivo.
- **Recent Files:** os projetos recentes (Capítulo 2, seção 2.23).

> **Dica:** o atalho `Ctrl + O` abre o diálogo de arquivo — e o diálogo aceita modelos e projetos. O programa distingue pelo formato: `.3mf` abre como projeto, `.stl` abre como modelo na mesa atual.

## 2.31 O que fazer quando a tela trava

Se a vista 3D travar ou o programa ficar lento:

1. **Feche as outras abas:** o *Preview* com muitas camadas e a *Model Library* carregando consomem memória — feche-as e volte para o *Prepare*.
2. **Reduza o modelo:** modelos muito detalhados (milhões de triângulos) travam a vista — simplifique o modelo no programa de modelagem.
3. **Reinicie o programa:** se a tela travar de vez, feche e abra de novo (Capítulo 1, seção 1.19) — o projeto é salvo automaticamente? Não — salve com `Ctrl + S` antes (Capítulo 2, seção 2.24).
4. **Confira a memória:** o programa com muitos modelos na mesa e a prévia aberta consome memória — em computadores com pouca memória, fatie uma mesa por vez.

> **Dica:** o fatiamento de uma mesa cheia de modelos grandes pode levar minutos — e a tela parece travada durante o fatiamento. Espere terminar antes de clicar de novo: clicar durante o fatiamento só atrasa.

## 2.32 A ajuda dentro do programa

O programa tem ajuda embutida — e vale saber onde ela está:

- **As dicas de ferramenta (tooltips):** passe o mouse sobre um parâmetro e a dica explica o que ele faz — em inglês, mas direta.
- **O menu Help:** o assistente de configuração (Capítulo 1, seção 1.4), a tela *About* (Capítulo 2, seção 2.6) e os links para a documentação oficial.
- **A wiki da Anycubic:** o registro de atualizações e o guia de início rápido (Capítulo 1, seção 1.2) — a documentação oficial, em inglês e chinês.

> **Dica:** quando um parâmetro não fizer sentido, passe o mouse sobre ele e leia a dica — e depois procure o parâmetro no Apêndice A deste guia, que explica em português, com valor inicial e exemplo.

## 2.33 O que fazer quando o perfil some

Se um perfil que você criou sumir da lista:

1. **Confira a impressora selecionada:** os perfis são filtrados pela impressora — se você trocou de impressora, os perfis da impressora antiga não aparecem (Capítulo 3, seção 3.1).
2. **Confira a sincronização:** se a sincronização com a nuvem estiver ligada (Capítulo 3, seção 3.14), o perfil pode estar na nuvem — faça login e sincronize.
3. **Importe o backup:** se você exportou o perfil (Capítulo 3, seção 3.12), importe-o de novo pelo menu *File → Import* (Capítulo 2, seção 2.30).
4. **Recrie o perfil:** se não houver backup, recrie o perfil com os valores do diário (Capítulo 8, seção 8.15) — o diário é o backup dos seus ajustes.

> **Dica:** exporte os seus perfis uma vez por mês — e guarde o arquivo num lugar seguro. O perfil perdido sem backup é horas de calibração perdidas.

---

# Capítulo 3 — Impressora, perfis e filamento

## 3.1 Os três perfis: impressora, filamento e processo

Tudo o que o fatiador faz depende de três perfis, que trabalham juntos:

- **Impressora** — o hardware: tamanho da mesa, altura máxima, diâmetro do bico, velocidades máximas, retração da extrusora e temperaturas que a impressora aceita.
- **Filamento** — o material: temperaturas de bico e mesa, fluxo, avanço de pressão, retração, resfriamento e velocidade volumétrica máxima.
- **Processo** — o fatiamento: altura de camada, paredes, preenchimento, suportes, velocidades e acabamento.

Quando você escolhe a impressora na barra lateral, o programa já traz o filamento e o processo compatíveis com ela. Trocar a impressora troca os outros dois — por isso, antes de ajustar qualquer parâmetro, confira se a impressora certa está selecionada.

> **Dica:** os nomes dos perfis seguem o padrão `0.20mm Standard @AC KS1` — altura de camada (0,20 mm), qualidade (Standard) e o código da impressora (KS1 = Kobra S1). Perfis com `@AC` são os perfis oficiais da Anycubic.

## 3.2 A impressora: o que o perfil controla

Na seção *Printer* da barra lateral ficam a impressora e o tipo de mesa (*Plate Type*). Para a Kobra S1, a mesa padrão é a *Smooth Plate* (mesa lisa). O tipo de mesa importa porque a temperatura da mesa muda conforme a mesa: no perfil de PLA Anycubic, a *Smooth Plate* e a *Textured PEI Plate* usam 55 °C, e a *Cool Plate* usa 35 °C.

O ícone de engrenagem ao lado de *Printer* abre as configurações da impressora: área de impressão, altura máxima, diâmetro do bico, velocidade máxima de deslocamento, acelerações e as configurações de retração da extrusora. Não mexa nelas sem motivo — os valores oficiais já estão certos para cada modelo. O que vale a pena conferir, ao trocar de bico, é o diâmetro: um perfil de 0,4 mm com bico de 0,6 mm instalado calcula o fluxo errado em tudo.

### Escolhendo a impressora

O campo da impressora é uma lista suspensa com os modelos que você marcou no assistente. A lista completa, com todos os 16 modelos Kobra, aparece no assistente da primeira abertura (Capítulo 1, seção 1.4) — a captura abaixo mostra a seleção com a Kobra S1 marcada.

> **Atenção:** as listas suspensas de impressora, filamento e processo abrem ao clicar na seta do campo. Se a lista não abrir de primeira, clique de novo no campo — e confira se a impressora certa está selecionada antes de fatiar. Fatiar com a impressora errada é o erro mais comum de quem tem mais de um modelo.

## 3.3 O filamento: o que o perfil controla

A seção *Filament* mostra os filamentos do projeto. Cada linha é um slot de filamento — um rolo carregado na impressora ou no ACE Pro. Os botões do cabeçalho da seção fazem:

- **Sincronizar** — atualiza a lista de filamentos com o que está carregado na impressora.
- **`+`** — adiciona um slot de filamento (para impressão multicolor, Capítulo 10).
- **`X`** — remove o último slot.
- **Sliders** — abre as configurações do filamento selecionado.
- **`…`** (na linha do filamento) — *Edit* (editar), *Delete* (apagar) ou *Merge with* (mesclar com outro perfil).

O filamento padrão deste guia é o **Anycubic PLA**, no perfil para a Kobra S1 com bico de 0,4 mm. Clicar em *Edit* abre a janela de configurações do filamento, com cinco abas: *Filament*, *Cooling*, *Setting Overrides*, *Filament G-code* e *Notes*.

![Configurações do filamento: informações básicas, temperaturas e velocidade volumétrica máxima](imagens/cap-08-01.png)

### Aba Filament — informações básicas

- **Type / Vendor** — o material (PLA) e o fabricante (Anycubic). Perfis de fabricante trazem as temperaturas testadas por ele.
- **Diameter** — 1,75 mm (o padrão das Kobra).
- **Density** — 1,24 g/cm³ para o PLA. É ela que converte metros de filamento em gramas — e, portanto, em custo.
- **Shrinkage (XY / Z)** — 100% nos dois eixos: o PLA encolhe pouco, e o perfil não compensa nada.
- **Price** — 20 por quilo (na moeda configurada). É daqui que sai o custo estimado da prévia.
- **Softening temperature** — 55 °C: acima disso o PLA amolece — é por isso que peças de PLA não podem ficar no sol dentro do carro.
- **Recommended nozzle temperature** — 190 a 240 °C: a faixa em que o PLA Anycubic funde bem.
- **Flow ratio** — 0,98: o ajuste fino de quanto filamento sai. O Capítulo 8 explica como calibrar.
- **Pressure advance** — ligado, 0,035: compensa a pressão dentro do bico nas mudanças de velocidade.
- **Nozzle temperature** — 220 °C na primeira camada, 210 °C nas demais. A primeira camada mais quente gruda melhor.
- **Bed temperature** — 55 °C na *Smooth Plate* e na *Textured PEI Plate*, 35 °C na *Cool Plate*, primeira camada e demais iguais.
- **Max volumetric speed** — 16 mm³/s: o teto de quanto filamento o bico consegue fundir por segundo. É ele que limita a velocidade real de impressão, mesmo que você peça mais rápido nas configurações de velocidade.

![Fluxo, avanço de pressão e temperatura da câmara no perfil do PLA](imagens/cap-08-02.png)

![Temperaturas de bico e mesa por tipo de mesa, e o limite de velocidade volumétrica](imagens/cap-08-03.png)

> **Exemplo:** se você trocar o PLA Anycubic por um PLA de outra marca, não basta trocar o rolo: crie ou escolha o perfil daquela marca (ou o perfil *Generic PLA*) e confira a temperatura do bico. Um PLA que pede 200 °C impresso a 220 °C fica com fios (stringing) e acabamento ruim — e a culpa não é da impressora.

### Aba Cooling — resfriamento

O resfriamento é o que define a qualidade de balanços e pontes. No perfil do PLA:

- **Min print speed** — 20 mm/s: abaixo disso, o programa não desacelera mais — evita que o bico fique parado derretendo a peça.
- **Force cooling for overhangs and bridges** — ligado.
- **Overhang cooling activation threshold** — 50%: balanços acima de 50% de inclinação recebem resfriamento forçado.
- **Overhangs and external bridges fan speed** — 100%.
- **Internal bridges / Support interface / Ironing fan speed** — -1% (usa o valor padrão do perfil).

Os ventiladores auxiliares da Kobra S1 aparecem no fim da aba:

- **Auxiliary part cooling fan (P2, circulação externa)** — nas camadas especiais, 0% na primeira camada; nas demais, 60% a partir da camada 0.
- **Box fan (P3, circulação interna)** — *Activate air filtration* ligado; 60% durante a impressão, 80% ao terminar.

![A aba de resfriamento: velocidade mínima, ventoinha em balanços e os ventiladores auxiliares da Kobra S1](imagens/cap-08-04.png)

### Aba Setting Overrides — retração e companhia

Aqui ficam as substituições de retração do filamento: quando marcadas, valem as do filamento; desmarcadas, valem as do perfil da impressora. No PLA Anycubic, os valores são: comprimento de retração 0,8 mm; altura de Z-hop 0,4 mm (tipo *Slope*); só levantar o Z abaixo de 249 mm e acima de 0 mm; em todas as superfícies; velocidade de retração 40 mm/s; deretração 0 mm/s; comprimento extra ao reiniciar 0 mm; distância mínima de deslocamento 1 mm; distância de limpeza (*wipe*) 1 mm; retração antes da limpeza 0%.

![As substituições de retração do filamento: comprimento, Z-hop e velocidades](imagens/cap-08-05.png)

> **Dica:** não copie valores de retração de outro fatiador ou de outra impressora sem testar. A retração depende da extrusora: nas Kobra, com extrusão direta, 0,8 mm é o ponto de partida — valores muito maiores entopem o bico (Capítulo 11, problema 11.3).

## 3.4 Tipos de filamento

O assistente de primeira abertura lista os tipos de filamento compatíveis com a impressora escolhida. Para a Kobra S1: PLA, ABS, TPU, PC, ASA, PA6-CF, PEBA, PET-CF, PETG, PETG-CF e PLA-CF — com os fornecedores Anycubic e Generic, incluindo PLA Wood, PLA High Speed, PLA+, PLA-CF, TPU e PETG. Na versão 2.0.0.7, entram também os perfis de PETG High Speed e PETG Translucent (para Kobra 3 Max, Kobra 3 Max V2, Kobra S1, Kobra S1 Max e Kobra X) e de PLA Wood para os mesmos modelos.

| Material | Bico | Mesa | Para que serve | Cuidado |
|---|---|---|---|---|
| PLA | 200–220 °C | 55 °C | Peças comuns, protótipos, decoração | Amolece a 55 °C; não serve para peças no sol |
| PLA+ / PLA High Speed | 200–230 °C | 55 °C | Como o PLA, um pouco mais resistente | Siga a temperatura do fabricante |
| PETG | 230–250 °C | 70–80 °C | Peças funcionais, mais resistente ao calor | Gruda demais na mesa lisa; use cola ou mesa texturizada |
| ABS / ASA | 240–260 °C | 90–110 °C | Peças mecânicas, resistentes ao calor e ao sol | Encolhe e empena; imprima com a impressora fechada |
| TPU | 210–230 °C | 40–60 °C | Peças flexíveis | Imprima devagar; desative a retração longa |
| PC | 260–280 °C | 90–110 °C | Peças muito resistentes | Pede mesa quente e ambiente fechado |
| PA6-CF / PET-CF / PLA-CF | conforme o fabricante | conforme o fabricante | Peças rígidas com fibra de carbono | Desgasta bico de latão — use bico de aço |

> **Atenção:** filamentos com fibra de carbono (CF) desgastam o bico de latão em poucas impressões. Para imprimir PA6-CF, PET-CF ou PLA-CF com frequência, troque o bico por um de aço endurecido e ajuste o perfil.

## 3.5 Impressão em rede local (LAN)

O modo LAN é a forma de imprimir sem nuvem. O passo a passo completo:

1. Na impressora, toque em *Settings → Network → LAN Mode*. O endereço IP da impressora aparece na mesma tela — anote.
2. No programa, abra o **Workbench** e a aba **LAN Printer**.
3. Clique em **Add Printer**. O programa procura impressoras na rede local.

![A aba LAN Printer do Workbench, antes de adicionar qualquer impressora](imagens/cap-03-05.png)

4. Se a impressora aparecer, selecione-a. Se não aparecer, clique em *Connect by IP* e digite o endereço anotado no passo 1.

![A janela Add Printer: o programa procura impressoras na rede e permite conectar por IP](imagens/cap-03-06.png)

> **Atenção:** só impressoras na mesma rede local são encontradas, e só Wi-Fi de 2,4 GHz é suportado — impressoras ligadas numa rede de 5 GHz não aparecem. E lembre-se: o modo LAN desliga a nuvem da impressora; enquanto ele estiver ativo, o aplicativo Anycubic não controla a impressora remotamente.

## 3.6 Impressão pela nuvem

Com login na conta Anycubic, o Workbench mostra as impressoras na nuvem na aba *Cloud Printer*. Por ali você envia a impressão, acompanha o progresso, vê a câmera, controla temperaturas e ventiladores, pausa ou cancela, e usa os recursos de IA: detecção de espaguete (o programa avisa — ou pausa — quando a impressão desanda e começa a formar fios soltos) e pular peças (se uma peça de uma mesa com várias falhar, você pula só ela e as outras continuam imprimindo).

Sem login, a aba mostra "Login to view my cloud devices" e o botão de login. O login pede o plug-in de rede instalado — se ele não estiver, o programa avisa na hora de entrar.

## 3.7 Impressão por pen drive

É o caminho mais simples e o único que não precisa de conta nem de rede:

1. Fatie a mesa (*Slice plate*).
2. Clique na seta ao lado do botão de impressão e escolha a opção de exportar o arquivo (G-code) para o pen drive — ou use *File → Export*.
3. Espete o pen drive na impressora e escolha o arquivo na tela dela.

> **Exemplo:** na primeira semana com a impressora, imprima só por pen drive. Você elimina a rede e a nuvem da lista de suspeitos quando alguma coisa der errado — e aprende a reconhecer uma boa primeira camada sem depender do aplicativo.

## 3.8 Guia de impressão por material

Cada material pede um conjunto de ajustes. Use esta seção como ficha de consulta quando for imprimir um material novo — e calibre sempre com os testes do Capítulo 8.

### PLA

O material de entrada. Imprime fácil, com pouco empenamento e ótimo acabamento.

- **Bico:** 200–220 °C (210 °C é o ponto de partida no PLA Anycubic).
- **Mesa:** 55 °C (Smooth ou Textured PEI), 35 °C (Cool Plate).
- **Ventoinha:** 80–100% nas demais camadas, 0% na primeira.
- **Velocidade:** até o teto volumétrico (16 mm³/s).
- **Retração:** 0,8 mm a 40 mm/s.
- **Cuidados:** amolece a 55 °C — não use no sol nem no calor. Absorve pouca umidade, mas seque se ouvir estalos.

### PLA+ e PLA High Speed

Como o PLA, um pouco mais resistente e, no caso do High Speed, feito para imprimir mais rápido.

- **Bico:** 200–230 °C.
- **Mesa:** 55 °C.
- **Ventoinha:** 80–100%.
- **Cuidados:** siga a temperatura do fabricante do rolo — cada marca tem o seu ponto.

### PETG

O material funcional padrão: mais resistente ao calor e ao impacto que o PLA, e aguenta sol e chuva.

- **Bico:** 230–250 °C.
- **Mesa:** 70–85 °C.
- **Ventoinha:** 40–60% (resfriamento demais deixa as camadas fracas).
- **Retração:** 0,8–1,2 mm — o PETG escorre mais que o PLA.
- **Cuidados:** gruda demais na mesa lisa — use mesa texturizada ou uma camada fina de cola bastão. Seque o rolo antes de imprimir: o PETG absorve umidade rápido e os fios não somem com retração se ele estiver úmido.

### ABS e ASA

Peças mecânicas e externas: resistentes ao calor (até ~100 °C) e, no caso do ASA, ao sol.

- **Bico:** 240–260 °C.
- **Mesa:** 90–110 °C.
- **Ventoinha:** 0–20% nas primeiras camadas, 40–60% no resto.
- **Retração:** 0,8 mm.
- **Cuidados:** encolhem e empenam — imprima com a impressora fechada, longe de correntes de ar, com brim largo (8–15 mm). O ABS solta fumos — imprima em ambiente ventilado. O ASA é a escolha para peças externas; o ABS amarela com o sol.

### TPU

Peças flexíveis: capinhas, juntas, pés de borracha, amortecedores.

- **Bico:** 210–230 °C.
- **Mesa:** 40–60 °C.
- **Ventoinha:** 50–80%.
- **Velocidade:** 30–50 mm/s — devagar.
- **Retração:** curta (0,5 mm) ou desligada — o TPU flexível não retrai bem e entope fácil.
- **Cuidados:** seque antes de imprimir (o TPU absorve muita umidade). Não use Bowden longo. Peças finas em TPU imprimem melhor com 3–4 paredes e pouco preenchimento.

### PC (policarbonato)

Peças muito resistentes, para uso mecânico e altas temperaturas.

- **Bico:** 260–280 °C.
- **Mesa:** 90–110 °C.
- **Ventoinha:** 0–20%.
- **Cuidados:** pede mesa quente e ambiente fechado. Absorve umidade — seque sempre antes de imprimir.

### PA6-CF e PET-CF (nylon e PETG com fibra de carbono)

Peças rígidas e leves, para uso mecânico.

- **Bico:** conforme o fabricante (geralmente 260–280 °C para PA6-CF).
- **Mesa:** conforme o fabricante (80–100 °C).
- **Cuidados:** use bico de aço endurecido — a fibra de carbono desgasta o bico de latão em poucas impressões. Seque muito bem antes de imprimir (o nylon é o material que mais absorve umidade). Imprima com a impressora fechada.

---

## 3.9 O filamento e a cor: o que muda além da cor

A cor não é só estética — ela muda o comportamento do filamento:

- **Filamentos claros** (branco, amarelo) mostram mais os defeitos — linhas de camada, costura e falhas de preenchimento ficam mais visíveis. Use-os para testar a qualidade da sua calibração.
- **Filamentos escuros** (preto, cinza escuro) escondem os defeitos — a peça parece mais lisa do que é. Use-os para peças de exposição, quando o acabamento precisa parecer perfeito.
- **Filamentos com pigmento pesado** (branco com muito dióxido de titânio, por exemplo) são levemente mais abrasivos — desgastam o bico um pouco mais rápido.
- **Filamentos translúcidos** mostram o preenchimento por dentro — use mais paredes (3–4) e preenchimento mais denso para a peça não ficar "vazia" por dentro.

> **Dica:** calibre com o filamento branco (o mais honesto) e imprima a peça final na cor que quiser — com os mesmos parâmetros. A temperatura e o fluxo não mudam com a cor, na maioria das marcas.

## 3.10 O que fazer quando o perfil não existe

Se o seu modelo Kobra ou o seu filamento não estiver na lista, não desista — crie o perfil:

1. **Impressora sem perfil:** escolha o perfil mais próximo (mesmo tamanho de mesa e mesmo bico) e ajuste a área de impressão e a altura máxima nas configurações da impressora. Imprima um cubo de calibração e ajuste o fluxo e a temperatura.
2. **Filamento sem perfil:** escolha o perfil *Generic* do mesmo material (por exemplo, *Generic PLA* para um PLA sem marca) e calibre a temperatura, o fluxo e o avanço de pressão (Capítulo 8).
3. **Material sem perfil:** comece pelo perfil do material mais parecido (por exemplo, PETG para um copoliéster) e ajuste a temperatura com a torre (Capítulo 8, seção 8.16).

> **Dica:** anote os valores que funcionaram no perfil que você criou (Capítulo 3, seção 3.12) — na próxima vez, você começa do acerto. E compartilhe o perfil com a comunidade: alguém com a mesma impressora e o mesmo filamento agradece.

---

## 3.11 A Kobra S1 em detalhe: a impressora de referência deste guia

A Kobra S1 é a impressora de referência deste guia — todos os valores padrão citados são os dela, com bico de 0,4 mm. O que ela tem:

- **Estrutura fechada:** a câmara fechada mantém a temperatura estável — melhor para ABS e ASA, e menos corrente de ar nas peças.
- **Nivelamento automático:** a mesa é nivelada sozinha antes da impressão — você não precisa nivelar manualmente a cada peça.
- **Câmera e detecção por IA:** a câmera acompanha a impressão e a detecção de "espaguete" avisa (ou pausa) quando a impressão desanda.
- **Ventiladores auxiliares:** o ventilador de peça auxiliar (P2) e o ventilador da caixa com filtragem de ar (P3) — configurados na aba *Cooling* do filamento (Capítulo 3, seção 3.3).
- **ACE Pro:** a unidade de troca de filamentos (Capítulo 10) — até 8 cores com mais de uma unidade.
- **Volume de impressão:** 250 × 250 × 250 mm.
- **Mesa:** *Smooth Plate* por padrão, com *Textured PEI Plate* e *Cool Plate* como opções.

Os perfis da Kobra S1 no programa já trazem as temperaturas, as velocidades e as retrações certas para ela. Se você tem outro modelo Kobra, os valores mudam um pouco — mas a lógica deste guia é a mesma: o perfil oficial é o ponto de partida, e os testes do Capítulo 8 ajustam o resto.

> **Dica:** a primeira coisa a fazer numa Kobra nova é a calibração automática (nivelamento e, se disponível, calibração de fluxo) e um Benchy com os padrões (Capítulo 1, seção 1.6). Se o Benchy sair bom, a impressora está pronta — e você já tem a referência de "bom" para comparar as próximas peças.

## 3.12 Criando um perfil de filamento próprio

Os perfis oficiais cobrem os materiais mais comuns, mas todo rolo tem o seu ponto. Para criar o seu perfil:

1. Na seção *Filament*, clique no `…` do filamento e escolha *Edit* — ou duplique o perfil mais próximo (por exemplo, duplique o *Anycubic PLA* para um PLA de outra marca).
2. Mude o nome para algo que você reconheça (por exemplo, "PLA Marca X Preto").
3. Ajuste a temperatura do bico e da mesa conforme a torre de temperatura (Capítulo 8).
4. Calibre o fluxo e o avanço de pressão (Capítulo 8) e anote os valores no perfil.
5. Salve. O perfil aparece na lista de filamentos do projeto.

> **Dica:** nunca edite o perfil oficial diretamente — duplique-o primeiro. Se o seu ajuste piorar as peças, você apaga a cópia e o oficial continua intacto.

## 3.13 Criando um perfil de processo próprio

O mesmo vale para o processo (as abas *Quality*, *Strength*, *Speed*, *Support*, *Multimaterial* e *Others*):

1. Escolha o perfil mais próximo do que você quer (por exemplo, *0.20mm Standard @AC KS1*).
2. Faça os ajustes.
3. Salve com um nome seu — por exemplo, "0.20mm Rápido" (altura 0,28 mm, preenchimento 10%) ou "0.12mm Exposição" (altura 0,12 mm, parede externa a 100 mm/s, ironing ligado).

Com o tempo, você terá três ou quatro perfis próprios que cobrem tudo o que imprime — e nunca mais precisará ajustar parâmetro por parâmetro a cada peça.

## 3.14 Sincronizando os perfis com a nuvem

Com a opção *Sync User Preset to Cloud (printer/filament/process)* ligada (nas configurações gerais), os seus perfis personalizados são sincronizados com a conta Anycubic — e aparecem no programa em qualquer computador onde você entrar com a mesma conta. É o jeito de manter os mesmos perfis no computador de casa e no do trabalho, sem copiar arquivos.

> **Atenção:** a sincronização envia os seus perfis para a nuvem da Anycubic. Se os seus perfis contiverem informações que você não quer compartilhar (nomes de clientes, por exemplo), desligue a sincronização e copie os arquivos de perfil manualmente.

## 3.15 Os tipos de mesa (plate type)

O tipo de mesa muda a temperatura da mesa e o comportamento da primeira camada. Para a Kobra S1:

- **Smooth Plate (mesa lisa):** a mesa padrão. Superfície lisa e brilhante na base da peça. PLA a 55 °C.
- **Textured PEI Plate (mesa texturizada):** a superfície texturizada gruda melhor — é a melhor escolha para PETG (que gruda demais na mesa lisa) e para peças com pouca área de contato. PLA a 55 °C.
- **Cool Plate (mesa fria):** para materiais que pedem mesa fria. PLA a 35 °C.

Trocar a mesa física sem trocar o *Plate Type* no programa é um erro comum: o programa aquece a mesa para a mesa errada, e a peça descola ou gruda demais. Confira o *Plate Type* sempre que trocar a mesa.

## 3.16 Trocando de filamento no meio da impressão

O programa permite programar uma troca de filamento numa camada exata: na prévia, clique com o botão direito na camada desejada e escolha a troca (ou use a ferramenta de pintura por camada). A impressora pausa naquela camada, você troca o rolo e ela continua. É o jeito mais simples de fazer uma peça com duas cores sem o ACE Pro — uma cor na base, outra no topo.

## 3.17 Guardando o filamento

O filamento absorve umidade do ar — e filamento úmido é a causa de metade dos defeitos do Capítulo 11. Regras básicas:

- Rolo em uso: na impressora ou no ACE Pro, com o ambiente seco. Se o ar estiver úmido, guarde o rolo num saco com sílica quando não estiver imprimindo.
- Rolo guardado: saco fechado (de preferência a vácuo) com sílica, longe do sol e do calor.
- Rolo úmido: seque antes de imprimir (Capítulo 11, problema 11.15) — não adianta ajustar parâmetro nenhum com o filamento molhado.

## 3.18 O ACE Pro em detalhe

O ACE Pro é a unidade de troca de filamento da Anycubic — e vale entender o que ela faz:

- **Até 4 rolos por unidade:** cada unidade segura 4 rolos. Com mais unidades, até 8 cores (Capítulo 10, seção 10.6).
- **Secagem:** o ACE Pro seca os rolos durante a impressão (Capítulo 10, seção 10.16) — o filamento chega seco ao bico.
- **Detecção de filamento:** o ACE Pro detecta quando o rolo acaba e troca automaticamente para o próximo rolo da mesma cor, se houver — a impressão continua sem parar.
- **Alimentação:** o ACE Pro empurra o filamento até o extrusor — a troca de cor é feita pelo ACE Pro, não pelo extrusor.

> **Dica:** o ACE Pro precisa de manutenção (Capítulo 10, seção 10.15) — tubos de PTFE, limpeza e secagem. Um ACE Pro bem cuidado troca de cor sem falhar; um ACE Pro sujo trava a impressão no meio.

## 3.19 O filamento e o bico: compatibilidade

Nem todo filamento vai em todo bico:

- **Bico de latão (padrão):** PLA, PETG, ABS, ASA, TPU, PC — os materiais comuns. Não use com materiais abrasivos.
- **Bico de aço endurecido:** PLA-CF, PETG-CF, PA6-CF, filamento com madeira — os materiais abrasivos desgastam o latão em poucas horas (Capítulo 11, seção "A manutenção do bico").
- **Bico de 0,2 mm:** só materiais lisos (PLA, PETG) — o furo pequeno entope com partículas (Capítulo 4, seção 4.19).
- **Bico de 0,6–0,8 mm:** qualquer material — o furo grande não entope fácil, e imprime rápido (Capítulo 4, seção 4.17).

> **Exemplo:** imprimir PLA-CF com bico de latão de 0,4 mm: nas primeiras horas, a peça sai bem; depois de 5 horas, o furo alargou e a peça sai com over-extrusion. O bico de aço endurecido resolve — e dura centenas de horas com o mesmo material.

## 3.20 A impressora e o firmware

O firmware é o programa que roda dentro da impressora — e ele precisa estar atualizado:

- **Atualização pelo Workbench:** a versão 2.0 trouxe a atualização de firmware da impressora e das unidades ACE pelo Workbench (Capítulo 1, seção 1.15) — sem pen drive, sem site.
- **Quando atualizar:** quando a Anycubic lançar uma versão nova com correções ou recursos — o Workbench avisa quando há atualização disponível.
- **Antes de atualizar:** não desligue a impressora durante a atualização — a interrupção pode corromper o firmware. E confira se a impressão em andamento terminou antes de atualizar.
- **Depois de atualizar:** confira se os perfis continuam os mesmos — uma atualização de firmware pode mudar o comportamento da impressora (nivelamento, temperatura, velocidade).

> **Atenção:** nunca atualize o firmware no meio de uma impressão — e nunca desligue a impressora durante a atualização. A atualização leva poucos minutos — espere terminar.

## 3.21 O perfil e a impressora nova

Quando você compra uma segunda impressora Kobra (ou troca de modelo), o perfil muda — e é bom saber o que levar:

- **Os perfis de filamento valem para qualquer impressora:** o PLA é o mesmo — o perfil de filamento que você calibrou na Kobra S1 vale na Kobra 3, com pequenos ajustes de temperatura.
- **Os perfis de processo mudam:** a área de impressão, a altura máxima e as velocidades são da impressora — o perfil de processo da Kobra S1 não vale na Kobra 3 Max, que é maior e mais rápida.
- **Os perfis de impressora são separados:** cada impressora tem o seu perfil — e o assistente de configuração (Capítulo 1, seção 1.4) adiciona a impressora nova sem apagar a antiga.
- **A sincronização ajuda:** com a sincronização ligada (Capítulo 3, seção 3.14), os perfis vão para a nuvem — e a impressora nova baixa os perfis sozinha.

> **Dica:** quando trocar de impressora, imprima o cubo de calibração (Capítulo 5, seção 5.13) com o perfil novo — e ajuste o fluxo e a temperatura. O perfil de filamento calibrado é o ponto de partida, não o ponto final.

## 3.22 O filamento e o preço: o que vale a pena

O filamento mais barato nem sempre é o mais barato — e o mais caro nem sempre é o melhor:

- **O filamento barato de marca desconhecida:** pode ter diâmetro irregular, umidade desde a fábrica e cor inconsistente — e o custo da peça falhada é maior que a economia (Capítulo 12, seção 12.11).
- **O filamento de marca conhecida:** diâmetro consistente, embalagem selada, temperatura declarada — e o preço por quilo é o que importa, não o preço do rolo (Capítulo 12, seção 12.11).
- **O filamento especial:** seda, madeira, translúcido, fibra de carbono — custa 2–3 vezes mais que o PLA comum, e vale a pena só quando o efeito importa (Capítulo 9, seção 9.11).
- **A regra:** comece com o PLA de marca conhecida, calibre com ele (Capítulo 8, seção 8.25) e só depois experimente os especiais. O filamento bom é o que imprime bem na sua impressora — e o diário (Capítulo 8, seção 8.15) diz qual é.

---

# Capítulo 4 — Qualidade: altura de camada, paredes, topo e base

A aba *Quality* controla o acabamento da peça: altura de camada, largura das linhas, costura e precisão. É a aba que mais muda a aparência — e também a que mais muda o tempo de impressão.

![A aba Quality no modo Advanced: altura de camada, largura de linha, costura e precisão](imagens/cap-04-01.png)

## 4.1 Altura de camada: o ajuste que mais aparece

A altura de camada é a espessura de cada camada que a impressora deposita. Ela decide o equilíbrio entre detalhe e tempo: camada fina = superfície lisa e detalhe; camada grossa = impressão rápida e linhas visíveis.

- **Layer height** — 0,20 mm no perfil *Standard* da Kobra S1. É o valor de referência deste guia.
- **First layer height** — 0,20 mm: a espessura da primeira camada, a que gruda na mesa.

| Altura | Para que serve | Tempo (cubo 25 mm) |
|---|---|---|
| 0,12 mm | Peças de exposição, detalhes finos, miniaturas | Quase o dobro do *Standard* |
| 0,16 mm | Bom acabamento sem demorar tanto | ~30% a mais que o *Standard* |
| 0,20 mm | O padrão — equilíbrio entre qualidade e tempo | Referência |
| 0,28 mm | Peças funcionais, protótipos rápidos | ~30% a menos que o *Standard* |

Regra prática: a altura de camada não deve passar de 75% do diâmetro do bico — com bico de 0,4 mm, o teto é 0,30 mm. Acima disso, as camadas não grudam bem umas nas outras.

> **Dica:** a primeira camada um pouco mais grossa (0,24 mm) perdoa pequenos erros de nivelamento e melhora a aderência. Se a primeira camada não gruda bem, suba a *First layer height* antes de mexer em temperatura ou em brim.

## 4.2 Largura de linha: quanto filamento cada linha deposita

A largura de linha é a largura da linha de filamento que o bico deposita. O padrão é um pouco maior que o diâmetro do bico — 0,42 mm para bico de 0,4 mm — porque a linha precisa ser levemente achatada para grudar na camada de baixo.

No perfil *0.20mm Standard @AC KS1*, os valores são:

- **Default** — 0,42 mm (vale para todos os tipos de linha que não têm valor próprio).
- **First layer** — 0,50 mm: a primeira camada mais larga gruda melhor na mesa.
- **Outer wall** — 0,42 mm: a parede externa, a superfície que você vê.
- **Inner wall** — 0,45 mm: paredes internas um pouco mais largas aceleram a impressão.
- **Top surface** — 0,42 mm: a superfície superior.
- **Sparse infill** — 0,45 mm: o preenchimento esparso.
- **Internal solid infill** — 0,42 mm: o preenchimento sólido interno.
- **Support** — 0,42 mm: os suportes.

> **Exemplo:** reduzir a largura da parede externa para 0,40 mm pode melhorar cantos e detalhes finos — mas a peça demora mais, porque são necessárias mais linhas para cobrir a mesma área. Aumentar a largura do preenchimento esparso para 0,50 mm acelera peças grandes com muito preenchimento, com pouco efeito no acabamento visível.

## 4.3 Costura (seam): onde cada camada começa e termina

Toda camada começa e termina num ponto — a costura. Ela deixa uma pequena marca na lateral da peça. O objetivo é colocá-la onde ela menos incomoda.

- **Seam position** — *Aligned* (alinhada): a costura fica sempre no mesmo lugar, formando uma linha vertical discreta na peça. É o padrão da Kobra S1 e o melhor para a maioria dos casos. As outras opções são *Nearest* (mais próxima do ponto anterior, mais rápida, marca espalhada), *Random* (aleatória, espalha a marca, mas deixa a superfície com vários pontinhos) e *Rear* (atrás da peça).
- **Staggered inner seams** — desligado: quando ligado, alterna a costura das paredes internas para evitar que a marca interna apareça na externa.
- **Seam gap** — 10%: a folga na costura, para a linha fechar sem sobrar material.
- **Scarf joint seam (beta)** — *None*: a costura em diagonal, que espalha a emenda numa área maior em vez de concentrar num ponto. Ainda é experimental — em peças que precisam de acabamento perfeito, vale testar.
- **Role base wipe speed** — ligado: a velocidade de limpeza é calculada a partir do tipo de linha.
- **Wipe speed** — 80%: a velocidade com que o bico se move enquanto limpa o excesso de filamento na costura.
- **Wipe on loops** — desligado: limpa o bico ao terminar cada volta de parede.
- **Wipe before external loop** — desligado: limpa o bico antes da parede externa.

![A seção de costura da aba Quality: posição da costura, folga e limpeza do bico](imagens/cap-09-02.png)

> **Exemplo:** a costura de um vaso impresso em modo normal aparece como uma linha vertical fina na lateral. Com *Seam position* em *Aligned*, essa linha fica reta e previsível — e você pode girar a peça na mesa para que ela caia na parte de trás, onde ninguém vê. Com *Random*, a lateral fica cheia de pontinhos — pior.

## 4.4 Precisão: os ajustes finos de dimensão

A seção *Precision* corrige pequenos erros de dimensão — peças que saem um pouco maiores ou menores que o modelo.

- **Slice gap closing radius** — 0,049 mm: fecha falhas minúsculas entre linhas ao fatiar. Quase nunca precisa mexer.
- **Resolution** — 0,012 mm: o menor detalhe que o fatiador considera. Valores menores geram G-code maior e mais lento de processar; valores maiores simplificam curvas.
- **Arc fitting** — desligado: quando ligado, converte sequências de segmentos pequenos em arcos (G2/G3), deixando o G-code menor e o movimento mais suave.
- **X-Y hole compensation** — 0 mm: aumenta (valor positivo) ou diminui (valor negativo) o tamanho dos furos no plano XY. Furos que saem sempre pequenos demais pedem um valor positivo pequeno, como 0,05 mm.
- **X-Y contour compensation** — 0 mm: aumenta ou diminui o contorno inteiro da peça no plano XY. Serve para ajustar peças que precisam encaixar com folga exata.
- **Elephant foot compensation** — 0,1 mm: corrige o "pé de elefante" — a primeira camada espremida que fica mais larga que o resto da peça. O valor encolhe a base na medida certa.

> **Dica:** compense furos e contornos com valores pequenos (0,05 mm por vez) e imprima um cubo de calibração com um furo antes de aplicar numa peça grande. Compensação demais cria folga onde não devia.

## 4.5 A regra dos três perfis de qualidade

O programa traz vários perfis de processo prontos. Os três mais usados, para bico de 0,4 mm:

- **0.12mm Fine** — detalhe máximo, tempo maior. Miniaturas, peças de exposição.
- **0.20mm Standard** — o padrão. A maioria das peças.
- **0.28mm Draft** — rápido, acabamento mais grosseiro. Protótipos e peças funcionais.

Comece sempre pelo *Standard*. Só troque de perfil quando souber o que quer ganhar — detalhe ou tempo. E anote: trocar o perfil muda a altura de camada e, com ela, o tempo e o consumo da prévia.

> **Atenção:** altura de camada fina demais (abaixo de 0,08 mm com bico de 0,4 mm) não melhora o acabamento — só aumenta o tempo e o risco de entupimento. Altura grossa demais (acima de 0,30 mm) faz as camadas não grudarem direito.

## 4.6 Altura de camada e diâmetro do bico

A altura de camada anda junto com o bico instalado:

| Bico | Altura fina | Altura padrão | Altura rápida | Teto (75% do bico) |
|---|---|---|---|---|
| 0,2 mm | 0,06 mm | 0,08 mm | 0,12 mm | 0,15 mm |
| 0,4 mm | 0,12 mm | 0,20 mm | 0,28 mm | 0,30 mm |
| 0,6 mm | 0,16 mm | 0,24 mm | 0,36 mm | 0,45 mm |
| 0,8 mm | 0,20 mm | 0,32 mm | 0,48 mm | 0,60 mm |

Bico fino (0,2 mm) é para miniaturas e detalhes; bico grosso (0,6–0,8 mm) é para peças grandes e rápidas. Trocar o bico sem trocar o perfil é o erro que faz todos os cálculos saírem errados — confira o diâmetro no perfil da impressora sempre que trocar o bico físico.

## 4.7 A ordem das paredes

Dentro de cada camada, o programa imprime as paredes numa ordem: externa e internas. A ordem padrão imprime a parede externa por último, depois de as internas já estarem no lugar — o que sustenta a externa e deixa a superfície mais limpa. Em peças com detalhes muito finos, inverter a ordem (externa primeiro) pode melhorar a precisão do contorno, mas a parede externa fica sem apoio e pode deformar. Deixe a ordem padrão, salvo em casos específicos.

## 4.8 O topo em camadas: como o fatiador fecha a peça

O topo não é uma camada só: são 5 camadas sólidas (no padrão) que vão fechando o preenchimento aos poucos. Cada camada de topo cobre um pouco mais do vão — por isso, topo com falhas é quase sempre falta de camadas de topo, não falta de preenchimento. Se o topo afundar no meio, suba as camadas de topo para 6–7 antes de subir o preenchimento.

> **Exemplo:** um cubo de 25 mm com 15% de preenchimento *Grid* tem vãos de cerca de 5 mm entre as linhas do preenchimento. Cinco camadas de topo a 0,20 mm fecham esses vãos sem afundar. Com 5% de preenchimento, os vãos passam de 10 mm — e as mesmas 5 camadas de topo afundam no meio. A conta é simples: quanto mais esparso o preenchimento, mais camadas de topo você precisa.

## 4.9 Paredes finas: quando o modelo é mais fino que o bico

Se uma parte do modelo é mais fina que a largura de linha (0,42 mm), o fatiador pode ignorá-la — a parede some da impressão. A detecção de paredes finas (*detect thin walls*) faz o programa imprimir essas partes com uma linha só, mesmo que ela seja mais estreita que o padrão.

Ligue a detecção de paredes finas em modelos com detalhes delicados — letras pequenas, relevos finos, paredes de 0,3 mm. O preço é um pouco mais de tempo e G-code maior. Se a peça tiver muitas paredes finas e o programa demorar para fatiar, desligue-a nas peças que não precisam.

## 4.10 A primeira camada em detalhe

A primeira camada merece uma seção própria — ela decide se a impressão acontece.

**O que uma boa primeira camada parece:** linhas levemente achatadas, unidas umas às outras, sem falhas e sem ondulação. Se você passar o dedo (com a mesa fria), a superfície é lisa, sem relevo entre as linhas.

**Os três ajustes da primeira camada:**

1. **Altura (0,20 mm):** mais grossa perdoa erros de nivelamento; mais fina gruda melhor em mesas muito planas.
2. **Largura de linha (0,50 mm):** mais larga gruda melhor — é o valor padrão da Kobra S1 por um motivo.
3. **Velocidade (50 mm/s):** mais devagar gruda melhor. Abaixo de 30 mm/s, o ganho é mínimo e o tempo aumenta.

**O teste da primeira camada:** antes de uma impressão longa, imprima só a primeira camada de um quadrado de 100 × 100 mm e observe. Se sair perfeita, a impressão inteira tem tudo para dar certo. Se sair ruim, pare ali — o Capítulo 11, problema 11.7, lista as causas em ordem.

> **Exemplo:** a primeira camada sai com as linhas separadas, como macarrão solto. As causas, em ordem: bico longe demais da mesa (nivelamento), mesa suja, mesa fria, primeira camada rápida demais. Confira nessa ordem — na maioria das vezes, é o nivelamento.

## 4.11 Camadas e o efeito escada (stair-stepping)

Curvas e superfícies inclinadas mostram "degraus" — cada camada é um degrau. O degrau é mais visível com camada grossa e menos visível com camada fina. É por isso que miniaturas e peças orgânicas pedem 0,12 mm: os degraus somem. E é por isso que a altura de camada variável (Capítulo 2, seção 2.18) é tão útil: camada fina nas curvas, grossa nas retas.

Não existe altura de camada que elimine o degrau por completo — ele é inerente à impressão por camadas. O que existe é escolher a altura certa para a peça: 0,12 mm onde o degrau aparece, 0,28 mm onde não aparece.

## 4.12 O teste de qualidade: três cubos, três alturas

Imprima o cubo de 25 mm do projeto de demonstração em três alturas de camada e compare:

1. **0,28 mm (rápido):** ~15 minutos. As linhas de camada são visíveis de longe; os cantos ficam levemente arredondados. Bom para protótipos.
2. **0,20 mm (padrão):** ~24 minutos. As linhas são visíveis de perto, mas a peça parece bem acabada. É o equilíbrio.
3. **0,12 mm (detalhe):** ~40 minutos. As linhas quase somem; os cantos ficam retos e os detalhes, nítidos. Bom para exposição.

Guarde os três cubos lado a lado. Quando for imprimir uma peça nova, olhe para eles e pergunte: "esta peça precisa do acabamento do cubo de 0,12 mm, ou o de 0,28 mm basta?" — a resposta economiza horas ao longo do mês.

## 4.13 A largura de linha e o bico: a tabela completa

A largura de linha padrão é um pouco maior que o bico — mas cada tipo de linha tem o seu motivo:

| Linha | Bico 0,4 mm | Por quê |
|---|---|---|
| Padrão | 0,42 mm | Levemente achatada para grudar na camada de baixo |
| Primeira camada | 0,50 mm | Mais larga para grudar na mesa |
| Parede externa | 0,42 mm | A superfície visível — precisa de precisão |
| Parede interna | 0,45 mm | Mais larga acelera e reforça sem aparecer |
| Topo | 0,42 mm | Precisa fechar bem o preenchimento |
| Preenchimento | 0,45 mm | Mais larga cobre mais área por passada |
| Suporte | 0,42 mm | Firme o bastante para sustentar, fino o bastante para remover |

Se você trocar o bico para 0,6 mm, multiplique tudo por 1,5 (padrão 0,63 mm, primeira camada 0,75 mm). Se trocar para 0,2 mm, divida por 2 (padrão 0,21 mm). O perfil da impressora faz essa conta quando você muda o diâmetro do bico — mas confira os valores depois da troca.

## 4.14 O perfil Standard em detalhe: todos os valores

O perfil *0.20mm Standard @AC KS1* (Kobra S1, bico de 0,4 mm, PLA Anycubic) em uma tabela só — para consulta rápida e para comparar com os seus ajustes.

| Parâmetro | Valor |
|---|---|
| Layer height | 0,20 mm |
| First layer height | 0,20 mm |
| Line width — Default | 0,42 mm |
| Line width — First layer | 0,50 mm |
| Line width — Outer wall | 0,42 mm |
| Line width — Inner wall | 0,45 mm |
| Line width — Top surface | 0,42 mm |
| Line width — Sparse infill | 0,45 mm |
| Line width — Internal solid infill | 0,42 mm |
| Line width — Support | 0,42 mm |
| Seam position | Aligned |
| Seam gap | 10% |
| Scarf joint seam | None |
| Wipe speed | 80% |
| Slice gap closing radius | 0,049 mm |
| Resolution | 0,012 mm |
| X-Y hole compensation | 0 mm |
| X-Y contour compensation | 0 mm |
| Elephant foot compensation | 0,1 mm |
| Wall loops | 2 |
| Top shell layers | 5 (1 mm) |
| Bottom shell layers | 3 |
| Sparse infill density | 15% Grid |
| Support | Off (Tree auto, 30°) |
| First layer speed | 50 mm/s |
| Outer wall speed | 200 mm/s |
| Inner wall speed | 300 mm/s |
| Sparse infill speed | 270 mm/s |
| Travel speed | 300 mm/s |
| Acceleration (normal) | 10000 mm/s² |
| Skirt loops | 0 |
| Brim type | Auto (5 mm) |
| Print sequence | By layer |
| Nozzle — First layer / Other layers | 220 °C / 210 °C |
| Bed — Smooth / Textured PEI | 55 °C / 55 °C |
| Bed — Cool Plate | 35 °C |
| Flow ratio | 0,98 |
| Pressure advance | 0,035 |
| Max volumetric speed | 16 mm³/s |
| Retraction length | 0,8 mm |
| Retraction speed | 40 mm/s |
| Z-hop height | 0,4 mm |

Guarde esta tabela. Quando um ajuste piorar a peça, volte aqui e confira o que mudou — o perfil oficial é a referência de "certo".

## 4.15 A altura de camada e o tempo: a tabela completa

O tempo de impressão é quase proporcional ao número de camadas — e o número de camadas é a altura da peça dividida pela altura de camada. Para uma peça de 50 mm de altura:

| Altura de camada | Camadas | Tempo relativo |
|---|---|---|
| 0,12 mm | 417 | ~2,0× o padrão |
| 0,16 mm | 313 | ~1,4× o padrão |
| 0,20 mm | 250 | 1,0× (referência) |
| 0,24 mm | 208 | ~0,85× o padrão |
| 0,28 mm | 179 | ~0,7× o padrão |

A conta é simples: dobrar a altura de camada quase divide o tempo pela metade — mas o acabamento piora na mesma proporção. Use a tabela para decidir antes de imprimir: uma peça de 100 mm a 0,12 mm leva o dobro do tempo que a 0,20 mm — e você precisa saber se o acabamento vale o dobro do tempo.

> **Dica:** o tempo estimado da prévia já faz essa conta para você — mude a altura de camada, fatie de novo e leia o tempo. Não precisa calcular na mão.

## 4.16 A primeira camada em detalhe: o teste do quadrado

O teste mais simples para a primeira camada é o quadrado de 100 × 100 × 0,2 mm (uma camada só):

1. Fatie o quadrado com altura de camada 0,20 mm e 1 camada de topo (o quadrado é só a primeira camada).
2. Imprima e retire o quadrado da mesa.
3. **O quadrado deve sair inteiro**, sem descolar em pedaços, e a superfície deve estar lisa, sem falhas nem bolhas.
4. Se o quadrado descolar em pedaços, a mesa está suja ou a temperatura da mesa está baixa (Capítulo 11, problema 11.1).
5. Se a superfície tiver falhas (linhas separadas), o fluxo da primeira camada está baixo — suba a *First layer* line width para 0,55 mm ou o fluxo para 1,02.
6. Se a superfície tiver bolhas (excesso de material), o fluxo está alto — desça a *First layer* line width para 0,45 mm.

O quadrado de uma camada é o teste de primeira camada mais barato que existe — e o mais direto: ele mostra exatamente o que a primeira camada faz, sem o resto da peça para mascarar.

## 4.17 A largura de linha e o bico: a tabela completa

A largura de linha padrão é 0,42 mm no bico de 0,4 mm — mas ela muda com o bico e com o uso:

| Bico | Largura de linha padrão | Altura de camada máxima | Uso típico |
|---|---|---|---|
| 0,2 mm | 0,22 mm | 0,12 mm | Miniaturas, detalhes finos |
| 0,4 mm | 0,42 mm | 0,28 mm | Uso geral (o padrão) |
| 0,6 mm | 0,62 mm | 0,42 mm | Peças grandes, rápidas |
| 0,8 mm | 0,82 mm | 0,56 mm | Peças muito grandes, vasos |

A regra: a largura de linha fica entre 1,0× e 1,2× o diâmetro do bico, e a altura de camada máxima é 75% do diâmetro do bico. Um bico de 0,6 mm imprime uma peça grande em quase metade do tempo do bico de 0,4 mm — mas com metade da resolução. Trocar o bico é a forma mais rápida de mudar a velocidade da impressão — mais rápida que qualquer ajuste de perfil.

> **Dica:** o assistente de configuração (Capítulo 1, seção 1.4) pergunta quais bicos você tem — marque todos. O programa só mostra os perfis dos bicos que você marcou.

## 4.18 O que é o G-code

O G-code é o arquivo que o fatiador gera — uma lista de comandos que a impressora executa, linha por linha. Cada linha é um comando simples:

- `G1 X10 Y20 E0.5` — move o bico para X=10, Y=20, extrudando 0,5 mm de filamento.
- `M104 S210` — aquece o bico a 210 °C.
- `M140 S55` — aquece a mesa a 55 °C.
- `G28` — faz o home (leva os eixos para a origem).

Você não precisa escrever G-code — o fatiador escreve por você. Mas saber ler o G-code ajuda a entender o que a impressora faz:

- **Na prévia:** o painel de G-code (Capítulo 2, seção 2.19) mostra as linhas do arquivo — clique numa linha e veja onde ela está na peça.
- **No problema:** se a impressora fizer algo estranho, o G-code mostra se o problema está no fatiamento (o comando está errado no arquivo) ou na máquina (o comando está certo, mas a impressora não executou).
- **No perfil:** o *Start G-code* e o *End G-code* (Apêndice A, seção *Machine*) são os comandos que rodam no início e no fim de cada impressão — aquecimento, nivelamento, purga inicial, apresentação da peça.

> **Dica:** nunca edite o G-code gerado à mão, a não ser que você saiba o que está fazendo — um comando errado pode mandar o bico contra a mesa. Se precisar mudar algo, mude o parâmetro no fatiador e fatie de novo.

## 4.19 A altura de camada e o bico de 0,2 mm

O bico de 0,2 mm é o bico dos detalhes — miniaturas, letras pequenas, peças com paredes finas. O que muda:

- **Altura de camada máxima:** 0,12 mm (75% de 0,2 mm, Capítulo 4, seção 4.17) — e o ideal é 0,08–0,10 mm.
- **Largura de linha:** 0,22 mm — as paredes ficam mais finas e os detalhes mais nítidos.
- **Tempo:** o bico de 0,2 mm imprime mais devagar — a mesma peça leva 2–3 vezes mais tempo que com o bico de 0,4 mm.
- **Entupimento:** o furo pequeno entope mais fácil — use filamento de boa qualidade, seco, e evite materiais com partículas (madeira, fibra de carbono) no bico de 0,2 mm.

> **Exemplo:** uma miniatura de 30 mm de altura: com o bico de 0,4 mm e camada de 0,12 mm, os detalhes saem borrados; com o bico de 0,2 mm e camada de 0,08 mm, os detalhes saem nítidos. O custo é o tempo — e numa miniatura, o tempo é curto mesmo assim.

## 4.20 A primeira camada e o Z-offset

O Z-offset é a distância entre o bico e a mesa na primeira camada — e é o ajuste mais importante da impressora:

- **Z-offset certo:** a primeira camada sai lisa, com as linhas grudadas umas nas outras, sem falhas nem excesso.
- **Z-offset alto (bico longe da mesa):** as linhas não grudam umas nas outras — a primeira camada sai com falhas e descola (Capítulo 11, problema 11.1).
- **Z-offset baixo (bico perto demais da mesa):** o filamento é esmagado — a primeira camada sai com excesso, o bico raspa a mesa e a peça fica com elephant foot (Capítulo 4, seção 4.4).

A Kobra S1 tem nivelamento automático — o Z-offset é ajustado automaticamente. Mas se a primeira camada sair sempre ruim, confira o Z-offset nas configurações da impressora: um ajuste de 0,05 mm para cima ou para baixo resolve a maioria dos casos. E faça o teste do quadrado (Capítulo 4, seção 4.16) depois de cada ajuste.

## 4.21 A largura de linha e o detalhe

A largura de linha decide o detalhe mínimo que a peça pode ter:

- **Largura menor (0,30–0,38 mm):** mais linhas por camada, mais tempo, mas detalhes mais nítidos. Textos pequenos, logotipos em relevo e paredes finas saem melhor. O risco é a fragilidade: linhas muito finas têm menos contato entre si, e a peça pode ficar mais fraca. Abaixo de 0,30 mm no bico de 0,4 mm, a extrusão fica instável.
- **Largura maior (0,45–0,50 mm):** menos linhas por camada, menos tempo, mas detalhes piores. Peças grandes e simples saem mais rápido — e mais fortes, porque as linhas têm mais contato entre si.
- **A regra:** a largura de linha padrão (0,42 mm) é o equilíbrio — use-a, e mude só quando o detalhe ou o tempo pedir.

> **Exemplo:** uma plaquinha com texto de 3 mm de altura: com largura de linha 0,42 mm, as letras saem borradas; com 0,32 mm, as letras saem nítidas. O custo é o tempo — e numa plaquinha, o tempo é curto mesmo assim.

## 4.22 A altura de camada adaptativa em detalhe

A altura de camada adaptativa (Capítulo 2, seção 2.18) é o recurso mais inteligente do fatiador — e o menos usado. Como ela funciona:

- **Nas curvas suaves:** a camada fica fina (0,08–0,12 mm) — a curva sai lisa, sem degraus.
- **Nas partes retas:** a camada fica grossa (0,24–0,28 mm) — a impressão vai rápido, sem perder qualidade.
- **O resultado:** a peça sai com o acabamento de 0,12 mm e o tempo de 0,20 mm — o melhor dos dois mundos.

Quando usar:

- **Miniaturas e peças orgânicas:** a altura adaptativa faz a maior diferença — as curvas saem lisas e o tempo não explode.
- **Peças técnicas e retas:** a altura adaptativa não faz diferença — as partes são retas e a camada grossa já é suficiente.
- **Peças com texto:** o texto sai mais nítido com a camada fina nas letras — e a altura adaptativa faz isso automaticamente.

> **Exemplo:** uma miniatura de 50 mm de altura: com camada fixa de 0,12 mm, 417 camadas e 2 horas; com camada adaptativa (0,08–0,28 mm), 280 camadas e 1 hora e 20 minutos — e o acabamento das curvas é o mesmo. A altura adaptativa economiza 40 minutos sem perder qualidade.

## 4.23 A qualidade e o tempo: o resumo

Este capítulo inteiro cabe numa tabela:

| O que você quer | Altura de camada | Paredes | Preenchimento | Velocidade da parede externa |
|---|---|---|---|---|
| Protótipo rápido | 0,28 mm | 2 | 10% | 200 mm/s |
| Peça funcional | 0,20 mm | 3 | 20–30% | 200 mm/s |
| Peça com encaixes | 0,20 mm | 3 | 20% | 120–150 mm/s |
| Peça de exposição | 0,12 mm | 3–4 | 15% | 100 mm/s |
| Miniatura | 0,12 mm | 3 | 10% | 80–100 mm/s |
| Peça grande e simples | 0,28 mm | 2 | 10–15% | 200 mm/s |

Guarde esta tabela junto com a tabela do perfil Standard (Capítulo 4, seção 4.14). Quando for imprimir, escolha a linha da tabela — e não ajuste parâmetro por parâmetro. O perfil certo é o que já existe.

---

# Capítulo 5 — Resistência: preenchimento, paredes e orientação da peça

A aba *Strength* controla o quanto a peça aguenta: quantas paredes, quantas camadas sólidas no topo e na base, e quanto preenchimento por dentro.

![A aba Strength: paredes, topo e base, e o preenchimento esparso](imagens/cap-05-01.png)

## 5.1 Paredes (wall loops): o primeiro reforço

- **Wall loops** — 2: o número de voltas de parede (o perímetro) da peça. É o ajuste de resistência que mais vale a pena.

Mais paredes = peça mais forte e laterais mais lisas; menos paredes = menos tempo e menos filamento. Para a maioria das peças, 2 paredes bastam. Para peças funcionais que vão sofrer esforço — suportes, ganchos, peças de encaixe — use 3 ou 4 paredes.

> **Exemplo:** um suporte de celular com 2 paredes quebra com facilidade na base; com 3 paredes, fica bem mais rígido com poucos gramas a mais de filamento. Antes de aumentar o preenchimento, aumente as paredes — elas valem mais.

## 5.2 Topo e base: as camadas sólidas

O topo e a base são as "tampas" da peça: camadas sólidas que fecham o preenchimento por cima e por baixo.

- **Top shell layers** — 5 camadas (cerca de 1 mm com camada de 0,20 mm): o número de camadas sólidas no topo.
- **Top shell thickness** — 1 mm: a espessura total do topo.
- **Top surface density** — 100%: a densidade da superfície superior.
- **Top surface pattern** — *Monotonic line*: o padrão das linhas do topo, que deixa a superfície uniforme.
- **Bottom shell layers** — 3 camadas: o número de camadas sólidas na base.
- **Bottom shell thickness** — 0 mm: a espessura total da base (quando é 0, vale o número de camadas).
- **Bottom surface density** — 100%: a densidade da superfície inferior.
- **Bottom surface pattern** — *Monotonic*: o padrão das linhas da base.

Se o topo da peça sai com falhas — dá para ver o preenchimento por baixo, ou a superfície afunda no meio — aumente as camadas de topo para 6 ou 7. Se a base sai fraca, aumente as camadas de base para 4 ou 5.

> **Dica:** topo com falhas é quase sempre falta de camadas sólidas, não falta de preenchimento. Antes de subir o preenchimento de 15% para 30%, suba o topo de 5 para 7 camadas — custa menos filamento e resolve mais.

## 5.3 Preenchimento esparso: o miolo da peça

- **Sparse infill density** — 15%: a densidade do preenchimento interno. É o miolo da peça — ele sustenta o topo e dá rigidez, mas não aparece.
- **Fill Multiline** — 1: o número de linhas por passada do preenchimento.
- **Sparse infill pattern** — *Grid*: o padrão do preenchimento. O *Grid* (grade) é rápido e resistente em todas as direções.
- **Internal solid infill pattern** — *Rectilinear*: o padrão do preenchimento sólido interno.

| Densidade | Para que serve |
|---|---|
| 5–10% | Peças decorativas, leves, sem esforço |
| 15% | O padrão — a maioria das peças |
| 20–30% | Peças funcionais com esforço moderado |
| 40–60% | Peças que vão sofrer esforço de verdade |
| 100% | Peças maciças (quase nunca vale a pena — use mais paredes) |

Outros padrões de preenchimento:

- **Grid** — grade cruzada, rápida e equilibrada. O padrão.
- **Triangles** — triângulos, mais rígido lateralmente.
- **Cubic** — cubos 3D, bom em todas as direções, um pouco mais lento.
- **Gyroid** — ondas contínuas, resistente e flexível, ótimo para peças que precisam absorver impacto. Demora mais.
- **Honeycomb** — colmeia, muito resistente, mas lento.
- **Lightning** — só o necessário para sustentar o topo. O mais econômico de filamento, mas a peça fica oca por dentro — não use em peças funcionais.

> **Exemplo:** um vaso decorativo com 5% de preenchimento *Lightning* usa quase metade do filamento do mesmo vaso com 15% *Grid* — e, como ninguém vai apoiar peso nele, a resistência menor não importa. Já um suporte de prateleira pede 30% *Grid* ou *Cubic*, com 3 paredes.

## 5.4 Orientação: a resistência está na direção das camadas

A peça impressa é mais fraca entre as camadas do que ao longo delas — ela quebra mais fácil "separando" as camadas do que "rasgando" uma camada. Por isso, a orientação da peça na mesa importa tanto quanto os parâmetros:

- **Peças que sofrem tração ou flexão:** gire a peça para que o esforço caia ao longo das camadas, não entre elas. Um gancho impresso em pé quebra na base; deitado, aguenta muito mais.
- **Peças altas e estreitas:** deite, se couber na mesa — além de mais forte, imprime mais rápido (menos camadas).
- **Furos e encaixes:** furos horizontais (no plano da mesa) saem mais redondos; furos verticais pedem suporte dentro.

> **Atenção:** não adianta aumentar o preenchimento para 100% se a peça vai quebrar entre as camadas. Primeiro oriente a peça do jeito certo; depois ajuste paredes e preenchimento.

## 5.5 Só uma parede no topo e na primeira camada

Dois ajustes finos da aba *Quality* que afetam a resistência e o acabamento:

- **Only one wall on top surfaces** — ligado na Kobra S1: o topo usa uma só parede, o que deixa a superfície superior mais limpa. (Na Kobra 4, este ajuste vem desligado por padrão.)
- **Only one wall on first layer** — desligado: quando ligado, a primeira camada também usa uma só parede — útil em peças com detalhes muito pequenos na base.

## 5.6 Quanto de resistência você precisa?

Um roteiro rápido para decidir:

1. **Peça decorativa** (vaso, miniatura, enfeite): 2 paredes, 15% de preenchimento, 5 camadas de topo. Pronto.
2. **Peça funcional leve** (suporte de celular, organizador): 3 paredes, 20% de preenchimento, 5 camadas de topo.
3. **Peça funcional com esforço** (gancho, suporte de prateleira, peça de encaixe): 4 paredes, 30–40% de preenchimento *Grid* ou *Cubic*, 6 camadas de topo. E oriente a peça para o esforço cair ao longo das camadas.
4. **Peça que vai levar impacto** (protetor, peça de drone): 3–4 paredes, 20% de preenchimento *Gyroid*.

Se a peça quebrou, pergunte primeiro *onde* ela quebrou: na parede, entre as camadas ou no preenchimento. A resposta diz o que aumentar — parede, orientação ou preenchimento, nessa ordem.

## 5.7 Preenchimento combinado: menos tempo, mesma resistência

Em peças altas, o preenchimento das camadas inferiores não precisa ser tão denso quanto o das superiores — as camadas de baixo só sustentam o topo nas últimas camadas. O preenchimento combinado (*infill combination*) imprime o preenchimento a cada duas ou três camadas nas partes baixas da peça, e a cada camada perto do topo. O resultado: menos tempo e menos filamento, com a mesma resistência onde importa. Use-o em peças altas e volumosas.

## 5.8 O padrão do topo e da base

O padrão das linhas do topo e da base muda a aparência da superfície:

- **Monotonic line / Monotonic:** linhas paralelas, uniformes — a superfície mais lisa. É o padrão da Kobra S1.
- **Rectilinear:** linhas retas que alternam de direção a cada camada.
- **Concentric:** círculos concêntricos — bom para peças redondas, porque acompanha o formato.
- **Hilbert curve:** uma curva contínua que preenche a área — a superfície mais uniforme, mas mais lenta.

Para peças de exposição, *Monotonic line* no topo e *Concentric* em peças redondas dão o melhor acabamento. Para peças funcionais, o padrão não importa — deixe o padrão.

## 5.9 Encaixes e folgas: projetando para imprimir

Peças que encaixam (tampa e caixa, pino e furo) precisam de folga no modelo — a impressão 3D não tem a precisão de uma usinagem:

- **Encaixe justo (pino no furo):** folga de 0,2 mm de cada lado.
- **Encaixe deslizante (tampa que abre e fecha):** folga de 0,3–0,4 mm de cada lado.
- **Rosca impressa:** folga de 0,3 mm e altura de camada de 0,12–0,16 mm — roscas pedem camada fina.

E lembre-se da compensação de furo e contorno (Capítulo 4, seção 4.4): se os furos saem sempre 0,1 mm menores, compense 0,1 mm no *X-Y hole compensation* em vez de redesenhar todos os modelos.

> **Exemplo:** uma caixa com tampa: desenhe a caixa com 50,0 mm de largura interna e a tampa com 49,6 mm — 0,2 mm de folga de cada lado. Imprima as duas em PLA, com 3 paredes e 20% de preenchimento. Se a tampa entrar apertada, lixe levemente as bordas; se entrar folgada, aumente a tampa em 0,1 mm no próximo teste.

## 5.10 Peças que vão para fora: sol, calor e água

O material decide se a peça sobrevive fora de casa:

- **PLA:** não use no sol nem no calor — amolece a 55 °C. Dentro do carro no verão, uma peça de PLA deforma.
- **PETG:** aguenta sol e chuva, e temperaturas até ~80 °C. É o material padrão para peças externas.
- **ASA:** o melhor para fora de casa — resiste ao sol (UV), à chuva e ao calor até ~100 °C. Pede impressora fechada e mesa a 90–110 °C.
- **ABS:** parecido com o ASA, mas amarela com o sol ao longo do tempo.

Se a peça vai ficar no sol, use ASA ou PETG — nunca PLA. E pinte ou envernize a peça: a camada de tinta protege do UV e da água.

## 5.11 Peças à prova d'água (watertight)

Uma peça impressa normalmente não segura água: as microfalhas entre as camadas deixam vazar. Para fazer um vaso ou um recipiente que segure água:

1. Use 3–4 paredes e 5–6 camadas de topo e de base.
2. Suba o fluxo levemente (0,99–1,00) para fechar as microfalhas — calibre antes (Capítulo 8, seção 8.4).
3. Use altura de camada de 0,20 mm ou menos — camadas grossas deixam mais falhas.
4. Se ainda vazar, passe uma demão de resina epóxi ou verniz por dentro — é o que veda de verdade.

> **Atenção:** PLA segura água fria por um tempo, mas absorve umidade com o tempo e deforma. Para recipientes de uso contínuo, use PETG — e vede por dentro com resina.

## 5.12 O peso da peça: a conta antes de imprimir

O peso estimado aparece na prévia — e dá para calcular antes de fatiar:

**peso (g) = volume da peça (cm³) × densidade do material (g/cm³) × (fração sólida)**

A fração sólida depende das paredes e do preenchimento: uma peça com 2 paredes e 15% de preenchimento tem cerca de 25–35% do volume sólido. Um cubo de 25 mm (15,6 cm³) em PLA (1,24 g/cm³) com 30% sólido pesa cerca de 15,6 × 1,24 × 0,30 ≈ 5,8 g — e o projeto de demonstração deste guia, com três peças, dá 14,02 g, na mesma ordem de grandeza.

Use o peso para estimar o custo (Capítulo 12) e para saber se a peça aguenta o uso: peças leves demais para o tamanho são ocas demais — suba as paredes ou o preenchimento.

## 5.13 Peças que precisam ser exatas: o cubo de calibração

Antes de imprimir uma peça funcional com medidas críticas, imprima um cubo de calibração de 20 mm com o perfil que você vai usar:

1. Botão direito na mesa → *Add Handy models → XYZ Cube* (ou importe um cubo de 20 mm).
2. Imprima com o perfil final (material, altura, paredes, preenchimento).
3. Meça os três lados com paquímetro. O certo é 20,0 mm (±0,1 mm) nos três.
4. Se um lado sair sistematicamente maior ou menor, ajuste o fluxo (Capítulo 8) e a compensação de contorno (Capítulo 4) — nessa ordem.
5. Só então imprima a peça final.

O cubo de calibração custa minutos e alguns gramas — e salva horas de retrabalho em peças que precisam encaixar.

## 5.14 Peças para crianças: segurança em primeiro lugar

Peças impressas para crianças pedem cuidados extras:

- **Material:** use PLA ou PETG — evite ABS (fumegante e frágil em peças finas) e filamentos com partículas (madeira, metal, glow).
- **Resistência:** peças que vão ser mordidas, jogadas ou pisadas pedem 3–4 paredes e 30% de preenchimento — uma peça oca quebra e forma pontas.
- **Tamanho:** peças pequenas demais são risco de engasgo. Siga as normas de brinquedos do seu país para o tamanho mínimo das peças.
- **Acabamento:** lixe todas as bordas e pontas. Uma peça impressa tem bordas vivas — lixa 220 nas arestas resolve.
- **Tinta:** se for pintar, use tinta atóxica própria para brinquedos.

## 5.15 Peças para alimentos: o que você precisa saber

A impressão 3D caseira **não é segura para contato prolongado com alimentos** sem cuidados especiais:

- As microfalhas entre as camadas acumulam bactérias e não dá para higienizar por completo.
- A maioria dos filamentos não é certificada para contato com alimentos — e os pigmentos e aditivos variam por marca.
- O bico de latão contém chumbo em pequenas quantidades.

Se você for imprimir algo para alimentos (um cortador de biscoito, um suporte de talheres), siga estas regras: use PETG de marca que declare contato com alimentos, imprima com bico de aço inoxidável novo, use a peça como molde ou com contato breve (cortador de biscoito usado e lavado na hora), e nunca use para armazenar alimentos ou líquidos por horas. Para uso contínuo, compre a peça pronta em material certificado.

## 5.16 Peças para o carro: calor é o inimigo

O interior de um carro no sol passa de 70 °C — e o PLA amolece a 55 °C. Para peças de carro:

- **Nunca use PLA** dentro do carro — ele deforma no primeiro dia de sol.
- **Use PETG** para peças que ficam no painel ou no porta-copos (aguenta até ~80 °C).
- **Use ASA ou ABS** para peças no motor ou perto de fontes de calor (aguenta ~100 °C).
- **Paredes e preenchimento:** 3–4 paredes e 30% de preenchimento — as peças do carro vibram e sofrem esforço.
- **Fixação:** prefira parafusos a cola — a vibração do carro solta colas com o tempo.

> **Exemplo:** um suporte de celular para o painel: imprima em ASA, com 4 paredes e 30% de preenchimento, e fixe com parafusos ou com fita dupla face automotiva. Em PLA, o mesmo suporte amolece e o celular cai no primeiro dia de sol forte.

## 5.17 A resistência à água e à umidade

Peças impressas absorvem umidade com o tempo — e a umidade muda as propriedades:

- **PLA:** absorve pouca umidade, mas deforma com água quente (acima de 55 °C). Não use para peças que ficam na água quente.
- **PETG:** absorve pouca umidade e aguenta água fria e morna — é o melhor material para peças que molham (suportes de banheiro, vasos de plantas).
- **ABS/ASA:** absorvem pouca umidade e aguentam água quente — mas empenam se a peça for grande e fina.
- **Nylon (PA):** absorve muita umidade — uma peça de nylon molhada fica flexível e perde resistência. Seque antes de usar e guarde seco.

Para peças que ficam na água (vasos de plantas, suportes de chuveiro), use PETG com 3–4 paredes e vede por dentro com resina epóxi (Capítulo 5, seção 5.11). E lembre-se: nenhuma peça impressa em casa é segura para armazenar água potável por longos períodos (Capítulo 5, seção 5.15).

## 5.18 Projetando para impressão 3D: as regras de ouro

Se você modela as suas próprias peças, estas regras evitam a maioria dos problemas:

1. **Espessura mínima de parede:** 0,8 mm (2 linhas de 0,4 mm) — paredes mais finas que isso quebram ou não imprimem.
2. **Evite balanços acima de 45°:** desenhe chanfros de 45° em vez de superfícies horizontais — a peça imprime sem suporte.
3. **Furos verticais:** furos impressos na vertical saem mais precisos que furos na horizontal (que precisam de suporte dentro).
4. **Cantos vivos:** cantos de 90° concentram tensão e quebram — arredonde os cantos (fillet) com raio de 1–2 mm.
5. **Base larga:** peças altas e estreitas tombam durante a impressão — desenhe a base mais larga que o topo, ou use brim.
6. **Tolerâncias:** deixe 0,2 mm de folga em encaixes apertados e 0,3–0,4 mm em encaixes deslizantes (Capítulo 5, seção 5.9).
7. **Orientação:** desenhe pensando na orientação de impressão — a peça é mais forte ao longo das camadas, não entre elas (Capítulo 5, seção 5.8).

> **Exemplo:** um gancho de parede desenhado com chanfro de 45° no lugar do balanço horizontal imprime sem suporte, em metade do tempo, e fica mais forte — porque o chanfro é impresso camada por camada, sem material no ar. O desenho certo vale mais que qualquer ajuste de perfil.

## 5.19 A peça e o centro de gravidade

Peças altas e estreitas tombam durante a impressão — o bico empurra a peça a cada camada, e a vibração acumula. O que decide se a peça tomba:

- **A base:** quanto maior a área da base, mais firme a peça. Peças altas e estreitas pedem brim (Capítulo 5, seção 5.6) ou uma base mais larga no modelo (Capítulo 5, seção 5.18).
- **A altura:** acima de 100 mm de altura com base estreita, o risco de tombar cresce muito. Considere imprimir a peça deitada (Capítulo 5, seção 5.8) ou cortá-la em duas partes (Capítulo 2, seção 2.10).
- **A velocidade:** velocidades altas vibram mais. Em peças altas e estreitas, baixe a velocidade da parede externa e o deslocamento (Capítulo 7, seção 7.13).

> **Exemplo:** uma torre de 150 mm de altura e 20 mm de base: imprima com brim de 8 mm, parede externa a 150 mm/s e deslocamento a 200 mm/s — e acompanhe as primeiras camadas. Se a torre balançar visivelmente, pare e imprima deitada.

## 5.20 A peça e o acabamento interno

O interior da peça não aparece — mas ele decide se a peça funciona:

- **Furos internos:** furos para parafusos e eixos precisam de paredes suficientes ao redor — 3–4 paredes ao redor do furo, para o parafuso não rasgar o plástico.
- **Cavidades:** cavidades fechadas dentro da peça prendem ar quente e podem deformar — se a peça tiver uma cavidade grande, considere deixá-la aberta ou furar um respiro.
- **Roscas impressas:** roscas impressas em 3D funcionam para ajustes leves (tampas, porcas de aperto manual), mas não para esforço — a rosca impressa é mais fraca que a rosca metálica. Para esforço, use insertos metálicos (porcas aquecidas e pressionadas no furo).

> **Exemplo:** uma caixa com tampa rosqueada: imprima a rosca com altura de camada 0,12 mm e 4 paredes — a rosca sai mais precisa. E teste o encaixe com a tolerância certa (Capítulo 5, seção 5.9) antes de imprimir a peça final.

## 5.21 A peça e a luz do sol

O sol degrada o plástico impresso — e a degradação depende do material:

- **PLA:** o sol amolece e deforma o PLA (55 °C, Capítulo 5, seção 5.16) e os raios UV quebram as cadeias do plástico com o tempo. Peças de PLA no sol duram meses, não anos.
- **PETG:** aguenta melhor o sol que o PLA — mas também degrada com UV ao longo de meses.
- **ASA:** o melhor material para o sol — o ASA foi feito para resistir a UV e a intempéries. Peças de ASA no sol duram anos.
- **Proteção:** uma camada de tinta ou verniz com proteção UV protege qualquer material — e é o acabamento recomendado para peças externas (Capítulo 9, seção 9.9).

> **Exemplo:** um suporte de planta para a varanda: imprima em ASA, com 3 paredes e 20% de preenchimento, e pinte com tinta acrílica. O mesmo suporte em PLA deforma no primeiro verão — e o PETG dura um verão, no máximo.

## 5.22 A peça e a vibração

A vibração da impressora afeta a peça — e a peça afeta a vibração:

- **Peças pesadas:** uma peça pesada na mesa vibra menos que uma peça leve — a massa estabiliza a mesa. Peças leves e altas vibram mais (Capítulo 5, seção 5.19).
- **A mesa firme:** a impressora numa mesa firme vibra menos que numa mesa oca (Capítulo 7, seção 7.15) — e a peça sai com menos ghosting (Capítulo 11, problema 11.9).
- **A velocidade:** velocidades altas vibram mais — em peças com detalhes finos, baixe a velocidade da parede externa (Capítulo 7, seção 7.16).
- **O isolamento:** um tapete antivibração sob a impressora reduz a vibração transmitida à mesa — e o ruído (Capítulo 7, seção 7.15).

> **Exemplo:** uma peça com ghosting visível nas paredes: antes de mexer na velocidade, confira a mesa — se a impressora está numa mesa oca ou instável, o ghosting é da mesa, não do perfil. Troque a mesa ou coloque um tapete antivibração — e o ghosting some sem mudar nenhum parâmetro.

## 5.23 Peças para o banheiro: água e umidade

O banheiro é o ambiente mais úmido da casa — e as peças de lá precisam aguentar:

- **Use PETG:** o PETG aguenta água fria e morna e absorve pouca umidade (Capítulo 5, seção 5.17) — é o melhor material para o banheiro.
- **Vede as peças:** suportes de sabonete, porta-escovas e organizadores ficam molhados — vede por dentro com resina epóxi (Capítulo 5, seção 5.11) para a água não entrar nas camadas.
- **Paredes e preenchimento:** 3–4 paredes e 20% de preenchimento — as peças do banheiro caem no chão com frequência, e precisam aguentar.
- **Não use PLA:** o PLA absorve umidade com o tempo e deforma com água quente — o suporte de sabonete em PLA deforma no primeiro banho quente.

> **Exemplo:** um porta-escovas para o banheiro: imprima em PETG, com 3 paredes e 20% de preenchimento, vede por dentro com resina e deixe secar 24 horas. O porta-escovas dura anos — e o mesmo em PLA deforma em semanas.

---

# Capítulo 6 — Suportes: árvore, normal e orgânico — quando usar cada um

Suporte é o material que sustenta as partes da peça que ficam no ar — balanços, pontes e detalhes inclinados — e que depois é removido. Suporte demais desperdiça filamento e tempo; suporte de menos deixa a peça deformada.

![A aba Support no modo básico: tipo, ângulo limite e base do suporte](imagens/cap-06-01.png)

## 6.1 Quando o suporte é necessário

A impressora deposita filamento de cima para baixo. Uma parte inclinada até cerca de 45° em relação à vertical se sustenta sozinha; além disso, o filamento cai no ar.

- **Ângulo até ~45°:** não precisa de suporte.
- **Ângulo de 45° a 60°:** depende do material e do resfriamento — PLA com boa ventoinha aguenta até 60°.
- **Acima de 60° ou horizontal:** precisa de suporte.
- **Pontes (bridges):** um vão entre dois pontos apoiados — pontes curtas (até 10–15 mm) saem sem suporte; pontes longas precisam.

O parâmetro que decide isso é o **Threshold angle** — 30° no perfil padrão da Kobra S1. Ele é o ângulo a partir do qual o programa gera suporte: superfícies mais inclinadas que 30° em relação à horizontal recebem suporte. (O nome confunde: 30° aqui significa "superfícies com menos de 30° de inclinação em relação à horizontal" — na prática, deixe em 30° e só suba para 45–50° se quiser menos suporte em peças que aguentam balanço.)

> **Dica:** antes de ligar o suporte, gire a peça na mesa. Muitas vezes, uma rotação de 90° elimina a necessidade de suporte — e uma peça sem suporte é sempre melhor que uma com suporte: mais rápida, mais barata e com acabamento melhor.

## 6.2 Ligando o suporte

- **Enable support** — desligado por padrão. Ligue quando a peça tiver balanços.
- **Type** — *Tree(auto)*: o tipo de suporte. O padrão da Kobra S1 é a árvore automática.
- **Style** — *Default*: o estilo dentro do tipo escolhido.
- **Threshold angle** — 30°: o ângulo limite.
- **Threshold overlap** — 50%: o quanto o suporte pode se sobrepor à peça.
- **On build plate only** — desligado: quando ligado, o suporte só nasce da mesa, nunca de cima da peça.
- **Remove small overhangs** — ligado: remove os balanços muito pequenos, que não precisam de suporte.

## 6.3 Os tipos de suporte

### Tree (árvore) — o padrão

O suporte em árvore cresce como galhos a partir da mesa (ou da peça) e toca a peça só nos pontos necessários. É o tipo que usa menos filamento, é o mais fácil de remover e deixa menos marca. Use em quase todos os casos — é o padrão da Kobra S1 por um motivo.

Dentro do tipo *Tree*, o estilo *Tree(auto)* escolhe sozinho entre os subtipos:

- **Tree (auto)** — o programa decide a estrutura.
- **Tree (organic)** — galhos mais finos e orgânicos, que acompanham a forma da peça. Bom para miniaturas e peças com curvas.

### Normal (grade)

O suporte normal é uma grade vertical que sustenta toda a área de balanço por baixo. Usa mais filamento e deixa mais marca, mas sustenta melhor superfícies planas e grandes — como a base de uma peça com um teto plano e largo.

Use o suporte normal quando:

- a área de balanço é uma superfície plana e grande;
- a peça é pesada e precisa de sustentação firme;
- o suporte em árvore não alcança o ponto (por exemplo, balanços no meio da peça).

> **Exemplo:** uma miniatura com braços e capa: suporte em árvore, que toca só nos pontos necessários e não cobre a peça. Uma caixa com tampa plana em balanço: suporte normal, que sustenta a superfície inteira.

## 6.4 Os ajustes avançados

No modo *Advanced*, a aba *Support* mostra todos os parâmetros:

![A aba Support no modo Advanced: distâncias Z, interfaces e padrão da base](imagens/cap-06-02.png)

- **First layer density** — 90%: a densidade da primeira camada do suporte.
- **First layer expansion** — 5 mm: o quanto a base do suporte se expande na mesa, para grudar melhor.
- **Raft layers** — 0: o número de camadas de *raft* (a base que se imprime sob a peça inteira). Use 0 na maioria dos casos — o *raft* só vale para peças com base muito pequena ou mesa irregular.
- **Support/raft base** — *Default*: o perfil da base do suporte.
- **Support/raft interface** — *Default*: o perfil da interface (as camadas de contato entre o suporte e a peça).
- **Support ironing** — desligado: alisa a interface do suporte, deixando a superfície de contato mais lisa.

### As distâncias Z — o ajuste que decide se o suporte sai

- **Top Z distance** — 0,18 mm: a distância entre o topo do suporte e a peça. É a folga que permite remover o suporte. Menor = superfície mais lisa, mas suporte mais difícil de tirar. Maior = sai fácil, mas a superfície fica mais áspera.
- **Bottom Z distance** — 0,2 mm: a distância entre a base da peça e o suporte que nasce embaixo dela.
- **Support wall loops** — 0: o número de paredes do suporte. Zero deixa o suporte mais fácil de remover.
- **Base pattern** — *Default*: o padrão da base do suporte.
- **Base pattern spacing** — 2,5 mm: o espaçamento do padrão da base.
- **Pattern angle** — 0°: o ângulo do padrão da base.
- **Top interface layers** — 2: as camadas de interface no topo do suporte, que tocam a peça.
- **Bottom interface layers** — 2: as camadas de interface na base do suporte.
- **Interface pattern** — *Default*: o padrão das camadas de interface.

> **Dica:** se o suporte não sai de jeito nenhum, aumente o *Top Z distance* para 0,22 mm e reduza as *Top interface layers* para 1. Se a superfície apoiada sai muito áspera, faça o contrário: *Top Z distance* 0,15 mm e 3 camadas de interface. Mude um de cada vez.

## 6.5 Brim, skirt e raft: a aderência da base

Na aba *Others*, três ajustes cuidam da aderência da primeira camada:

- **Skirt loops** — 0: o número de voltas da "saia" ao redor da peça. A saia não toca a peça — serve para purgar o bico e conferir a altura da primeira camada antes de começar. Use 1–2 voltas quando quiser ver a primeira camada se formando antes da peça.
- **Skirt height** — 1 camada: a altura da saia.
- **Brim type** — *Auto*: o *brim* é uma borda fina e plana ao redor da base da peça, que aumenta a área de contato com a mesa. O *Auto* liga o brim só quando a peça precisa (base pequena). Use *Brim* sempre em peças altas e estreitas, em ABS e ASA, e em peças com pouca área de contato.
- **Brim width** — 5 mm: a largura da borda.

O *raft* é uma base grossa impressa sob a peça inteira — só use em último caso (mesa muito irregular ou peça com base minúscula), porque consome filamento e tempo e deixa a base da peça áspera.

> **Exemplo:** uma peça alta e fina (um suporte de 150 mm de altura com base de 20 × 20 mm) descola da mesa no meio da impressão. Com *Brim* de 8 mm, a base gruda e a peça termina. Sem brim, o mesmo modelo cai na metade — e o problema não é o fatiador, é a física.

## 6.6 O fluxo de trabalho com suportes

1. Oriente a peça para minimizar os balanços.
2. Ligue o suporte (*Enable support*) com o tipo *Tree(auto)* e o ângulo em 30°.
3. Fatie e olhe a prévia: o suporte aparece em cor diferente. Confira se ele sustenta tudo o que está no ar — e só isso.
4. Se o suporte cobrir demais, suba o ângulo limite para 40–45°.
5. Se a superfície apoiada sair áspera, ajuste as distâncias Z (seção 6.4).
6. Imprima uma peça pequena de teste antes de gastar horas numa peça grande com suporte.

[ILUSTRAÇÃO: foto de uma peça impressa com suporte em árvore ao lado, e a mesma peça depois da remoção do suporte, com a superfície apoiada visível]

## 6.7 Reforçadores e bloqueadores de suporte

Nem sempre a peça inteira precisa do mesmo suporte. O programa permite pintar áreas de suporte:

- **Reforçador de suporte (support enforcer):** marque uma região para que ela *sempre* tenha suporte, mesmo que o ângulo limite diga que não precisa. Use em detalhes que precisam de sustentação extra — um pino fino, uma saliência delicada.
- **Bloqueador de suporte (support blocker):** marque uma região para que ela *nunca* tenha suporte. Use quando o programa gera suporte num lugar onde ele não é necessário — dentro de um furo, por exemplo, ou numa superfície que aguenta o balanço.

Para usar: selecione o modelo, escolha a ferramenta de pintura de suporte e pinte a região na mesa. Depois fatie e confira na prévia se o suporte aparece só onde você quer.

> **Exemplo:** um modelo com um furo passante na lateral: o programa gera suporte dentro do furo, que é difícil de remover e não faz falta (o furo é pequeno e se sustenta sozinho). Pinte um bloqueador dentro do furo e o suporte some de lá — sem afetar o resto da peça.

## 6.8 Suporte em peças com curvas (orgânico)

O suporte em árvore orgânico (*Tree organic*) acompanha as curvas da peça com galhos mais finos e ramificados. Ele é o melhor para:

- miniaturas com braços, capas e detalhes curvos;
- peças orgânicas (bustos, personagens, animais);
- qualquer peça onde o suporte normal cobriria detalhes.

O preço é o tempo: o suporte orgânico demora mais para fatiar e para imprimir. Para peças geométricas (caixas, suportes, peças mecânicas), o suporte em árvore automático é suficiente e mais rápido.

## 6.9 Removendo o suporte sem estragar a peça

1. Espere a peça esfriar — o suporte sai mais fácil frio.
2. Comece pelas pontas dos galhos (no suporte em árvore) e vá quebrando em direção à peça.
3. Use um alicate de corte para os galhos mais grossos — não puxe com a mão, que arranca pedaços da peça.
4. Lixe a superfície apoiada com lixa fina (220–400) para tirar as marcas.
5. Se a superfície apoiada ficar muito áspera, ajuste as distâncias Z (seção 6.4) na próxima impressão.

> **Dica:** uma camada fina de cola bastão na interface do suporte (antes de imprimir) não existe — não invente. O ajuste certo é o *Top Z distance* e as camadas de interface.

## 6.10 Quando redesenhar em vez de suportar

Suporte é um remendo — o ideal é a peça não precisar dele. Antes de ligar o suporte, pergunte:

- **Dá para girar a peça?** Um giro de 90° elimina a maioria dos balanços.
- **Dá para cortar a peça?** Cortar em duas partes e colar depois elimina o suporte e melhora o acabamento das duas metades.
- **Dá para chanfrar o modelo?** Um balanço de 90° vira um chanfro de 45° — que se sustenta sozinho. Se você modela as suas peças, desenhe chanfros de 45° no lugar de balanços retos.
- **Dá para imprimir deitado?** Peças altas e estreitas impressas deitadas não precisam de suporte na lateral.

> **Exemplo:** um suporte de parede com um braço horizontal de 40 mm: impresso em pé, precisa de suporte em todo o braço. Impresso deitado, o braço vira uma parede vertical — sem suporte, mais forte e mais rápido.

## 6.11 Suporte em peças grandes: o que muda

Em peças grandes, o suporte tem três problemas que não aparecem em peças pequenas:

1. **Peso:** o suporte de uma peça grande pesa — e pode descolar da mesa no meio da impressão. Use *First layer expansion* maior (7–8 mm) e *Brim* no suporte, se o perfil permitir.
2. **Tempo:** o suporte pode dobrar o tempo da impressão. Considere cortar a peça em duas partes (Capítulo 2, seção 2.10) em vez de suportar tudo.
3. **Remoção:** suportes grandes são difíceis de remover e deixam marcas grandes. Prefira o suporte em árvore, que toca a peça em poucos pontos, e ajuste o *Top Z distance* para 0,22 mm.

> **Exemplo:** uma peça de 200 mm de altura com um balanço no topo: o suporte em árvore cresce 200 mm até chegar lá — e pode balançar durante a impressão. Se o suporte balançar, a superfície apoiada sai deformada. Nesse caso, corte a peça ao meio e imprima as duas metades sem suporte — é mais rápido e o acabamento é melhor.

## 6.12 Suporte e a primeira camada: a base do suporte

O suporte nasce na mesa — e a base dele precisa grudar tanto quanto a base da peça:

- **First layer density (90%)** e **First layer expansion (5 mm)** são os ajustes da base do suporte.
- Se a base do suporte descolar, a peça inteira pode falhar — o suporte cai e o balanço fica sem sustentação.
- Em mesas texturizadas, o suporte gruda melhor que na mesa lisa — prefira a mesa texturizada para peças com muito suporte.

> **Dica:** se o suporte descolar sempre no mesmo lugar, o problema pode ser a mesa suja naquele ponto (Capítulo 11, problema 11.1) — lave a mesa inteira, não só o centro.

## 6.13 O suporte e o acabamento da superfície apoiada

A superfície que fica sobre o suporte nunca fica tão lisa quanto o resto da peça — ela é impressa no ar, sobre a interface do suporte. O que decide o acabamento dela:

- **Top Z distance:** menor (0,15 mm) = superfície mais lisa, suporte mais difícil de tirar. Maior (0,22 mm) = suporte sai fácil, superfície mais áspera.
- **Top interface layers:** mais camadas (3) = superfície mais lisa; menos camadas (1) = suporte sai mais fácil.
- **Interface pattern:** o padrão *Rectilinear* é o mais liso; o *Grid* é mais rápido de remover.

Se a superfície apoiada é a parte visível da peça, use *Top Z distance* 0,15 mm e 3 camadas de interface — e remova o suporte com cuidado, com alicate e lixa fina. Se a superfície apoiada fica escondida (dentro da peça, ou na base), use 0,22 mm e 1 camada — o suporte sai fácil e ninguém vê a diferença.

> **Exemplo:** uma peça com a base apoiada em suporte: com *Top Z distance* 0,18 mm e 2 camadas de interface (o padrão), a base sai com marcas leves, que somem com lixa 400. Com 0,15 mm e 3 camadas, a base sai quase lisa — mas o suporte demora o dobro para remover. Escolha conforme a peça: visível ou escondida.

## 6.14 O suporte e a mesa de impressão

O suporte nasce na mesa — e a mesa decide se ele fica de pé:

- **Mesa texturizada:** o suporte gruda melhor — prefira-a para peças com muito suporte.
- **Mesa lisa:** o suporte gruda menos — use *First layer expansion* maior (7–8 mm) para compensar.
- **Mesa suja:** o suporte descola no mesmo lugar onde a peça descolaria (Capítulo 11, problema 11.1) — lave a mesa antes de imprimir peças com suporte.
- **Brim no suporte:** se o suporte for alto e fino, ele pode balançar durante a impressão e deixar a superfície apoiada deformada. Nesse caso, o brim na base do suporte (se o perfil permitir) ou a *First layer expansion* maior resolvem.

## 6.15 O suporte em peças com texto

Textos em relevo (letras na superfície da peça) são o caso mais delicado de suporte:

- **Letras na vertical:** se o texto está numa parede vertical, ele não precisa de suporte — as letras são impressas camada por camada, como a parede.
- **Letras na horizontal (no topo ou na base):** as letras no topo não precisam de suporte; as letras na base (viradas para a mesa) precisam — ou a peça deve ser impressa com o texto para cima.
- **Letras pequenas:** letras menores que 3 mm de altura saem borradas com suporte — a interface do suporte deforma os detalhes. Prefira imprimir o texto para cima, sem suporte, ou aumentar o tamanho das letras.

> **Dica:** para plaquinhas com texto (Capítulo 13, seção 13.4), imprima com o texto para cima, sem suporte, e com altura de camada 0,12–0,16 mm — o texto sai nítido. E use a pintura por camada (Capítulo 10, seção 10.7) para colorir as letras.

## 6.16 O suporte e a impressão sequencial

Na impressão sequencial (*By object*, Capítulo 7, seção 7.6), cada peça é impressa inteira antes da próxima — e o suporte de uma peça pode atrapalhar a próxima:

- **O suporte alto:** o suporte de uma peça alta pode ficar no caminho do bico quando ele imprime a peça ao lado. O programa calcula a altura livre — se o suporte passar da altura livre, a impressão sequencial não é permitida.
- **A solução:** em mesas com impressão sequencial, prefira peças sem suporte — ou imprima as peças com suporte em *By layer* (todas juntas, camada por camada).
- **A regra:** *By object* é para peças iguais e sem suporte. *By layer* é para peças com suporte, peças diferentes e mesas cheias.

> **Dica:** se o programa recusar a impressão sequencial por causa do suporte, não force — mude para *By layer*. A impressão sequencial economiza tempo de deslocamento, mas o suporte no caminho pode estragar as duas peças.

## 6.17 O suporte e a cor

Em impressões multicolor, o suporte tem uma cor — e a cor importa:

- **O suporte na cor da peça:** o suporte da mesma cor que a peça deixa menos marcas visíveis — a interface do suporte é da mesma cor que a superfície apoiada.
- **O suporte em outra cor:** o suporte de cor diferente marca a superfície apoiada — a cor do suporte aparece na peça. Use o suporte da mesma cor que a peça, sempre que possível.
- **O suporte solúvel:** o suporte de PVA (Capítulo 10, seção 10.11) não marca a peça — ele dissolve na água e some. É o melhor suporte para peças multicolor com superfícies apoiadas visíveis.

> **Dica:** em peças multicolor com suporte, configure o suporte para usar o filamento da peça (não o filamento da cor 2) — a superfície apoiada sai da cor certa, sem marcas de outra cor.

## 6.18 O suporte e a impressão de pontes

Pontes (bridges) são trechos impressos no ar, entre dois apoios — e elas não precisam de suporte, se forem curtas:

- **Pontes curtas (até 10 mm):** imprimem sem suporte — o filamento é esticado entre os apoios e esfria no ar (Capítulo 8, seção 8.7).
- **Pontes longas (acima de 20 mm):** o filamento cai no meio — use suporte, ou redesenhe a peça com um apoio no meio.
- **A velocidade da ponte:** pontes imprimem devagar (50 mm/s, Capítulo 7, seção 7.5) e com ventoinha a 100% — o filamento precisa esfriar rápido para não cair.
- **O suporte sob a ponte:** se a ponte for longa demais, o suporte em árvore sob ela resolve — mas o suporte sob uma ponte é difícil de remover. Prefira redesenhar a peça.

> **Exemplo:** uma ponte de 15 mm entre duas paredes: sem suporte, com velocidade de ponte a 50 mm/s e ventoinha a 100%, a ponte sai reta. A mesma ponte com 30 mm cai no meio — use suporte, ou divida a ponte em duas de 15 mm com um apoio no meio.

---

# Capítulo 7 — Velocidade e aceleração: onde ganhar tempo sem perder qualidade

A aba *Speed* controla a velocidade de cada tipo de linha. Ela só aparece no modo *Advanced* — ligue o botão *Advanced* na barra lateral para vê-la.

![A aba Speed no modo Advanced: velocidades da primeira camada, das paredes, do preenchimento e dos balanços](imagens/cap-07-01.png)

## 7.1 O limite real: a velocidade volumétrica

Antes de qualquer número desta aba, entenda o limite que manda de verdade: a **velocidade volumétrica máxima** do filamento — 16 mm³/s no PLA Anycubic. É quanto filamento o bico consegue fundir por segundo. Se você pedir 300 mm/s numa linha de 0,45 mm de largura e 0,20 mm de altura, o volume pedido é 300 × 0,45 × 0,20 = 27 mm³/s — acima do teto. O programa limita sozinho a velocidade para não passar dos 16 mm³/s, e a velocidade que você digitou não acontece.

Na prática: com camada de 0,20 mm e linha de 0,42 mm, o teto de 16 mm³/s permite no máximo 16 ÷ (0,42 × 0,20) ≈ 190 mm/s. As velocidades de parede (200–300 mm/s) só acontecem de verdade em camadas finas ou linhas estreitas. Por isso, subir as velocidades nem sempre acelera a impressão — e quando acelera, cobra em qualidade.

> **Dica:** se quiser imprimir mais rápido de verdade, o caminho é subir a altura de camada (0,28 mm) e o fluxo do filamento (com calibração), não digitar números maiores na aba *Speed*.

## 7.2 Velocidade da primeira camada

A primeira camada define se a peça gruda — e ela é lenta por um motivo.

- **First layer** — 50 mm/s: a velocidade da primeira camada.
- **First layer infill** — 80 mm/s: a velocidade do preenchimento da primeira camada.
- **Initial layer travel speed** — 100%: a velocidade de deslocamento na primeira camada, em porcentagem da velocidade normal de deslocamento.
- **Number of slow layers** — 0: o número de camadas iniciais impressas devagar.

Não acelere a primeira camada para ganhar tempo: são poucos minutos num total de horas, e uma primeira camada ruim estraga a peça inteira. Se a primeira camada não gruda, baixe para 30–40 mm/s antes de mexer em temperatura ou brim.

## 7.3 Velocidade das outras camadas

- **Outer wall** — 200 mm/s: a parede externa, a superfície que você vê. É a velocidade que mais afeta o acabamento.
- **Inner wall** — 300 mm/s: as paredes internas.
- **Small perimeters** — 50%: a velocidade de perímetros pequenos, em porcentagem da velocidade da parede externa.
- **Small perimeters threshold** — 0 mm: o tamanho abaixo do qual um perímetro é considerado pequeno.
- **Sparse infill** — 270 mm/s: o preenchimento esparso.
- **Internal solid infill** — 250 mm/s: o preenchimento sólido interno.
- **Top surface** — 200 mm/s: a superfície superior.
- **Gap infill** — 250 mm/s: o preenchimento de frestas.

> **Exemplo:** a parede externa a 200 mm/s deixa a superfície com pequenas ondulações em curvas. Baixar a *Outer wall* para 100–120 mm/s deixa a superfície visivelmente mais lisa — e custa poucos minutos numa peça média, porque a parede externa é só uma fração do tempo total. É o melhor custo-benefício de acabamento do programa.

## 7.4 Velocidade de balanços e pontes

- **Slow down for overhangs** — ligado: o programa desacelera nos balanços para o filamento ter tempo de esfriar e não cair.
- **Slow down for curled perimeters** — desligado: desacelera também nos perímetros que tendem a enrolar.
- **Overhang speed** — 0/50/30/10 mm/s ou % para balanços de ~10%/25%/50%/75%: quanto mais inclinado o balanço, mais devagar. O primeiro valor (0) significa "use a velocidade normal" para balanços leves.
- **Bridge** — 50 mm/s externa, 150% interna: a velocidade das pontes. Pontes precisam de velocidade e resfriamento — devagar demais, o filamento cai; rápido demais, ele estica.

## 7.5 Velocidade de deslocamento e aceleração

- **Travel speed** — 300 mm/s: a velocidade com que o bico se move sem imprimir. Deslocamentos rápidos economizam tempo, mas vibram a impressora — se aparecerem artefatos (ghosting) nas paredes, baixe para 200–250 mm/s.
- **Acceleration — Normal printing** — 10000 mm/s²: a aceleração de impressão. Aceleração alta chega rápido na velocidade pedida, mas vibra mais. É o valor padrão da Kobra S1, que tem estrutura rígida o bastante para ele.

## 7.6 Onde ganhar tempo de verdade

1. **Suba a altura de camada** para 0,28 mm em peças funcionais — o maior ganho de tempo que existe.
2. **Baixe o preenchimento** para 10–15% em peças decorativas.
3. **Use o padrão *Lightning*** no preenchimento de peças ocas.
4. **Reduza as paredes** de 3 para 2 onde a resistência permite.
5. **Desligue o suporte** girando a peça — suporte custa tempo e filamento.
6. **Aumente a velocidade do preenchimento esparso** — é o maior consumo de tempo (34,7% no projeto de demonstração) e o acabamento dele não aparece.

E onde **não** ganhar tempo: primeira camada, parede externa e topo. São poucos minutos e decidem a aparência da peça.

> **Atenção:** velocidade alta com filamento úmido ou bico gasto piora tudo ao mesmo tempo — stringing, falhas e acabamento ruim. Antes de acelerar, confira o filamento e o bico.

## 7.7 A conta da velocidade volumétrica, passo a passo

A velocidade volumétrica é a conta que decide a velocidade real. Ela é:

**velocidade (mm/s) × largura de linha (mm) × altura de camada (mm) = volume (mm³/s)**

Com o PLA Anycubic (teto 16 mm³/s), bico de 0,4 mm, camada de 0,20 mm e linha de 0,42 mm:

- Parede externa a 200 mm/s: 200 × 0,42 × 0,20 = 16,8 mm³/s — acima do teto. A velocidade real fica em ~190 mm/s.
- Preenchimento a 270 mm/s, linha de 0,45 mm: 270 × 0,45 × 0,20 = 24,3 mm³/s — bem acima do teto. A velocidade real fica em ~178 mm/s.
- Camada de 0,12 mm, parede externa a 200 mm/s: 200 × 0,42 × 0,12 = 10,1 mm³/s — abaixo do teto. A velocidade pedida acontece de verdade.

A lição: em camada grossa, o teto volumétrico manda; em camada fina, a velocidade digitada manda. Por isso, subir as velocidades sem subir o teto volumétrico (com calibração de fluxo e de velocidade volumétrica máxima) não acelera nada — só muda os números na tela.

## 7.8 Aceleração: o que ela faz na prática

A aceleração é a rapidez com que o bico chega na velocidade pedida. Com aceleração de 10000 mm/s², o bico chega a 200 mm/s em 0,02 segundos — praticamente instantâneo. O preço é a vibração: cada mudança de direção vibra a estrutura, e a vibração aparece como ghosting nas paredes.

Em peças com muitos cantos e detalhes pequenos, a aceleração alta não ajuda — o bico nunca chega na velocidade pedida antes de ter que frear para o próximo canto. Nesses casos, baixar a aceleração para 5000 mm/s² deixa a superfície mais limpa sem custar tempo perceptível.

> **Exemplo:** um cubo de 25 mm impresso com aceleração de 10000 mm/s² e outro com 5000 mm/s²: o tempo difere em segundos, mas o segundo tem as paredes visivelmente mais lisas. Em peças de exposição, vale a pena.

## 7.9 Perfis de velocidade prontos

Monte três perfis de velocidade e use conforme a peça:

| Perfil | Altura | Parede externa | Preenchimento | Para que serve |
|---|---|---|---|---|
| Rápido | 0,28 mm | 200 mm/s | 270 mm/s | Protótipos, peças funcionais |
| Padrão | 0,20 mm | 200 mm/s | 270 mm/s | A maioria das peças |
| Qualidade | 0,12 mm | 100 mm/s | 200 mm/s | Peças de exposição |
| Qualidade máxima | 0,12 mm | 80 mm/s | 150 mm/s | Miniaturas, peças com texto |

Salve cada um como um perfil de processo próprio (Capítulo 3, seção 3.13) — e nunca mais ajuste velocidade peça por peça.

## 7.10 Imprimindo à noite: velocidade, ruído e segurança

Impressões longas rodam à noite — e há três coisas a ajustar:

**Ruído:** a impressora faz barulho — ventiladores, motores, deslocamentos. Para imprimir à noite sem acordar a casa:

- Baixe a *Travel speed* para 150–200 mm/s — os deslocamentos são a parte mais barulhenta.
- Baixe a aceleração para 3000–5000 mm/s² — menos vibração, menos ruído.
- Coloque a impressora sobre uma base antivibração (tapete de borracha ou espuma densa) — o ruído transmite pela mesa.

**Tempo:** uma peça de 8 horas começando às 22h termina às 6h. Programe o início para a peça terminar quando você acordar — não para terminar às 3h da manhã, quando ninguém vai retirá-la da mesa quente.

**Segurança:** nunca deixe a impressora imprimindo sem supervisão num ambiente com material inflamável por perto. A impressora tem proteções (desligamento por temperatura anormal, detecção de espaguete por IA), mas a regra é: impressora em local ventilado, longe de cortinas e papéis, com tomada em bom estado e sem extensão enrolada. Se a sua impressora tem câmera, acompanhe pelo aplicativo antes de dormir — e ative a detecção de espaguete, que pausa a impressão se ela desandar.

> **Dica:** o timelapse (Capítulo 9, seção 9.4) é o jeito de ver o que aconteceu durante a noite: assista ao vídeo de manhã e descubra em que camada a peça falhou — sem precisar adivinhar.

## 7.11 Velocidade e qualidade: a tabela de decisão

Quando vale a pena acelerar — e quando não vale:

| Situação | Acelere? | O que fazer |
|---|---|---|
| Protótipo rápido, para testar o formato | Sim | Altura 0,28 mm, preenchimento 10%, parede externa a 200 mm/s |
| Peça funcional, sem exigência visual | Sim | Altura 0,20–0,28 mm, preenchimento 20–30% |
| Peça funcional com encaixes | Não muito | Altura 0,20 mm, parede externa a 150 mm/s — a precisão importa |
| Peça de exposição | Não | Altura 0,12 mm, parede externa a 100 mm/s, ironing |
| Miniatura com detalhes | Não | Altura 0,12 mm, parede externa a 80–100 mm/s, perímetros pequenos devagar |
| Peça grande e simples | Sim | Altura 0,28 mm, preenchimento 10–15% — o tempo é o custo |
| Impressão noturna, sem pressa | Não | Velocidades padrão — o tempo não importa à noite |

A regra geral: acelere o que não aparece (preenchimento, paredes internas, deslocamentos) e preserve o que aparece (parede externa, topo, primeira camada).

## 7.12 A velocidade do preenchimento em detalhe

O preenchimento esparso é o maior consumo de tempo da impressão (34,7% no projeto de demonstração) — e é onde a velocidade pode subir sem estragar nada, porque o preenchimento não aparece.

- **Sparse infill speed (270 mm/s):** suba para 300 mm/s em peças grandes — o preenchimento é interno e as pequenas falhas não aparecem.
- **Internal solid infill speed (250 mm/s):** o preenchimento sólido interno sustenta o topo — não suba demais, ou o topo afunda.
- **Gap infill speed (250 mm/s):** o preenchimento de frestas é pequeno e rápido — deixe como está.

O limite é o teto volumétrico (Capítulo 7, seção 7.7): com camada de 0,20 mm e linha de 0,45 mm, o teto de 16 mm³/s permite no máximo ~178 mm/s de verdade. Para o preenchimento ir mais rápido de verdade, suba a altura de camada (0,28 mm) ou calibre a velocidade volumétrica máxima (Capítulo 8, seção 8.11).

> **Exemplo:** num cubo de 100 mm com 15% de preenchimento, subir o preenchimento de 270 para 300 mm/s economiza poucos minutos — porque o teto volumétrico limita a velocidade real a ~178 mm/s. O ganho real vem de subir a altura de camada para 0,28 mm: o volume por camada aumenta, o número de camadas cai, e o tempo cai junto.

## 7.13 A velocidade de deslocamento em detalhe

O deslocamento (travel) é o movimento do bico sem extrudar — entre uma parte da peça e outra, entre a peça e a torre de purga, entre as peças. No projeto de demonstração, o deslocamento consumiu 2m37s (11% do tempo) — e é tempo puro, sem depositar material.

- **Travel speed (300 mm/s):** a velocidade do deslocamento. Subir para 400 mm/s economiza tempo, mas aumenta o risco de vibração e de deslocamento impreciso. Em peças com muitos deslocamentos (várias peças pequenas na mesa, peças com muitos furos), o ganho é maior.
- **Initial layer travel speed (100%):** a velocidade do deslocamento na primeira camada, em porcentagem da velocidade normal. Na primeira camada, o deslocamento rápido pode arrastar o filamento recém-depositado — por isso o padrão é 100% (sem redução) nas Kobra, que têm a primeira camada firme.

> **Exemplo:** uma mesa com 10 peças pequenas tem muito mais deslocamentos que uma mesa com 1 peça grande — e o deslocamento pode chegar a 20% do tempo total. Nesses casos, agrupar as peças perto umas das outras (Capítulo 2, seção 2.11) reduz o deslocamento mais que qualquer ajuste de velocidade.

## 7.14 A aceleração em detalhe: o que ela faz na prática

A aceleração é a taxa com que a velocidade muda — e é ela que decide quanto tempo a impressora leva para chegar à velocidade configurada. Com aceleração de 10000 mm/s², o bico chega a 200 mm/s em 0,02 segundos — praticamente instantâneo. Com aceleração de 1000 mm/s², leva 0,2 segundos — e numa peça com muitos cantos e mudanças de direção, esses décimos somam minutos.

Por que não deixar a aceleração sempre no máximo? Porque a aceleração alta vibra a máquina — e a vibração aparece como ghosting (Capítulo 11, problema 11.9) e como imprecisão nos cantos. O valor padrão (10000 mm/s²) é o equilíbrio da Kobra S1: rápido o suficiente para não perder tempo, firme o suficiente para não vibrar.

> **Exemplo:** numa peça com muitos detalhes pequenos, baixar a aceleração para 5000 mm/s² pode melhorar a qualidade visivelmente — e custar poucos minutos. Numa peça grande e simples, a aceleração não faz diferença — o bico passa a maior parte do tempo em velocidade constante, não acelerando.

## 7.15 A velocidade e o ruído

A impressora rápida é barulhenta — e o barulho importa se a impressora fica num quarto, num escritório ou num apartamento:

- **O deslocamento é o mais barulhento:** o bico se movendo rápido sem extrudar faz o maior ruído. Baixar o *Travel speed* de 300 para 200 mm/s reduz o ruído visivelmente.
- **A ventoinha de peça é o segundo:** a ventoinha a 100% é audível. Em PLA, a ventoinha precisa estar alta — mas em ABS e ASA, a ventoinha fica baixa e a impressora fica mais silenciosa.
- **A vibração da mesa:** a impressora numa mesa oca vibra e amplifica o ruído. Coloque a impressora numa mesa firme e pesada — ou num tapete antivibração.

> **Exemplo:** para imprimir à noite no mesmo cômodo onde alguém dorme, use o perfil noturno (Capítulo 7, seção 7.10): velocidades a 70%, deslocamento a 200 mm/s, ventoinha conforme o material — e a impressora fica num volume de conversa baixa. O custo é o tempo — e à noite, o tempo é de graça.

## 7.16 A velocidade e a precisão dimensional

A velocidade alta não só piora o acabamento — ela também piora as medidas:

- **Os cantos arredondam:** em velocidade alta, o bico não consegue fazer a curva fechada do canto — ele "corta" o canto e a peça sai com os cantos arredondados e as medidas menores que o modelo.
- **Os furos encolhem:** furos impressos em velocidade alta saem menores que o modelo — o filamento é depositado rápido demais e não tem tempo de grudar na posição certa.
- **A solução:** para peças com encaixes e medidas críticas, baixe a velocidade da parede externa para 120–150 mm/s e a aceleração para 5000 mm/s² (Capítulo 7, seção 7.14). O tempo aumenta pouco — e as medidas ficam certas.

> **Exemplo:** um encaixe de 10 mm impresso a 200 mm/s sai com 9,7 mm; o mesmo encaixe impresso a 120 mm/s sai com 9,9 mm. A diferença de 0,2 mm é a diferença entre "encaixa" e "não encaixa" — e o custo é de poucos minutos.

## 7.17 A velocidade e o filamento

Cada filamento tem uma velocidade máxima — e a velocidade do perfil precisa respeitar o filamento:

- **PLA:** o mais rápido — 200–300 mm/s na parede externa, sem problemas.
- **PETG:** mais devagar que o PLA — 150–200 mm/s na parede externa, para não fazer fios.
- **ABS/ASA:** 150–200 mm/s — e com ventoinha baixa, para as camadas grudarem.
- **TPU:** o mais devagar — 30–50 mm/s (Capítulo 8, seção 8.24).
- **PLA-CF e PETG-CF:** 100–150 mm/s — os materiais com fibra precisam de velocidade baixa, para não entupir o bico.

> **Exemplo:** trocar de PLA para PETG sem mudar a velocidade: a peça sai com stringing e as paredes saem ásperas — não é o perfil que está errado, é a velocidade que não é do material. Cada material tem o seu perfil (Capítulo 3, seção 3.4) — e cada perfil tem a sua velocidade.

## 7.18 A velocidade e a primeira camada

A primeira camada é a mais importante — e a mais sensível à velocidade:

- **Primeira camada devagar (50 mm/s):** o filamento tem tempo de grudar na mesa — a aderência é máxima. É o padrão da Kobra S1, e não mude.
- **Primeira camada rápida (100 mm/s):** o filamento não gruda direito — a peça descola no meio da impressão (Capítulo 11, problema 11.1).
- **O deslocamento na primeira camada:** o deslocamento rápido na primeira camada pode arrastar o filamento recém-depositado — por isso o *Initial layer travel speed* é 100% (sem redução) nas Kobra, que têm a primeira camada firme (Capítulo 7, seção 7.13).

> **Exemplo:** uma peça que descola sempre no mesmo lugar: antes de mexer na temperatura da mesa, confira a velocidade da primeira camada — se alguém subiu para 80 mm/s, volte para 50 mm/s. A primeira camada devagar é o ajuste mais barato contra o descolamento.

---

# Capítulo 8 — Temperatura, retração e fluxo: o trio do acabamento

Temperatura, retração e fluxo decidem se a peça sai lisa ou cheia de fios, falhas e bolhas. Os três moram no perfil do filamento — Capítulo 3, seção 3.3 — e são calibrados com os modelos de teste do menu *Calibration*.

## 8.1 Temperatura do bico

A temperatura do bico decide se o filamento funde bem e gruda nas camadas.

- **Nozzle — First layer** — 220 °C no PLA Anycubic: a primeira camada mais quente gruda melhor na mesa.
- **Nozzle — Other layers** — 210 °C: a temperatura do resto da impressão.
- **Recommended nozzle temperature** — 190 a 240 °C: a faixa do fabricante.

Regras práticas:

- **Quente demais:** fios entre as partes (stringing), cantos arredondados, filamento escorrendo do bico parado.
- **Frio demais:** camadas que não grudam, falhas, peça frágil, entupimento.
- **O ponto certo:** o menor valor em que o material funde bem e as camadas grudam. Para o PLA Anycubic, comece em 210 °C e ajuste de 5 em 5 °C.

> **Exemplo:** uma peça com muitos fios finos entre as torres: baixe o bico de 210 para 205 °C e imprima de novo. Se os fios sumirem e as camadas continuarem grudadas, 205 °C é o seu valor para esse rolo. Cada rolo tem o seu ponto — anote o que funcionou.

### A torre de temperatura

O menu *Calibration* gera uma **torre de temperatura**: uma torre com vários andares, cada um impresso numa temperatura diferente (por exemplo, de 190 a 230 °C, de 5 em 5 °C). Imprima a torre, olhe qual andar saiu melhor — sem fios, sem falhas, com as camadas grudadas — e use essa temperatura no perfil. É o teste mais útil para um filamento novo.

## 8.2 Temperatura da mesa

A mesa quente segura a peça grudada durante a impressão.

- **Textured PEI Plate** — 55 °C no PLA (primeira camada e demais).
- **Smooth Plate** — 55 °C no PLA.
- **Cool Plate** — 35 °C no PLA.

A temperatura da mesa depende do material e da mesa — e o perfil já traz os valores certos para cada combinação. Só mexa se a peça descolar (suba 5 °C por vez) ou se a base ficar deformada pelo calor (desça 5 °C por vez).

> **Atenção:** na versão 2.0.0.7, a Anycubic corrigiu um erro em que a temperatura da mesa ficava incorreta ao imprimir objetos em sequência. Se você imprime vários objetos um depois do outro e a mesa parece fria demais no segundo objeto, atualize para a 2.0.0.7 ou posterior.

## 8.3 Retração: o fim dos fios

A retração puxa o filamento para trás quando o bico vai se deslocar sem imprimir — para ele não escorrer e deixar fios. Os valores moram na aba *Setting Overrides* do filamento (e no perfil da impressora, quando a substituição está desligada).

- **Length** — 0,8 mm: quanto o filamento volta. Nas Kobra, com extrusão direta, 0,8 mm é o ponto de partida.
- **Z-hop height** — 0,4 mm: o quanto o bico levanta ao se deslocar, para não raspar na peça. Tipo *Slope* (em rampa, suave).
- **Only lift Z below / above** — abaixo de 249 mm e acima de 0 mm: a faixa de altura em que o Z-hop acontece.
- **On surfaces** — *All Surfaces*: em quais superfícies o Z-hop acontece.
- **Retraction speed** — 40 mm/s: a velocidade com que o filamento volta.
- **Deretraction speed** — 0 mm/s: a velocidade com que ele volta a avançar (0 = igual à retração).
- **Extra length on restart** — 0 mm: filamento extra ao reiniciar a impressão depois da retração. Use valores pequenos (0,05–0,1 mm) se aparecerem falhas no ponto de reinício.
- **Travel distance threshold** — 1 mm: só retrai em deslocamentos maiores que 1 mm.
- **Wipe while retracting** — limpa o bico enquanto retrai.
- **Wipe distance** — 1 mm: a distância da limpeza.
- **Retract amount before wipe** — 0%: quanto retrai antes de começar a limpar.

Regras práticas:

- **Fios demais:** suba o comprimento de 0,2 em 0,2 mm (até ~1,2 mm) e confira a temperatura (seção 8.1).
- **Entupimento no mesmo ponto:** desça o comprimento — retração demais puxa filamento quente para a parte fria do extrusor, onde ele endurece e forma um tampão.
- **Marcas na superfície ao deslocar:** suba o Z-hop para 0,6 mm.

> **Dica:** retração é o parâmetro que mais varia entre filamentos. TPU, por exemplo, pede retração curta e lenta — ou nenhuma. Nunca copie o valor de retração do PLA para o TPU sem testar.

## 8.4 Fluxo (flow ratio): quanto filamento sai de verdade

O **Flow ratio** — 0,98 no PLA Anycubic — é o ajuste fino de quanto filamento sai em relação ao calculado. Se o fluxo está alto, a peça sai com excesso de material (paredes inchadas, topo áspero, dimensões maiores); se está baixo, sai com falta (falhas, paredes finas, topo furado).

### A calibração de fluxo

O menu *Calibration* gera o modelo de **calibração de fluxo**: uma peça de teste com vários trechos impressos com fluxos diferentes. O procedimento:

1. Gere o modelo no menu *Calibration*.
2. Imprima e meça (ou observe) qual trecho saiu com as paredes mais lisas e as dimensões mais certas.
3. Coloque esse valor no *Flow ratio* do perfil do filamento.

A Kobra S1 também tem a **calibração dinâmica de fluxo**: a impressora mede o fluxo durante a impressão e ajusta sozinha. Ela não substitui a calibração do perfil — mas corrige variações de rolo para rolo.

> **Exemplo:** um cubo de 20 mm sai com 20,3 mm de lado e o topo áspero: o fluxo está alto. Baixe o *Flow ratio* de 0,98 para 0,96 e imprima de novo. Se sair com 20,0 mm e o topo liso, o valor está certo para esse rolo.

## 8.5 Avanço de pressão (pressure advance): cantos limpos

O **Pressure advance** — ligado, 0,035 no PLA Anycubic — compensa a pressão dentro do bico: quando o bico acelera, o filamento demora a sair; quando desacelera (num canto, por exemplo), o filamento continua saindo por inércia e forma uma bolha no canto.

O avanço de pressão adianta ou atrasa o fluxo conforme a velocidade — e o resultado são cantos limpos, sem bolha e sem falha. O valor é calibrado com o modelo de **calibração de avanço de pressão** do menu *Calibration*: uma peça com vários cantos impressos com valores diferentes; escolha o valor do canto mais limpo.

- **Enable adaptive pressure advance (beta)** — desligado: quando ligado, o programa ajusta o avanço de pressão automaticamente conforme a velocidade. Ainda é experimental — use o valor fixo calibrado se quiser previsibilidade.

> **Atenção:** o avanço de pressão depende do filamento e da temperatura. Trocou de material ou mudou a temperatura em mais de 10 °C? Recalibre.

## 8.6 Resfriamento: o quarto elemento

O resfriamento aparece na aba *Cooling* do filamento (Capítulo 3, seção 3.3) e decide a qualidade de balanços, pontes e detalhes pequenos:

- **Min print speed** — 20 mm/s: o piso de velocidade — abaixo disso, o bico ficaria parado derretendo a peça.
- **Force cooling for overhangs and bridges** — ligado, com limiar de 50% e ventoinha a 100% em balanços e pontes externas.
- **Ventiladores auxiliares da Kobra S1** — o ventilador de peça auxiliar (P2) a 60% nas camadas normais, e o ventilador da caixa (P3) com filtragem de ar ligada: 60% durante a impressão e 80% ao terminar.

Regras práticas:

- **PLA:** ventoinha alta (80–100%) — o PLA gosta de resfriamento.
- **PETG:** ventoinha média (40–60%) — resfriamento demais deixa as camadas fracas.
- **ABS/ASA:** ventoinha baixa ou desligada nas primeiras camadas — resfriamento demais causa empenamento.
- **Primeiras camadas:** ventoinha desligada ou baixa — a primeira camada precisa de calor para grudar.

## 8.7 O menu Calibration, em resumo

O menu *Calibration*, na barra superior, gera os modelos de teste do programa. Os principais:

| Teste | O que calibra | Quando usar |
|---|---|---|
| Flow rate | *Flow ratio* | Filamento novo, ou peças com excesso/falta de material |
| Pressure advance | *Pressure advance* | Cantos com bolha ou falha |
| Temperature | Temperatura do bico | Filamento novo |
| Retraction | Comprimento de retração | Fios entre as partes |
| Max volumetric speed | Velocidade volumétrica máxima | Antes de acelerar a impressão |

> **Dica:** calibre um filamento novo nesta ordem: temperatura, fluxo, avanço de pressão, retração. Cada teste depende do anterior estar certo — calibrar a retração com a temperatura errada dá um valor errado.

## 8.8 A calibração de fluxo, passo a passo

1. No menu *Calibration*, gere o modelo de **Flow rate** (calibração de fluxo).
2. Imprima o modelo com os padrões do filamento.
3. Meça as paredes do modelo com um paquímetro — ou observe: o trecho certo tem as paredes lisas, sem excesso e sem falhas.
4. Anote o valor do melhor trecho e coloque-o no *Flow ratio* do perfil do filamento.
5. Imprima um cubo de 20 mm e meça: se sair com 20,0 mm (±0,1 mm), o fluxo está certo.

> **Exemplo:** o modelo de fluxo tem trechos de 0,94 a 1,02. O trecho de 0,98 saiu com as paredes lisas e 20,0 mm medidos; o de 1,00 saiu com excesso e 20,2 mm; o de 0,96 saiu com falhas. O valor certo para esse rolo é 0,98 — que é, por coincidência, o padrão do PLA Anycubic.

## 8.9 A calibração de avanço de pressão, passo a passo

1. No menu *Calibration*, gere o modelo de **Pressure advance**.
2. Imprima o modelo com o fluxo já calibrado.
3. Observe os cantos: o valor certo é o do canto mais limpo — sem bolha (avanço baixo demais) e sem falha (avanço alto demais).
4. Coloque o valor no *Pressure advance* do perfil do filamento.
5. Imprima um cubo de 20 mm e olhe os cantos: devem estar retos, sem bolha e sem falha.

## 8.10 A calibração de retração, passo a passo

1. No menu *Calibration*, gere o modelo de **Retraction** (torre de retração).
2. Imprima com a temperatura já calibrada.
3. Observe os fios entre as torres: o valor certo é o menor comprimento em que os fios somem.
4. Coloque o valor no *Retraction length* (aba *Setting Overrides* do filamento).
5. Se os fios persistirem no menor valor sem fios, baixe a temperatura 5 °C e repita — retração e temperatura trabalham juntas.

## 8.11 A velocidade volumétrica máxima, passo a passo

1. No menu *Calibration*, gere o modelo de **Max volumetric speed**.
2. Imprima o modelo — ele tem trechos impressos com volumes crescentes.
3. Observe onde a extrusão começa a falhar (linhas falhando, superfície áspera): o valor certo é o último trecho bom.
4. Coloque o valor no *Max volumetric speed* do perfil do filamento.
5. Só depois disso suba as velocidades da aba *Speed* — agora elas vão acontecer de verdade.

## 8.12 Ventoinha por material

| Material | Primeiras camadas | Demais camadas | Balanços e pontes |
|---|---|---|---|
| PLA | 0% | 80–100% | 100% |
| PLA+ / PLA High Speed | 0% | 80–100% | 100% |
| PETG | 0% | 40–60% | 80–100% |
| ABS / ASA | 0% | 0–20% | 40–60% |
| TPU | 0% | 50–80% | 80% |
| PC | 0% | 0–20% | 40% |

A regra geral: materiais que encolhem (ABS, ASA, PC) pedem pouca ventoinha; materiais que precisam de acabamento (PLA) pedem muita. A primeira camada sempre pede ventoinha baixa ou desligada — ela precisa de calor para grudar.

> **Atenção:** ventoinha demais em ABS/ASA causa empenamento (problema 11.2) e delaminação (problema 11.8). Se a peça de ABS empenar, a primeira suspeita é a ventoinha — não a mesa.

## 8.13 Secando o filamento: quando, como e quanto tempo

Todo filamento absorve umidade — uns mais (nylon, TPU, PETG), outros menos (PLA, ABS). Os sinais de filamento úmido: estalos durante a impressão, superfície com bolhas e furinhos, fios que não somem com retração, peças frágeis.

| Material | Temperatura de secagem | Tempo |
|---|---|---|
| PLA | 45–50 °C | 4–6 horas |
| PLA+ | 45–50 °C | 4–6 horas |
| PETG | 60–65 °C | 4–6 horas |
| ABS / ASA | 65–70 °C | 4–6 horas |
| TPU | 50–55 °C | 4–6 horas |
| PC | 75–85 °C | 6–8 horas |
| Nylon (PA) | 70–80 °C | 6–12 horas |

Use um secador de filamento próprio — ou um forno com termostato confiável e circulação de ar. Nunca seque PLA acima de 60 °C: ele amolece e gruda no rolo. Depois de seco, guarde em saco fechado com sílica — o rolo seco volta a absorver umidade em dias, se ficar exposto.

O ACE Pro seca os rolos enquanto imprime (Capítulo 10, seção 10.8) — se você tem um, deixe o rolo nele.

## 8.14 Temperatura ambiente: o fator esquecido

A temperatura do ambiente muda o resultado da impressão — e não está em nenhum perfil:

- **Ambiente frio (abaixo de 18 °C):** ABS e ASA empenam mais; a primeira camada esfria rápido demais e gruda pior. Imprima com a impressora fechada ou aqueça o ambiente.
- **Ambiente quente (acima de 30 °C):** PLA pode amolecer no extrusor (heat creep) e entupir — principalmente em impressões longas. Ventile o ambiente e confira o resfriamento do extrusor.
- **Corrente de ar:** janela aberta, ventilador ou ar-condicionado soprando na impressora causam empenamento e delaminação — principalmente em ABS/ASA. Imprima longe de correntes de ar.

> **Exemplo:** a mesma peça em ABS impressa no verão e no inverno sai diferente — no inverno, com o ambiente a 15 °C, os cantos levantam; no verão, a 28 °C, a peça sai perfeita. A diferença não é o perfil — é o ambiente. Anote a temperatura do ambiente no seu diário de impressão (Capítulo 11, seção 11.22) e você verá o padrão.

## 8.15 O diário de impressão: anote para não repetir o erro

Um caderno (ou uma planilha) com uma linha por impressão vale mais que qualquer perfil salvo:

- Data, modelo, material e marca do rolo.
- Perfil usado, temperatura do bico e da mesa, altura de camada.
- Tempo e filamento (da prévia) e tempo real.
- Resultado: bom, com defeito (qual?) ou falha.
- O que você mudou em relação à última impressão.

Em poucas semanas, o diário mostra os seus padrões: qual rolo dá problema, qual perfil funciona para cada material, quanto tempo as suas peças levam de verdade. E quando um defeito aparecer, você saberá o que mudou desde a última peça boa.

## 8.16 A torre de temperatura, em detalhe

A torre de temperatura é o teste mais útil para um filamento novo. O passo a passo completo:

1. **Gere o modelo:** no menu *Calibration*, escolha a torre de temperatura e defina a faixa — para PLA, de 190 a 230 °C, de 5 em 5 °C (9 andares). Para PETG, de 220 a 260 °C.
2. **Imprima** com os padrões do filamento — não mude mais nada.
3. **Observe cada andar:**
   - **Fios entre as partes:** o andar está quente demais.
   - **Camadas separando ou falhas:** o andar está frio demais.
   - **Ponte caída no andar:** a temperatura está alta demais para pontes.
   - **Superfície lisa, sem fios, camadas grudadas:** a temperatura certa.
4. **Escolha o andar melhor** e coloque a temperatura dele no perfil — a temperatura da primeira camada 10 °C acima, as demais no valor escolhido.
5. **Confirme** imprimindo uma peça pequena (um cubo de 20 mm) na temperatura escolhida.

> **Exemplo:** a torre de PLA Anycubic de 190 a 230 °C: o andar de 190 °C saiu com as camadas separando; o de 200 °C saiu bom, com poucos fios; o de 210 °C saiu perfeito — sem fios, sem falhas; o de 220 °C saiu com fios; o de 230 °C saiu com muitos fios e cantos arredondados. A temperatura certa é 210 °C — que é o padrão do perfil. A torre confirmou o perfil em vez de mudá-lo, e agora você sabe que o seu rolo está dentro do esperado.

## 8.17 Quando a torre falha: lendo os defeitos

Se nenhum andar da torre sair bom, o problema não é a temperatura:

- **Todos os andares com fios:** a retração está errada (Capítulo 8, seção 8.10) ou o filamento está úmido (seção 8.13).
- **Todos os andares com falhas:** o fluxo está baixo (seção 8.8) ou o bico está parcialmente entupido (Capítulo 11, problema 11.3).
- **Todos os andares com a ponte caída:** o resfriamento está fraco (seção 8.6) — confira a ventoinha.
- **A torre descolou da mesa:** a primeira camada está ruim (Capítulo 11, problema 11.7) — resolva a aderência antes de calibrar a temperatura.

A ordem importa: primeiro a aderência, depois a temperatura, depois o fluxo, depois o avanço de pressão, depois a retração (seção 8.7). Calibrar fora de ordem dá valores errados.

## 8.18 O extrusor e o hotend: como funcionam

Entender o hardware ajuda a entender os parâmetros. O caminho do filamento:

1. **O rolo** alimenta o filamento.
2. **O extrusor** (na Kobra S1, de extrusão direta, montado no cabeçote) empurra o filamento com uma engrenagem — é ele que faz a retração (puxa o filamento para trás) e o avanço de pressão (compensa a pressão).
3. **O tubo de PTFE** (se houver) guia o filamento até o hotend.
4. **O hotend** tem três partes: o dissipador (frio, com ventilador), a garganta (a transição entre o frio e o quente) e o bloco aquecedor com o bico (quente, 200–260 °C).
5. **O bico** funde o filamento e o deposita na mesa.

Os defeitos mais comuns do hardware:

- **Entupimento no bico:** resíduo carbonizado ou filamento com umidade (Capítulo 11, problema 11.3).
- **Entupimento na garganta (heat creep):** o calor sobe da parte quente para a fria e o filamento amolece antes da hora — acontece em ambientes quentes ou com o ventilador do dissipador fraco. A solução é ventilar o ambiente e conferir o ventilador do dissipador.
- **Tubo de PTFE deformado:** a ponta do tubo, perto do hotend, deforma com o calor ao longo do tempo — o filamento trava ali. Troque o tubo a cada 1–2 kg de filamento, ou quando o problema aparecer.
- **Bico gasto:** o furo alarga com o uso (Capítulo 11, seção "Quando o problema não está no fatiador") — troque a cada 6 meses, ou antes, se imprimir materiais abrasivos.

> **Dica:** a retração curta das Kobra (0,8 mm) existe porque a extrusão é direta — o motor está no cabeçote, perto do bico. Em impressoras Bowden (motor longe, tubo longo), a retração é de 4–6 mm. Não copie valores de retração de impressoras Bowden para a sua Kobra — nem o contrário.

## 8.19 A janela de impressão do filamento

Cada filamento tem uma "janela" de temperatura em que imprime bem — fria demais, as camadas não grudam; quente demais, o filamento escorre e faz fios. A janela do PLA Anycubic é 190–240 °C, mas a janela *útil* é menor: 200–220 °C. Fora dela, a peça sai ruim mesmo que o filamento "funda".

Como achar a sua janela:

1. Imprima a torre de temperatura (seção 8.16) na faixa completa do fabricante.
2. Anote o andar mais frio que saiu bom e o andar mais quente que saiu bom — essa é a sua janela.
3. Use o meio da janela como temperatura padrão, e os extremos como limites: mais frio para peças com detalhes finos (menos fios), mais quente para peças grandes (melhor aderência entre camadas).

> **Exemplo:** a torre de PLA de 190 a 230 °C saiu boa de 200 a 220 °C. A janela é 200–220 °C, e o meio é 210 °C. Para uma miniatura com detalhes, use 205 °C (menos fios); para uma peça grande que precisa de resistência entre camadas, use 215 °C (melhor fusão). A mesma lógica vale para todos os materiais.

## 8.20 O fluxo e a pressão: o teste do cubo oco

O teste mais simples para o fluxo e o avanço de pressão é o cubo oco:

1. Imprima um cubo de 25 × 25 × 25 mm, sem topo, com 1 parede e sem preenchimento (o modo vaso desligado — o cubo tem 4 paredes verticais, não uma espiral).
2. Meça a espessura da parede com o paquímetro: ela deve ser igual à largura de linha configurada (0,42 mm, no padrão).
3. Se a parede sair mais fina (0,38 mm), o fluxo está baixo — suba o *Flow ratio* em 0,02.
4. Se a parede sair mais grossa (0,46 mm), o fluxo está alto — desça o *Flow ratio* em 0,02.
5. Confira os cantos do cubo: se houver excesso de material (uma bolha) no canto, o avanço de pressão está baixo — suba o *Pressure advance* em 0,005. Se houver falta de material no canto (um buraco), o avanço de pressão está alto — desça em 0,005.

Repita até a parede medir 0,42 mm e os cantos saírem limpos. O cubo oco é o teste de fluxo mais barato que existe — e o mais preciso, porque não há preenchimento nem topo para mascarar o resultado.

## 8.21 A temperatura da mesa em detalhe

A mesa quente tem dois papéis: grudar a primeira camada e manter as camadas de baixo quentes para não empenar. A temperatura certa por material (Kobra S1, mesa Smooth e Textured PEI):

| Material | Mesa (PEI) | Mesa (Cool Plate) |
|---|---|---|
| PLA | 55 °C | 35 °C |
| PLA+ | 55–60 °C | 35 °C |
| PETG | 70–80 °C | — |
| ABS/ASA | 90–100 °C | — |
| TPU | 50–60 °C | — |
| PC | 90–110 °C | — |

A mesa muito quente deforma a base (elephant foot, Capítulo 4, seção 4.4) e a mesa muito fria descola a peça (Capítulo 11, problema 11.1). Se a peça empenar nas bordas (warping), suba a temperatura da mesa em 5 °C — e, se não resolver, use brim (Capítulo 5, seção 5.6) ou feche a impressora (ABS e ASA pedem câmara fechada).

> **Atenção:** a Cool Plate (mesa fria) só serve para PLA e PLA+ — e pede temperatura baixa (35 °C). Usar a Cool Plate com PETG ou ABS descola a peça no meio da impressão. Confira o tipo de mesa selecionado no perfil do filamento (Capítulo 3, seção 3.3) antes de imprimir.

## 8.22 O filamento e a umidade do ambiente

A umidade do ar onde você imprime muda o resultado — e muda durante o dia:

- **Dias úmidos (chuva, umidade acima de 70%):** o filamento absorve umidade durante a impressão, mesmo que tenha saído seco do secador. O sintoma é o stringing que aparece no meio da impressão, depois de horas imprimindo bem.
- **Dias secos:** o filamento fica seco por mais tempo — e a impressão sai mais limpa.
- **O ACE Pro e a secagem:** o ACE Pro seca os rolos durante a impressão — use a função de secagem nos dias úmidos (Capítulo 10, seção 10.16).
- **A câmara fechada:** a Kobra S1 é fechada — a câmara mantém o ar mais seco que o ambiente, porque o calor da mesa e do bico seca o ar interno. Em dias muito úmidos, feche a impressora e deixe a câmara aquecer antes de imprimir.

> **Dica:** se o stringing aparecer só nos dias de chuva, o problema não é o perfil — é a umidade. Seque o rolo e imprima com a câmara fechada.

## 8.23 A temperatura e o tempo de impressão

A temperatura do bico não muda o tempo de impressão diretamente — mas muda indiretamente, de duas formas:

- **Temperatura alta, fluxo alto:** filamento mais quente flui mais fácil — a velocidade volumétrica máxima (Capítulo 7, seção 7.7) pode subir, e a impressão pode ir mais rápido sem under-extrusion.
- **Temperatura baixa, resfriamento rápido:** filamento mais frio endurece mais rápido — as camadas pequenas podem ser impressas mais rápido sem deformar, porque o resfriamento é mais eficiente.

Na prática, a temperatura é um ajuste de qualidade, não de velocidade. Não suba a temperatura para imprimir mais rápido — suba a altura de camada (Capítulo 4, seção 4.15) ou calibre a velocidade volumétrica (Capítulo 8, seção 8.11). A temperatura certa é a do meio da janela (Capítulo 8, seção 8.19) — e o resto é velocidade.

## 8.24 A retração e o filamento flexível

O TPU é o filamento flexível — e a retração dele é diferente:

- **Retração curta:** o TPU é flexível e comprime dentro do extrusor — uma retração longa (como a de PLA) comprime o filamento e ele trava no tubo. Use retração curta (0,4–0,8 mm) e velocidade baixa (20–30 mm/s).
- **Velocidade baixa:** imprima TPU devagar (30–50 mm/s) — o filamento flexível não aguenta velocidade alta, ele dobra dentro do extrusor e entope.
- **Sem Bowden:** a Kobra S1 é de extrusão direta (Capítulo 8, seção 8.18) — o motor está no cabeçote, perto do bico. É o melhor tipo de extrusor para TPU — o filamento tem pouco caminho para dobrar.
- **Temperatura:** TPU imprime a 220–240 °C, com mesa a 50–60 °C (Capítulo 8, seção 8.21) — e sem ventoinha forte, para as camadas grudarem bem.

> **Exemplo:** uma capinha de celular em TPU: imprima a 40 mm/s, com retração de 0,5 mm a 25 mm/s, temperatura de 230 °C e mesa a 55 °C. A capinha sai flexível e resistente — e sem stringing, se o filamento estiver seco (Capítulo 8, seção 8.13).

## 8.25 A calibração e o diário

A calibração não é um evento — é um hábito. O diário (Capítulo 8, seção 8.15) é onde a calibração vive:

- **Cada rolo novo:** faça a torre de temperatura (Capítulo 8, seção 8.16) e anote a janela (Capítulo 8, seção 8.19).
- **Cada material novo:** calibre o fluxo (Capítulo 8, seção 8.20), o avanço de pressão (Capítulo 8, seção 8.9) e a retração (Capítulo 8, seção 8.10).
- **Cada problema:** anote no diário de falhas (Capítulo 11, seção "O diário de falhas") — o sintoma, os parâmetros e o que resolveu.
- **Cada acerto:** salve o perfil (Capítulo 3, seção 3.12) e anote no diário — o acerto de hoje é o ponto de partida de amanhã.

Depois de algumas semanas, o diário mostra o seu perfil ideal para cada material — e você para de calibrar do zero. A calibração é o investimento que paga-se sozinho: uma torre de temperatura de 30 minutos economiza horas de peças falhadas.

---

# Capítulo 9 — Acabamento: costura, ironing e superfícies

O acabamento é a diferença entre uma peça que parece impressa e uma peça que parece fabricada. Os ajustes moram em três lugares: na aba *Quality* (costura, Capítulo 4), na aba *Others* (ironing, fuzzy skin, spiral vase) e no perfil do filamento (resfriamento, Capítulo 8).

![A aba Others: brim, sequência de impressão, timelapse e fuzzy skin](imagens/cap-09-01.png)

## 9.1 Ironing: o topo liso como vidro

O *ironing* (passar a ferro) é uma segunda passada do bico quente sobre o topo da peça, sem depositar filamento (ou depositando muito pouco), que alisa a superfície superior. O topo fica liso, quase sem ver as linhas.

- **Ironing** — desligado por padrão. Ligue em *Others* (ou na aba de acabamento, conforme a versão) quando a superfície superior for a parte visível da peça.
- **Ironing fan speed** — -1% (usa o padrão do perfil): a ventoinha durante o ironing.

O ironing custa tempo — uma passada extra em todo o topo — e só vale nas superfícies planas e visíveis. Não use em peças funcionais que ninguém vai ver por cima, nem em topos pequenos.

> **Exemplo:** uma plaquinha com texto em relevo no topo: com ironing, o topo fica liso e o texto se destaca; sem ironing, o topo tem as linhas visíveis e o texto se perde. O custo é alguns minutos a mais.

## 9.2 Fuzzy skin: a textura fosca

O *fuzzy skin* (pele difusa) faz o bico vibrar levemente nas paredes externas, criando uma superfície rugosa e fosca — que esconde as linhas de camada e dá uma textura agradável ao toque. É ótimo para peças que vão ser manuseadas (cabos, empunhaduras, capas) e para esconder imperfeições de uma peça que não saiu perfeita.

- **Fuzzy skin** — *None* (desligado): os modos são *None*, *Outside walls* (só nas paredes externas) e *All walls*.
- **Fuzzy skin type** — o gerador: *Displacement* (deslocamento).
- **Noise type** — *Classic*: o tipo de ruído da vibração.
- **Point distance** — 0,8 mm: a distância entre os pontos da vibração. Menor = textura mais fina.
- **Thickness** — 0,3 mm: a espessura da vibração. Maior = textura mais marcada.
- **Apply fuzzy skin to first layer** — desligado: quando ligado, aplica a textura também na primeira camada (quase nunca vale a pena — a primeira camada precisa grudar lisa na mesa).

> **Dica:** fuzzy skin esconde linhas de camada, mas também esconde detalhes finos — não use em peças com texto pequeno ou detalhes de menos de 1 mm nas paredes externas.

## 9.3 Spiral vase: o vaso de parede única

O *Spiral vase* (vaso em espiral) imprime a peça numa única parede contínua, subindo em espiral sem parar — sem costura, sem retração, sem mudança de camada visível. É o modo certo para vasos e peças ocas de parede única.

- **Spiral vase** — desligado: ligue só em modelos feitos para isso (vasos, peças ocas, sem topo).
- **Print sequence** — *By layer* (por camada): o padrão — imprime uma camada de todos os objetos, depois a próxima. A outra opção, *By object* (por objeto), imprime um objeto inteiro antes de passar ao próximo — útil quando são várias peças iguais na mesa, porque cada uma termina antes, mas exige altura livre entre os objetos.

> **Atenção:** o modo *Spiral vase* ignora o topo, o preenchimento e as paredes múltiplas — ele imprime só a parede externa, em espiral. Não ligue em modelos comuns: a peça sai oca e sem topo.

## 9.4 Timelapse: o vídeo da impressão

- **Timelapse** — *Traditional*: o modo de timelapse. O programa (com a impressora) tira fotos em intervalos e monta um vídeo da impressão. O modo *Traditional* fotografa a cada camada; outros modos fotografam a cada intervalo de tempo. O timelapse não muda a peça — só o vídeo.

## 9.5 A costura, de novo — porque ela decide o acabamento lateral

A costura foi explicada no Capítulo 4, mas vale repetir aqui porque é o defeito de acabamento mais visível:

- *Aligned* é o melhor para quase tudo: uma linha reta e previsível, que você posiciona na parte de trás da peça girando o modelo na mesa.
- *Scarf joint seam (beta)* espalha a emenda — vale testar em peças de exposição, mas é experimental e pode mudar entre versões.
- Se a costura deixar um buraquinho ou uma bolha, ajuste o *Seam gap* (10% é o padrão) e a *Wipe speed* (80%).

## 9.6 O checklist do acabamento

Antes de imprimir uma peça de exposição, passe por esta lista:

1. **Parede externa** a 100–120 mm/s (Capítulo 7) — a superfície fica mais lisa.
2. **Altura de camada** 0,12–0,16 mm — as linhas somem.
3. **Ironing** ligado no topo visível.
4. **Costura** em *Aligned*, posicionada atrás.
5. **Resfriamento** certo para o material (Capítulo 8).
6. **Filamento seco** — filamento úmido deixa a superfície cheia de bolhas e estalos (Capítulo 11, problema 11.15).

> **Exemplo:** a mesma peça impressa duas vezes — uma com os padrões (*Standard*, 0,20 mm, parede externa a 200 mm/s) e outra com acabamento (0,12 mm, parede externa a 100 mm/s, ironing) — parece ter saído de impressoras diferentes. O tempo dobra, mas para uma peça de exposição, vale.

## 9.7 Ironing: os ajustes que importam

O ironing tem dois ajustes principais, além de ligar/desligar:

- **Velocidade do ironing:** mais devagar = topo mais liso, mas mais tempo. O padrão do programa é um bom ponto de partida — só mexa se o topo sair com marcas de passada.
- **Fluxo do ironing:** quanto filamento sai durante a passada. Pouco demais não alisa; muito demais deixa excesso. O padrão funciona para PLA — para PETG, reduza um pouco.

O ironing funciona melhor em topos planos e grandes. Em topos pequenos ou com muitos detalhes, ele não tem área para trabalhar — e o tempo extra não vale a pena.

## 9.8 O acabamento da base: a mesa decide

A base da peça copia a mesa onde foi impressa:

- **Mesa lisa (*Smooth Plate*):** base lisa e brilhante.
- **Mesa texturizada (*Textured PEI Plate*):** base com textura — esconde pequenas falhas da primeira camada e gruda melhor.
- **Mesa fria (*Cool Plate*):** base lisa, com menos brilho.

Se a base da peça é a parte visível (uma plaquinha, por exemplo), imprima-a para cima — a base fica na mesa e o topo, com ironing, fica visível. Se as duas faces são visíveis, escolha a mesa conforme o acabamento que você quer na base.

## 9.9 Pós-processamento: lixa, massa e tinta

Nenhum ajuste de fatiador substitui o pós-processamento em peças de exposição:

1. **Lixa:** comece com lixa 220 para tirar as marcas de camada e de suporte, e termine com 400–600 para alisar. Lixe sempre com a peça seca e, de preferência, com máscara — o pó de PLA e ABS irrita as vias respiratórias.
2. **Massa:** massa acrílica ou massa para plástico nas falhas e nas linhas de camada mais marcadas. Lixe depois de seca.
3. **Primer:** uma demão de primer (fundo) uniformiza a superfície e mostra as falhas que restam. Lixe de novo onde aparecerem.
4. **Tinta:** tinta acrílica em spray ou pincel. Duas demãos finas valem mais que uma grossa.

> **Exemplo:** uma miniatura impressa a 0,12 mm, lixada com 220 e 400, com primer e duas demãos de tinta acrílica, não mostra nenhuma linha de camada a 30 cm de distância. O mesmo modelo sem pós-processamento mostra as linhas de longe.

## 9.10 Comparando acabamentos: o teste das três peças

Imprima o mesmo modelo três vezes e compare:

1. **Padrão** (0,20 mm, parede externa a 200 mm/s, sem ironing): rápido, linhas visíveis.
2. **Qualidade** (0,12 mm, parede externa a 100 mm/s, sem ironing): linhas quase invisíveis, tempo dobrado.
3. **Qualidade + ironing** (0,12 mm, parede externa a 100 mm/s, ironing ligado): topo liso como vidro, tempo triplicado.

Guarde as três peças lado a lado. Na próxima peça de exposição, você saberá exatamente o que cada ajuste custa — e o que ele entrega.

## 9.11 Filamentos especiais: silk, matte, wood e flexível

Os filamentos especiais mudam o acabamento sem mudar o modelo:

- **Silk (seda):** acabamento brilhante e metálico — ótimo para peças decorativas. Pede temperatura um pouco mais alta que o PLA comum e velocidade mais baixa (o brilho some se imprimir rápido demais). Use 200–220 °C e parede externa a 100 mm/s.
- **Matte (fosco):** acabamento fosco, sem brilho — esconde as linhas de camada melhor que o PLA comum. É o filamento de escolha para peças de exposição que não vão ser pintadas.
- **Wood (madeira):** PLA com pó de madeira — textura e cheiro de madeira, e aceita lixa e verniz como madeira. Pede bico de 0,5–0,6 mm (o pó entope bico de 0,4 mm com facilidade) e temperatura de 200–220 °C. Na versão 2.0.0.7, há perfis de PLA Wood para Kobra 3 Max, Kobra 3 Max V2, Kobra S1, Kobra S1 Max e Kobra X.
- **TPU (flexível):** peças que dobram — capinhas, juntas, pés de borracha. Imprima devagar (30–50 mm/s), com retração curta (0,5 mm) ou desligada, e sem Bowden longo. O TPU absorve umidade rápido — seque antes de imprimir.
- **Transparente / translúcido:** peças que deixam passar luz (luminárias, difusores). Use altura de camada fina (0,12 mm) e paredes grossas (3–4) — a transparência vem das paredes, não do preenchimento. Na versão 2.0.0.7, há perfil de PETG Translucent para os modelos citados acima.

> **Atenção:** filamentos com partículas (madeira, fibra de carbono, metal, glow-in-the-dark) desgastam o bico de latão. Para imprimir esses materiais com frequência, use bico de aço endurecido — e anote no perfil do filamento que ele pede bico de aço.

## 9.12 O teste da parede: comparando velocidades

Imprima o cubo de 25 mm três vezes, mudando só a velocidade da parede externa, e compare as laterais:

1. **Parede externa a 200 mm/s (padrão):** a lateral tem pequenas ondulações, visíveis de perto, principalmente nos cantos.
2. **Parede externa a 120 mm/s:** a lateral fica visivelmente mais lisa; as ondulações somem.
3. **Parede externa a 80 mm/s:** a lateral fica quase perfeita — mas o tempo aumenta.

A diferença de tempo entre 200 mm/s e 120 mm/s, num cubo de 25 mm, é de poucos minutos. Numa peça de exposição, vale a pena; numa peça funcional, não. O teste mostra o custo exato — e você decide com números, não com achismo.

## 9.13 O acabamento lateral e o ghosting

O ghosting (Capítulo 11, problema 11.9) é o defeito de acabamento lateral mais comum — e o mais confundido com problema de fatiador. As ondulações perto dos cantos são vibração da máquina, não parâmetro de qualidade. Antes de mexer na velocidade da parede externa, confira:

1. A impressora está numa mesa firme?
2. Os parafusos da estrutura estão apertados?
3. As correias estão firmes?

Se as três respostas forem sim e o ghosting continuar, baixe a aceleração (Capítulo 7, seção 7.8) e a velocidade de deslocamento — nessa ordem.

## 9.14 Lixando sem estragar a peça

A lixa é o acabamento mais barato — e o mais fácil de estragar a peça se for usada errada:

1. **Comece com lixa 220** para tirar as marcas de camada e de suporte. Lixe sempre no mesmo sentido, com movimentos leves — sem pressionar.
2. **Passe para a 400** quando as marcas sumirem. A 400 alisa a superfície.
3. **Termine com a 600** (ou 800) para o acabamento final, antes do primer ou da tinta.
4. **Lixe a seco** — lixar molhado entope a lixa com o pó do plástico.
5. **Use máscara** — o pó de PLA e de ABS irrita as vias respiratórias. Lixe num lugar ventilado.
6. **Não lixe detalhes finos** — letras pequenas, relevos e cantos vivos somem com a lixa. Proteja-os com fita crepe antes de lixar o resto.

> **Exemplo:** uma peça lixada com 220, 400 e 600, com primer e tinta, não mostra nenhuma linha de camada. A mesma peça lixada só com 220 mostra as marcas da lixa — piores que as linhas de camada. A progressão de lixas é o segredo: cada lixa tira as marcas da anterior.

## 9.15 O topo e a base: o teste das camadas sólidas

Imprima o cubo de 25 mm três vezes, mudando só o número de camadas de topo, e compare:

1. **3 camadas de topo:** o topo mostra o preenchimento por baixo — pequenos buracos e linhas visíveis.
2. **5 camadas de topo (padrão):** o topo sai fechado e liso.
3. **8 camadas de topo:** o topo sai igual ao de 5 — sem diferença visível.

O teste mostra que 5 camadas são suficientes para fechar o topo com altura de camada 0,20 mm (1 mm de topo sólido). Com altura de camada 0,28 mm, 4 camadas já dão 1,12 mm — e com 0,12 mm, 8 camadas dão 0,96 mm. A regra é a espessura: **1 mm de topo sólido** (e 0,6 mm de base) é o suficiente na maioria dos casos. Mais que isso é filamento gasto sem ganho.

## 9.16 O acabamento com resina

Para peças de exposição com acabamento de alto nível, a resina epóxi (ou resina UV) é o passo além do primer:

1. Lixe a peça com 220 e 400 (Capítulo 9, seção 9.14).
2. Aplique uma camada fina de resina epóxi com pincel, cobrindo toda a superfície.
3. Deixe curar conforme o fabricante (geralmente 24 horas para a epóxi, minutos para a UV com a lâmpada).
4. Lixe com 600 e 800 para tirar as imperfeições da resina.
5. Pinte com tinta acrílica ou spray.

A resina preenche as linhas de camada e deixa a superfície lisa como vidro — é o acabamento usado em miniaturas e réplicas. O custo é o tempo (a cura) e o cuidado (a resina é tóxica antes de curar — use luvas e ventile o ambiente).

> **Atenção:** a resina epóxi e a resina UV são tóxicas antes de curar — use luvas, óculos e ventile o ambiente. Nunca toque na resina líquida com a pele nua.

## 9.17 O acabamento e a cor da mesa

A base da peça copia a textura da mesa — e a cor do filamento muda a aparência da base:

- **Mesa texturizada:** a base sai com textura granulada, que esconde as linhas da primeira camada. É o acabamento mais bonito para a base — e o mais usado.
- **Mesa lisa:** a base sai lisa e brilhante, quase como vidro. É o acabamento mais liso — mas mostra qualquer falha da primeira camada.
- **Filamentos claros na mesa lisa:** a base sai brilhante e translúcida — bonita, mas mostra as falhas.
- **Filamentos escuros na mesa texturizada:** a base sai fosca e uniforme — o acabamento mais discreto.

> **Dica:** se a base da peça é a parte visível (uma plaquinha, um porta-copos), imprima com a base na mesa lisa — a base sai lisa e brilhante, sem precisar de lixa. Se a base fica escondida, use a mesa texturizada — ela gruda melhor (Capítulo 6, seção 6.14).

## 9.18 O acabamento com massa

Para peças com falhas grandes (buracos, marcas de suporte profundas, emendas), a massa para plástico (ou massa corrida) é o acabamento:

1. Lixe a peça com 220 para abrir a superfície (Capítulo 9, seção 9.14).
2. Aplique a massa com espátula, cobrindo as falhas — uma camada fina é suficiente.
3. Deixe secar conforme o fabricante (geralmente 30 minutos a 2 horas).
4. Lixe com 400 e 600 até a superfície ficar lisa.
5. Aplique primer e pinte (Capítulo 9, seção 9.9).

A massa preenche as falhas que a lixa não tira — e deixa a peça pronta para pintar. O custo é o tempo de secagem — e o cuidado de não aplicar massa demais, que depois precisa ser lixada.

> **Atenção:** a massa para plástico tem cheiro forte e poeira ao lixar — use máscara e ventile o ambiente. E nunca aplique massa em peças que vão sofrer esforço — a massa não tem resistência mecânica, só acabamento.

## 9.19 O acabamento e a durabilidade

O acabamento não é só beleza — ele protege a peça:

- **Primer e tinta:** protegem o plástico do sol e da umidade (Capítulo 5, seção 5.21) — uma peça pintada dura mais que uma peça sem pintura.
- **Verniz:** o verniz transparente protege sem mudar a cor — é o acabamento recomendado para peças que ficam expostas.
- **Resina:** a resina epóxi (Capítulo 9, seção 9.16) veda a superfície — a peça fica impermeável e mais resistente a impactos.
- **Lixa:** a lixa sozinha não protege — ela só alisa. Uma peça lixada e sem pintura absorve umidade e degrada como uma peça sem acabamento.

> **Exemplo:** uma peça para o jardim: imprima em ASA, lixe com 400, aplique primer e pinte com tinta acrílica, e finalize com verniz. A peça dura anos no sol e na chuva. A mesma peça sem acabamento degrada em meses.

## 9.20 O acabamento e a segurança

O pós-processamento tem riscos — e é bom conhecê-los:

- **Lixar:** o pó de PLA e ABS irrita as vias respiratórias — use máscara e lixe num lugar ventilado (Capítulo 9, seção 9.14).
- **Resina:** a resina epóxi e a resina UV são tóxicas antes de curar — use luvas e óculos, e ventile o ambiente (Capítulo 9, seção 9.16).
- **Massa:** a massa para plástico tem cheiro forte e poeira ao lixar — use máscara e ventile (Capítulo 9, seção 9.18).
- **Tinta spray:** a tinta spray tem solventes — use-a ao ar livre ou num lugar muito ventilado, com máscara.
- **Ferramentas:** o alicate e a espátula cortam — corte sempre para longe do corpo, e guarde as ferramentas fora do alcance de crianças.

> **Atenção:** o pós-processamento é a parte mais perigosa da impressão 3D — mais que a impressão em si. Máscara, luvas e ventilação são obrigatórios, não opcionais.

## 9.21 O acabamento e a montagem

Peças impressas em várias partes precisam ser montadas — e a montagem é parte do acabamento:

- **Cola:** a cola de cianoacrilato (supercola) gruda PLA e PETG bem — aplique pouco, segure 30 segundos e deixe curar 24 horas. A cola quente não gruda bem em PLA — evite.
- **Parafusos:** parafusos autoatarraxantes funcionam em furos impressos — faça o furo 0,5 mm menor que o parafuso (Capítulo 5, seção 5.20) e aperte devagar, para não rachar a peça.
- **Encaixes:** encaixes de pressão (snap-fit) funcionam bem em PETG — o material flexiona sem quebrar. Em PLA, os encaixes são mais frágeis — deixe folga maior (Capítulo 5, seção 5.9).
- **Lixa antes de colar:** lixe as superfícies de contato antes de colar — a cola gruda melhor na superfície áspera que na lisa.

> **Exemplo:** uma caixa impressa em duas partes (base e tampa, Capítulo 13, seção 13.21): cole as divisórias internas com cianoacrilato, lixe as bordas de contato e teste o encaixe da tampa antes de colar. A montagem é a última chance de corrigir — depois de colado, não descola.

---

# Capítulo 10 — Multicolor e ACE Pro: cores, trocas e desperdício

A impressão multicolor troca de filamento no meio da impressão — para peças com duas ou mais cores, ou com material de suporte diferente do material da peça. Nas impressoras Kobra compatíveis, quem gerencia os rolos é o **ACE Pro**, a unidade de troca automática de filamentos da Anycubic (até 8 cores, com mais de uma unidade).

![A aba Multimaterial: torre de purga e para onde vai o filamento da troca](imagens/cap-10-01.png)

## 10.1 Adicionando um segundo filamento

Na seção *Filament* da barra lateral, clique no `+` para adicionar um slot. Cada slot é um rolo: escolha o material e a cor de cada um. Com dois slots, a barra mostra "1 Anycubic PLA" e "2 Anycubic PLA" — e o botão *Flushing volumes* aparece no cabeçalho da seção.

![Dois slots de filamento e o botão Flushing volumes, que só aparece com mais de um filamento](imagens/cap-10-02.png)

Para pintar o modelo: selecione a parte que vai ter outra cor (por objeto, por camada ou com a ferramenta de pintura) e escolha o slot correspondente. O programa mostra a peça colorida na mesa — confira na prévia antes de imprimir.

> **Dica:** comece com duas cores num modelo simples — um cubo com o topo de outra cor, por exemplo. A lógica da troca de cor é a mesma para 8 cores; o que muda é o tempo e o desperdício.

## 10.2 A torre de purga (prime tower)

Toda troca de cor deixa filamento da cor anterior dentro do bico. A **torre de purga** (*prime tower*) é uma torre impressa ao lado da peça, onde o bico deposita o filamento da troca até a cor nova sair limpa.

- **Prime tower — Enable** — ligado: a torre de purga está ativa.
- **Width** — 30 mm: a largura da torre.
- **Prime volume** — 30 mm³: o volume de filamento depositado na torre a cada troca.

Sem a torre, a cor anterior contamina a peça — um filete da cor antiga aparece no começo da camada nova. Com a torre, a contaminação vai para a torre, não para a peça.

## 10.3 Para onde vai o filamento da troca (flushing)

Nem todo o filamento da troca precisa ir para a torre. O programa pode "esconder" parte dele dentro da peça, onde ninguém vê:

- **Flush into objects' infill** — desligado: quando ligado, o filamento da troca vai para o preenchimento interno da peça. Economiza filamento, mas pode aparecer na superfície se o preenchimento estiver perto da parede.
- **Flush into objects' support** — ligado: o filamento da troca vai para os suportes. Como os suportes são descartados, é filamento "de graça" — a melhor economia.

Os **volumes de purga** (*Flushing volumes*) definem quanto filamento é purgado em cada troca de cor — e podem ser calculados automaticamente pelo programa (opção *Flushing volumes: Calculate flushing volume through Anycubic Slicer Next*, nas configurações gerais). Na versão 2.0.0.7, a Anycubic otimizou os volumes de purga de PLA e PETG na Kobra X — menos mistura de cores entre trocas.

> **Exemplo:** uma peça com 50 trocas de cor e 30 mm³ por troca usa 1.500 mm³ só de purga — cerca de 2 g de filamento. Ligar o *Flush into objects' support* e o *Flush into objects' infill* corta boa parte desse desperdício, porque o filamento da troca vira suporte e preenchimento em vez de lixo.

## 10.4 O custo real da impressão multicolor

Toda troca de cor custa três coisas:

1. **Filamento** — a purga (torre + flush).
2. **Tempo** — cada troca para a impressão, purga, e retoma. Cinquenta trocas podem dobrar o tempo.
3. **Risco** — cada troca é uma chance de falha (filamento que não carrega, purga insuficiente).

Antes de imprimir uma peça com muitas trocas, olhe a prévia: o painel *Line Type* mostra o tempo total, e a torre de purga aparece na mesa. Se o tempo dobrou por causa das trocas, considere simplificar o modelo — menos trocas, cores por camada em vez de por detalhe.

> **Atenção:** um problema conhecido da versão 2.0.0.7 na Kobra X: as estatísticas de uso de filamento ficam invertidas quando o segundo slot começa a ser usado nas camadas superiores — o programa mostra o consumo trocado entre os slots. A peça sai certa; só o relatório fica errado. A solução temporária é colocar um cubinho de 2 × 2 × 0,2 mm atribuído ao slot 2 já na primeira camada — assim os dois slots começam juntos e as estatísticas ficam certas.

## 10.5 Filamento de suporte

Em impressoras com mais de um slot, o suporte pode ser impresso com outro material — por exemplo, um filamento solúvel, que se dissolve em água e deixa a superfície apoiada perfeita. No perfil do filamento, as opções *Soluble material* e *Support material* marcam o papel de cada filamento. Na prática, para a maioria dos usuários, o suporte é impresso com o mesmo PLA da peça — e o Capítulo 6 cobre os ajustes.

## 10.6 O fluxo de trabalho multicolor

1. Adicione os slots de filamento (`+` na seção *Filament*).
2. Atribua as cores às partes do modelo.
3. Confira a torre de purga na mesa e os volumes de purga (*Flushing volumes*).
4. Ligue o *Flush into objects' support* (e o *infill*, se a peça permitir).
5. Fatie e olhe a prévia: conte as trocas e o tempo total.
6. Imprima uma peça pequena de teste com duas cores antes de uma peça grande com oito.

## 10.7 Pintando o modelo: por objeto, por camada e por pincel

O programa oferece três formas de atribuir cores:

- **Por objeto:** cada modelo (ou cada parte de um modelo dividido) recebe um slot. É o jeito mais simples — uma peça de cada cor.
- **Por camada:** as camadas de baixo numa cor, as de cima noutra. Use a ferramenta de pintura por camada na prévia — ou programe a troca numa camada exata (Capítulo 3, seção 3.16). É o jeito mais barato de fazer duas cores: uma só troca.
- **Por pincel (pintura):** pinte diretamente sobre o modelo na mesa, com pincel de tamanho ajustável. É o jeito de colorir detalhes — olhos, letras, logotipos — sem dividir o modelo.

> **Exemplo:** uma plaquinha com o nome em relevo: pinte o relevo com a cor 2 e o resto com a cor 1. O programa troca de cor só nas camadas do relevo — poucas trocas, efeito grande.

## 10.8 O ACE Pro: como funciona

O ACE Pro é a unidade de troca automática de filamentos da Anycubic: ele guarda até 4 rolos (e aceita mais de uma unidade, até 8 cores) e troca o filamento sozinho durante a impressão. Ele também seca os rolos enquanto imprime — o que ajuda contra a umidade (Capítulo 11, problema 11.15).

Para usar o ACE Pro:

1. Carregue os rolos nas baias do ACE Pro.
2. No programa, os slots de filamento passam a corresponder às baias — sincronize a lista com o botão de sincronizar (seção *Filament*).
3. Atribua as cores e fatie normalmente — o programa gera as trocas e o ACE Pro executa.

O firmware do ACE Pro é atualizado pelo Workbench, junto com o firmware da impressora.

## 10.9 Volumes de purga por par de cores

Nem toda troca precisa da mesma purga. A regra:

| Troca | Purga necessária |
|---|---|
| Cor clara para cor clara parecida | Pouca |
| Cor escura para cor escura parecida | Pouca |
| Cor clara para cor escura | Média |
| Cor escura para cor clara | Muita (a cor escura contamina fácil) |
| PLA para PLA | Padrão (30 mm³) |
| PLA para PETG (ou o contrário) | Mais — e confira a temperatura de purga |

No botão *Flushing volumes*, ajuste a purga por par de cores — em vez de um valor único para todas as trocas. Trocar de preto para branco com a purga de branco para preto deixa a peça branca manchada de cinza.

> **Atenção:** trocar de material no meio da impressão (PLA para PETG, por exemplo) pede mais purga e temperaturas compatíveis — os dois materiais precisam fundir na mesma faixa. Na dúvida, não misture materiais na mesma peça: use cores do mesmo material.

## 10.10 Quando a impressão multicolor não vale a pena

A impressão multicolor custa tempo, filamento e risco (seção 10.4). Antes de fazer uma peça com muitas cores, considere:

- **Pintar depois:** imprimir numa cor só e pintar com tinta acrílica é mais rápido e mais barato que 50 trocas de cor — e o acabamento fica melhor em detalhes pequenos.
- **Imprimir as partes separadas:** imprimir cada parte na sua cor e montar depois elimina as trocas — e cada parte pode ter o perfil ideal para ela.
- **Usar duas cores por camada:** em vez de colorir detalhes, faça a base numa cor e o topo noutra — uma só troca.

A impressão multicolor brilha em peças com poucas trocas e cores bem separadas — logotipos, plaquinhas, peças com duas ou três cores por camada. Para peças com dezenas de trocas, o custo raramente vale o efeito.

## 10.11 Suporte solúvel: quando o suporte comum não basta

Em peças com cavidades internas ou geometrias complexas, o suporte comum não sai — ele fica preso dentro da peça. A solução é o suporte solúvel: um filamento que se dissolve em água (PVA, para PLA) ou em solvente específico, deixando a superfície apoiada perfeita.

Para usar:

1. Carregue o filamento solúvel num slot do ACE Pro e o filamento da peça noutro.
2. No perfil do filamento solúvel, marque *Soluble material* e *Support material*.
3. Configure o suporte para usar o material de suporte (o programa faz isso quando o perfil está marcado).
4. Imprima normalmente. Depois, mergulhe a peça em água (PVA) e aguarde dissolver — de algumas horas a um dia, conforme o tamanho do suporte.

O suporte solúvel custa mais que o suporte comum (o filamento é caro e a dissolução demora), mas é a única forma de imprimir cavidades internas com acabamento bom. Para a maioria das peças, o suporte em árvore basta — reserve o solúvel para os casos em que o suporte comum não sai.

> **Atenção:** o filamento solúvel absorve umidade muito rápido — mais que qualquer outro. Guarde-o em saco fechado com sílica e seque antes de usar, ou ele entope o bico e não dissolve direito.

## 10.12 Oito cores: planejando uma peça multicolor grande

Com o ACE Pro e mais de uma unidade, dá para imprimir com até 8 cores. Mas uma peça com 8 cores e centenas de trocas pode levar um dia inteiro — e gastar mais filamento em purga que na peça. O planejamento:

1. **Conte as trocas antes de imprimir:** a prévia mostra o tempo total. Se as trocas dobrarem o tempo, simplifique.
2. **Agrupe as cores por camada:** cores que aparecem nas mesmas camadas trocam mais vezes; cores separadas por camada trocam uma vez só.
3. **Use o flush no suporte e no preenchimento** (seção 10.3) — com 8 cores, a economia é grande.
4. **Imprima uma versão de teste pequena** com as mesmas cores e o mesmo número de trocas por camada — e confira se as cores saem limpas.
5. **Confira o ACE Pro antes:** todos os rolos carregados, sem nó, com os slots sincronizados no programa.

> **Exemplo:** um modelo com 8 cores, 200 trocas e 30 mm³ de purga por troca usa 6.000 mm³ de purga — cerca de 7,5 g de filamento só de purga, além do tempo de cada troca (cerca de 30–60 segundos por troca, ou 2–3 horas a mais). Se a peça em si usa 50 g e leva 5 horas, a purga e as trocas quase dobram o custo. Vale a pena? Para uma peça de exposição, sim; para um protótipo, imprima numa cor só e pinte depois.

## 10.13 A torre de purga em detalhe

A torre de purga parece desperdício — mas é o que garante as cores limpas. Os ajustes:

- **Largura (30 mm):** torres mais largas são mais estáveis (não caem durante a impressão), mas usam mais filamento. Em peças altas, suba a largura para 35–40 mm.
- **Volume de purga (30 mm³):** o volume por troca. Troca de cor escura para clara pede mais purga; de clara para escura, menos. Ajuste por par de cores no botão *Flushing volumes*.
- **Posição:** a torre fica ao lado da peça, na mesa. Se ela cair durante a impressão, a purga vai para a peça — confira a aderência da torre (ela usa as mesmas configurações de brim que a peça, se necessário).

> **Exemplo:** uma peça com 100 trocas e 30 mm³ por troca usa 3.000 mm³ de purga na torre — cerca de 3,7 g de PLA. Ligando o *Flush into objects' support* e o *Flush into objects' infill*, metade dessa purga vai para o suporte e o preenchimento — e a torre usa só o resto.

## 10.14 A calibração das cores: quando a cor não sai como esperado

A cor da peça impressa nem sempre é a cor do rolo — e há três motivos:

1. **A purga insuficiente:** a cor anterior contamina a nova. Aumente o volume de purga (*Flushing volumes*) para aquele par de cores.
2. **A espessura da parede:** cores claras sobre preenchimento escuro (ou o contrário) mudam de tom. Com 2 paredes, a cor do preenchimento aparece através da parede — suba para 3–4 paredes nas peças multicolor.
3. **A temperatura:** filamento quente demais escurece levemente; frio demais fica opaco. Use a temperatura do meio da janela (Capítulo 8, seção 8.19).

> **Exemplo:** uma peça branca com o interior preto: com 2 paredes, o branco sai acinzentado — o preto aparece através. Com 4 paredes, o branco sai branco. O custo é um pouco mais de filamento nas paredes — e vale a pena quando a cor importa.

## 10.15 A manutenção do ACE Pro

O ACE Pro é um equipamento mecânico — e precisa de manutenção:

- **Os tubos de PTFE:** confira se estão soltos ou deformados — um tubo deformado trava o filamento na troca e a impressão para.
- **Os rolos:** guarde-os secos (Capítulo 3, seção 3.17) — o ACE Pro seca os rolos, mas não faz milagre com um rolo encharcado.
- **A secagem:** use a função de secagem do ACE Pro antes de imprimir com um rolo que ficou aberto — o filamento seco imprime melhor e faz menos fios.
- **A limpeza:** tire o pó do compartimento dos rolos regularmente — o pó pode entrar no tubo e entupir o bico.

> **Dica:** se a troca de cor falhar repetidamente no mesmo slot, troque o rolo de slot — se o problema mudar de slot, é o rolo; se ficar no mesmo slot, é o tubo ou o mecanismo daquele slot.

## 10.16 O ACE Pro e a secagem

O ACE Pro não é só um trocador de filamento — ele também seca os rolos:

- **A secagem durante a impressão:** o ACE Pro mantém os rolos aquecidos e secos enquanto imprime — o filamento chega seco ao bico, mesmo em dias úmidos.
- **A secagem antes da impressão:** coloque o rolo no ACE Pro e ligue a secagem por algumas horas antes de imprimir — o rolo úmido volta a imprimir bem (Capítulo 8, seção 8.13).
- **A temperatura de secagem:** use a temperatura do material (Capítulo 8, seção 8.13) — PLA a 45–50 °C, PETG a 60–65 °C, ABS a 65–70 °C. Secar quente demais deforma o rolo e o filamento.
- **O tempo de secagem:** 4–6 horas para PLA e PETG, 6–12 horas para nylon. Não adianta secar por 30 minutos — a umidade está dentro do filamento, não só na superfície.

> **Exemplo:** um rolo de PETG aberto há um mês, guardado sem sílica, faz stringing em todas as impressões. Depois de 6 horas de secagem no ACE Pro a 65 °C, o mesmo rolo imprime limpo — sem mudar nenhum parâmetro. A secagem é o ajuste mais barato que existe.

## 10.17 A pintura e o fatiamento

A pintura multicolor (Capítulo 10, seção 10.7) muda o fatiamento — e é bom saber como:

- **A pintura por objeto:** cada objeto tem uma cor — o fatiamento é simples, com poucas trocas.
- **A pintura por camada:** as camadas de baixo numa cor, as de cima noutra — uma só troca, no meio da impressão.
- **A pintura por pincel:** os detalhes pintados à mão geram muitas trocas — cada região pintada é uma troca de filamento por camada. Uma peça com 5 cores pintadas à mão pode ter centenas de trocas.
- **O custo:** cada troca é purga (Capítulo 10, seção 10.13) — e a purga é filamento e tempo. Antes de pintar, confira a estimativa: o tempo e o consumo da peça pintada contra a peça sem pintura.

> **Exemplo:** uma miniatura pintada à mão com 4 cores: 200 trocas, 30 mm³ por troca, 6.000 mm³ de purga — 7,5 g de PLA só de purga, e o tempo dobra. A mesma miniatura com 2 cores por camada: 1 troca, 30 mm³ de purga — e o efeito é quase o mesmo, de longe.

## 10.18 O multicolor e o custo

A impressão multicolor custa mais — e é bom saber quanto, antes de imprimir:

- **O filamento da purga:** cada troca é purga (Capítulo 10, seção 10.13) — e a purga é filamento jogado fora. Uma peça com 200 trocas e 30 mm³ por troca usa 6.000 mm³ de purga — 7,5 g de PLA.
- **O tempo da troca:** cada troca leva segundos — a troca de filamento, a purga e a retomada. 200 trocas podem acrescentar 30–60 minutos à impressão.
- **O custo total:** some o filamento da peça, o filamento da purga e o tempo — e compare com a peça sem pintura (Capítulo 10, seção 10.17). Se o custo dobrar para um efeito pequeno, pinte a peça depois (Capítulo 9, seção 9.9) — a tinta é mais barata que a purga.
- **A economia:** use *Flush into objects' infill* e *Flush into objects' support* (Capítulo 10, seção 10.5) — a purga vai para o preenchimento e o suporte, e o desperdício cai pela metade.

> **Exemplo:** uma plaquinha de duas cores (Capítulo 13, seção 13.4): 1 troca, 30 mm³ de purga, 0,04 g de PLA — o custo é zero. Uma miniatura pintada à mão com 4 cores: 200 trocas, 7,5 g de purga, 1 hora a mais — o custo é alto. A primeira vale a pena; a segunda, só se a peça for de exposição.

---

# Capítulo 11 — 20 problemas comuns, com causa e solução

## Introdução: como diagnosticar antes de consertar

Quase todo defeito tem mais de uma causa possível. A tentação é mexer em cinco parâmetros de uma vez e torcer — e quando a peça sai boa, você não sabe o que funcionou. Na semana seguinte, o problema volta e você começa do zero.

O método deste capítulo vale para os 20 problemas abaixo:

1. **Olhe a peça com calma.** Anote onde o defeito aparece, quando ele começa e se acontece sempre ou só às vezes.
2. **Suspeite da causa mais comum primeiro.** Cada problema lista as causas da mais comum para a menos comum. Comece pela primeira — na maioria das vezes, é ela.
3. **Mude UMA coisa por vez.** Ajuste um parâmetro, imprima uma peça pequena de teste (um cubo de calibração, por exemplo) e compare.
4. **Anote o que mudou.** Registre o que você ajustou, em que direção e qual foi o resultado.

## Antes de mexer em qualquer parâmetro: as cinco verificações de 2 minutos

Antes de abrir a lista, passe por estas cinco verificações — elas resolvem uma parte surpreendente dos defeitos.

1. **A mesa está limpa?** Passe o dedo: se houver poeira, gordura ou resíduo, lave a mesa com água morna e detergente neutro e seque bem. Mesa suja é a causa número um de descolamento (problema 11.1).
2. **O filamento no programa é o mesmo que está na impressora?** Confira o perfil na aba *Prepare*: material, marca e cor. Imprimir PETG com perfil de PLA — ou o contrário — dá errado em temperatura, aderência e fluxo ao mesmo tempo.
3. **O bico é o mesmo do perfil?** Se trocou o bico de 0,4 mm por um de 0,6 mm (ou o contrário) sem atualizar o perfil, todos os cálculos de fluxo e largura de linha saem errados.
4. **O filamento está seco?** Rolo aberto há semanas, dias úmidos ou estalos durante a impressão: suspeite de umidade (problema 11.15).
5. **A primeira camada saiu boa?** Acompanhe os primeiros minutos: linhas unidas, sem falhas e sem ondulação. Se a primeira camada está ruim, pare ali (problema 11.7).

Se as cinco passaram e o problema continua, abra o problema correspondente e siga as causas na ordem.

---

## 11.1 Peça descolando da mesa

**Você vê:** a peça começa bem, mas em algum momento se solta da mesa — inteira ou só de um lado — e a impressora continua imprimindo no ar, formando um emaranhado de filamento.

**Causa provável:** (1) mesa suja — gordura, poeira e resíduos, a causa número um; (2) primeira camada mal ajustada — bico longe demais da mesa; (3) mesa fria demais — PLA pede 55 °C na Kobra S1; (4) área de contato pequena — peças altas e estreitas; (5) corrente de ar ou ambiente frio.

**Faça:** (1) Lave a mesa com água morna e detergente neutro, esfregue com esponja macia, enxágue e seque bem. Em mesas texturizadas, água e detergente valem mais que álcool isopropílico. Depois, não toque na superfície. (2) Refaça o nivelamento; as linhas da primeira camada devem sair levemente achatadas e unidas, sem falhas. (3) Suba a mesa 5 °C por vez (por exemplo, de 55 para 60 °C no PLA). (4) Ative o *brim*: aba *Others*, *Brim type → Brim*, com 5–10 mm de largura. Para base muito pequena, use *Raft*. (5) Imprima longe de janelas e correntes de ar.

---

## 11.2 Warping — cantos levantados

**Você vê:** os cantos da base se levantam da mesa durante a impressão, como se a peça "encolhesse" para dentro. A base fica arqueada e, em casos graves, a peça descola por completo. Muito comum em peças grandes e planas, principalmente em ABS e ASA.

**Causa provável:** (1) contração do material ao resfriar — os cantos esfriam primeiro e puxam o resto para cima; (2) mesa fria demais — ABS e ASA pedem 90–110 °C; (3) ambiente frio ou com corrente de ar; (4) primeira camada fraca.

**Faça:** (1) Suba a mesa: ABS/ASA 95–110 °C; PETG 70–85 °C. Suba de 5 em 5 °C. (2) Ative o *brim* (largo, 8–15 mm) ou o *raft*. (3) Reduza a ventoinha nas primeiras camadas (perto de 0%). (4) Imprima com a impressora fechada (ou cubra uma impressora aberta), longe de janelas e ventiladores. (5) Se nada resolver, imprima em PLA — ele encolhe bem menos que o ABS.

[ILUSTRAÇÃO: foto de uma peça com os cantos da base visivelmente levantados, ao lado da mesma peça impressa com brim, com a base reta]

---

## 11.3 Entupimento do bico

**Você vê:** o filamento para de sair — ou sai em fio fino, irregular, com falhas. Às vezes a impressora continua se movendo sem depositar nada; outras vezes, o extrusor faz um "clique" repetido. Pode aparecer no meio de uma impressão que começou perfeita.

**Causa provável:** (1) resíduo carbonizado dentro do bico; (2) filamento com umidade ou de má qualidade; (3) bico frio demais para o material; (4) retração excessiva — o filamento quente endurece numa parte fria do extrusor e forma um tampão; (5) troca de material sem purga suficiente.

**Faça:** (1) Aqueça o bico na temperatura do material (cerca de 220 °C para PLA) e empurre o filamento manualmente até sair um fio contínuo. (2) Se não sair, faça um *cold pull*: aqueça, empurre o filamento, deixe esfriar até 90–100 °C e puxe de uma vez — ele traz a sujeira junto. Repita duas ou três vezes até a ponta sair limpa. (3) Em último caso, troque o bico — se o problema volta sempre, ele pode estar gasto ou com o furo alargado. (4) Depois de desentupir, suba o bico 5 °C e observe se o fluxo fica estável. (5) Reduza a retração se o entupimento acontece sempre no mesmo ponto: nas Kobra, com extrusão direta, 0,8 mm é o ponto de partida — acima de 1,2 mm, o risco de entupimento cresce.

---

## 11.4 Stringing — fios entre partes

**Você vê:** fios finos de plástico ligam uma parte da peça à outra, como teia de aranha. Aparecem onde o bico viaja de um ponto a outro sem imprimir — várias torres, buracos, partes separadas.

**Causa provável:** (1) retração insuficiente — o filamento escorre do bico durante o deslocamento; (2) bico quente demais; (3) filamento úmido — a umidade vira vapor e empurra o filamento para fora; (4) deslocamento lento — o bico demora a chegar ao próximo ponto.

**Faça:** (1) Suba o *Retraction length* cerca de 0,2 mm por vez, a partir de 0,8 mm. (2) Baixe o bico 5 °C por vez, até o menor valor em que o material ainda funde bem. (3) Ative o *Wipe while retracting*. (4) Aumente a *Travel speed* em torno de 10–20%. (5) Se os fios persistirem, seque o filamento (problema 11.15). A torre de retração do menu *Calibration* mostra o valor certo para o seu rolo.

[ILUSTRAÇÃO: foto de uma peça com fios finos de filamento ligando duas torres, ao lado da mesma peça impressa sem fios depois do ajuste de retração]

---

## 11.5 Under-extrusion — falhas, linhas faltando

**Você vê:** a peça sai com linhas falhando, paredes finas demais, furos inesperados e camadas incompletas. Contra a luz, dá para ver através das paredes. A peça fica frágil e, em casos graves, parece uma esponja.

**Causa provável:** (1) fluxo baixo — *Flow ratio* abaixo do certo para o rolo; (2) bico parcialmente entupido; (3) bico frio demais; (4) velocidade acima do que o bico consegue fundir (velocidade volumétrica acima de 16 mm³/s no PLA); (5) filamento patinando no extrusor (mola fraca ou filamento gasto).

**Faça:** (1) Calibre o fluxo (Capítulo 8, seção 8.4) — suba o *Flow ratio* de 0,02 em 0,02. (2) Limpe ou troque o bico (problema 11.3). (3) Suba o bico 5–10 °C. (4) Baixe as velocidades ou a altura de camada para ficar abaixo do teto volumétrico. (5) Confira se o filamento está sendo puxado sem patinar — se o extrusor clicar, o problema é mecânico, não de parâmetro.

---

## 11.6 Over-extrusion — excesso de material

**Você vê:** paredes inchadas, topo áspero com excesso de filamento, cantos com bolhas, dimensões maiores que o modelo. As camadas parecem "transbordar" umas sobre as outras.

**Causa provável:** (1) fluxo alto demais; (2) bico quente demais; (3) largura de linha grande demais para o bico.

**Faça:** (1) Calibre o fluxo — desça o *Flow ratio* de 0,02 em 0,02 (de 0,98 para 0,96, por exemplo). (2) Baixe o bico 5 °C. (3) Confira a largura de linha: 0,42 mm é o padrão para bico de 0,4 mm. (4) Imprima um cubo de 20 mm e meça: se sair com mais de 20,2 mm, o fluxo está alto.

---

## 11.7 Primeira camada ruim

**Você vê:** a primeira camada sai com linhas separadas, falhas, ondulação ou bolhas — ou não gruda e é arrastada pelo bico. Todo o resto da peça herda o problema.

**Causa provável:** (1) mesa desnivelada ou bico longe demais da mesa; (2) mesa suja ou fria; (3) primeira camada rápida demais; (4) *First layer height* baixa demais para o erro de nivelamento.

**Faça:** (1) Refaça o nivelamento da mesa e confira a distância do bico: as linhas da primeira camada devem sair levemente achatadas e unidas. (2) Lave a mesa (problema 11.1). (3) Baixe a *First layer speed* para 30–40 mm/s. (4) Suba a *First layer height* para 0,24 mm — uma primeira camada mais grossa perdoa erros de nivelamento. (5) Suba a mesa 5 °C e o bico da primeira camada para 220 °C (PLA).

> **Dica:** acompanhe os primeiros minutos de toda impressão. Se a primeira camada está ruim, pare ali — não adianta deixar 5 horas imprimindo sobre uma base ruim.

---

## 11.8 Camadas separando (delaminação)

**Você vê:** a peça separa em camadas — dá para ver as linhas de separação e, às vezes, abrir a peça com a mão, camada por camada. Acontece mais em peças altas e em ABS/ASA.

**Causa provável:** (1) bico frio demais — as camadas não fundem; (2) resfriamento forte demais — as camadas esfriam antes de grudar; (3) ambiente frio ou corrente de ar; (4) altura de camada grossa demais para o bico.

**Faça:** (1) Suba o bico 5–10 °C. (2) Reduza a ventoinha — em ABS/ASA, deixe perto de 0% nas primeiras camadas. (3) Imprima com a impressora fechada, longe de janelas. (4) Baixe a altura de camada para 0,20 mm ou menos.

---

## 11.9 Ghosting (ripples) — ondulações nas paredes

**Você vê:** ondulações ou "ecos" nas paredes, sempre perto de cantos e detalhes — como se a vibração do bico ficasse marcada na peça.

**Causa provável:** (1) aceleração alta demais; (2) velocidade de deslocamento alta demais; (3) impressora vibrando na mesa (mesa instável ou peças soltas).

**Faça:** (1) Baixe a aceleração de impressão (de 10000 para 5000 mm/s²) e observe. (2) Baixe a *Travel speed* de 300 para 200–250 mm/s. (3) Aperte os parafusos da impressora e coloque-a numa mesa firme — vibração mecânica não se resolve com parâmetro.

---

## 11.10 Z-seam visível demais

**Você vê:** uma linha vertical bem marcada na lateral da peça, com um pequeno buraco ou uma bolha em cada camada.

**Causa provável:** (1) costura em *Random* ou *Nearest*, espalhando a marca; (2) *Seam gap* inadequado; (3) retração na costura mal ajustada.

**Faça:** (1) Coloque a *Seam position* em *Aligned* e gire a peça na mesa para a costura cair atrás. (2) Ajuste o *Seam gap* (10% é o padrão — suba para 15% se houver buraco, desça para 5% se houver bolha). (3) Teste a *Scarf joint seam (beta)* em peças de exposição. (4) Confira a retração (problema 11.4).

[ILUSTRAÇÃO: foto da lateral de uma peça com a linha vertical da costura bem visível, ao lado da mesma peça com a costura alinhada e discreta]

---

## 11.11 Topo com falhas (pillowing)

**Você vê:** o topo da peça sai com buracos, afundado no meio, mostrando o preenchimento por baixo — como um travesseiro furado.

**Causa provável:** (1) poucas camadas de topo — 5 não bastam para o vão do preenchimento; (2) preenchimento esparso demais — o topo não tem onde se apoiar; (3) resfriamento insuficiente no topo.

**Faça:** (1) Suba as *Top shell layers* de 5 para 6–7. (2) Suba o preenchimento para 20–25%. (3) Aumente a ventoinha no topo. (4) Reduza a altura de camada — camadas mais finas fecham melhor o topo.

---

## 11.12 Pontes caindo

**Você vê:** as pontes (vãos entre dois pontos apoiados) saem caídas, com fios pendurados, em vez de retas.

**Causa provável:** (1) ponte longa demais sem suporte; (2) velocidade de ponte errada — devagar demais, o filamento cai; (3) resfriamento insuficiente; (4) fluxo alto demais na ponte.

**Faça:** (1) Pontes de até 10–15 mm saem sem suporte; acima disso, ligue o suporte ou divida o vão. (2) Confira a velocidade de ponte (50 mm/s externa é o padrão) e suba a ventoinha a 100% nas pontes. (3) Baixe o fluxo da ponte, se o perfil permitir. (4) Se a ponte é longa e aparece em muitas peças, considere redesenhar o modelo com um chanfro de 45° no lugar do vão reto.

---

## 11.13 Balanços deformados

**Você vê:** as partes inclinadas da peça saem deformadas, caídas ou com a superfície áspera e derretida.

**Causa provável:** (1) ângulo além do que o material aguenta sem suporte; (2) resfriamento fraco; (3) velocidade alta demais no balanço; (4) temperatura alta demais.

**Faça:** (1) Ligue o suporte em árvore (Capítulo 6) para balanços acima de 60°. (2) Confira o *Slow down for overhangs* (ligado) e as velocidades de balanço (0/50/30/10). (3) Suba a ventoinha em balanços para 100%. (4) Baixe o bico 5 °C. (5) Na versão 2.0.0.7, a Anycubic corrigiu a desaceleração incorreta em pontes e balanços pequenos — se os balanços pequenos saem deformados na 2.0.0.5, atualizar resolve.

---

## 11.14 Suporte que não sai (ou sai junto com a peça)

**Você vê:** o suporte gruda na peça e não sai — ou sai arrancando pedaços da superfície apoiada.

**Causa provável:** (1) *Top Z distance* pequena demais (0,18 mm é o padrão — menor gruda mais); (2) muitas camadas de interface; (3) suporte normal em vez de árvore numa peça com curvas.

**Faça:** (1) Suba o *Top Z distance* para 0,22 mm. (2) Reduza as *Top interface layers* para 1. (3) Troque o suporte normal pelo suporte em árvore. (4) Se a superfície apoiada ficar áspera demais, faça o contrário: *Top Z distance* 0,15 mm e 3 camadas de interface — e remova o suporte com alicate e lixa fina.

---

## 11.15 Filamento úmido — estalos, bolhas e fios

**Você vê:** estalos durante a impressão, superfície com bolhas e furinhos, fios que não somem com retração, peças frágeis. O rolo está aberto há semanas ou o tempo está úmido.

**Causa provável:** (1) o filamento absorveu umidade do ar — PLA, PETG e principalmente nylon e TPU absorvem água; (2) rolo guardado aberto, sem sílica.

**Faça:** (1) Seque o rolo: 45–50 °C por 4–6 horas para PLA (num secador de filamento ou forno com termostato confiável — nunca acima de 60 °C para PLA). PETG: 60–65 °C por 4–6 horas. (2) Guarde o rolo em saco fechado com sílica. (3) Se os estalos continuarem depois de seco, o rolo pode estar contaminado — teste outro rolo antes de mexer nos parâmetros.

[ILUSTRAÇÃO: foto da superfície de uma peça com bolhas e furinhos causados por filamento úmido, ao lado da mesma peça impressa com filamento seco]

---

## 11.16 Peça frágil — quebra fácil

**Você vê:** a peça quebra com pouco esforço, mesmo com preenchimento alto.

**Causa provável:** (1) orientação errada — o esforço cai entre as camadas (Capítulo 5, seção 5.4); (2) temperatura baixa — as camadas não fundem; (3) poucas paredes — o preenchimento sozinho não segura nada; (4) material errado para o uso — PLA quebra onde o PETG flexiona.

**Faça:** (1) Gire a peça para o esforço cair ao longo das camadas. (2) Suba o bico 5–10 °C. (3) Suba as paredes para 3–4 antes de subir o preenchimento. (4) Se a peça precisa flexionar sem quebrar, troque o PLA por PETG.

---

## 11.17 Dimensões erradas — furo pequeno, encaixe folgado

**Você vê:** os furos saem menores que o modelo e os encaixes não entram — ou entram folgados demais.

**Causa provável:** (1) contração do material ao esfriar; (2) fluxo alto (peça maior) ou baixo (peça menor); (3) falta de compensação de furo e contorno.

**Faça:** (1) Imprima um cubo de calibração de 20 mm com um furo de 10 mm e meça com paquímetro. (2) Ajuste o *X-Y hole compensation* (positivo aumenta o furo) e o *X-Y contour compensation* (positivo aumenta o contorno) de 0,05 em 0,05 mm. (3) Calibre o fluxo (problema 11.5/11.6) antes de compensar — fluxo errado imita erro de dimensão. (4) Para encaixes, desenhe com folga de 0,2–0,3 mm no modelo.

---

## 11.18 Elefante no pé (elephant foot)

**Você vê:** a base da peça fica mais larga que o resto — a primeira camada espremida forma uma "saia" ao redor da base.

**Causa provável:** (1) primeira camada espremida demais (bico perto demais da mesa); (2) mesa quente demais; (3) *Elephant foot compensation* em zero para a sua impressora.

**Faça:** (1) Suba o *Elephant foot compensation* para 0,1–0,2 mm (0,1 mm é o padrão da Kobra S1). (2) Confira o nivelamento — bico perto demais espreme a primeira camada. (3) Desça a mesa 5 °C.

---

## 11.19 Impressão parando no meio

**Você vê:** a impressão para no meio — a impressora para de se mover, ou continua se movendo sem depositar filamento, ou reinicia.

**Causa provável:** (1) entupimento (problema 11.3); (2) filamento enrolado no rolo ou preso; (3) pen drive com defeito ou arquivo corrompido; (4) queda de energia ou cabo USB solto; (5) cartão microSD com erro.

**Faça:** (1) Confira o bico (problema 11.3) e o rolo — desenrole um pouco de filamento e veja se ele sai livre. (2) Regrave o arquivo num pen drive (ou cartão) diferente e fatie de novo. (3) Se a impressora reinicia sozinha, confira a fonte de alimentação e a tomada — e não ligue outros aparelhos pesados no mesmo circuito durante impressões longas.

---

## 11.20 A peça sai boa, mas demora demais

**Você vê:** tudo funciona, mas uma peça simples leva horas.

**Causa provável:** (1) altura de camada fina demais para a peça; (2) preenchimento alto demais; (3) paredes demais; (4) velocidades baixas sem motivo; (5) suporte em toda a peça.

**Faça:** (1) Suba a altura de camada para 0,28 mm em peças funcionais (Capítulo 4). (2) Baixe o preenchimento para 10–15% e use o padrão *Lightning* em peças ocas (Capítulo 5). (3) Reduza as paredes para 2 onde a resistência permite. (4) Gire a peça para eliminar o suporte (Capítulo 6). (5) Confira o teto volumétrico (Capítulo 7) — subir as velocidades acima de 16 mm³/s no PLA não acelera nada. O Capítulo 12 detalha a economia de tempo e filamento.

## Diagnóstico por sintoma: o mapa rápido

Se você não sabe qual problema abrir, comece por esta tabela — encontre o sintoma e vá ao problema indicado.

| Sintoma | Vá para |
|---|---|
| Peça solta da mesa no meio da impressão | 11.1 descolamento |
| Cantos da base levantados | 11.2 warping |
| Filamento para de sair | 11.3 entupimento |
| Fios finos entre as partes | 11.4 stringing |
| Linhas falhando, paredes furadas | 11.5 under-extrusion |
| Paredes inchadas, topo áspero | 11.6 over-extrusion |
| Primeira camada com falhas ou sem grudar | 11.7 primeira camada |
| Peça separando em camadas | 11.8 delaminação |
| Ondulações perto dos cantos | 11.9 ghosting |
| Linha vertical marcada na lateral | 11.10 costura |
| Topo com buracos, afundado | 11.11 pillowing |
| Pontes caídas, com fios pendurados | 11.12 pontes |
| Balanços deformados | 11.13 balanços |
| Suporte grudado na peça | 11.14 suporte |
| Estalos, bolhas, superfície furada | 11.15 filamento úmido |
| Peça quebra fácil | 11.16 fragilidade |
| Furo pequeno, encaixe folgado | 11.17 dimensões |
| Base mais larga que o resto | 11.18 pé de elefante |
| Impressão para no meio | 11.19 parada |
| Tudo funciona, mas demora demais | 11.20 demora |

## Quando o problema não está no fatiador

Alguns defeitos não se resolvem com parâmetro nenhum:

- **Bico gasto:** depois de muitos quilos de filamento — ou poucos quilos de filamento com fibra de carbono — o furo do bico alarga. A peça sai com excesso de material e as paredes ficam imprecisas, e nenhum ajuste de fluxo resolve. Troque o bico.
- **Mesa empenada:** se a mesa estiver torta, nenhuma altura de primeira camada compensa — uma parte gruda e a outra não. Confira a mesa com uma régua de metal.
- **Correias frouxas:** camadas desalinhadas em X ou Y, com a peça "escorregando" para o lado, são correia frouxa ou polia solta — não é parâmetro.
- **Filamento de má qualidade:** diâmetro irregular (o rolo varia de 1,65 a 1,85 mm) faz o fluxo variar durante a impressão. Troque de rolo antes de mexer no fluxo.
- **Vibração da mesa:** a impressora numa mesa instável vibra e marca as paredes (problema 11.9). Troque a mesa de lugar antes de baixar a aceleração.

> **Dica:** quando um defeito aparece de repente numa impressora que imprimia bem, suspeite primeiro do que mudou por último: rolo novo, bico novo, mesa trocada, atualização do programa. O defeito quase sempre está na última mudança.

## Manutenção preventiva: o checklist

A maioria dos defeitos do Capítulo 11 é falta de manutenção. Um checklist simples, por frequência:

**Toda impressão:**

- Mesa limpa (água morna e detergente neutro, ou álcool isopropílico).
- Bico limpo por fora (escova de latão, com o bico quente).
- Filamento desenrolando livre, sem nó no rolo.

**Toda semana (ou a cada 5–10 impressões):**

- Limpeza da mesa com água e detergente.
- Conferir as correias: firmes, sem folga, sem desgaste.
- Conferir os parafusos das polias e da estrutura.
- Limpar os ventiladores de poeira.

**Todo mês (ou a cada 1–2 kg de filamento):**

- Lubrificar os eixos e fusos conforme o manual da impressora.
- Conferir o tubo de PTFE (se a sua impressora tiver): se estiver deformado ou escurecido na ponta, troque.
- Conferir o bico: se o furo estiver alargado ou a ponta gasta, troque.
- Nivelar a mesa e refazer a calibração de fluxo, se necessário.

**A cada 6 meses:**

- Trocar o bico (mesmo que pareça bom — o desgaste é gradual e você não percebe).
- Conferir as correias: se estiverem com os dentes gastos, troque.
- Limpar por dentro o extrusor e o dissipador de calor.

> **Exemplo:** uma impressora que imprimia bem e começou a falhar aos poucos — under-extrusion leve, paredes imprecisas — quase sempre é bico gasto ou tubo de PTFE deformado. Troque os dois e a impressora volta a imprimir como nova. O custo é de um bico e alguns minutos.

## Quando nada funciona: o reset dos perfis

Se você mexeu em muitos parâmetros e a peça só piora, volte ao zero:

1. **Crie um projeto novo** e importe o modelo de novo — sem os ajustes antigos.
2. **Escolha o perfil oficial** (*0.20mm Standard @AC KS1*, PLA Anycubic) — sem nenhum ajuste seu.
3. **Imprima o cubo de calibração** (Capítulo 5, seção 5.13) com o perfil oficial.
4. Se o cubo sair bom, o problema estava nos seus ajustes — refaça-os um por vez, a partir do oficial.
5. Se o cubo sair ruim com o perfil oficial, o problema é hardware ou filamento — bico, mesa, correias ou rolo (seção "Quando o problema não está no fatiador", acima).

O reset dos perfis resolve a maioria dos casos de "mexi em tudo e piorou". E a lição é: ajuste um parâmetro por vez e anote (Capítulo 8, seção 8.15) — assim você sabe o que voltar.

## O checklist da primeira impressão

Antes de imprimir pela primeira vez (ou depois de um longo tempo sem imprimir), passe por esta lista:

1. **A mesa está limpa?** Lave com água e detergente, seque bem (Capítulo 11, problema 11.1).
2. **O bico está limpo?** Tire o resíduo com a escova de latão, com o bico quente.
3. **O filamento está seco?** Se o rolo está aberto há semanas, seque-o (Capítulo 8, seção 8.13).
4. **O perfil está certo?** Impressora, filamento e processo — os três (Capítulo 3, seção 3.1).
5. **A primeira camada está boa?** Acompanhe os primeiros minutos (Capítulo 4, seção 4.10).
6. **O filamento está sobrando?** Confira o comprimento restante no rolo antes de imprimir uma peça grande (Capítulo 12, seção 12.3).

## O diário de falhas

O diário de impressão (Capítulo 8, seção 8.15) registra o que funcionou. O diário de falhas registra o que não funcionou — e é tão importante quanto:

1. **Fotografe a falha** — a foto mostra o sintoma (Capítulo 11, "Diagnóstico por sintoma").
2. **Anote os parâmetros** — perfil, material, temperatura, velocidade, umidade do ambiente.
3. **Anote a causa provável** — e o que você tentou para resolver.
4. **Anote o resultado** — resolveu? Piorou? Nada mudou?

Depois de algumas semanas, o diário de falhas mostra os padrões: o filamento que sempre dá stringing, o perfil que sempre descola, a temperatura que sempre falha. E o padrão é a resposta — você para de cometer o mesmo erro.

## A manutenção do bico

O bico é uma peça de desgaste — e a manutenção dele decide a qualidade da impressão:

1. **Limpeza a quente:** com o bico a 200 °C, passe a escova de latão para tirar o resíduo externo. Faça isso antes de cada impressão longa.
2. **Cold pull (puxada a frio):** aqueça o bico a 220 °C, empurre o filamento, esfrie até 90 °C e puxe o filamento com força — ele sai com o resíduo interno grudado. Repita até o filamento sair limpo.
3. **Troca do bico:** se o furo alargou (Capítulo 11, seção "Quando o problema não está no fatiador") ou o bico está entupido e o cold pull não resolveu, troque-o. Aqueça o bico a 200 °C antes de desenroscar — o plástico frio trava a rosca.
4. **Bico de aço endurecido:** se você imprime materiais abrasivos (PLA-CF, PETG-CF, PA6-CF), use bico de aço endurecido — o bico de latão desgasta em poucas horas com esses materiais.

> **Atenção:** nunca desenrosque o bico frio — a rosca pode travar e quebrar o bloco aquecedor. E nunca aperte o bico com o bloco frio — o aperto deve ser feito a quente, para vedar direito.

## A manutenção da mesa

A mesa é a base de tudo — e a manutenção dela decide se a primeira camada gruda:

1. **Limpeza regular:** lave a mesa com água morna e detergente neutro, seque bem (Capítulo 11, problema 11.1). Faça isso a cada 5–10 impressões, ou quando a aderência piorar.
2. **Não toque na mesa com os dedos:** a gordura da pele descola a peça. Segure a mesa pelas bordas.
3. **Não use álcool isopropílico sempre:** o álcool limpa, mas resseca o revestimento PEI com o tempo. Alterne água e detergente com álcool — e use o álcool só quando a mesa estiver muito suja.
4. **Troque a mesa quando gastar:** a mesa PEI perde a aderência com o tempo (meses de uso). Se a peça descolar mesmo com a mesa limpa, é hora de trocar a chapa.
5. **Nivelamento:** a Kobra S1 tem nivelamento automático — mas confira o nivelamento de vez em quando, principalmente depois de trocar a mesa ou o bico.

> **Dica:** tenha duas chapas de mesa — uma em uso e uma limpa de reserva. Quando a aderência piorar, troque a chapa e lave a suja com calma.

## O que fazer quando a impressora para no meio

A impressora parou no meio da impressão — e agora?

1. **Não desligue a impressora:** se a impressão pausou (filamento acabou, erro de temperatura, falta de energia), a impressora pode retomar — desligar perde a impressão.
2. **Filamento acabou:** troque o rolo (ou deixe o ACE Pro trocar automaticamente, Capítulo 3, seção 3.18) e retome a impressão.
3. **Falta de energia:** a Kobra S1 tem retomada após falta de energia — quando a energia voltar, a impressora pergunta se quer retomar. A retomada deixa uma marca na camada onde parou, mas salva a peça.
4. **Erro de temperatura:** se o bico ou a mesa esfriou, a impressão pode ter descolado — confira a peça antes de retomar. Se descolou, não adianta retomar: comece de novo.
5. **Espaguete detectado:** se a IA detectou espaguete (Capítulo 3, seção 3.9), a impressão pausou — confira a peça: se for um falso positivo, retome; se for espaguete de verdade, cancele e recomece.

> **Dica:** a melhor defesa contra a parada no meio é a prevenção — filamento suficiente no rolo (Capítulo 12, seção 12.3), mesa limpa (Capítulo 11, problema 11.1) e primeira camada boa (Capítulo 4, seção 4.10). A maioria das paradas no meio começa na primeira camada.

## A limpeza da impressora

A impressora suja imprime mal — e a limpeza regular evita a maioria dos problemas:

1. **O bico:** limpe com a escova de latão, com o bico quente (Capítulo 11, seção "A manutenção do bico").
2. **A mesa:** lave com água e detergente, seque bem (Capítulo 11, seção "A manutenção da mesa").
3. **As guias e os eixos:** tire o pó das guias lineares e dos eixos — o pó acumula e trava o movimento. Lubrifique conforme o manual da impressora.
4. **As correias:** confira se as correias estão firmes e limpas — correias frouxas ou sujas causam imprecisão (Capítulo 11, seção "Quando o problema não está no fatiador").
5. **O interior:** tire o pó do interior da impressora (principalmente da câmara fechada) — o pó pode entrar no bico e entupir.

> **Dica:** faça a limpeza a cada 10 impressões — ou uma vez por mês, se imprimir pouco. A limpeza leva 10 minutos — e evita horas de problemas.

---

# Capítulo 12 — Economia de filamento: onde cortar sem enfraquecer a peça

Filamento custa dinheiro, tempo e espaço. Este capítulo mostra onde cortar — e onde não cortar.

![A estimativa total da prévia: filamento, peso, custo e tempo da mesa inteira](imagens/cap-12-01.png)

## 12.1 Leia a prévia antes de imprimir

Depois de fatiar, o painel da direita mostra a estimativa total: filamento em metros e gramas, custo, tempo de preparo, tempo de impressão do modelo e tempo total. No projeto de demonstração deste guia (cubo, cilindro e esfera de 25 mm): 4,70 m, 14,02 g, custo 0,28, 23 min 47 s de impressão.

Use a prévia para comparar: mude um parâmetro, fatie de novo e veja quanto tempo e filamento você ganhou — ou perdeu. É o jeito mais rápido de aprender o custo de cada ajuste.

## 12.2 Os cinco cortes que mais economizam

1. **Preenchimento** — de 15% para 10% em peças decorativas, ou para *Lightning* em peças ocas. É o maior consumo de filamento depois das paredes.
2. **Altura de camada** — de 0,20 para 0,28 mm: menos camadas, menos tempo, menos filamento nas paredes (a largura de linha cobre a mesma área com menos passadas).
3. **Paredes** — de 3 para 2 onde a resistência permite. Cada parede a menos é uma volta inteira de filamento por camada.
4. **Suporte** — girar a peça para eliminar o suporte economiza o filamento do suporte e o tempo de imprimi-lo.
5. **Torre de purga** — em impressão multicolor, ligar o *Flush into objects' support* e o *Flush into objects' infill* (Capítulo 10) corta o desperdício da troca de cor.

## 12.3 Onde NÃO cortar

- **Topo e base** — poucas camadas de topo dão falhas (problema 11.11). Cinco camadas de topo custam pouco e evitam retrabalho.
- **Primeira camada** — economizar aqui é descolar a peça e perder a impressão inteira.
- **Paredes de peças funcionais** — uma peça que quebra é filamento jogado fora. É mais barato imprimir com 3 paredes uma vez do que imprimir com 2 paredes duas vezes.
- **Suporte necessário** — imprimir sem suporte um balanço que precisa dele é jogar a peça fora.

## 12.4 O preço do filamento no perfil

O custo estimado da prévia vem do campo *Price* do perfil do filamento (20 por quilo no PLA Anycubic). Se você usa outro filamento, atualize o preço no perfil — a estimativa passa a refletir o custo real, e a comparação entre materiais fica honesta.

> **Exemplo:** um rolo de PLA de 1 kg por R$ 100,00 custa R$ 0,10 por grama. Uma peça de 14 g custa R$ 1,40 de filamento. Uma peça de 140 g custa R$ 14,00 — aí vale a pena gastar 5 minutos ajustando o preenchimento antes de imprimir.

## 12.5 Aproveite a mesa

Imprimir várias peças juntas na mesma mesa economiza o tempo de aquecimento e de preparo — e, se a impressora tem *Print sequence → By object*, cada peça termina antes de a próxima começar. Mas atenção: se uma peça falhar e você estiver imprimindo por objeto, as outras já estão prontas; se estiver imprimindo por camada, uma falha pode derrubar a mesa inteira. Para peças pequenas iguais, imprima várias juntas; para peças grandes, imprima uma de cada vez.

> **Dica:** o recurso de pular peças do Workbench (Capítulo 3, seção 3.6) salva uma mesa com várias peças quando uma delas falha: você pula só a peça com problema e as outras continuam.

## 12.6 A conta da economia: um exemplo completo

Pegue o projeto de demonstração deste guia (cubo, cilindro e esfera de 25 mm) e compare os perfis:

| Perfil | Altura | Preenchimento | Paredes | Tempo | Filamento |
|---|---|---|---|---|---|
| Padrão (0,20 mm) | 0,20 mm | 15% Grid | 2 | 23 min 47 s | 14,02 g |
| Rápido (0,28 mm) | 0,28 mm | 10% Grid | 2 | ~15 min | ~11 g |
| Econômico (0,28 mm) | 0,28 mm | 5% Lightning | 2 | ~12 min | ~9 g |
| Qualidade (0,12 mm) | 0,12 mm | 15% Grid | 2 | ~40 min | ~15 g |

O perfil econômico corta quase metade do tempo e um terço do filamento — e as três peças continuam iguais por fora. A diferença só aparece se você quebrar as peças: a econômica é mais fraca por dentro. Para peças de teste e decoração, a economia vale; para peças funcionais, não.

## 12.7 Filamento de teste e de rascunho

Guarde os restos de rolo e os rolos baratos para os testes: calibrações, torres de temperatura, cubos de teste e protótipos. Use o rolo bom só na peça final. Um rolo de PLA barato para testes paga-se sozinho em poucas semanas — cada teste com o rolo bom é dinheiro jogado fora.

> **Exemplo:** uma torre de temperatura usa cerca de 15 g de filamento. Com o rolo bom (R$ 0,10/g), cada torre custa R$ 1,50. Com um rolo de teste (R$ 0,05/g), custa R$ 0,75. Em dez calibrações, a diferença paga um rolo de teste inteiro.

## 12.8 O custo da falha

A maior economia de filamento é não imprimir a peça duas vezes. Antes de uma impressão longa:

1. Confira a prévia (Capítulo 2, seção 2.5) — 30 segundos que salvam horas.
2. Imprima uma versão pequena de teste (escale para 50%) e confira os encaixes e os balanços.
3. Confira a primeira camada nos primeiros minutos.
4. Só então imprima a peça grande.

Uma peça grande que falha na metade custa o filamento da metade, o tempo da metade e a frustração inteira. O teste pequeno custa minutos.

## 12.9 Precificando uma peça impressa

Se você vende peças impressas, o preço precisa cobrir quatro coisas:

1. **Filamento:** peso (g) × preço por grama. Um rolo de 1 kg por R$ 100,00 custa R$ 0,10/g.
2. **Tempo de impressão:** tempo (h) × custo da hora da impressora. O custo da hora cobre energia, desgaste (bico, mesa, correias) e o capital da máquina. Um valor comum para impressoras de mesa é R$ 3,00–R$ 8,00 por hora.
3. **Tempo de trabalho:** modelagem, preparação, remoção de suporte, lixa e acabamento — cobre a sua hora de trabalho.
4. **Falhas:** uma margem para as peças que dão errado (5–10% do valor, no começo).

> **Exemplo:** uma peça de 50 g (R$ 5,00 de filamento), 3 horas de impressão (R$ 15,00 a R$ 5,00/hora), 30 minutos de acabamento (R$ 15,00 a R$ 30,00/hora) e 10% de margem de falha: R$ 5,00 + R$ 15,00 + R$ 15,00 = R$ 35,00, mais 10% = R$ 38,50. Se você cobrar só o filamento (R$ 5,00), está pagando para trabalhar.

A prévia do programa dá o filamento e o tempo — os dois primeiros itens da conta. Anote-os no diário de impressão (Capítulo 8, seção 8.15) e a precificação fica automática.

## 12.10 Energia elétrica: quanto custa imprimir

A impressora consome energia — e em impressões longas, a conta aparece:

- **Kobra S1 imprimindo PLA:** cerca de 100–150 W em média (o pico é no aquecimento inicial, 250–350 W).
- **Uma impressão de 10 horas:** cerca de 1,0–1,5 kWh.
- **Na tarifa média residencial (cerca de R$ 1,00/kWh):** R$ 1,00–R$ 1,50 por impressão de 10 horas.

Ou seja: a energia custa menos que o filamento na maioria das peças. Mas em impressões de 24–48 horas, some R$ 3,00–R$ 7,00 na conta — e inclua na precificação (seção 12.9). Materiais que pedem mesa quente (ABS/ASA a 100 °C) consomem mais que PLA a 55 °C.

> **Dica:** o aquecimento inicial é o pico de consumo — imprimir várias peças juntas numa mesa só (Capítulo 12, seção 12.5) divide o aquecimento por todas elas.

## 12.11 Comprando filamento: o que olhar

Nem todo rolo barato é bom negócio. Antes de comprar:

1. **Diâmetro consistente:** o rolo deve declarar 1,75 mm ±0,03 mm. Rolos com variação grande dão fluxo irregular (Capítulo 11, seção "Quando o problema não está no fatiador").
2. **Embalagem selada com sílica:** o rolo deve vir selado a vácuo, com sílica dentro. Rolo sem selo pode estar úmido desde a fábrica.
3. **Temperatura declarada:** o fabricante deve informar a faixa de temperatura do bico e da mesa. Rolo sem essa informação é aposta.
4. **Lote e validade:** filamento não vence, mas rolos velhos guardados sem selo absorvem umidade. Compre de lojas com giro alto.
5. **Preço por quilo:** compare o preço por quilo, não o preço do rolo — rolos de 500 g parecem baratos e custam o dobro por quilo.

> **Exemplo:** um rolo de PLA de 1 kg por R$ 90,00 (R$ 90,00/kg) contra um rolo de 500 g por R$ 55,00 (R$ 110,00/kg): o rolo "barato" custa 22% a mais por quilo. E um rolo de má qualidade que entope o bico e estraga duas impressões custa mais que a diferença de preço.

## 12.12 O rolo de teste e o rolo bom

Mantenha dois tipos de rolo:

- **Rolo de teste:** PLA barato, para calibrações, torres de temperatura, cubos de teste e protótipos. Não precisa ser bonito — precisa ser consistente.
- **Rolo bom:** o filamento da peça final — marca confiável, cor certa, seco e guardado com sílica.

A regra: nunca calibre com o rolo bom, e nunca imprima a peça final com o rolo de teste. Cada um tem o seu papel — e o rolo de teste paga-se sozinho em poucas semanas (Capítulo 12, seção 12.7).

## 12.13 O custo do tempo de impressão

O tempo é o recurso mais caro da impressão 3D — mais que o filamento. Uma impressora imprimindo uma peça não pode imprimir outra. Para usar o tempo bem:

- **Imprima à noite** as peças longas (Capítulo 7, seção 7.10) — o tempo noturno é "de graça".
- **Agrupe peças pequenas** na mesma mesa (Capítulo 12, seção 12.5) — o aquecimento e o preparo são divididos.
- **Teste pequeno antes da peça grande** (Capítulo 12, seção 12.8) — uma falha na peça grande custa horas; o teste custa minutos.
- **Não otimize o que não importa:** gastar 30 minutos ajustando parâmetros para economizar 10 minutos de impressão é perder tempo. Ajuste o que muda horas — altura de camada, preenchimento, suporte — e deixe o resto no padrão.

> **Exemplo:** uma peça de 10 horas: subir a altura de camada de 0,20 para 0,28 mm corta 3 horas. Baixar a parede externa de 200 para 150 mm/s acrescenta 20 minutos. O primeiro ajuste vale 3 horas; o segundo custa 20 minutos por um acabamento melhor. Faça os dois com os números na mão — e não o contrário.

## 12.14 O filamento e o meio ambiente

A impressão 3D gera resíduos — suportes, torres de purga, peças que falharam, sobras de rolo. O que fazer com eles:

- **Separe por material:** PLA, PETG e ABS não se misturam na reciclagem. Guarde as sobras separadas, por material.
- **PLA é compostável industrialmente** — mas não em composteira doméstica, e não no lixo orgânico. Na prática, o PLA vai para o lixo comum na maioria das cidades.
- **Reaproveite as sobras:** peças de teste e suportes podem virar material de enchimento, peças de treino para lixar e pintar, ou matéria-prima para quem recicla filamento em casa (com extrusora de filamento).
- **Reduza o desperdício na origem:** imprima menos suporte (Capítulo 6), menos purga (Capítulo 10) e menos testes desnecessários (Capítulo 12, seção 12.8) — o melhor resíduo é o que não existe.
- **Rolos vazios:** os carretéis de plástico podem ser reutilizados (algumas marcas vendem refil sem carretel) ou reciclados como plástico rígido.

## 12.15 O planejamento de uma série de peças

Quando você precisa imprimir várias peças iguais (para vender, para um projeto, para um evento), planeje antes:

1. **Imprima uma peça primeiro** e confira as medidas e o acabamento (Capítulo 12, seção 12.8).
2. **Ajuste o perfil** com base na primeira peça — e não mude mais nada.
3. **Calcule o custo total** — filamento, tempo, energia e falha (Capítulo 12, seção 12.9).
4. **Imprima em lotes** — a mesa cheia de peças iguais (Capítulo 12, seção 12.5) é mais eficiente que uma peça por vez.
5. **Monitore a primeira peça de cada lote** — se ela sair bem, o lote inteiro sai bem (mesmo perfil, mesmo filamento, mesma mesa).

> **Exemplo:** 20 chaveiros (Capítulo 13, seção 13.19): imprima um primeiro, confira o furo e o acabamento, ajuste o perfil, e imprima 4 lotes de 5 — cada lote com a primeira peça monitorada. O tempo total é menor que 20 impressões separadas, e o custo de falha é de um lote, não de vinte peças.

## 12.16 O orçamento de um projeto

Antes de começar um projeto grande (um conjunto de peças, uma série para vender, um presente), faça o orçamento:

1. **Filamento:** some o consumo de todas as peças (a prévia mostra o consumo de cada uma) e multiplique pelo preço do quilo (Capítulo 12, seção 12.9).
2. **Tempo:** some o tempo de todas as peças — e confira se cabe no seu prazo. Peças longas vão para a noite (Capítulo 7, seção 7.10).
3. **Energia:** some o consumo (Capítulo 12, seção 12.10).
4. **Falha:** reserve 5–10% de margem para peças que falharem (Capítulo 12, seção 12.9).
5. **Pós-processamento:** some o tempo de remover suporte, lixar e pintar (Capítulo 9, seção 9.14) — que pode ser maior que o tempo de impressão.

> **Exemplo:** um projeto com 10 peças de 50 g cada: 500 g de filamento (R$ 45,00), 30 horas de impressão, 3 kWh de energia (R$ 3,00), margem de falha de 50 g (R$ 4,50) e 5 horas de pós-processamento. Total: R$ 52,50 de material e energia, 35 horas de trabalho. Com o orçamento na mão, você decide se o projeto vale a pena — antes de gastar o primeiro grama de filamento.

## 12.17 O filamento e o prazo

Quando a peça tem prazo (um presente, um evento, uma entrega), o planejamento muda:

1. **Imprima a peça primeiro, o prazo depois:** fatie a peça e leia o tempo estimado — se o tempo não cabe no prazo, mude os parâmetros (altura de camada, preenchimento) antes de começar.
2. **Reserve tempo para a falha:** uma peça que falha no meio precisa ser reimpressa — reserve pelo menos o tempo de uma reimpressão no prazo.
3. **Imprima as peças críticas primeiro:** as peças mais importantes vão primeiro — se o prazo apertar, as peças menos importantes podem ficar para depois.
4. **Não mude o perfil no meio do prazo:** um perfil que funciona não se mexe — ajuste o perfil antes, com calma, e imprima com ele (Capítulo 12, seção 12.15).

> **Exemplo:** um presente com prazo de 3 dias: dia 1, imprima o teste e calibre; dia 2, imprima a peça final; dia 3, pós-processamento e margem para reimprimir se falhar. Quem deixa para o último dia imprime com pressa — e a pressa é a maior causa de falha.

## 12.18 O que fazer com as sobras

Todo rolo termina com sobras — 10 a 50 gramas que não dão para uma peça inteira. O que fazer com elas:

- **Peças pequenas:** chaveiros, marcadores, peças de teste — as sobras dão para várias peças pequenas (Capítulo 13, seção 13.19).
- **Torres de teste:** use as sobras para as torres de temperatura e os cubos de calibração (Capítulo 8, seção 8.16) — os testes não precisam do filamento bom.
- **Mistura de cores:** não misture rolos de cores diferentes no mesmo rolo — a cor muda no meio da peça. Mas as sobras de cores parecidas podem ser emendadas (com um emendador de filamento) para peças que não precisam de cor uniforme.
- **Descarte:** as sobras que não dão para nada vão para a reciclagem (Capítulo 12, seção 12.14) — separadas por material.

> **Dica:** pese as sobras antes de começar uma peça — a balança de cozinha resolve. Se a peça precisa de 40 g e o rolo tem 35 g, a impressão vai parar no meio (Capítulo 12, seção 12.3). Melhor saber antes do que no meio da impressão.

## 12.19 O que vender e o que não vender

Se você quer vender peças impressas, estas regras evitam problemas:

- **Venda o que você testou:** imprima a peça várias vezes antes de vender — a primeira peça boa não garante a décima (Capítulo 12, seção 12.15).
- **Não venda peças de segurança:** peças que seguram peso, que ficam no carro ou que protegem pessoas não devem ser vendidas sem testes de resistência — a impressão 3D caseira não tem certificação.
- **Não venda modelos de outros:** modelos baixados da internet têm licença — confira a licença antes de vender (a maioria é para uso pessoal, não comercial).
- **Precifique com o custo real:** filamento, tempo, energia, falha e pós-processamento (Capítulo 12, seção 12.9) — e o seu tempo de trabalho. Vender abaixo do custo é prejuízo, não divulgação.
- **Seja honesto sobre o material:** diga o material (PLA, PETG, ASA) e as limitações (não aguenta sol, não aguenta água quente) — o cliente que sabe o que compra não devolve.

> **Exemplo:** um suporte de celular em PETG, 30 g de filamento, 1 hora de impressão, 15 minutos de pós-processamento: filamento R$ 2,70, energia R$ 0,30, máquina R$ 5,00, trabalho R$ 10,00, margem de falha R$ 1,00 — total R$ 19,00. Vender por R$ 15,00 é prejuízo; vender por R$ 29,90 é lucro justo.

---

# Capítulo 13 — Exemplos práticos passo a passo

## 13.1 O projeto de demonstração: cubo, cilindro e esfera

Este é o projeto usado em todo o guia. Reproduza-o para aprender o fluxo completo — do modelo vazio à peça impressa.

![O projeto de demonstração na mesa: cubo, cilindro e esfera de 25 mm, lado a lado](imagens/cap-13-01.png)

1. Abra a aba *Prepare*.
2. Clique com o botão direito num ponto vazio da mesa → *Add Primitive → Cube*. Um cubo de 25 × 25 × 25 mm aparece no centro da mesa.
3. Repita com *Cylinder* e com *Sphere*. O programa arruma as três peças sozinhas na mesa, lado a lado.
4. Confira a impressora (*Anycubic Kobra S1 0.4 nozzle*), o filamento (*Anycubic PLA*) e o processo (*0.20mm Standard @AC KS1*).
5. Clique em *Slice plate*. A aba *Preview* abre com o modelo fatiado.

![O projeto fatiado: as três peças em cores, com o tempo e o consumo no painel](imagens/cap-13-02.png)

6. Leia a estimativa: 125 camadas, 23 min 47 s de impressão, 4,70 m de filamento (14,02 g), custo 0,28.
7. Confira a prévia camada por camada com o controle de camada, à direita.
8. Exporte para o pen drive (menu ao lado do botão de impressão) ou envie pela nuvem/LAN — o botão *Remote Print* abre o diálogo de envio, com o nome da tarefa, o tempo, o consumo e a lista de impressoras disponíveis. Sem login e sem impressora na rede, ele mostra "No available printers found" — é o comportamento esperado.

![O diálogo Remote Print: nome da tarefa, tempo e consumo estimados, e a lista de impressoras — vazia sem login e sem impressora na rede](imagens/cap-13-04.png)

9. Imprima e observe a primeira camada.

> **Exemplo:** salve este projeto como `guia-demo.3mf` (*Ctrl + S*). Ele serve de base para todos os testes deste guia: mude um parâmetro, fatie de novo e compare o tempo e o consumo com os valores de referência (23 min 47 s, 14,02 g).

## 13.2 O primeiro Benchy

O 3DBenchy é o barquinho de teste mais usado do mundo — ele testa balanços, pontes, detalhes pequenos e acabamento numa só peça.

1. Botão direito na mesa → *Add Handy models → 3DBenchy*.
2. *Slice plate*. Com a Kobra S1 e PLA Anycubic, o Benchy dá cerca de 38 minutos e 11 g.
3. Imprima e compare com fotos de Benchys na internet: a chaminé, a proa, as janelas e o texto na popa mostram onde a sua impressora está bem — e onde precisa de ajuste.
4. Se o Benchy sair bom, a impressora está regulada. Se sair com defeitos, o Capítulo 11 diz o que cada defeito significa.

## 13.3 Uma peça funcional: suporte de celular

1. Importe ou modele um suporte de celular simples (base + apoio inclinado).
2. Oriente a peça: deite o apoio para o esforço cair ao longo das camadas (Capítulo 5, seção 5.4).
3. Configure: 3 paredes, 20% de preenchimento *Grid*, 5 camadas de topo, altura de camada 0,20 mm.
4. Se o apoio inclinado passar de 60°, ligue o suporte em árvore.
5. Fatie, confira a prévia (o suporte deve tocar só onde precisa) e imprima.
6. Teste com o celular: se flexionar demais, suba para 4 paredes e 30% de preenchimento.

## 13.4 Uma peça de exposição: plaquinha com texto

1. Use a primitiva *Text* (menu *Add Primitive*) para criar o texto, ou importe um modelo com texto em relevo.
2. Configure para acabamento (Capítulo 9): altura de camada 0,12–0,16 mm, parede externa a 100–120 mm/s, *Ironing* ligado no topo, costura em *Aligned* atrás.
3. Fatie e confira o tempo — o acabamento dobra o tempo, mas a peça é de exposição.
4. Imprima e compare com a mesma peça nos padrões: a diferença é visível.

## 13.5 Duas cores: cubo com topo colorido

1. Adicione um segundo slot de filamento (`+` na seção *Filament*) e escolha outra cor.
2. Selecione o cubo e pinte o topo com a segunda cor (ou divida o cubo por camada: as últimas camadas na cor 2).
3. Confira a torre de purga na mesa e ligue o *Flush into objects' support* (Capítulo 10).
4. Fatie e olhe a prévia: conte as trocas e o tempo total.
5. Imprima. Se as cores se misturarem no começo da camada nova, aumente o volume de purga (*Flushing volumes*).

## 13.6 O que fazer quando a impressão termina

1. Espere a mesa esfriar um pouco — a peça solta mais fácil fria do que quente.
2. Retire a peça com cuidado, sem forçar. Se grudar, flexione levemente a mesa (nas mesas flexíveis) ou use uma espátula fina.
3. Remova o suporte (se houver) com alicate e lixa fina — e o brim, com estilete ou lixa.
4. Confira as dimensões com paquímetro nas peças funcionais (problema 11.17).
5. Guarde o filamento: se não for imprimir nos próximos dias, guarde o rolo em saco fechado com sílica (problema 11.15).
6. Anote o que funcionou: perfil, temperatura, velocidade e tempo. Na próxima peça parecida, você começa do acerto, não do zero.

## 13.7 Um vaso em modo spiral vase

1. Importe um modelo de vaso feito para o modo espiral (parede única, sem topo, sem detalhes internos).
2. Na aba *Others*, ligue o *Spiral vase*.
3. Configure: altura de camada 0,20 mm, 1 parede (o modo espiral ignora o resto), sem preenchimento, sem suporte, sem topo.
4. Fatie e confira a prévia: o vaso deve aparecer como uma parede contínua, subindo em espiral, sem costura.
5. Imprima. O vaso sai em uma parede só — leve, com acabamento liso e sem costura visível.

> **Atenção:** o modo *Spiral vase* não funciona em modelos comuns — só em modelos feitos para ele. Se o modelo tiver topo, preenchimento ou detalhes internos, o modo espiral ignora tudo isso e a peça sai errada.

## 13.8 Uma peça de reposição: o teste de tolerância

Antes de imprimir uma peça de reposição que precisa encaixar, imprima o teste de tolerância:

1. Botão direito na mesa → *Add Handy models → Orca Tolerance Test*.
2. Fatie com o perfil que você vai usar na peça final (mesmo material, mesma altura de camada).
3. Imprima e teste os encaixes do modelo: ele tem pinos e furos com folgas de 0,1 a 0,5 mm.
4. Anote a menor folga que encaixa sem forçar — essa é a folga que você deve usar nos seus modelos com esse material e esse perfil.
5. Agora desenhe a peça de reposição com a folga certa e imprima.

> **Exemplo:** o teste mostrou que a folga de 0,2 mm encaixa justa e a de 0,3 mm desliza. Para uma tampa que abre e fecha, use 0,3 mm; para um pino que não pode sair, use 0,2 mm. Sem o teste, você adivinharia — e imprimiria a peça duas ou três vezes até acertar.

## 13.9 Um gancho de parede (peça funcional)

1. Modele ou importe um gancho simples: base de 40 × 40 mm e braço de 30 mm.
2. Oriente: imprima o gancho deitado, com o braço ao longo das camadas (Capítulo 5, seção 5.4) — em pé, ele quebra na base; deitado, aguenta o peso.
3. Configure: 4 paredes, 30% de preenchimento *Grid*, 6 camadas de topo, altura de camada 0,20 mm, material PETG (aguenta o calor do banheiro e o peso).
4. Se o braço precisar de suporte, gire a peça — deitado, o braço não precisa.
5. Fatie, imprima e teste com peso: pendure o dobro do peso que o gancho vai segurar. Se aguentar, está pronto para a parede.

## 13.10 Uma miniatura com suporte em árvore

1. Importe uma miniatura (por exemplo, o *Stanford Bunny* dos modelos prontos).
2. Oriente a miniatura para minimizar os balanços — geralmente, com a base na mesa e a cabeça para cima.
3. Ligue o suporte em árvore (*Tree auto*), ângulo 30°.
4. Configure: altura de camada 0,12 mm, parede externa a 100 mm/s, 2 paredes, 10% de preenchimento — miniatura pede detalhe, não resistência.
5. Fatie e confira a prévia: o suporte deve tocar só nos balanços (orelhas, queixo, patas).
6. Imprima, remova o suporte com alicate (Capítulo 6, seção 6.9) e lixe as marcas com lixa 400.

[ILUSTRAÇÃO: foto de uma miniatura impressa com suporte em árvore ao lado, e a mesma miniatura depois da remoção do suporte e da lixa]

## 13.11 Uma caixa com tampa

1. Modele (ou importe) uma caixa de 60 × 40 × 30 mm e uma tampa que encaixa por cima.
2. Desenhe com folga de 0,3 mm de cada lado (Capítulo 5, seção 5.9) — a tampa com 59,4 mm de largura interna para uma caixa de 60 mm.
3. Imprima as duas peças deitadas, com a abertura para cima — sem suporte dentro da caixa.
4. Configure: 3 paredes, 15% de preenchimento, 5 camadas de topo, altura de camada 0,20 mm.
5. Teste o encaixe: se a tampa entrar apertada, lixe levemente as bordas; se entrar folgada, reimprima a tampa com 0,1 mm a menos de folga.
6. Se a caixa for guardar parafusos ou peças pequenas, imprima em PETG — mais resistente que o PLA.

## 13.12 Um suporte de parede com bucha

1. Modele um suporte em L: base de 50 × 30 mm com dois furos para bucha de 6 mm, e braço de 40 mm.
2. Oriente o suporte deitado, com a base na mesa — os furos ficam na horizontal e saem redondos (Capítulo 5, seção 5.4).
3. Configure: 4 paredes, 30% de preenchimento *Grid*, 6 camadas de topo, PETG.
4. Imprima o teste de tolerância primeiro (seção 13.8) para saber a folga certa dos furos — a bucha de 6 mm precisa de um furo de 6,2–6,4 mm impresso.
5. Fatie, imprima e teste: parafuse o suporte na parede com buchas de 6 mm e pendure o peso que ele vai segurar — com o dobro de margem.

[ILUSTRAÇÃO: foto de um suporte de parede impresso em PETG, parafusado na parede e segurando uma prateleira]

## 13.13 Um organizador de mesa (projeto completo)

Este exemplo junta tudo o que o guia ensinou — é o projeto final para praticar.

**O projeto:** um organizador de mesa com três compartimentos (canetas, clipes e cartões), 180 × 120 × 60 mm, em PLA.

1. **Modele ou importe** o organizador. Se for modelar, desenhe as paredes com 2 mm de espessura e os compartimentos com 5 mm de folga para o que vai dentro.
2. **Oriente:** imprima com a base na mesa e a abertura para cima — sem suporte dentro dos compartimentos.
3. **Configure:** 3 paredes, 15% de preenchimento *Grid*, 5 camadas de topo e 3 de base, altura de camada 0,20 mm, PLA.
4. **Fatie e confira a prévia:** os compartimentos devem aparecer ocos, sem preenchimento dentro; as paredes devem estar completas, sem falhas.
5. **Imprima** (cerca de 4–5 horas, 120–150 g de filamento).
6. **Confira:** as canetas entram nos compartimentos? As paredes estão retas? Se algum compartimento sair com as paredes tortas, o problema é o resfriamento (Capítulo 8) ou a velocidade da parede externa (Capítulo 7).
7. **Acabamento:** lixe as bordas superiores com lixa 220 e, se quiser, pinte com tinta acrílica.

**Variações para praticar:**

- Faça o mesmo organizador em PETG (mais resistente) e compare o tempo e o acabamento.
- Faça uma versão em duas cores (base de uma cor, bordas de outra) com a troca por camada (Capítulo 10, seção 10.7).
- Faça uma versão com *fuzzy skin* nas paredes externas (Capítulo 9, seção 9.2) e compare o toque.

[ILUSTRAÇÃO: foto de um organizador de mesa impresso em PLA, com canetas e clipes dentro, ao lado da prévia do fatiamento]

## 13.14 Uma luminária com PETG translúcido

1. Importe ou modele um difusor de luminária (um cilindro oco ou uma esfera oca, sem topo).
2. Use PETG translúcido (perfil da versão 2.0.0.7, se disponível para a sua impressora) — a luz passa pelas paredes.
3. Configure: altura de camada 0,12 mm, 3–4 paredes, sem preenchimento (a peça é oca), sem suporte, *Spiral vase* desligado (a peça tem topo aberto, mas precisa de paredes múltiplas para difundir a luz).
4. Fatie e confira a prévia: as paredes devem estar completas, sem falhas.
5. Imprima e teste com a lâmpada dentro: a luz deve sair difusa, sem pontos brilhantes. Se houver pontos brilhantes, aumente as paredes para 4–5.

> **Atenção:** luminárias com lâmpadas que esquentam pedem PETG ou ASA — nunca PLA, que amolece a 55 °C. E nunca coloque a lâmpada encostada na parede impressa.

## 13.15 Uma peça de reposição de eletrodoméstico

1. Meça a peça quebrada com paquímetro — todas as dimensões, incluindo os furos e os encaixes.
2. Modele a peça (Fusion 360, FreeCAD ou Tinkercad) com as medidas exatas, mais a folga de 0,2–0,3 mm nos encaixes (Capítulo 5, seção 5.9).
3. Imprima o teste de tolerância primeiro (seção 13.8) para saber a folga certa com o seu material e perfil.
4. Imprima a peça em PETG (mais resistente ao calor que o PLA — eletrodomésticos esquentam) com 3–4 paredes e 30% de preenchimento.
5. Teste o encaixe na peça original: se entrar apertado, lixe levemente; se entrar folgado, reimprima com 0,1 mm a menos de folga.
6. Anote as medidas e o perfil no diário — a próxima reposição será mais rápida.

[ILUSTRAÇÃO: foto de uma peça de reposição impressa em PETG ao lado da peça original quebrada]

## 13.16 Um suporte para tablet

1. Modele um suporte em L com base de 120 × 80 mm e apoio inclinado a 70°.
2. Oriente: imprima o suporte deitado, com o apoio ao longo das camadas — em pé, ele quebraria na base.
3. Configure: 4 paredes, 30% de preenchimento *Grid*, 6 camadas de topo, PETG (o tablet pesa e o suporte precisa aguentar).
4. Se o apoio inclinado passar de 60°, ele precisa de suporte — mas deitado, o apoio vira uma parede vertical e não precisa.
5. Fatie, imprima e teste com o tablet: se o suporte flexionar, suba para 5 paredes e 40% de preenchimento — ou imprima uma segunda versão com um reforço triangular na base.

## 13.17 Um porta-copos

1. Modele um porta-copos de 100 mm de diâmetro e 10 mm de altura, com uma borda de 3 mm.
2. Imprima com a base na mesa — sem suporte, sem complicação.
3. Configure: 3 paredes, 20% de preenchimento, 5 camadas de topo, altura de camada 0,20 mm, PETG (o copo quente não pode amolecer o porta-copos — PLA amolece a 55 °C).
4. Para um acabamento melhor, use *fuzzy skin* nas laterais (Capítulo 9, seção 9.2) — o porta-copos fica com textura e não escorrega na mesa.
5. Imprima quatro de uma vez na mesma mesa — o tempo de aquecimento é dividido por quatro.

## 13.18 Um modelo da MakerOnline

1. Abra a aba *Model Library* e procure um modelo (por exemplo, um suporte de fone de ouvido).
2. Confira os detalhes: tamanho, material recomendado e avaliações.
3. Envie o modelo para a mesa (*Prepare*).
4. Confira o tamanho — o modelo abre no tamanho original; escale se precisar.
5. Escolha o perfil conforme o uso: suporte de fone pede 3 paredes e 20% de preenchimento, em PETG.
6. Fatie, confira a prévia (o suporte precisa de suporte em árvore nos balanços?) e imprima.

> **Dica:** modelos da internet nem sempre foram desenhados para impressão 3D — confira a malha (Capítulo 2, seção 2.17) e a orientação antes de imprimir. Um modelo bonito no site pode ter balanços impossíveis na impressora.

## 13.19 Um chaveiro

1. Modele um chaveiro simples: base de 40 × 20 × 3 mm com um furo de 5 mm para a argola.
2. Imprima com a base na mesa — sem suporte.
3. Configure: 3 paredes, 20% de preenchimento, 5 camadas de topo, altura de camada 0,20 mm, PLA.
4. Para um chaveiro de duas cores, pinte o texto ou o desenho com a cor 2 (Capítulo 10, seção 10.7) — uma ou duas trocas só.
5. Fatie, imprima e coloque a argola no furo. Se o furo sair pequeno, compense com o *X-Y hole compensation* (Capítulo 4, seção 4.4) ou lixe o furo com uma broca manual.

## 13.20 Um modelo articulado

Modelos articulados (robôs, dinossauros, mãos) são impressos já montados — as juntas se movem depois de impressas.

1. Importe o modelo articulado e confira a orientação — geralmente, deitado, com as juntas na horizontal.
2. Configure: 3 paredes, 15% de preenchimento, altura de camada 0,16–0,20 mm, PLA.
3. **Não use suporte nas juntas** — o suporte dentro da junta trava o movimento. Use bloqueadores de suporte (Capítulo 6, seção 6.7) nas juntas, se o programa gerar suporte lá.
4. Fatie e confira a prévia: as juntas devem aparecer com folga, sem suporte dentro.
5. Imprima e, depois de frio, mova as juntas com cuidado — a primeira movimentação quebra as microligações entre as partes. Se uma junta não mover, não force: aqueça levemente com secador de cabelo e tente de novo.

[ILUSTRAÇÃO: foto de um modelo articulado impresso em PLA, com as juntas em movimento]

## 13.21 Uma caixa de ferramentas

1. Modele uma caixa aberta de 150 × 100 × 60 mm, com paredes de 2 mm e divisórias internas.
2. Imprima com a abertura para cima — sem suporte (as divisórias são verticais e não precisam).
3. Configure: 3 paredes, 20% de preenchimento, 5 camadas de topo (o fundo), altura de camada 0,20 mm, PETG (a caixa vai carregar peso e pode esquentar no carro).
4. Para a tampa, modele uma placa de 150 × 100 × 3 mm com um encaixe de 0,3 mm de folga (Capítulo 5, seção 5.9) — imprima separada, com a face lisa na mesa.
5. Fatie, imprima e teste o encaixe da tampa: se ficar folgada, reimprima com 0,2 mm de folga; se ficar apertada, lixe as bordas.

## 13.22 Um suporte de parede para ferramentas

1. Modele um suporte de parede com ganchos: base de 120 × 60 × 4 mm, com 2 furos para parafusos e 3 ganchos na parte da frente.
2. Imprima com a base na mesa — os ganchos ficam na vertical, sem suporte, se forem curtos (até 20 mm) e com ângulo de 45°.
3. Configure: 4 paredes, 30% de preenchimento, 6 camadas de topo, PETG (o suporte vai carregar ferramentas e pode esquentar no sol da parede).
4. Use buchas e parafusos para fixar na parede (Capítulo 13, seção 13.12) — não confie em fita dupla face para ferramentas pesadas.
5. Fatie, imprima e teste com as ferramentas: se os ganchos flexionarem, suba para 5 paredes e 40% de preenchimento — ou imprima uma segunda versão com reforço triangular atrás dos ganchos.

## 13.23 Um modelo em escala

1. Importe o modelo (por exemplo, um prédio, um carro ou uma figura) e confira o tamanho original — modelos de sites geralmente vêm em milímetros, mas alguns vêm em centímetros ou polegadas.
2. Escale para o tamanho que cabe na mesa: use a ferramenta de escala (Capítulo 2, seção 2.9) e confira a altura final — um modelo de 200 mm de altura a 0,20 mm de camada leva horas; a 0,28 mm, menos.
3. Configure: 2 paredes, 10% de preenchimento, altura de camada 0,20 mm — modelos em escala não precisam de resistência, só de acabamento.
4. Se o modelo tiver balanços (telhados, braços, rodas), use suporte em árvore (Capítulo 6, seção 6.4) e remova com cuidado — os detalhes são frágeis.
5. Fatie, confira a prévia (os detalhes aparecem? As paredes finas estão completas?) e imprima.

> **Dica:** modelos em escala são o melhor teste de acabamento — eles mostram a costura, as linhas de camada e os detalhes pequenos. Se o modelo em escala sair bem, o seu perfil está bom para qualquer peça.

## 13.24 Um presente personalizado

1. Modele uma plaquinha com o nome da pessoa (use a ferramenta de texto do seu programa de modelagem, ou o *Add Primitive → Text* do fatiador para textos simples).
2. Imprima com o texto para cima, sem suporte, com altura de camada 0,12–0,16 mm (Capítulo 6, seção 6.15).
3. Para colorir as letras, use a pintura por camada (Capítulo 10, seção 10.7): as camadas de baixo numa cor, as letras noutra — uma só troca de filamento.
4. Configure: 3 paredes, 20% de preenchimento, 5 camadas de topo, PLA.
5. Fatie, imprima e lixe levemente as bordas (Capítulo 9, seção 9.14). Se quiser um acabamento de presente, aplique primer e tinta (Capítulo 9, seção 9.9).

> **Dica:** plaquinhas com nome são o presente mais pedido em impressão 3D — e o mais fácil de personalizar. Modele uma vez, troque só o texto, e cada presente é único. O custo é de poucos gramas de filamento e menos de uma hora de impressão.

## 13.25 Um modelo para a escola

Modelos para a escola (células, planetas, relevos, moléculas) são o melhor uso da impressão 3D na educação:

1. Importe o modelo (por exemplo, uma célula animal, com núcleo, mitocôndrias e membrana) e confira o tamanho — modelos didáticos precisam ser grandes o suficiente para ver os detalhes.
2. Use a pintura multicolor (Capítulo 10, seção 10.7) para colorir cada parte de uma cor — o núcleo de uma cor, a membrana de outra, as mitocôndrias de outra.
3. Configure: 2 paredes, 10% de preenchimento, altura de camada 0,20 mm, PLA.
4. Se o modelo tiver partes soltas (organelas), imprima-as separadas e cole depois — ou imprima o modelo inteiro com suporte em árvore (Capítulo 6, seção 6.4).
5. Fatie, imprima e monte o modelo com os alunos — a impressão 3D é uma aula em si.

> **Dica:** modelos didáticos são o projeto perfeito para a primeira semana (Capítulo 1, seção 1.16) — eles são simples, coloridos e úteis. E cada modelo impresso pode ser usado por anos na sala de aula.

## 13.26 Um brinquedo

Brinquedos impressos precisam ser seguros — e a segurança vem do material e do desenho:

1. Escolha o modelo (um dinossauro, um robô, um carrinho) e confira o tamanho — brinquedos para crianças pequenas precisam ser grandes o suficiente para não serem engolidos.
2. Imprima em PLA (não tóxico) com 3 paredes e 20% de preenchimento — o brinquedo precisa aguentar quedas.
3. Configure: altura de camada 0,20 mm, sem suporte (ou suporte em árvore nas partes que precisam), sem peças pequenas soltas.
4. Lixe as bordas e os cantos (Capítulo 9, seção 9.14) — brinquedos não podem ter rebarbas cortantes.
5. Não pinte com tinta comum — use tinta atóxica, ou deixe o brinquedo na cor do filamento (Capítulo 5, seção 5.14).

> **Atenção:** brinquedos para crianças pequenas não podem ter peças pequenas soltas — e a impressão 3D não é certificada para brinquedos. Imprima brinquedos para crianças maiores, supervisione o uso e confira o brinquedo regularmente — se quebrar, retire as partes soltas.

## 13.27 Um modelo de arquitetura

Modelos de arquitetura (maquetes, prédios, terrenos) são o uso mais impressionante da impressão 3D — e o mais exigente:

1. Importe o modelo e confira a escala — maquetes geralmente são impressas em 1:100 ou 1:200, e o modelo precisa caber na mesa.
2. Use altura de camada 0,12–0,16 mm — os detalhes da maquete (janelas, portas, sacadas) precisam de resolução.
3. Configure: 2 paredes, 10% de preenchimento, sem suporte (ou suporte em árvore nas partes que precisam).
4. Para as janelas e os detalhes, use a pintura por camada (Capítulo 10, seção 10.7) ou imprima as partes separadas e monte depois.
5. Fatie, confira a prévia (os detalhes aparecem? As paredes finas estão completas?) e imprima.

> **Dica:** maquetes são o projeto perfeito para o bico de 0,2 mm (Capítulo 4, seção 4.19) — os detalhes saem nítidos. E o tempo é curto, porque a maquete é oca e leve.

## 13.28 Um relógio de parede

1. Modele um mostrador de relógio de 200 mm de diâmetro e 5 mm de espessura, com um furo central de 10 mm para o mecanismo.
2. Imprima com a face para cima — sem suporte.
3. Configure: 3 paredes, 20% de preenchimento, 5 camadas de topo, altura de camada 0,20 mm, PLA.
4. Para os números, use a pintura por camada (Capítulo 10, seção 10.7) ou imprima os números separados e cole depois.
5. Fatie, imprima e monte o mecanismo de relógio no furo central — o mecanismo de relógio de parede (a pilha e os ponteiros) é comprado pronto, e o mostrador impresso é a parte personalizada.

> **Dica:** relógios de parede são o presente mais impressionante da impressão 3D — grandes, úteis e personalizáveis. E o mostrador de 200 mm cabe na mesa da Kobra S1 (250 × 250 mm) com folga.

## 13.29 Um suporte para fone de ouvido

1. Modele um suporte de fone de ouvido: base de 120 × 80 mm, haste vertical de 200 mm e gancho no topo para o arco do fone.
2. Imprima com a base na mesa e a haste na vertical — sem suporte, se a haste for reta e o gancho tiver chanfro de 45° (Capítulo 5, seção 5.18).
3. Configure: 3 paredes, 20% de preenchimento, 5 camadas de topo, altura de camada 0,20 mm, PETG (o suporte vai carregar o peso do fone por anos).
4. Se o gancho for horizontal (um balanço de 90°), ele precisa de suporte — ou redesenhe o gancho com chanfro de 45°, que imprime sem suporte.
5. Fatie, imprima e teste com o fone: se a haste flexionar, suba para 4 paredes e 30% de preenchimento — ou imprima uma segunda versão com reforço triangular na base da haste.

---

# Apêndice A — Os parâmetros do Anycubic Next Slicer explicados um a um

Referência de consulta: cada parâmetro em poucas linhas, na ordem das abas de configuração do programa. Se um assunto precisa de contexto, o texto indica o capítulo onde ele é explicado em detalhe.

**Como usar:** cada entrada traz o nome do parâmetro em inglês, como ele aparece no programa, o **valor típico** (ou o padrão, para a Kobra S1 com bico de 0,4 mm e PLA Anycubic) e **quando mexer**. Os valores são faixas aproximadas, para bico de 0,4 mm e PLA, salvo indicação em contrário. Ajuste em passos pequenos, um parâmetro por vez.

**Aviso:** os nomes e a lista exata de parâmetros variam conforme a versão do programa e o perfil de impressora selecionado. Alguns só aparecem quando outro está ativado (as opções de *Ironing*, por exemplo, só aparecem com o *Ironing* ligado), e outros só existem em versões recentes. Se um parâmetro deste apêndice não aparecer na sua tela, sua versão provavelmente é mais antiga — ou mais nova — que a usada como referência (2.0.0.5). Os valores padrão também mudam de um perfil para outro.

Este apêndice cobre os parâmetros de **processo** (as abas *Quality*, *Strength*, *Speed*, *Support*, *Multimaterial* e *Others*) e os de **filamento** (*Filament*, *Cooling* e *Setting Overrides*). Ao todo são mais de 200 parâmetros catalogados aqui — a lista exata varia conforme a versão do programa e o perfil de impressora selecionado.

---

## Quality

A aba *Quality* (Qualidade) controla o acabamento: altura de camada, largura das linhas, costura e precisão.

### Layer height

Espessura de cada camada (mm): fina = liso e detalhado; grossa = rápido. **Típico:** 0,20 mm no *Standard*; 0,12 mm detalhe; 0,28 mm rápido.
**Mexer:** quando o acabamento importar mais (ou menos) que o tempo. Ex.: um cubo de 25 mm em 0,12 mm fica bem mais liso que em 0,28 mm. Não resolve aderência nem resistência.

### First layer height

Espessura só da primeira camada, a que gruda na mesa. Um pouco mais grossa perdoa erros de nivelamento e melhora a aderência. **Típico:** 0,20 mm.
**Mexer:** se a primeira camada não gruda bem, suba para 0,24–0,28 mm.

### Line width

Largura da linha de filamento que o bico deposita (mm). O padrão é um pouco maior que o diâmetro do bico. **Típico:** 0,42 mm para bico de 0,4 mm.
**Mexer:** quase nunca no valor geral. Cada tipo de linha pode ser ajustado separadamente:

- **Default line width** (padrão, vale para tudo): 0,42 mm.
- **First layer line width** (primeira camada, mais larga para grudar): 0,50 mm.
- **Outer wall line width** (parede externa, a superfície visível): 0,42 mm. Reduzir para 0,40 mm pode melhorar detalhes finos e cantos.
- **Inner wall line width** (paredes internas): 0,45 mm. Aumentar acelera a impressão e reforça a peça, com pouco efeito no acabamento visível.
- **Top surface line width** (superfície superior): 0,42 mm. Reduzir levemente pode deixar o topo mais liso.
- **Sparse infill line width** (preenchimento esparso): 0,45 mm. Aumentar acelera peças grandes com muito preenchimento.
- **Internal solid infill line width** (preenchimento sólido interno): 0,42 mm. Mexa quase nunca — para um topo mais forte, aumente as camadas de topo (*Top shell layers*).
- **Support line width** (suportes): 0,42 mm. Aumentar deixa os suportes mais rígidos em peças altas; diminuir facilita a remoção.

### Seam position

Onde cada camada começa e termina (a costura). **Típico:** *Aligned* (alinhada, sempre no mesmo lugar, formando uma linha vertical discreta).
**Mexer:** quando a costura incomoda — gire a peça para ela cair atrás. *Nearest* é mais rápida; *Random* espalha a marca (pior na maioria dos casos); *Rear* joga para trás.

### Staggered inner seams

Alterna a costura das paredes internas para ela não aparecer na externa. **Típico:** desligado.
**Mexer:** se a marca da costura interna aparecer na superfície externa.

### Seam gap

A folga na costura, para a linha fechar sem sobrar material. **Típico:** 10%.
**Mexer:** se a costura deixar buraco (suba para 15%) ou bolha (desça para 5%).

### Scarf joint seam (beta)

A costura em diagonal, que espalha a emenda numa área maior em vez de concentrar num ponto. **Típico:** *None* (desligado). Ainda é experimental.
**Mexer:** em peças de exposição, para uma costura menos visível. Teste antes numa peça pequena.

### Role base wipe speed

Calcula a velocidade de limpeza a partir do tipo de linha. **Típico:** ligado.
**Mexer:** quase nunca.

### Wipe speed

A velocidade com que o bico se move enquanto limpa o excesso de filamento na costura. **Típico:** 80%.
**Mexer:** se a costura deixar excesso de material, suba; se deixar falha, desça.

### Wipe on loops

Limpa o bico ao terminar cada volta de parede. **Típico:** desligado.
**Mexer:** se aparecerem bolhas no fim das voltas.

### Wipe before external loop

Limpa o bico antes da parede externa. **Típico:** desligado.
**Mexer:** se a parede externa começar com excesso de material.

### Slice gap closing radius

Fecha falhas minúsculas entre linhas ao fatiar. **Típico:** 0,049 mm.
**Mexer:** quase nunca.

### Resolution

O menor detalhe que o fatiador considera. **Típico:** 0,012 mm.
**Mexer:** quase nunca. Valores menores geram G-code maior; maiores simplificam curvas.

### Arc fitting

Converte sequências de segmentos pequenos em arcos (G2/G3), deixando o G-code menor e o movimento mais suave. **Típico:** desligado.
**Mexer:** em modelos com muitas curvas, para um movimento mais suave.

### X-Y hole compensation

Aumenta (positivo) ou diminui (negativo) o tamanho dos furos no plano XY. **Típico:** 0 mm.
**Mexer:** quando os furos saem sempre menores que o modelo — suba de 0,05 em 0,05 mm.

### X-Y contour compensation

Aumenta ou diminui o contorno inteiro da peça no plano XY. **Típico:** 0 mm.
**Mexer:** para ajustar peças que precisam encaixar com folga exata. Valores pequenos (0,05 mm por vez).

### Elephant foot compensation

Corrige o "pé de elefante" — a primeira camada espremida que fica mais larga que o resto. **Típico:** 0,1 mm.
**Mexer:** se a base sair mais larga que o resto da peça, suba para 0,15–0,2 mm.

### Only one wall on top surfaces

O topo usa uma só parede, deixando a superfície superior mais limpa. **Típico:** ligado na Kobra S1 (desligado na Kobra 4).
**Mexer:** se o topo sair com marcas de parede dupla, deixe ligado; se o topo ficar fraco, desligue.

### Only one wall on first layer

A primeira camada usa uma só parede. **Típico:** desligado.
**Mexer:** em peças com detalhes muito pequenos na base.

### Precise wall

Ajuste de precisão das paredes (conforme a versão). **Típico:** desligado.
**Mexer:** quase nunca — só em peças com paredes finas que saem com falhas.

---

## Strength

A aba *Strength* (Resistência) controla paredes, topo, base e preenchimento.

### Wall loops

Número de voltas de parede (o perímetro) da peça. Mais voltas = mais forte e laterais mais lisas. **Típico:** 2 voltas no *Standard*; 3 para peças funcionais.
**Mexer:** quando a peça precisa de resistência mecânica ou as paredes ficam com falhas. Antes de aumentar o preenchimento, aumente as paredes.

### Top shell layers

Número de camadas sólidas no topo, que fecham o preenchimento por cima. **Típico:** 5 camadas (cerca de 1 mm com camada de 0,20 mm).
**Mexer:** se o topo sair com falhas ou afundado, suba para 6–7.

### Top shell thickness

Espessura total do topo. **Típico:** 1 mm.
**Mexer:** quase nunca — vale o número de camadas quando este valor é 0.

### Top surface density

Densidade da superfície superior. **Típico:** 100%.
**Mexer:** quase nunca.

### Top surface pattern

Padrão das linhas do topo. **Típico:** *Monotonic line* (linhas uniformes, superfície lisa).
**Mexer:** quase nunca — *Monotonic* e *Monotonic line* são os mais lisos.

### Bottom shell layers

Número de camadas sólidas na base. **Típico:** 3 camadas.
**Mexer:** se a base sair fraca, suba para 4–5.

### Bottom shell thickness

Espessura total da base. **Típico:** 0 mm (vale o número de camadas).
**Mexer:** quase nunca.

### Bottom surface density

Densidade da superfície inferior. **Típico:** 100%.
**Mexer:** quase nunca.

### Bottom surface pattern

Padrão das linhas da base. **Típico:** *Monotonic*.
**Mexer:** quase nunca.

### Sparse infill density

Densidade do preenchimento interno. **Típico:** 15%.
**Mexer:** 5–10% para peças decorativas; 20–30% para funcionais; 40–60% para esforço de verdade; 100% quase nunca vale a pena — use mais paredes.

### Fill Multiline

Número de linhas por passada do preenchimento. **Típico:** 1.
**Mexer:** quase nunca.

### Sparse infill pattern

Padrão do preenchimento. **Típico:** *Grid* (grade, rápido e equilibrado).
**Mexer:** *Triangles* para rigidez lateral; *Cubic* para resistência em todas as direções; *Gyroid* para absorver impacto; *Honeycomb* para resistência máxima (lento); *Lightning* para economia máxima em peças ocas.

### Internal solid infill pattern

Padrão do preenchimento sólido interno. **Típico:** *Rectilinear*.
**Mexer:** quase nunca.

---

## Speed

A aba *Speed* (Velocidade) só aparece no modo *Advanced*. Controla a velocidade de cada tipo de linha.

### First layer speed

Velocidade da primeira camada. **Típico:** 50 mm/s.
**Mexer:** se a primeira camada não gruda, desça para 30–40 mm/s. Não acelere para ganhar tempo.

### First layer infill speed

Velocidade do preenchimento da primeira camada. **Típico:** 80 mm/s.
**Mexer:** junto com a velocidade da primeira camada.

### Initial layer travel speed

Velocidade de deslocamento na primeira camada, em porcentagem da velocidade normal. **Típico:** 100%.
**Mexer:** quase nunca.

### Number of slow layers

Número de camadas iniciais impressas devagar. **Típico:** 0.
**Mexer:** se as primeiras camadas saírem ruins, suba para 1–2.

### Outer wall speed

Velocidade da parede externa, a superfície visível. **Típico:** 200 mm/s.
**Mexer:** para acabamento, desça para 100–120 mm/s — é o melhor custo-benefício de qualidade do programa.

### Inner wall speed

Velocidade das paredes internas. **Típico:** 300 mm/s.
**Mexer:** quase nunca — as paredes internas não aparecem.

### Small perimeters speed

Velocidade de perímetros pequenos, em porcentagem da parede externa. **Típico:** 50%.
**Mexer:** se os detalhes pequenos saírem deformados, desça para 30–40%.

### Small perimeters threshold

Tamanho abaixo do qual um perímetro é considerado pequeno. **Típico:** 0 mm.
**Mexer:** quase nunca.

### Sparse infill speed

Velocidade do preenchimento esparso. **Típico:** 270 mm/s.
**Mexer:** é o maior consumo de tempo — subir aqui economiza mais tempo, mas respeite o teto volumétrico (16 mm³/s no PLA).

### Internal solid infill speed

Velocidade do preenchimento sólido interno. **Típico:** 250 mm/s.
**Mexer:** quase nunca.

### Top surface speed

Velocidade da superfície superior. **Típico:** 200 mm/s.
**Mexer:** para um topo mais liso, desça para 120–150 mm/s.

### Gap infill speed

Velocidade do preenchimento de frestas. **Típico:** 250 mm/s.
**Mexer:** quase nunca.

### Slow down for overhangs

Desacelera nos balanços para o filamento esfriar e não cair. **Típico:** ligado.
**Mexer:** quase nunca desligue — sem ele, os balanços deformam.

### Slow down for curled perimeters

Desacelera nos perímetros que tendem a enrolar. **Típico:** desligado.
**Mexer:** ligue se os cantos pequenos enrolarem.

### Overhang speed

Velocidade dos balanços por inclinação (~10%/25%/50%/75%). **Típico:** 0/50/30/10 mm/s ou % — quanto mais inclinado, mais devagar.
**Mexer:** se os balanços deformarem, desça os valores das inclinações maiores.

### Bridge speed

Velocidade das pontes. **Típico:** 50 mm/s externa, 150% interna.
**Mexer:** se as pontes caírem, confira a ventoinha (100%) antes de mexer na velocidade.

### Travel speed

Velocidade com que o bico se move sem imprimir. **Típico:** 300 mm/s.
**Mexer:** se aparecer ghosting nas paredes, desça para 200–250 mm/s.

### Acceleration — Normal printing

Aceleração de impressão. **Típico:** 10000 mm/s².
**Mexer:** se aparecer ghosting, desça para 5000 mm/s².

---

## Support

A aba *Support* (Suportes) controla os suportes, o brim e o raft.

### Enable support

Liga os suportes. **Típico:** desligado.
**Mexer:** ligue quando a peça tiver balanços acima de 60° ou pontes longas.

### Support type

Tipo de suporte. **Típico:** *Tree(auto)* (árvore automática).
**Mexer:** *Normal* para superfícies planas e grandes em balanço; *Tree* para quase todo o resto.

### Support style

Estilo dentro do tipo escolhido. **Típico:** *Default*.
**Mexer:** *Tree (organic)* para miniaturas e peças com curvas.

### Threshold angle

Ângulo a partir do qual o programa gera suporte. **Típico:** 30°.
**Mexer:** suba para 40–45° se quiser menos suporte em peças que aguentam balanço.

### Threshold overlap

Quanto o suporte pode se sobrepor à peça. **Típico:** 50%.
**Mexer:** quase nunca.

### First layer density

Densidade da primeira camada do suporte. **Típico:** 90%.
**Mexer:** quase nunca.

### First layer expansion

Quanto a base do suporte se expande na mesa. **Típico:** 5 mm.
**Mexer:** se a base do suporte descolar, suba para 7–8 mm.

### On build plate only

O suporte só nasce da mesa, nunca de cima da peça. **Típico:** desligado.
**Mexer:** ligue quando o suporte nascendo sobre a peça deixar marcas ruins — mas confira se todos os balanços continuam sustentados.

### Remove small overhangs

Remove os balanços muito pequenos, que não precisam de suporte. **Típico:** ligado.
**Mexer:** quase nunca desligue.

### Raft layers

Número de camadas de *raft* (base sob a peça inteira). **Típico:** 0.
**Mexer:** só em último caso (mesa irregular ou base minúscula).

### Support/raft base

Perfil da base do suporte. **Típico:** *Default*.
**Mexer:** quase nunca.

### Support/raft interface

Perfil da interface (camadas de contato entre suporte e peça). **Típico:** *Default*.
**Mexer:** quase nunca.

### Support ironing

Alisa a interface do suporte. **Típico:** desligado.
**Mexer:** ligue se a superfície apoiada sair muito áspera — custa tempo.

### Top Z distance

Distância entre o topo do suporte e a peça. **Típico:** 0,18 mm.
**Mexer:** se o suporte não sai, suba para 0,22 mm; se a superfície apoiada sair áspera, desça para 0,15 mm.

### Bottom Z distance

Distância entre a base da peça e o suporte que nasce embaixo dela. **Típico:** 0,2 mm.
**Mexer:** junto com o *Top Z distance*.

### Support wall loops

Número de paredes do suporte. **Típico:** 0.
**Mexer:** suba para 1 em suportes altos que balançam; zero facilita a remoção.

### Base pattern

Padrão da base do suporte. **Típico:** *Default*.
**Mexer:** quase nunca.

### Base pattern spacing

Espaçamento do padrão da base. **Típico:** 2,5 mm.
**Mexer:** quase nunca.

### Pattern angle

Ângulo do padrão da base. **Típico:** 0°.
**Mexer:** quase nunca.

### Top interface layers

Camadas de interface no topo do suporte. **Típico:** 2.
**Mexer:** se o suporte não sai, desça para 1; se a superfície apoiada sair áspera, suba para 3.

### Bottom interface layers

Camadas de interface na base do suporte. **Típico:** 2.
**Mexer:** junto com as camadas de interface do topo.

### Interface pattern

Padrão das camadas de interface. **Típico:** *Default*.
**Mexer:** quase nunca.

---

## Multimaterial

A aba *Multimaterial* controla a impressão com mais de um filamento.

### Prime tower — Enable

Liga a torre de purga. **Típico:** ligado (com mais de um filamento).
**Mexer:** desligue só se você tiver certeza de que a purga não é necessária — sem ela, a cor anterior contamina a peça.

### Prime tower — Width

Largura da torre de purga. **Típico:** 30 mm.
**Mexer:** quase nunca.

### Prime volume

Volume de filamento depositado na torre a cada troca. **Típico:** 30 mm³.
**Mexer:** se as cores se misturarem no começo da camada nova, suba; se a torre gastar filamento demais, desça com cuidado.

### Flush into objects' infill

O filamento da troca vai para o preenchimento interno da peça. **Típico:** desligado.
**Mexer:** ligue para economizar filamento — mas pode aparecer na superfície se o preenchimento estiver perto da parede.

### Flush into objects' support

O filamento da troca vai para os suportes. **Típico:** ligado.
**Mexer:** deixe ligado — é filamento "de graça", porque os suportes são descartados.

### Flushing volumes

Quanto filamento é purgado em cada troca de cor. **Típico:** calculado automaticamente pelo programa.
**Mexer:** no botão *Flushing volumes* (seção *Filament*), ajuste por par de cores — trocas entre cores parecidas pedem menos purga que trocas entre cores muito diferentes (claro para escuro pede mais).

---

## Others

A aba *Others* (Outros) reúne aderência, sequência de impressão, timelapse e acabamento especial.

### Skirt loops

Voltas da "saia" ao redor da peça (não toca a peça — purga o bico e mostra a primeira camada). **Típico:** 0.
**Mexer:** use 1–2 voltas quando quiser ver a primeira camada se formando antes da peça.

### Skirt height

Altura da saia. **Típico:** 1 camada.
**Mexer:** quase nunca.

### Brim type

O *brim* é uma borda fina ao redor da base, que aumenta a área de contato com a mesa. **Típico:** *Auto* (só quando a peça precisa).
**Mexer:** *Brim* sempre em peças altas e estreitas, em ABS/ASA e em peças com pouca área de contato; *No brim* quando a base é grande e a mesa está limpa.

### Brim width

Largura da borda do brim. **Típico:** 5 mm.
**Mexer:** 8–15 mm para peças altas, estreitas ou em ABS/ASA.

### Print sequence

A ordem de impressão. **Típico:** *By layer* (uma camada de todos os objetos, depois a próxima).
**Mexer:** *By object* (um objeto inteiro antes do próximo) para várias peças iguais — exige altura livre entre os objetos.

### Spiral vase

Imprime a peça numa única parede contínua, em espiral, sem costura. **Típico:** desligado.
**Mexer:** ligue só em modelos feitos para isso (vasos, peças ocas, sem topo).

### Timelapse

Modo de timelapse (vídeo da impressão). **Típico:** *Traditional* (foto a cada camada).
**Mexer:** conforme a preferência — não muda a peça.

### Ironing

Segunda passada do bico quente sobre o topo, que alisa a superfície superior. **Típico:** desligado.
**Mexer:** ligue em superfícies planas e visíveis — custa tempo, mas o topo fica liso.

### Fuzzy skin

Vibração leve nas paredes externas, criando uma superfície rugosa e fosca. **Típico:** *None* (desligado).
**Mexer:** *Outside walls* para peças manuseadas ou para esconder linhas de camada. *Point distance* 0,8 mm (textura mais fina se menor) e *Thickness* 0,3 mm (mais marcada se maior).

### Fuzzy skin type

O gerador da textura. **Típico:** *Displacement*.
**Mexer:** quase nunca.

### Noise type

O tipo de ruído da vibração. **Típico:** *Classic*.
**Mexer:** quase nunca.

### Point distance

Distância entre os pontos da vibração do fuzzy skin. **Típico:** 0,8 mm.
**Mexer:** menor = textura mais fina; maior = textura mais grossa.

### Thickness

Espessura da vibração do fuzzy skin. **Típico:** 0,3 mm.
**Mexer:** maior = textura mais marcada.

### Apply fuzzy skin to first layer

Aplica a textura também na primeira camada. **Típico:** desligado.
**Mexer:** quase nunca ligue — a primeira camada precisa grudar lisa na mesa.

---

## Filament

As configurações do filamento (janela *Edit* na seção *Filament*). Valores para o PLA Anycubic, Kobra S1, bico de 0,4 mm.

### Type / Vendor

O material e o fabricante. **Típico:** PLA / Anycubic.
**Mexer:** ao trocar de rolo, escolha o perfil da marca — ou o *Generic* correspondente.

### Diameter

Diâmetro do filamento. **Típico:** 1,75 mm.
**Mexer:** nunca — é o diâmetro real do filamento das Kobra.

### Density

Densidade do material (converte metros em gramas e em custo). **Típico:** 1,24 g/cm³ (PLA).
**Mexer:** quase nunca — só se o fabricante informar outro valor.

### Shrinkage (XY / Z)

A compensação de encolhimento. **Típico:** 100% / 100% (sem compensação, PLA).
**Mexer:** em materiais que encolhem muito (ABS, nylon), o perfil do fabricante já traz os valores.

### Price

Preço por quilo, na moeda configurada. **Típico:** 20 por quilo.
**Mexer:** atualize com o preço do seu rolo — é daqui que sai o custo estimado da prévia.

### Softening temperature

Temperatura em que o material amolece. **Típico:** 55 °C (PLA).
**Mexer:** nunca — é uma característica do material.

### Recommended nozzle temperature

Faixa de temperatura do bico recomendada pelo fabricante. **Típico:** 190 a 240 °C (PLA Anycubic).
**Mexer:** nunca — use a torre de temperatura (Capítulo 8) para achar o valor dentro da faixa.

### Flow ratio

Ajuste fino de quanto filamento sai. **Típico:** 0,98 (PLA Anycubic).
**Mexer:** calibre com o modelo de fluxo do menu *Calibration* — de 0,02 em 0,02.

### Pressure advance

Compensa a pressão dentro do bico nas mudanças de velocidade. **Típico:** ligado, 0,035 (PLA).
**Mexer:** calibre com o modelo de avanço de pressão do menu *Calibration*.

### Enable adaptive pressure advance (beta)

Ajusta o avanço de pressão automaticamente conforme a velocidade. **Típico:** desligado (experimental).
**Mexer:** use o valor fixo calibrado se quiser previsibilidade.

### Chamber temperature

Temperatura da câmara. **Típico:** 0 °C (sem controle).
**Mexer:** quase nunca nas Kobra abertas; em impressoras fechadas, conforme o material.

### Nozzle temperature — First layer / Other layers

Temperatura do bico na primeira camada e nas demais. **Típico:** 220 °C / 210 °C (PLA).
**Mexer:** de 5 em 5 °C — a primeira camada mais quente gruda melhor.

### Bed temperature

Temperatura da mesa por tipo de mesa. **Típico:** *Textured PEI Plate* 55/55 °C, *Smooth Plate* 55/55 °C, *Cool Plate* 35/35 °C (PLA).
**Mexer:** suba 5 °C se a peça descolar; desça 5 °C se a base deformar.

### Max volumetric speed

O teto de quanto filamento o bico funde por segundo. **Típico:** 16 mm³/s (PLA).
**Mexer:** calibre com o modelo de velocidade volumétrica do menu *Calibration* antes de acelerar a impressão.

---

## Cooling

A aba *Cooling* do filamento controla o resfriamento.

### Min print speed

Velocidade mínima de impressão. **Típico:** 20 mm/s.
**Mexer:** quase nunca — abaixo disso, o bico fica parado derretendo a peça.

### Force cooling for overhangs and bridges

Força o resfriamento em balanços e pontes. **Típico:** ligado.
**Mexer:** quase nunca desligue.

### Overhang cooling activation threshold

Inclinação a partir da qual o resfriamento forçado entra. **Típico:** 50%.
**Mexer:** quase nunca.

### Overhangs and external bridges fan speed

Ventoinha em balanços e pontes externas. **Típico:** 100%.
**Mexer:** quase nunca — é o que segura os balanços.

### Internal bridges fan speed

Ventoinha em pontes internas. **Típico:** -1% (usa o padrão).
**Mexer:** quase nunca.

### Support interface fan speed

Ventoinha na interface do suporte. **Típico:** -1% (usa o padrão).
**Mexer:** quase nunca.

### Ironing fan speed

Ventoinha durante o ironing. **Típico:** -1% (usa o padrão).
**Mexer:** quase nunca.

### Auxiliary part cooling fan (P2)

Ventilador auxiliar de peça (circulação externa) da Kobra S1. **Típico:** 0% nas camadas especiais (primeira camada), 60% nas demais.
**Mexer:** conforme o material — PLA gosta de ventilação; ABS/ASA, não.

### Box fan (P3)

Ventilador da caixa (circulação interna) e filtragem de ar. **Típico:** filtragem ligada; 60% durante a impressão, 80% ao terminar.
**Mexer:** quase nunca.

---

## Setting Overrides (retração)

A aba *Setting Overrides* do filamento substitui os valores de retração do perfil da impressora. Quando desmarcados, valem os da impressora.

### Retraction length

Quanto o filamento volta ao se deslocar. **Típico:** 0,8 mm (extrusão direta).
**Mexer:** suba de 0,2 em 0,2 mm contra fios (até ~1,2 mm); desça contra entupimento.

### Z-hop height

Quanto o bico levanta ao se deslocar. **Típico:** 0,4 mm, tipo *Slope* (em rampa).
**Mexer:** suba para 0,6 mm se o bico raspar na peça.

### Z-hop type

O tipo de levantamento do Z. **Típico:** *Slope* (em rampa, suave).
**Mexer:** quase nunca.

### Only lift Z below / above

A faixa de altura em que o Z-hop acontece. **Típico:** abaixo de 249 mm, acima de 0 mm.
**Mexer:** quase nunca.

### On surfaces

Em quais superfícies o Z-hop acontece. **Típico:** *All Surfaces*.
**Mexer:** quase nunca.

### Retraction speed

Velocidade com que o filamento volta. **Típico:** 40 mm/s.
**Mexer:** quase nunca — rápido demais pode moer o filamento.

### Deretraction speed

Velocidade com que o filamento volta a avançar. **Típico:** 0 mm/s (igual à retração).
**Mexer:** quase nunca.

### Extra length on restart

Filamento extra ao reiniciar depois da retração. **Típico:** 0 mm.
**Mexer:** 0,05–0,1 mm se aparecerem falhas no ponto de reinício.

### Travel distance threshold

Só retrai em deslocamentos maiores que este valor. **Típico:** 1 mm.
**Mexer:** quase nunca.

### Retract on layer change

Retrai ao trocar de camada. **Típico:** ligado.
**Mexer:** quase nunca desligue.

### Wipe while retracting

Limpa o bico enquanto retrai. **Típico:** ligado.
**Mexer:** desligue só se a limpeza deixar marcas.

### Wipe distance

Distância da limpeza. **Típico:** 1 mm.
**Mexer:** quase nunca.

### Retract amount before wipe

Quanto retrai antes de começar a limpar. **Típico:** 0%.
**Mexer:** quase nunca.

---

## Printer

As configurações da impressora (ícone de engrenagem ao lado de *Printer*) trazem a área de impressão, a altura máxima, o diâmetro do bico e os limites da máquina. Os valores oficiais já estão certos para cada modelo Kobra — confira só o diâmetro do bico quando trocar o bico físico, e não mexa no resto sem motivo. A retração da extrusora mora aqui (e pode ser substituída por filamento na aba *Setting Overrides*, acima).

### Nozzle diameter

Diâmetro do bico instalado. **Típico:** 0,4 mm.
**Mexer:** sempre que trocar o bico físico — o valor aqui tem que ser o do bico instalado, ou todos os cálculos de fluxo e largura de linha saem errados.

### Print volume

Área de impressão e altura máxima da impressora. **Típico:** conforme o modelo (Kobra S1: 250 × 250 × 250 mm).
**Mexer:** nunca — é o volume físico da máquina.

### Max print speed

Velocidade máxima de impressão que a máquina aceita. **Típico:** conforme o modelo.
**Mexer:** nunca — é um limite da máquina, não um ajuste de qualidade.

### Max travel speed

Velocidade máxima de deslocamento. **Típico:** conforme o modelo.
**Mexer:** nunca.

### Max acceleration

Aceleração máxima da máquina. **Típico:** conforme o modelo.
**Mexer:** nunca — a aceleração de impressão é ajustada na aba *Speed*.

### Retraction (printer)

Retração da extrusora, no perfil da impressora. **Típico:** 0,8 mm a 40 mm/s (Kobra S1).
**Mexer:** no perfil do filamento (aba *Setting Overrides*), que substitui este valor quando marcado.

### Z-hop (printer)

Altura de Z-hop da impressora. **Típico:** 0,4 mm.
**Mexer:** no perfil do filamento (aba *Setting Overrides*).

### Start G-code / End G-code

Os comandos G-code executados no início e no fim da impressão (aquecimento, nivelamento, purga inicial, desligamento). **Típico:** o G-code oficial do perfil.
**Mexer:** só se você souber G-code — um erro aqui pode danificar a impressora. Faça backup do original antes de mexer.

### Filament G-code

Os comandos G-code executados na troca de filamento e no início/fim do filamento (purga, temperatura). **Típico:** o G-code oficial do perfil do filamento.
**Mexer:** só se você souber G-code.

### Notes

As notas do perfil — use para anotar o que funcionou (rolo, temperatura calibrada, data da calibração). **Típico:** vazio.
**Mexer:** anote sempre que calibrar um filamento — o seu eu do futuro agradece.

---

## Quality (continuação)

### Detect thin walls

Imprime paredes mais finas que a largura de linha com uma linha só. **Típico:** desligado.
**Mexer:** ligue em modelos com detalhes delicados (letras pequenas, relevos finos). Custa tempo e G-code maior.

### Wall ordering

A ordem em que as paredes são impressas em cada camada. **Típico:** internas antes da externa (a externa por último, apoiada nas internas).
**Mexer:** quase nunca — inverter a ordem pode melhorar a precisão do contorno, mas deixa a parede externa sem apoio.

### Infill combination

Combina o preenchimento de várias camadas nas partes baixas da peça. **Típico:** desligado (1 camada por vez).
**Mexer:** ligue em peças altas e volumosas para economizar tempo e filamento sem perder resistência onde importa.

### Infill direction

A direção das linhas do preenchimento. **Típico:** 45° (alternando a cada camada).
**Mexer:** quase nunca.

### Support — Dense support layers

Camadas densas de suporte junto à peça (interface mais fechada). **Típico:** conforme o perfil.
**Mexer:** se a superfície apoiada sair muito áspera, aumente as camadas densas; se o suporte não sair, diminua.

### Brim ears

Orelhas de brim nos cantos da peça (em vez do brim completo). **Típico:** desligado.
**Mexer:** ligue em peças com cantos que levantam (warping) mas que não precisam de brim completo — economiza filamento.

### Ironing speed

Velocidade da passada de ironing. **Típico:** conforme o perfil.
**Mexer:** mais devagar = topo mais liso; mais rápido = menos tempo, topo menos liso.

### Ironing flow

Quanto filamento sai durante o ironing. **Típico:** conforme o perfil.
**Mexer:** pouco demais não alisa; muito demais deixa excesso. Para PETG, reduza um pouco em relação ao PLA.

### Minimum wall width

A largura mínima de parede que o fatiador considera. **Típico:** conforme o perfil.
**Mexer:** quase nunca.

### Overhang wall speed

Velocidade das paredes em balanço (junto com *Slow down for overhangs*). **Típico:** conforme o perfil.
**Mexer:** se os balanços deformarem, desça os valores das inclinações maiores.

### Avoid crossing walls

O bico evita cruzar as paredes ao se deslocar, para não deixar marcas na superfície. **Típico:** desligado.
**Mexer:** ligue se aparecerem marcas de deslocamento nas paredes externas — custa um pouco mais de tempo de deslocamento.

### Infill anchor

O quanto o preenchimento se ancora nas paredes (a sobreposição entre preenchimento e parede). **Típico:** conforme o perfil.
**Mexer:** se o preenchimento se soltar das paredes, aumente a ancoragem; se aparecerem marcas na parede externa, diminua.

### Infill overlap

A sobreposição entre o preenchimento e as paredes, em porcentagem. **Típico:** 15–25%.
**Mexer:** se houver falhas entre o preenchimento e a parede, suba para 25–30%; se a parede externa ficar marcada, desça para 10–15%.

### Solid infill threshold area

A área mínima para que uma região seja considerada preenchimento sólido. **Típico:** conforme o perfil.
**Mexer:** quase nunca.

### External perimeter first

Imprime o perímetro externo antes dos internos. **Típico:** desligado (internos primeiro).
**Mexer:** ligue em peças com detalhes finos no contorno — a parede externa fica mais precisa, mas sem o apoio das internas.

### Top surface speed (detalhe)

A velocidade da superfície superior, separada da velocidade do topo sólido. **Típico:** 200 mm/s.
**Mexer:** para um topo mais liso, desça para 120–150 mm/s (Capítulo 7).

### Bridge flow

O fluxo nas pontes, em porcentagem do fluxo normal. **Típico:** 100%.
**Mexer:** se as pontes caírem, desça para 90–95% (menos material pesando); se as pontes ficarem finas demais, suba para 105%.

### Bridge fan speed

A ventoinha nas pontes. **Típico:** 100%.
**Mexer:** quase nunca — pontes precisam de resfriamento máximo.

### Support angle

O ângulo máximo do suporte em árvore (o quanto os galhos podem inclinar). **Típico:** conforme o perfil.
**Mexer:** quase nunca.

### Support expansion

O quanto o suporte se expande além da área de balanço. **Típico:** conforme o perfil.
**Mexer:** se o suporte não cobrir todo o balanço, aumente a expansão.

### Raft contact distance

A distância entre o raft e a peça. **Típico:** conforme o perfil.
**Mexer:** se o raft não sair, aumente a distância; se a base da peça sair áspera, diminua.

### Raft interface layers

As camadas de interface do raft. **Típico:** conforme o perfil.
**Mexer:** quase nunca.

### Skirt distance

A distância da saia até a peça. **Típico:** conforme o perfil.
**Mexer:** quase nunca.

### Brim separation gap

A folga entre o brim e a peça (para o brim sair fácil). **Típico:** 0 mm (colado).
**Mexer:** se o brim não sair, aumente a folga para 0,1 mm.

### Fuzzy skin — First layer

Aplicar fuzzy skin na primeira camada. **Típico:** desligado.
**Mexer:** quase nunca ligue — a primeira camada precisa grudar lisa.

### Ironing — Inset

O quanto o ironing recua da borda do topo. **Típico:** conforme o perfil.
**Mexer:** se o ironing deixar marcas na borda do topo, aumente o recuo.

### Seam — Role base wipe speed (detalhe)

A velocidade de limpeza calculada a partir do tipo de linha. **Típico:** ligado.
**Mexer:** quase nunca.

### Wipe tower (multicolor)

A torre de limpeza na impressão multicolor (sinônimo de torre de purga). **Típico:** ligado com mais de um filamento.
**Mexer:** ver *Prime tower* (seção *Multimaterial*).

### Filament — Soluble material

Marca o filamento como solúvel (para suportes solúveis). **Típico:** desligado.
**Mexer:** ligue no perfil do PVA ou do material solúvel que você usa como suporte (Capítulo 10, seção 10.11).

### Filament — Support material

Marca o filamento como material de suporte. **Típico:** desligado.
**Mexer:** ligue no perfil do material que você usa só como suporte.

### Filament — Idle temperature

A temperatura do filamento parado (em espera, durante a troca de cor). **Típico:** 0 °C (desligado).
**Mexer:** quase nunca.

### Filament — Chamber temperature control

Liga o controle de temperatura da câmara para o filamento. **Típico:** desligado (0 °C).
**Mexer:** em impressoras fechadas com materiais que pedem câmara quente (ABS, PC), conforme o fabricante.

### Print — Spiral vase (detalhe)

Ver *Spiral vase* (seção *Others*). **Típico:** desligado.
**Mexer:** só em modelos feitos para o modo espiral (Capítulo 9, seção 9.3).

### Print — Timelapse (detalhe)

Ver *Timelapse* (seção *Others*). **Típico:** *Traditional*.
**Mexer:** conforme a preferência — não muda a peça.

### Print — Print sequence (detalhe)

Ver *Print sequence* (seção *Others*). **Típico:** *By layer*.
**Mexer:** *By object* para várias peças iguais — exige altura livre entre os objetos.

---

## Machine (limites e G-code)

### Machine limits — Max feedrate

A velocidade máxima de alimentação de cada eixo. **Típico:** conforme o modelo.
**Mexer:** nunca — é um limite da máquina.

### Machine limits — Max acceleration

A aceleração máxima de cada eixo. **Típico:** conforme o modelo.
**Mexer:** nunca — a aceleração de impressão é ajustada na aba *Speed*.

### Machine limits — Max jerk

A variação máxima de velocidade (o "tranco") de cada eixo. **Típico:** conforme o modelo.
**Mexer:** nunca — em impressoras modernas, o jerk é gerenciado pelo firmware.

### Start G-code

Os comandos executados no início da impressão: aquecimento do bico e da mesa, nivelamento, purga inicial. **Típico:** o G-code oficial do perfil.
**Mexer:** só se você souber G-code — e faça backup do original antes.

### End G-code

Os comandos executados no fim da impressão: desligamento do aquecimento, apresentação da peça, desligamento dos ventiladores. **Típico:** o G-code oficial do perfil.
**Mexer:** só se você souber G-code.

### Before layer change G-code

Os comandos executados antes de cada troca de camada. **Típico:** vazio.
**Mexer:** quase nunca — uso avançado (por exemplo, para timelapses com controle externo).

### After layer change G-code

Os comandos executados depois de cada troca de camada. **Típico:** vazio.
**Mexer:** quase nunca.

### Tool change G-code

Os comandos executados na troca de filamento (multicolor). **Típico:** o G-code oficial do perfil.
**Mexer:** só se você souber G-code — a troca de filamento é o momento mais delicado da impressão multicolor.

### Filament start G-code

Os comandos executados no início de cada filamento (purga, temperatura). **Típico:** o G-code oficial do perfil do filamento.
**Mexer:** só se você souber G-code.

### Filament end G-code

Os comandos executados no fim de cada filamento. **Típico:** o G-code oficial do perfil do filamento.
**Mexer:** só se você souber G-code.

---

## Quality (continuação)

### Seam position (detalhe)

Ver *Seam position* (seção *Quality*). **Típico:** *Aligned*.
**Mexer:** *Random* esconde a costura em peças sem canto; *Nearest* é o mais rápido.

### Staggered inner seams

Desloca as costuras das paredes internas para não alinharem com a costura externa. **Típico:** desligado.
**Mexer:** ligue se a costura externa estiver visível por causa das internas.

### Scarf joint seam (detalhe)

Ver *Scarf joint seam* (seção *Quality*). **Típico:** *None*.
**Mexer:** experimente em peças de exposição — a costura some, mas o tempo aumenta.

### Slice gap closing radius (detalhe)

Ver *Slice gap closing radius* (seção *Quality*). **Típico:** 0,049 mm.
**Mexer:** quase nunca.

### Resolution (detalhe)

Ver *Resolution* (seção *Quality*). **Típico:** 0,012 mm.
**Mexer:** quase nunca — valores menores deixam o arquivo maior e o fatiamento mais lento.

### Arc fitting (detalhe)

Ver *Arc fitting* (seção *Quality*). **Típico:** desligado.
**Mexer:** ligue em modelos com muitos arcos — o G-code fica menor e a impressão mais suave.

### X-Y hole compensation (detalhe)

Ver *X-Y hole compensation* (seção *Quality*). **Típico:** 0 mm.
**Mexer:** 0,1–0,2 mm quando os furos saem pequenos (Capítulo 4, seção 4.4).

### X-Y contour compensation (detalhe)

Ver *X-Y contour compensation* (seção *Quality*). **Típico:** 0 mm.
**Mexer:** quase nunca — use-o só quando as dimensões externas saírem sistematicamente erradas.

### Elephant foot compensation (detalhe)

Ver *Elephant foot compensation* (seção *Quality*). **Típico:** 0,1 mm.
**Mexer:** 0,15–0,2 mm se a base continuar larga.

### Precise wall

Ver *Precise wall* (seção *Quality*). **Típico:** desligado.
**Mexer:** ligue em paredes finas (Capítulo 4, seção 4.5).

### Only one wall on top surfaces (detalhe)

Ver *Only one wall on top surfaces* (seção *Quality*). **Típico:** ligado na Kobra S1, desligado na Kobra 4.
**Mexer:** desligue se o topo tiver falhas nas bordas.

### Only one wall on first layer

Ver *Only one wall on first layer* (seção *Quality*). **Típico:** desligado.
**Mexer:** quase nunca.

---

## Cooling (continuação)

### Min print speed (detalhe)

Ver *Min print speed* (seção *Cooling*). **Típico:** 20 mm/s.
**Mexer:** quase nunca — é o piso de velocidade quando o resfriamento pede mais tempo por camada.

### Force cooling for overhangs and bridges (detalhe)

Ver *Force cooling for overhangs and bridges* (seção *Cooling*). **Típico:** ligado.
**Mexer:** desligue em materiais que não gostam de vento (ABS, ASA, PC) — ou desça a velocidade da ventoinha.

### Overhang cooling activation threshold (detalhe)

Ver *Overhang cooling activation threshold* (seção *Cooling*). **Típico:** 50%.
**Mexer:** quase nunca.

### Overhangs and external bridges fan speed (detalhe)

Ver *Overhangs and external bridges fan speed* (seção *Cooling*). **Típico:** 100%.
**Mexer:** desça para 60–80% em ABS e ASA (Capítulo 8, seção 8.14).

### Internal bridges fan speed (detalhe)

Ver *Internal bridges fan speed* (seção *Cooling*). **Típico:** -1% (usa o valor padrão).
**Mexer:** quase nunca.

### Support interface fan speed (detalhe)

Ver *Support interface fan speed* (seção *Cooling*). **Típico:** -1% (usa o valor padrão).
**Mexer:** quase nunca.

### Ironing fan speed (detalhe)

Ver *Ironing fan speed* (seção *Cooling*). **Típico:** -1% (usa o valor padrão).
**Mexer:** quase nunca.

### Auxiliary part cooling fan — Special layers (detalhe)

Ver *Auxiliary part cooling fan* (seção *Cooling*). **Típico:** primeira camada ~0 camadas, ventoinha a 0%.
**Mexer:** quase nunca.

### Auxiliary part cooling fan — Remaining layers (detalhe)

Ver *Auxiliary part cooling fan* (seção *Cooling*). **Típico:** depois da camada 0, ventoinha a 60%.
**Mexer:** desça para 30% em ABS e ASA.

### Box fan — Activate air filtration (detalhe)

Ver *Box fan* (seção *Cooling*). **Típico:** ligado.
**Mexer:** quase nunca — a filtragem limpa o ar da câmara (Capítulo 8, seção 8.17).

### Box fan — Filtration fan speed during print (detalhe)

Ver *Box fan* (seção *Cooling*). **Típico:** 60%.
**Mexer:** quase nunca.

### Box fan — Filtration fan speed after print (detalhe)

Ver *Box fan* (seção *Cooling*). **Típico:** 80%.
**Mexer:** quase nunca.

---

## Strength (continuação)

### Wall loops (detalhe)

Ver *Wall loops* (seção *Strength*). **Típico:** 2.
**Mexer:** 3–4 paredes para peças que sofrem esforço; 1 parede para peças decorativas leves.

### Top shell layers (detalhe)

Ver *Top shell layers* (seção *Strength*). **Típico:** 5.
**Mexer:** suba para 6–8 em peças com topo grande e preenchimento baixo (Capítulo 9, seção 9.15).

### Top shell thickness (detalhe)

Ver *Top shell thickness* (seção *Strength*). **Típico:** 1 mm.
**Mexer:** quase nunca — o número de camadas já define a espessura.

### Top surface density (detalhe)

Ver *Top surface density* (seção *Strength*). **Típico:** 100%.
**Mexer:** quase nunca.

### Top surface pattern (detalhe)

Ver *Top surface pattern* (seção *Strength*). **Típico:** *Monotonic line*.
**Mexer:** *Monotonic* é o mais liso; *Concentric* é bonito em peças redondas.

### Bottom shell layers (detalhe)

Ver *Bottom shell layers* (seção *Strength*). **Típico:** 3.
**Mexer:** suba para 4–5 em peças com base grande e preenchimento baixo.

### Bottom shell thickness (detalhe)

Ver *Bottom shell thickness* (seção *Strength*). **Típico:** 0 mm (usa o número de camadas).
**Mexer:** quase nunca.

### Bottom surface density (detalhe)

Ver *Bottom surface density* (seção *Strength*). **Típico:** 100%.
**Mexer:** quase nunca.

### Bottom surface pattern (detalhe)

Ver *Bottom surface pattern* (seção *Strength*). **Típico:** *Monotonic*.
**Mexer:** quase nunca.

### Sparse infill density (detalhe)

Ver *Sparse infill density* (seção *Strength*). **Típico:** 15%.
**Mexer:** 10% para peças leves, 20–30% para peças funcionais, 40%+ para peças que sofrem esforço (Capítulo 5, seção 5.4).

### Fill Multiline (detalhe)

Ver *Fill Multiline* (seção *Strength*). **Típico:** 1.
**Mexer:** quase nunca.

### Sparse infill pattern (detalhe)

Ver *Sparse infill pattern* (seção *Strength*). **Típico:** *Grid*.
**Mexer:** *Gyroid* para peças que sofrem esforço em várias direções; *Honeycomb* para peças leves e rígidas.

### Internal solid infill pattern (detalhe)

Ver *Internal solid infill pattern* (seção *Strength*). **Típico:** *Rectilinear*.
**Mexer:** quase nunca.

**Fim do guia.** Bom proveito — e boas impressões.
