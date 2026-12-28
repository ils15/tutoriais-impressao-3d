---
title: "OrcaSlicer — Guia Completo"
subtitle: "Do primeiro fatiamento ao domínio das configurações"
lang: pt-BR
date: 2026-12-28
---

---

# Sobre este guia

Este guia ensina o OrcaSlicer do zero ao domínio das configurações. Ele foi escrito a partir do programa rodando e da documentação oficial, com linguagem direta e exemplos práticos — não é cópia de nenhum material pago, nem do guia do Bambu Studio.

**Versão coberta: OrcaSlicer 2.5.5** (estável, lançado em 27 de dezembro de 2026). É uma atualização de manutenção sobre a 2.5.4: traz perfis de impressoras Namma e filamentos NOVTAU, e corrige, entre outros, a perda de predefinições que falhavam ao carregar (agora elas são mantidas em vez de apagadas), o fechamento incompleto no Windows e um travamento ao combinar raft com preenchimento combinado. Se a sua versão for outra, quase tudo aqui continua valendo, mas os nomes de menu e os valores padrão podem diferir em detalhes.

O OrcaSlicer é um fatiador gratuito e de código aberto, derivado do Bambu Studio. Ele transforma um modelo 3D (`.stl`, `.3mf`, `.obj`, `.step` e outros) em G-code — as instruções que a impressora executa: caminho do bico, filamento, velocidade, temperaturas e suportes. A grande diferença para o Bambu Studio é o alcance: o OrcaSlicer vem com perfis de impressoras de muitas marcas (Bambu Lab, Creality, Prusa, Anycubic, Elegoo, Voron, entre dezenas de outras), funciona com Klipper e com impressoras Marlin comuns, e traz embutida uma suíte de calibração de filamento que no Bambu Studio não existe da mesma forma.

Você não precisa ter impressora nenhuma para acompanhar este guia: o OrcaSlicer é gratuito e pode ser instalado em qualquer computador para estudar, fatiar e estimar tempo e custo. A impressora de referência usada em todo o guia é a **Bambu Lab X1 Carbon, bico 0,4 mm**, com filamento **PLA Basic** e o perfil de processo **0.20mm Standard @BBL X1C** — a combinação que o próprio assistente de primeiro uso sugere. Todos os valores padrão citados foram lidos na tela do programa, não decorados de memória: se você repetir os passos com a mesma impressora, vai ver os mesmos números.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem está começando. Se você já imprime há um tempo, pule direto para o capítulo do assunto que precisa. O Apêndice A explica os parâmetros do programa um a um, para consulta rápida.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

**Identidade visual:** este guia usa sempre a mesma identidade visual do Impressão 3D Brasil, igual à de todos os tutoriais da série — a mesma do guia do Bambu Studio, sem variação por guia. Cores oficiais: navy #101D40, vermelho #DC2626, verde de dica #087A2B, âmbar de atenção #92400E e azul de exemplo #1D4ED8; ícones Font Awesome 5; caixas de Dica, Atenção e Exemplo; fichas como cartões; fonte Inter (e JetBrains Mono no código). A capa traz o logotipo oficial da série (marca 3D em quadro de impressora, com selo "BR" no canto superior direito), o mesmo em todos os guias. O que muda de um guia para outro é só o conteúdo — a cara é sempre a mesma, para você reconhecer qualquer tutorial da série de relance.

**Licença:** este guia é gratuito, sob licença CC BY-NC-SA 4.0. Você pode baixar, compartilhar e adaptar, desde que dê os créditos, não use para fins comerciais e compartilhe adaptações sob a mesma licença.

**Onde encontrar o projeto:** este guia faz parte da série "Tutoriais para todos os fatiadores", publicada gratuitamente em impressao3dbr.com.br. O primeiro guia da série cobre o Bambu Studio; este é o segundo. Os próximos cobrem Anycubic Next Slicer, PrusaSlicer, Cura e, depois, os fatiadores de resina.

---

# Capítulo 1 — Começando

## 1.1 O que é o OrcaSlicer

O OrcaSlicer é o fatiador que a comunidade de impressão 3D adotou como "o Bambu Studio para todas as impressoras". Ele nasceu como uma bifurcação (fork) do Bambu Studio, mantida pela comunidade no GitHub (github.com/OrcaSlicer/OrcaSlicer), e cresceu em duas direções que o original não seguiu: suporte a muitas marcas de impressora e ferramentas de calibração de filamento embutidas.

Na prática, ele faz o mesmo trabalho de qualquer fatiador: pega um modelo 3D, corta em camadas, decide por onde o bico passa, quanto filamento sai em cada ponto, a que temperatura e a que velocidade — e grava tudo em G-code. O que muda de um fatiador para outro é a interface, os perfis prontos e os recursos extras. O OrcaSlicer se destaca em três pontos:

- **Perfis de muitas marcas.** Na primeira execução ele oferece impressoras Bambu Lab, Creality, Prusa, Anycubic, Elegoo, Voron, Qidi, Flashforge e muitas outras, cada uma com bico, mesa e limites próprios. Você não precisa montar um perfil do zero para a sua impressora.
- **Calibração embutida.** O menu Calibration gera torres de temperatura, testes de fluxo máximo, de pressure advance, de flow ratio e de retração — e a aba Calibration explica quando cada teste é necessário (Capítulo 8).
- **Compatibilidade com Klipper.** Além das Bambu, ele fala a língua das impressoras com Klipper (pressure advance, input shaping) e Marlin (linear advance), com campos próprios para cada um.

> **Dica:** se você já usa o Bambu Studio, vai reconhecer quase tudo: as abas Prepare e Preview, o painel de processo à esquerda e os perfis de qualidade, resistência e suporte são praticamente os mesmos. A diferença aparece nos detalhes — e é neles que este guia se concentra.

## 1.2 Baixar e instalar

O OrcaSlicer é gratuito e está disponível para Windows, macOS e Linux. A página oficial é orcaslicer.com; as versões são publicadas no GitHub, em github.com/OrcaSlicer/OrcaSlicer/releases.

**Windows.** Baixe o instalador `.exe` da versão 2.5.5 e execute. Na primeira execução o Windows pode mostrar o aviso de aplicativo desconhecido — clique em "Mais informações" e depois em "Executar assim mesmo".

**macOS.** Baixe o `.dmg`, arraste o OrcaSlicer para a pasta Aplicativos e abra. Na primeira abertura, o macOS pode bloquear o aplicativo: vá em Ajustes do Sistema → Privacidade e Segurança e clique em "Abrir assim mesmo".

**Linux.** Baixe o AppImage oficial da 2.5.5 (`OrcaSlicer_Linux_AppImage_Ubuntu2404_V2.5.5.AppImage`, cerca de 202 MB). Depois de baixar, dê permissão de execução e rode:

```bash
chmod +x OrcaSlicer_Linux_AppImage_Ubuntu2404_V2.5.5.AppImage
./OrcaSlicer_Linux_AppImage_Ubuntu2404_V2.5.5.AppImage
```

> **Atenção:** no Linux, a primeira execução pode falhar com a mensagem `missing host OpenGL runtime library libOpenGL.so.0`. Nesse caso instale as bibliotecas de vídeo do sistema: `sudo apt-get install -y libopengl0 libgl1 libegl1 libxkbcommon0` (Ubuntu/Debian). Também é comum faltar a localidade em inglês: `sudo locale-gen en_GB.UTF-8 pt_BR.UTF-8`.

**Exemplo:** em um computador com Ubuntu 24.04, o caminho completo foi: baixar o AppImage, `chmod +x`, executar. O programa abriu o assistente de primeiro uso em menos de um minuto.

## 1.3 O assistente de primeiro uso

Na primeira execução, o OrcaSlicer abre um assistente em cinco passos. Vale a pena fazê-lo com calma: as escolhas dele definem os perfis que você vai ver depois.

**Passo 1 — Boas-vindas.** A tela "Welcome to Orca Slicer" explica brevemente o programa. Clique em "Get Started".

**Passo 2 — Região.** "Please select your login region". As opções são Asia-Pacific, China, Europe, North America e Others. Para o Brasil, escolha **Others**.

**Passo 3 — Impressora.** "Printer Selection": uma lista com todas as marcas e modelos suportados. Digite `X1 Carbon` na busca e marque a **Bambu Lab X1 Carbon** (bico 0,4 mm). Atenção: existe também uma "OrcaArena X1 Carbon" na lista — é um perfil da comunidade OrcaArena, não o perfil oficial Bambu. Para acompanhar este guia, escolha a Bambu Lab X1 Carbon.

**Passo 4 — Filamento.** "Filament Selection": 464 filamentos disponíveis. Por padrão, 14 já vêm marcados — entre eles o **Generic PLA** e o **Generic PLA High Speed**. Deixe como está; você pode adicionar outros depois.

**Passo 5 — Privacidade e plug-ins.** Duas caixas, ambas desmarcadas por padrão: "Enable Stealth Mode" (desativa todos os recursos de nuvem, incluindo a sincronização de perfis pela Orca Cloud) e "Install Bambu Network plug-in" (o plug-in de rede da Bambu, necessário para enviar a impressão direto para a impressora pela rede). Deixe as duas desmarcadas por enquanto — o guia explica o que cada uma faz no Capítulo 2.

Clique em **Finish**. O programa abre na tela inicial, com as abas Prepare, Preview, Device, Project e Calibration no topo.

> **Dica:** errou a impressora no assistente? Não precisa reinstalar nada. O Capítulo 3 mostra como adicionar e trocar de impressora depois, e como criar um perfil próprio.

## 1.4 Seu primeiro modelo: primitivas e modelos prontos

Antes de baixar qualquer coisa da internet, o OrcaSlicer já traz modelos dentro do próprio programa — e é com eles que vamos montar o projeto de demonstração deste guia.

Clique com o **botão direito** sobre a mesa (a placa cinza no centro da tela) e repare no menu: além de Select All, Arrange e Delete, há dois submenus importantes:

- **Add Primitive:** Cube, Cylinder, Sphere, Cone, Disc, Torus, Text e SVG.
- **Add Handy models:** Orca Cube, OrcaSliced Combo, Orca Badge, Orca Tolerance Test, 3DBenchy, Cali Cat, Autodesk FDM Test, Voron Cube, Stanford Bunny e Orca String Hell.

O projeto de demonstração deste guia usa três primitivas:

1. **OrcaCube_v2.drc** — o cubo da primitiva Cube, com 30 × 30 × 30 mm. Ao adicioná-lo, o programa primeiro carrega um arquivo chamado `OrcaPlug_v2.drc` (é o modelo de encaixe do cubo) e depois mostra o cubo na mesa.
2. **OrcaPlug_v2.drc** — o cilindro da primitiva Cylinder, com 21,9985 × 21,9993 × 9,79765 mm (na prática, 22 × 22 × 9,8 mm).
3. **Sphere** — a esfera da primitiva Sphere, com 25,596 × 25,592 × 25,6 mm (na prática, 25,6 mm de diâmetro).

**Exemplo:** ao adicionar a esfera perto dos outros dois objetos, o programa avisa: "Sphere is too close to others, and collisions may be caused. Jump to [Sphere]". É só clicar com o botão direito na mesa e escolher **Arrange** — o programa afasta os objetos sozinhos, sem sobreposição.

![Mesa com os três objetos do projeto de demonstração já organizados: esfera, cubo e plugue, sobre a mesa Bambu Cool Plate](imagens/cap-01-02.png)

> **Atenção:** a ordem importa. Se você adicionar os objetos e eles ficarem uns sobre os outros, o fatiador vai tentar imprimir os dois no mesmo lugar. Use Arrange sempre que adicionar um objeto novo.

### Medidas do projeto de demonstração

| Objeto | Tamanho (mm) | Volume (mm³) | Triângulos |
|---|---|---|---|
| OrcaCube_v2.drc | 30 × 30 × 30 | 18.387,9 | 31.818 |
| Sphere | 25,6 × 25,6 × 25,6 | 8.780,0 | 31.328 |
| OrcaPlug_v2.drc | 22 × 22 × 9,8 | 1.281,7 | 9.454 |

Esses números aparecem na barra de status, no canto inferior direito, quando você clica em um objeto. Eles vão reaparecer no Capítulo 13, quando usarmos os mesmos objetos para medir economia de filamento.

## 1.5 Fatiar pela primeira vez

Com os três objetos na mesa, o caminho até a primeira impressão tem um botão só:

1. Confira no painel esquerdo: **Printer** = Bambu Lab X1 Carbon, **Variant** = 0.4, **Nozzle** = 0.4 Standard; **Filament** = PLA Basic; **Process** = 0.20mm Standard @BBL X1C.
2. Clique em **Slice plate**, no canto superior direito.
3. Aguarde. Em um computador lento o fatiamento pode levar mais de um minuto — o programa mostra o progresso no canto inferior direito ("Slicing plate 1: Checking support necessity...").
4. Ao terminar, o programa muda sozinho para a aba **Preview**, com o modelo colorido por tipo de linha: paredes externas em laranja, topo em vermelho, brim em verde.

![Pré-visualização do projeto fatiado, com as linhas coloridas por tipo: paredes em laranja, topo em vermelho e brim em verde](imagens/cap-01-03.png)

O painel da direita mostra a estimativa completa. Para o nosso projeto, com PLA Basic e camada de 0,2 mm:

![Painel de estimativa da aba Preview: tabela de tipos de linha com tempo e consumo, e o total de 36m23s e 16,20 g](imagens/cap-01-04.png)

| Medida | Valor |
|---|---|
| Filamento total | 5,35 m / 16,20 g |
| Filamento do modelo | 5,35 m / 16,20 g |
| Custo | 0,26 |
| Tempo de preparo | 7m16s |
| Tempo de impressão do modelo | 29m7s |
| **Tempo total** | **36m23s** |

**Exemplo:** o maior tempo não é de impressão de parede nem de preenchimento — é de **Travel** (deslocamento sem extrudar): 9m55s, 27,3% do total. Isso é normal em peças pequenas e separadas: o bico passa mais tempo viajando entre os três objetos do que imprimindo cada um. No Capítulo 7 você vai ver como a velocidade de deslocamento (500 mm/s) influencia esse número.

> **Dica:** o custo 0,26 usa o preço do perfil de filamento (15,99 por kg, no perfil Bambu PLA Basic). Se o seu PLA custou outro valor, edite o preço no editor de filamento (Capítulo 3) e o custo estimado passa a refletir a sua realidade.

## 1.6 Enviar para a impressora — ou exportar o G-code

Depois de fatiar, o botão **Print plate** (ao lado de Slice plate) abre o diálogo de impressão. Ele mostra o nome do projeto, o tempo (36m23s), o peso (16,20 g), a impressora e o filamento:

![Diálogo Print plate: projeto guia-orca-demo, 36m23s e 16,20 g, sem impressora disponível e filamento com aviso de mapeamento](imagens/cap-01-05.png)

Sem impressora conectada, o campo Printer mostra **"No available printers"** e o filamento PLA aparece com um ponto de exclamação vermelho: o filamento do projeto não está mapeado para nenhum compartimento da impressora. O botão **Send** fica cinza. Isso é esperado em um computador sem impressora na rede — e é o comportamento certo: o programa não deixa você enviar uma impressão para o lugar errado.

Para imprimir de verdade, há três caminhos:

- **Pela rede (Bambu e rede local).** Instale o Bambu Network plug-in (o assistente de primeiro uso oferece) e conecte a impressora. A aba Device passa a mostrar a impressora, a câmera e o progresso.
- **Pelo cartão SD / pendrive.** Na aba Preview, exporte o G-code (o painel de G-code fica no canto inferior direito) e copie para o cartão da impressora.
- **Pelo Orca Cloud / Bambu Cloud.** Com a conta conectada, o envio pode ir pela nuvem.

> **Atenção:** o botão Print plate só fica disponível depois de fatiar. Se ele estiver cinza, clique em Slice plate primeiro.

## 1.7 Salvar o projeto (.3mf)

O OrcaSlicer salva o projeto completo — modelos, posições, perfis de impressora, filamento e processo — em um arquivo `.3mf`. É esse arquivo que você reabre depois para continuar de onde parou.

Clique no ícone de **disquete** na barra de ferramentas superior (ou use o menu File). Na primeira vez, o programa abre o diálogo de salvar: escolha a pasta e o nome. O projeto de demonstração deste guia foi salvo como `guia-orca-demo.3mf` (888 KB).

> **Dica:** o `.3mf` do OrcaSlicer guarda também as configurações. Se você mandar o arquivo para outra pessoa com o mesmo programa, ela abre o projeto exatamente como você deixou — incluindo a impressora e o perfil de processo.

**Exemplo:** feche o programa e reabra o `guia-orca-demo.3mf` clicando duas vezes nele (ou arrastando para a janela do OrcaSlicer). Os três objetos voltam nas mesmas posições, com os mesmos perfis. É assim que todos os exemplos deste guia foram feitos: um arquivo por projeto, sempre reabrível.

## 1.8 Formatos de arquivo: o que o OrcaSlicer abre

O botão Add (o primeiro ícone da barra de ferramentas, ou Ctrl+I) abre o diálogo de arquivo, que aceita: `.3mf`, `.stl`, `.oltp`, `.stp`, `.step`, `.svg`, `.amf`, `.obj`, `.gltf`, `.glb`, `.fbx` e `.drc`.

| Formato | O que é | Quando usar |
|---|---|---|
| **.3mf** | O formato do OrcaSlicer: modelo + configurações + posição na mesa | Salvar e compartilhar projetos completos |
| **.stl** | O formato mais comum: só a geometria, sem cor nem configuração | Baixar modelos da internet (Printables, Thingiverse) |
| **.step / .stp** | Formato CAD, com geometria exata | Modelos desenhados em Fusion 360, FreeCAD, SolidWorks |
| **.obj** | Geometria com cor e textura | Modelos com cor, escaneamentos 3D |
| **.svg** | Vetor 2D, para texto e logotipos | Placas, etiquetas, textos em relevo |
| **.drc** | Formato interno dos modelos Handy do OrcaSlicer | Modelos que vêm com o programa |

**Exemplo:** você baixou um modelo `.stl` do Printables. Clique em Add, escolha o arquivo e ele aparece na mesa — mas sem nenhuma configuração: o programa usa os perfis atuais (X1 Carbon, PLA Basic, 0.20mm Standard). Se o modelo foi desenhado para outra impressora, confira os perfis antes de fatiar.

> **Dica:** o `.3mf` é o único formato que guarda as configurações junto com o modelo. Se você mandar um `.stl` para alguém, a pessoa recebe só a geometria; se mandar o `.3mf`, ela recebe o projeto inteiro, pronto para imprimir.

## 1.9 Onde baixar modelos

Os três repositórios mais usados pela comunidade:

- **Printables** (printables.com): da Prusa, com modelos testados e bem documentados. É o primeiro lugar para procurar.
- **Thingiverse** (thingiverse.com): o mais antigo e maior, mas com qualidade variável — leia os comentários antes de imprimir.
- **MakerWorld** (makerworld.com): da Bambu Lab, com modelos otimizados para as Bambu e perfis prontos.

**Exemplo:** procure "phone stand" no Printables, baixe o `.3mf` ou o `.stl`, abra no OrcaSlicer e fatie com os perfis deste guia. Se o modelo vier com um `.3mf` da Bambu, o programa pode perguntar se você quer carregar as configurações dele — diga que não na primeira vez, e use os seus perfis.

> **Atenção:** nem todo modelo da internet é imprimível. Antes de fatiar, confira na Preview se o modelo tem paredes muito finas, balanços impossíveis ou peças flutuando no ar. O Capítulo 11 ensina a identificar cada problema — e o Capítulo 13 mostra como corrigir com orientação e suporte.

## 1.10 Quando algo dá errado na primeira vez

Se a sua primeira impressão falhar, não é o fim do mundo — é o começo do aprendizado. Os três erros mais comuns na primeira vez, e a solução de cada um:

1. **A peça não grudou e virou espaguete.** A mesa estava suja ou a primeira camada estava rápida demais. Lave a mesa, reduza a First layer speed para 30 mm/s e tente de novo (Capítulo 11.1).
2. **A peça saiu com fios por todo lado.** O filamento pode estar úmido, ou a retração precisa de ajuste. Seque o filamento e rode o teste de Retraction (Capítulo 11.2).
3. **O programa travou ou fechou.** O backup automático (a cada 10 segundos, Capítulo 2.9) salva o projeto — reabra o programa e ele oferece restaurar. Se o travamento se repetir no mesmo modelo, o arquivo pode estar corrompido: baixe de novo ou repare a malha (o OrcaSlicer tem uma ferramenta de reparo ao importar).

**Exemplo:** a primeira impressão deste guia (o cubo de calibração) foi feita com os perfis padrão, sem nenhum ajuste — e saiu correta. Se a sua primeira peça sair errada, a causa está quase sempre em um dos três itens acima, não nos perfis.

---

## 1.11 OrcaSlicer, Bambu Studio e PrusaSlicer: o que muda de um para o outro

Se você já usou outro fatiador, o OrcaSlicer vai parecer familiar — e as diferenças são justamente o motivo de ele existir. Os três programas descendem da mesma linhagem (Slic3r → PrusaSlicer → Bambu Studio → OrcaSlicer), então os conceitos são os mesmos: perfis de impressora, de filamento e de processo; altura de camada; preenchimento; suportes. O que muda é o foco de cada um.

| Programa | Foco | Para quem |
|---|---|---|
| **PrusaSlicer** | Impressoras Prusa e o ecossistema aberto | Quem tem Prusa ou impressora genérica Marlin |
| **Bambu Studio** | Impressoras Bambu Lab, integração com a nuvem da marca | Quem só imprime em Bambu |
| **OrcaSlicer** | Muitas marcas, Klipper, calibração embutida | Quem tem impressoras de marcas diferentes, ou Klipper, ou quer calibrar filamento sem sair do fatiador |

Na prática, as diferenças que você sente no dia a dia são estas:

- **Perfis de impressora.** O Bambu Studio só traz perfis da Bambu Lab. O OrcaSlicer traz dezenas de marcas já instaladas — Creality, Prusa, Anycubic, Elegoo, Voron, Qidi, Flashforge e muitas outras — e aceita impressoras Klipper com o mesmo fluxo de trabalho. Se você trocar de impressora, não precisa trocar de fatiador.
- **Calibração embutida.** O menu Calibration (ícone de grade na barra de título) gera torres de temperatura, testes de fluxo máximo, de pressure advance, de retração e de VFA sem você precisar baixar nada. No Bambu Studio, parte disso existe de forma diferente; no PrusaSlicer, você montaria os testes na mão.
- **A aba Calibration.** É uma aba só de leitura que explica quando calibrar e quando não calibrar — com fotos de antes e depois. Nenhum dos outros dois tem isso.
- **O modo de fatiamento.** O OrcaSlicer usa o mesmo motor do Bambu Studio, então o G-code gerado para uma Bambu é praticamente idêntico. Para outras marcas, ele gera o G-code no dialeto certo (Marlin ou Klipper) conforme o perfil da impressora.
- **A nuvem.** O OrcaSlicer tem o Orca Cloud (sincronização de perfis), mas ele é opcional. Nada aqui depende de conta, login ou internet — o programa funciona 100% offline.

**Exemplo:** você tem uma Bambu X1 Carbon em casa e uma Creality Ender-3 no trabalho. No Bambu Studio, a Ender não existe; no OrcaSlicer, você troca a impressora no seletor da aba Prepare e continua no mesmo programa, com os mesmos atalhos e o mesmo fluxo. É por isso que o guia usa a X1 Carbon como referência, mas quase tudo vale para qualquer impressora da lista.

> **Atenção:** perfis não são portáveis entre fatiadores sem adaptação. Um perfil de processo exportado do Bambu Studio até abre no OrcaSlicer (o formato é compatível), mas os valores padrão de cada um divergem em detalhes — confira os números depois de importar, em vez de confiar que veio tudo certo.

## 1.12 Antes de instalar: requisitos e onde baixar

O OrcaSlicer roda em Windows 10/11, macOS (Intel e Apple Silicon) e Linux (AppImage). Os requisitos são modestos: 4 GB de RAM bastam para modelos comuns, mas 8 GB deixam o programa confortável quando a mesa tem vários objetos ou o modelo é pesado. A placa de vídeo só precisa suportar OpenGL — em máquina virtual ou sem aceleração, o programa roda com renderização por software (mais lento na vista 3D, mas funcional).

Baixe sempre do lugar oficial: a página de releases do projeto no GitHub (github.com/OrcaSlicer/OrcaSlicer/releases) ou o site orcaslicer.com. A versão deste guia é a **2.5.5**, e o arquivo do Linux é o `OrcaSlicer_Linux_AppImage_Ubuntu2404_V2.5.5.AppImage` (cerca de 202 MB). Não baixe o programa de sites agregadores: além do risco de adulteração, as versões de lá costumam estar desatualizadas.

| Sistema | Arquivo | Instalação |
|---|---|---|
| Windows | `.exe` | Execute o instalador; na primeira vez, o Windows pode pedir confirmação |
| macOS | `.dmg` | Arraste para Aplicativos; na primeira abertura, use o botão direito → Abrir |
| Linux | `.AppImage` | `chmod +x` e execute; não precisa instalar nada |

> **Dica:** guarde o instalador baixado. Se uma atualização futura mudar um comportamento que você depende, você volta para a 2.5.5 em dois minutos — sem precisar procurar o arquivo de novo.

## 1.13 Os modos Basic e Advanced — e por que o guia usa o Advanced

Na barra lateral da aba Prepare, ao lado do seletor de processo, há um interruptor com os modos **Basic** e **Advanced**. Ele controla quantos parâmetros aparecem:

- **Basic:** mostra só o essencial — altura de camada, preenchimento, suportes, brim, velocidade básica. É o modo para a primeira semana: menos coisa na tela, menos chance de mexer no que não deve.
- **Advanced:** mostra todas as abas de processo (Quality, Strength, Speed, Support, Multimaterial, Others) com todas as seções. É o modo deste guia: todos os valores citados foram lidos com o Advanced ligado.

A troca é instantânea e não apaga nada — o que você configurou num modo continua valendo no outro. A recomendação é: comece no Basic para as três primeiras impressões, depois ligue o Advanced e deixe ligado. O guia inteiro pressupõe o Advanced; se um parâmetro citado não aparecer na sua tela, confira o interruptor antes de procurar em outro lugar.

> **Dica:** os valores que você muda no Advanced continuam valendo quando volta ao Basic — o modo só esconde os controles, não zera as configurações. Por isso, se uma impressão sair estranha depois de uma "mexida rápida", confira o modo: pode haver um valor alterado escondido atrás do Basic.

## 1.14 O primeiro mês com o OrcaSlicer: o roteiro

O guia é longo de propósito — é uma referência, não uma leitura corrida. Para o primeiro mês, siga este roteiro:

**Semana 1 — Imprima.** Instale, faça o assistente de primeiro uso, imprima o cubo de calibração (capítulo 13.1) e um modelo pronto da sua escolha. Não mude nenhum parâmetro: o perfil padrão existe para isso. O objetivo da semana é ver a impressora funcionar e entender o fluxo Prepare → Slice → Preview → Print.

**Semana 2 — Entenda a interface.** Leia o capítulo 2 com o programa aberto. Abra cada aba, cada painel, cada menu. Mova, gire e escale um modelo. Abra a Preview e entenda as vistas (linha, camada, velocidade). O objetivo é não se perder na tela.

**Semana 3 — Calibre um filamento.** Escolha o filamento que você mais usa e rode os testes do capítulo 8: torre de temperatura, flow ratio, pressure advance. Anote os valores no perfil. O objetivo é sentir a diferença que a calibração faz — e nunca mais imprimir "no chute".

**Semana 4 — Faça um projeto seu.** Escolha um dos projetos do capítulo 13 (o suporte de celular é o melhor primeiro projeto funcional) e faça do zero: modelo, orientação, suporte, fatiamento, impressão. Se der errado, o capítulo 11 diz o que fazer.

Depois do primeiro mês, o guia vira consulta: quando um problema aparecer, procure o capítulo do assunto; quando um parâmetro intrigar, procure o Apêndice A. Ninguém decora 60 mil palavras — e ninguém precisa.

> **Dica:** imprima o cubo de calibração toda vez que abrir um rolo novo, trocar o bico ou atualizar o programa. São 30 minutos que respondem a pergunta "está tudo certo?" antes de você gastar 3 horas numa peça grande.

## 1.15 Onde tirar dúvidas: comunidade e documentação oficial

Nenhum guia cobre tudo — e o OrcaSlicer muda a cada versão. Quando travar, as fontes oficiais são:

- **Wiki oficial:** github.com/OrcaSlicer/OrcaSlicer/wiki — a documentação do projeto, com a lista de funções e as notas de cada versão.
- **Site oficial:** orcaslicer.com — download e links para a documentação.
- **Releases no GitHub:** github.com/OrcaSlicer/OrcaSlicer/releases — o changelog de cada versão, com o que mudou e o que foi corrigido.
- **Issues no GitHub:** o lugar para reportar um bug — e para procurar se alguém já teve o mesmo problema. Antes de abrir uma issue, pesquise: a resposta pode já estar lá.
- **Comunidade Impressão 3D Brasil:** o grupo no Facebook e o canal no Telegram — em português, com gente que imprime todo dia. Uma foto do defeito e o perfil usado resolvem mais rápido que qualquer descrição.

**Exemplo:** uma função nova apareceu na versão 2.5.5 e você não sabe o que ela faz. O changelog da release explica em duas linhas — e a wiki tem a página da função. Cinco minutos de leitura valem mais que uma hora de teste no escuro.

> **Dica:** quando pedir ajuda, leve os dados: versão do OrcaSlicer, impressora, filamento (marca e tipo), perfil usado, foto do defeito e, se possível, o arquivo .3mf. "Minha peça saiu ruim" não tem resposta; "PLA, X1C, 0.20mm Standard, a peça saiu com fios" tem.

## 1.16 O OrcaSlicer no Linux: AppImage, permissões e problemas comuns

No Linux, o OrcaSlicer é distribuído como AppImage — um arquivo só que roda sem instalar. O passo a passo:

```bash
chmod +x OrcaSlicer_Linux_AppImage_Ubuntu2404_V2.5.5.AppImage
./OrcaSlicer_Linux_AppImage_Ubuntu2404_V2.5.5.AppImage
```

Os problemas mais comuns no Linux:

- **"Permission denied":** o arquivo não tem permissão de execução. O `chmod +x` resolve.
- **Falta o FUSE:** o AppImage precisa do FUSE para montar. Se o sistema não tiver, instale o `libfuse2` (ou extraia o AppImage com `--appimage-extract` e rode o `AppRun` de dentro).
- **Locales:** se o programa reclamar de locale (ou mostrar textos estranhos), gere os locales `en_GB.UTF-8` e `pt_BR.UTF-8` com `locale-gen`.
- **Sem aceleração 3D:** em máquina virtual ou sem placa de vídeo, rode com `LIBGL_ALWAYS_SOFTWARE=1` — a vista 3D fica mais lenta, mas funciona.
- **Proxy:** se a rede exigir proxy, exporte `http_proxy` e `https_proxy` antes de rodar — o programa usa as variáveis de ambiente.

**Exemplo:** o AppImage não abre e o erro fala de FUSE. Extraia com `./OrcaSlicer_Linux_AppImage_Ubuntu2404_V2.5.5.AppImage --appimage-extract` e rode `./squashfs-root/AppRun` — o programa abre igual, sem precisar do FUSE.

> **Dica:** crie um atalho no menu do sistema apontando para o AppImage, ou um script `orca.sh` que exporta as variáveis e roda o programa. Digitar o caminho inteiro toda vez cansa — e o atalho evita o erro de digitação.

# Capítulo 2 — Interface do OrcaSlicer: telas, painéis e atalhos

## 2.1 As cinco abas

O topo do OrcaSlicer tem cinco abas. Cada uma é uma etapa do trabalho:

| Aba | Para que serve |
|---|---|
| **Prepare** | Montar a mesa, escolher impressora, filamento e processo, e fatiar |
| **Preview** | Ver o resultado do fatiamento camada por camada, com tempo e consumo |
| **Device** | Ver e controlar a impressora conectada (temperatura, câmera, progresso) |
| **Project** | Informações do projeto (nome, descrição, modelos) |
| **Calibration** | Calibração de filamento e de fluxo (Flow Dynamics e Flow ratio) |

A aba **Calibration** é a novidade do OrcaSlicer em relação ao Bambu Studio: lá dentro, em vez de um menu, ficam as páginas de calibração com explicação de quando cada teste é necessário (Capítulo 8). E o menu **Calibration** da barra de título gera os modelos de teste — são duas coisas diferentes com o mesmo nome, não confunda.

**Exemplo:** o fluxo normal é Prepare → (Slice plate) → Preview → (Print plate). Device só entra quando há impressora conectada; Project quase nunca é aberto; Calibration é visitado quando um filamento novo dá problema.

## 2.2 A aba Prepare, parte por parte

A tela Prepare tem três regiões: o painel esquerdo, a mesa no centro e a barra de ferramentas no topo.

![Barra de ferramentas da aba Prepare: adicionar modelo, primitivas, modificadores, mover, girar, escalar e pintar](imagens/cap-01-01.png)

A barra de ferramentas, da esquerda para a direita, traz: Add (adicionar modelo — Ctrl+I), Add Plate, e os ícones de primitivas e modificadores; depois os gizmos de Mover, Girar, Escalar e os atalhos de face; e por fim as ferramentas de pintura e de suporte. A maioria dos ícones fica cinza até você selecionar um objeto — é o programa dizendo "isso aqui só faz sentido com algo selecionado".

O painel esquerdo tem três blocos:

- **Printer:** a impressora, a variante (bico) e o nozzle. Aqui fica o botão de engrenagem que abre as configurações da impressora.
- **Filament:** o filamento da mesa (neste guia, PLA Basic). O lápis ao lado abre o editor de filamento (Capítulo 3).
- **Process:** o perfil de processo (neste guia, 0.20mm Standard @BBL X1C) e, abaixo dele, as abas de configuração: Quality, Strength, Speed, Support, Multimaterial e Others — no modo Advanced. No modo Simple, a aba Speed some e as opções ficam resumidas.

No topo do bloco Process há um seletor **Simple settings / Advanced settings**. O modo Simple esconde os parâmetros avançados e mostra só o essencial; o modo Advanced mostra tudo. Este guia usa o modo **Advanced** o tempo todo — é nele que os valores citados aparecem.

> **Dica:** se as abas de processo parecerem diferentes do que este guia mostra, confira o seletor Simple/Advanced no topo do painel. Nove em cada dez "não acho esse parâmetro" se resolvem aí.

## 2.3 A mesa e os ícones da direita

A mesa é a representação da área de impressão. No caso da X1 Carbon, ela mostra a placa "Bambu Cool Plate" escrita na lateral e o volume de 256 × 256 × 256 mm. Os objetos aparecem em verde-água; ao selecionar um, ele ganha uma caixa branca ao redor e a barra de status (canto inferior direito) mostra nome, tamanho, volume e triângulos.

À direita da mesa ficam cinco ícones empilhados:

![Ícones à direita da mesa: excluir, vista, camadas, travar, centralizar e subir a mesa](imagens/cap-02-02.png)

De cima para baixo: excluir o objeto selecionado, alternar a vista, mostrar/ocultar camadas, travar a mesa, centralizar e subir/descer. No canto inferior esquerdo da mesa ficam os controles de vista (Top/Front) e o zoom — e o botão de órbita (o cubo) gira a câmera.

**Exemplo:** para ver a peça por baixo, clique em "Front" e arraste a mesa com o botão direito do mouse. Para voltar à vista de cima, clique em "Top". A roda do mouse dá zoom (para frente aproxima, para trás afasta).

## 2.4 Global e Objects: dois painéis no mesmo lugar

No bloco Process há um seletor de dois botões: **Global** e **Objects**. Ele muda o que o painel esquerdo mostra:

- **Global:** as configurações que valem para a mesa inteira — as abas Quality, Strength, Speed, Support, Multimaterial e Others. É o modo padrão e o que este guia usa na maior parte.
- **Objects:** a lista de objetos da mesa (Plate 1, com os objetos dentro) e, embaixo, as **Plate Settings** da mesa selecionada.

![Aba Objects: lista de objetos da mesa (cubo, esfera e plugue) e as Plate Settings: tipo de mesa, ponto inicial da saia, sequência de impressão](imagens/cap-03-05.png)

As Plate Settings controlam a mesa em si: **Bed type** (aqui, "Smooth Cool ..."), **Skirt start point** (-135°), **Print sequence** ("By layer"), **Spiral vase** (desmarcado), **First layer filament sequence** (Auto) e **Other layers filament sequence** (Auto). A sequência "By layer" imprime camada por camada de todos os objetos ao mesmo tempo; a alternativa, "By object", imprime um objeto inteiro antes de passar ao próximo — útil quando os objetos são altos e você quer evitar deslocamentos, mas perigosa se o bico bater em um objeto já impresso.

> **Dica:** clicar em um objeto na lista Objects seleciona exatamente aquele objeto na mesa — sem o risco de clicar no objeto errado quando dois estão encostados. É o jeito mais confiável de selecionar.

## 2.5 A aba Preview

Depois de fatiar, a aba Preview mostra o G-code desenhado camada por camada. O que você vê:

- **O modelo colorido** por Line Type (tipo de linha): parede interna em amarelo, parede externa em laranja, topo em vermelho, preenchimento esparso em vermelho-escuro, brim em verde-azulado, deslocamentos ocultos por padrão.
- **A tabela da direita** com o tempo e o consumo de cada tipo de linha (Capítulo 1.5).
- **O controle de camada** embaixo: arraste para subir e descer as camadas e ver como cada camada foi impressa.
- **O painel de G-code** no canto inferior direito: o código gerado, linha por linha, com comentários como `; stop printing object OrcaCube_v2.drc id:0 copy 0` e `M981 S0 P20000; close spaghetti detector`.

**Exemplo:** suspeita que a costura ficou no meio da peça? Na Preview, mude o seletor de "Line Type" para "Seam" (se disponível) ou procure os pontos brancos de retração. A costura aparece como uma linha vertical de pequenos pontos — se ela estiver numa face visível, troque a Seam position no Capítulo 9.

## 2.6 A aba Device — e o plug-in de rede

A aba Device mostra a impressora conectada: temperatura do bico e da mesa, progresso, câmera e controle de filamento. Mas ela só funciona com o **Bambu Network plug-in** instalado. Sem ele, clicar na aba não faz nada — e o programa mostra um aviso no canto inferior direito:

![Aviso "The network plug-in was not detected. Network related features are unavailable. Click here to install it."](imagens/cap-02-03.png)

O aviso diz: "The network plug-in was not detected. Network related features are unavailable. Click here to install it." (O plug-in de rede não foi detectado. Os recursos de rede estão indisponíveis. Clique aqui para instalá-lo.)

O plug-in é oferecido no assistente de primeiro uso e também no menu de plug-ins. Ele é um componente proprietário da Bambu — o OrcaSlicer em si é aberto, mas a comunicação de rede com as impressoras Bambu passa por esse plug-in fechado. Sem ele, você ainda fatia normalmente e exporta o G-code para o cartão SD; só não envia direto nem acompanha a impressão na tela.

> **Atenção:** a aba Device não abre "vazia" sem o plug-in — ela simplesmente não responde ao clique. Se isso acontecer com você, não é erro: instale o plug-in ou use o cartão SD.

## 2.7 A aba Project

A aba Project guarda as informações do projeto: nome, descrição e a lista de modelos. Em um projeto recém-criado, ela mostra apenas **"No model information"** e um botão "Edit Project Info".

![Aba Project de um projeto novo: "No model information" e o botão Edit Project Info](imagens/cap-02-04.png)

É uma tela que quase ninguém abre no dia a dia — mas vale preencher o nome e a descrição quando for compartilhar o `.3mf` com alguém: é o que aparece quando a pessoa abre o seu arquivo.

## 2.8 A aba Calibration

A aba Calibration tem duas páginas na barra lateral, **Flow Dynamics** e **Flow ratio**, e começa com o aviso "No printer" quando não há impressora conectada.

A página Flow Dynamics explica quando a calibração é necessária — e a resposta honesta é "quase nunca": só vale a pena quando você troca de marca ou modelo de filamento, quando o filamento está úmido, quando o bico foi trocado ou está gasto, ou quando mudou a temperatura ou a velocidade volumétrica máxima no perfil do filamento. O texto também avisa que o resultado tem cerca de 10% de variação entre calibrações, e que a calibração automática usa o micro-lidar das Bambu.

![Aba Calibration, página Flow Dynamics: quando calibrar, fotos de antes e depois, e como usar o resultado](imagens/cap-02-05.png)

A barra lateral mostra as duas páginas disponíveis:

![Barra lateral da aba Calibration: Flow Dynamics e Flow ratio, sem impressora conectada](imagens/cap-02-06.png)

A página Flow ratio cobre os defeitos de extrusão: excesso de material (bolhas e camadas grossas), falta de material (camadas finas, preenchimento fraco, falhas no topo), superfície áspera e peças frágeis. Ela é especialmente importante para filamentos expansivos como o LW-PLA, usado em aeromodelos.

![Aba Calibration, página Flow Ratio: quando usar, fotos de sobre-extrusão e sub-extrusão, e o aviso de que é um processo avançado](imagens/cap-02-07.png)

Os botões no fim das páginas — Manage Result, Manual Calibration e Auto-Calibration — ficam cinza sem impressora conectada. Os testes de verdade são gerados pelo menu Calibration da barra de título (Capítulo 8).

> **Dica:** a aba Calibration é leitura; o menu Calibration é ação. Leia a aba para entender quando calibrar; use o menu para gerar o teste.

## 2.9 Preferências (Ctrl+P)

O diálogo de preferências (File → Preferences, ou Ctrl+P) tem cinco abas: General, Control, Graphics, Online e Developer. A aba General concentra o que você vai mexer uma vez e esquecer:

![Diálogo de preferências, aba General: idioma, unidades, página inicial, backup automático e importação de STEP](imagens/cap-02-10.png)

Os valores padrão que encontramos: **Language** English, **Units** Metric (mm,...), **Default page** Home, **Show splash screen** marcado, **Auto backup** marcado a cada 10 segundos, **Maximum recent files** 18, **Show options when importing STEP file** marcado, **STEP importing: linear deflection** 0,003 mm e **angle deflection** 0,5.

Dois ajustes merecem atenção:

- **Language:** o OrcaSlicer 2.5.5 não tem tradução oficial para português. A interface é em inglês — este guia traduz os nomes dos menus e parâmetros na primeira vez que eles aparecem.
- **Auto backup a cada 10 segundos:** é o que salva o seu projeto se o programa fechar de repente. Deixe ligado.

## 2.10 Mover, girar e escalar: os gizmos

Com um objeto selecionado na mesa, três atalhos de teclado ativam os gizmos de transformação:

| Tecla | Gizmo | O que faz |
|---|---|---|
| **M** | Move | Move o objeto no plano e na vertical |
| **R** | Rotate | Gira o objeto nos três eixos |
| **S** | Scale | Escala o objeto (uniforme ou por eixo) |

![Gizmo Mover ativo no cubo: seta vermelha no eixo X e seta azul no eixo Z](imagens/cap-02-11.png)

As setas coloridas seguem o padrão: **X vermelho, Y verde, Z azul**. Arraste uma seta para mover o objeto naquele eixo; arraste o quadradinho no centro para mover livremente no plano. O mesmo vale para girar (anéis coloridos) e escalar (alças nas faces).

**Exemplo:** para centralizar o cubo na mesa, ative o Move (M), clique com o botão direito na mesa e escolha Arrange — ou arraste a seta vermelha e a verde até a posição desejada, olhando as coordenadas na barra de status.

> **Atenção:** mover um objeto depois de fatiar invalida o fatiamento: o botão Slice plate volta a ficar colorido e o Preview mostra o modelo antigo até você fatiar de novo. Sempre fatie por último.

## 2.11 Atalhos que valem decorar

| Atalho | Ação |
|---|---|
| Ctrl+I | Adicionar modelo |
| Ctrl+P | Preferências |
| Ctrl+S | Salvar projeto |
| M / R / S | Mover / Girar / Escalar |
| Delete | Excluir o objeto selecionado |
| Ctrl+Z / Ctrl+Y | Desfazer / Refazer |
| Espaço | Open Speed Dial (acesso rápido) |
| F | Focar a mesa (enquadrar os objetos) |

**Exemplo:** o fluxo mais rápido para montar uma mesa é: Ctrl+I (adiciona o modelo), M (posiciona), Ctrl+I de novo para o próximo, botão direito → Arrange, Slice plate. Em menos de um minuto você tem uma estimativa de tempo e custo.

## 2.12 O menu de contexto da mesa

Clicar com o botão direito sobre a mesa abre o menu mais usado do programa. Os itens, de cima para baixo:

| Item | O que faz |
|---|---|
| Select All | Seleciona todos os objetos da mesa |
| Select All Plates | Seleciona os objetos de todas as mesas |
| Delete All | Apaga tudo da mesa |
| Arrange | Organiza os objetos sem sobreposição |
| Auto Rotate | Gira os objetos para a melhor orientação automática |
| Order By | Ordena os objetos (por nome, tamanho, etc.) |
| Modify | Abre as opções de modificação do objeto |
| Edit Plate Name | Renomeia a mesa |
| Lock / Delete Plate | Trava ou apaga a mesa atual |
| Add Primitive | Adiciona cubo, cilindro, esfera, cone, disco, toro, texto ou SVG |
| Add Handy models | Adiciona os modelos de teste do programa |
| Add Models | Abre o diálogo para importar um arquivo |
| Reload All | Recarrega os modelos do disco |
| Replace all with 3D files... | Substitui os objetos por outros arquivos |

**Exemplo:** o Arrange é o item que você vai usar toda vez que adicionar um objeto. Ele não só afasta os objetos — ele também os gira para ocupar menos espaço. Se o Arrange colocar um objeto num lugar estranho, mova-o na mão depois (tecla M).

## 2.13 Adicionar modelos: arrastar, importar e duplicar

Há quatro jeitos de colocar um modelo na mesa:

1. **Arrastar o arquivo** para a janela do programa — o jeito mais rápido.
2. **Ctrl+I** (ou o ícone Add) — abre o diálogo de arquivo.
3. **Botão direito → Add Models** — o mesmo diálogo, pelo menu de contexto.
4. **Botão direito → Add Primitive / Add Handy models** — modelos que já vêm no programa.

Depois de adicionar, o modelo aparece no centro da mesa. Se já houver outro objeto no centro, os dois ficam sobrepostos — use Arrange para separá-los.

Para **duplicar** um objeto: selecione-o e pressione Ctrl+C e Ctrl+V, ou clique com o botão direito e escolha a duplicação no menu Modify. Para **multiplicar** (várias cópias em grade), use o menu de contexto do objeto e escolha a quantidade — útil para imprimir 10 peças iguais de uma vez.

> **Dica:** o OrcaSlicer suporta várias mesas (plates) no mesmo projeto: cada mesa é impressa separadamente. Use mesas diferentes para agrupar peças por cor ou por material — a mesa 1 em PLA preto, a mesa 2 em PLA branco, por exemplo.

## 2.14 A barra de status: o que ela conta

A barra de status, no rodapé da janela, mostra informações diferentes conforme a seleção:

- **Nada selecionado:** o nome do projeto e a impressora atual.
- **Um objeto selecionado:** o nome, o tamanho (X × Y × Z), o volume em mm³ e o número de triângulos. Exemplo: `Object name: OrcaCube_v2.drc — Size: 30 x 30 x 30 mm — Volume: 18387.9 mm³ — Triangles: 31818`.
- **Dois ou mais selecionados:** `Number of currently selected objects: N`.

**Exemplo:** o número de triângulos diz o quanto o modelo é detalhado — e o quanto ele pesa no fatiamento. Um modelo com 1 milhão de triângulos fatia devagar; um com 30 mil (como o cubo) fatia em segundos. Se um modelo baixado demorar muito para fatiar, confira os triângulos: pode ser um escaneamento 3D com detalhe demais.

## 2.15 Open Speed Dial (Espaço)

Pressionar **Espaço** abre o Speed Dial: uma janela de busca rápida onde você digita o nome de qualquer comando ou parâmetro e o programa mostra onde ele está. É o jeito mais rápido de achar um parâmetro que você não lembra em qual aba fica.

**Exemplo:** digite `retraction` no Speed Dial e ele lista todos os parâmetros de retração, com o caminho de cada um (Filament → Setting Overrides). Digite `spiral` e ele leva ao Spiral vase. Depois de algumas semanas, você vai usar o Speed Dial mais que os menus.

## 2.16 A tela inicial (Home) e os projetos recentes

Quando o programa abre, a primeira tela é a Home (a página inicial padrão, conforme as preferências). Ela mostra os projetos recentes — os últimos 18, por padrão — e a busca de modelos online. Clicar em um projeto recente reabre ele direto, com os perfis e a mesa como estavam.

> **Dica:** o número de projetos recentes (18) pode ser mudado nas preferências (Capítulo 2.9). Se você trabalha com muitos projetos, suba para 30 — a lista continua rápida.

---

## 2.17 O painel Objects, objeto por objeto

O botão **Objects** (ao lado de Global, no painel esquerdo da aba Prepare) troca o painel de configurações por uma lista de tudo o que está na mesa. Cada objeto aparece com o nome do arquivo, e clicando na setinha você expande as partes que o compõem. É aqui que o OrcaSlicer mostra o seu poder de controle fino: cada objeto — e cada parte dele — pode ter configurações próprias.

Na lista, cada linha tem três controles:

- **O olho:** mostra ou esconde o objeto na mesa (e na impressão). Objeto escondido não é fatiado.
- **O cadeado:** trava o objeto — ele não pode ser movido nem apagado por acidente.
- **O seletor de filamento:** qual filamento (cor) aquele objeto usa. É aqui que se faz a impressão multicolor objeto a objeto, sem pintura.

Clicando com o botão direito num objeto, o menu traz as operações mais usadas: **Split** (dividir em partes), **Merge** (juntar), **Set as support** (transformar em suporte), **Change type** (trocar o tipo da peça: modelo, modificador, suporte) e **Add settings** (configurações só para aquele objeto).

**Exemplo:** você quer imprimir um suporte de celular com a base em PETG (resistente) e o encaixe em TPU (flexível). Importe os dois arquivos, selecione o encaixe no painel Objects, troque o filamento dele para TPU e fatie: o programa gera um G-code só, trocando o filamento no meio (com pausa manual, se não houver AMS). Sem o painel Objects, isso seria impossível.

> **Dica:** o painel Objects também é onde você descobre por que uma peça sumiu da impressão: objeto com o olho fechado não fatia, e o programa não avisa. Antes de fatiar, confira se todos os olhos estão abertos.

## 2.18 A barra de ferramentas superior, ícone por ícone

A barra de ferramentas no topo da mesa (a faixa de ícones que aparece na captura do capítulo 1) reúne as ferramentas de edição. Da esquerda para a direita:

| Ícone | Ferramenta | Atalho | O que faz |
|---|---|---|---|
| Cubo com + | Add | Ctrl+I | Adicionar modelo |
| Grade com + | Add primitive | — | Cubo, cilindro, esfera, cone, toro e outros |
| Seta curva | Add part | — | Adicionar parte a um objeto existente |
| Losango | Add text | — | Texto em relevo ou embutido na peça |
| Círculo tracejado | Add modifier | — | Modificador de configurações (cilindro, cubo, esfera) |
| Círculo com X | Cut | — | Cortar o modelo num plano |
| Quadrados sobrepostos | Clone | — | Duplicar o objeto |
| Setas em cruz | Move | M | Mover o objeto |
| Seta circular | Rotate | R | Girar o objeto |
| Quadrado com setas | Scale | S | Escalar o objeto |
| Pincel | Paint | — | Pintar costura, suporte, fuzzy skin e cores |
| Régua | Measure | — | Medir distâncias no modelo |
| Ícone de camadas | Assemble | — | Montar peças separadas num só objeto |

As três ferramentas que mais valem o aprendizado são **Cut**, **Paint** e **Add text**:

- **Cut** divide um modelo grande demais para a mesa em duas partes que se encaixam depois, com pinos ou encaixe. É a ferramenta que transforma um modelo de 300 mm numa impressão em duas metades de 150 mm.
- **Paint** abre a pintura por face: costura, suporte, fuzzy skin e cor, cada uma com seu pincel. A pintura de suporte (capítulo 6.7) é a forma mais precisa de dizer "suporte só aqui".
- **Add text** grava texto na peça — nome, data, versão — sem precisar voltar ao programa de modelagem. O texto vira parte do modelo e pode ser afundado ou em relevo.

> **Atenção:** as ferramentas de edição (Move, Rotate, Scale, Cut) agem sobre o objeto selecionado na mesa. Se nada estiver selecionado, elas não fazem nada — e o programa não explica por quê. Clique no objeto primeiro; a seleção aparece com a caixa delimitadora azul.

## 2.19 O menu File e as preferências que realmente importam

O menu **File** tem os comandos de arquivo e as portas de entrada para as funções avançadas. Os itens que você vai usar sempre:

- **New Project / Open Project / Save Project:** o básico. O projeto salvo é um `.3mf` com modelos, perfis e configurações juntos (capítulo 1.7).
- **Import:** abre STL, OBJ, STEP e 3MF. Arrastar o arquivo para a janela faz o mesmo.
- **Export G-code:** salva o G-code fatiado, para imprimir por cartão SD ou pendrive.
- **Preferences (Ctrl+P):** o diálogo de preferências, com cinco abas.

Das preferências, as que valem uma visita na primeira semana são:

| Preferência | Onde | O que muda |
|---|---|---|
| Language | General | O idioma da interface (o OrcaSlicer 2.5.5 não tem português oficial) |
| Units | General | Milímetros ou polegadas |
| Autosave | General | Salva o projeto sozinho de tempos em tempos — deixe ligado |
| Background processing | General | Fatia em segundo plano enquanto você mexe em outra coisa |
| Show "Remember my choice" | General | Se o programa pergunta demais, é aqui que se cala |
| Mouse wheel zoom | Control | A roda do mouse aproxima ou afasta a vista |
| Invert zoom | Control | Inverte o sentido da roda, se você veio de outro programa |
| Render quality | Graphics | Qualidade da vista 3D (baixe se a máquina for fraca) |
| Sync presets | Online | Sincronizar perfis com o Orca Cloud |

**Exemplo:** a sua roda do mouse afasta quando você queria aproximar? É o "Invert zoom" em Control. O programa travou e você perdeu o projeto? O autosave (General) guarda uma cópia a cada poucos minutos — e o programa oferece restaurar na próxima abertura.

> **Dica:** depois de mexer nas preferências, feche e reabra o programa uma vez para confirmar que tudo ficou como você deixou. Preferência que só vale "na sessão" é armadilha: se sumiu depois de reiniciar, não era preferência — era estado temporário.

## 2.20 A aba Preview em detalhes: as vistas que diagnosticam a peça

A aba Preview não é só "ver a peça fatiada" — é a ferramenta de diagnóstico mais importante do programa. Na parte superior da Preview, o seletor **Colour scheme** troca o que as cores significam:

| Vista | O que mostra | Para que serve |
|---|---|---|
| **Line type** | Cada linha colorida por função (parede externa, interna, preenchimento, suporte, costura) | Ver se as paredes, o suporte e o preenchimento estão onde devem |
| **Layer** | A camada atual, com o número e a altura | Inspecionar uma camada específica (a do encaixe, a do furo) |
| **Speed** | Cada trecho colorido pela velocidade | Achar trechos lentos demais (ou rápidos demais) |
| **Filament** | Cada parte colorida pelo filamento | Conferir a pintura multicolor antes de imprimir |
| **Height** | A altura de cada parte | Ver a distribuição vertical da peça |
| **Temperature** | A temperatura ao longo da impressão | Diagnosticar problemas de temperatura por camada |

Na lateral direita, a **barra de camadas** permite arrastar e ver a impressão camada por camada — e o botão de reprodução anima o processo. O resumo no rodapé mostra o tempo estimado, o peso de filamento, o comprimento usado e o custo.

**Exemplo:** a peça tem um furo que precisa ficar preciso. Na vista Line type, vá até a camada do furo e confira: o furo aparece redondo? As paredes ao redor têm a espessura certa? Se o furo aparecer ovalado ou sem parede, o problema está no modelo ou na orientação — e você descobre antes de imprimir.

> **Dica:** a vista Speed é a que mais revela problemas de tempo: se uma peça de 1 hora mostra trechos enormes em vermelho (lento), o gargalo está ali. Compare as vistas Line type e Speed da mesma peça — a diferença entre "o que é impresso" e "a que velocidade" explica quase todo tempo de impressão.

## 2.21 Projetos com várias placas (plates)

Um projeto pode ter várias **placas** — cada uma é uma mesa independente, com seus próprios objetos. As placas aparecem na parte inferior da aba Prepare (01, 02, 03...) e servem para organizar: peças de um conjunto em placas separadas, variações do mesmo modelo, ou um lote dividido em grupos.

Cada placa tem seu próprio botão **Slice plate** — e o programa só fatia a placa ativa. Para imprimir o projeto inteiro, fatie cada placa separadamente (ou use Slice all). As configurações de processo são as mesmas para todas as placas, mas os objetos e os filamentos podem diferir.

**Exemplo:** um conjunto de 12 peças para um organizador. Em vez de amontoar tudo numa mesa só (onde uma peça solta estraga as outras 11), divida em 3 placas de 4 peças. Se uma placa falhar, as outras duas já estão impressas — e você reimprime só a placa que falhou.

> **Dica:** o nome da placa aparece no G-code exportado. Dê nomes úteis às placas (clique com o botão direito → Rename): "tampa", "corpo", "parafusos" — em vez de 01, 02, 03. Daqui a um mês, você vai agradecer.

## 2.22 Exportar e compartilhar projetos: o que vai junto no .3mf

O arquivo `.3mf` do OrcaSlicer guarda mais do que o modelo: ele leva os perfis de impressora, filamento e processo usados, as cores pintadas, os modificadores, as placas e as configurações de cada objeto. É o formato de compartilhamento do guia — e o motivo de o capítulo 1.7 recomendar salvar o projeto sempre.

O que vai junto — e o que não vai:

- **Vai:** modelos, cores, modificadores, suportes pintados, placas, os três perfis (com os valores que você mudou) e as notas do projeto.
- **Não vai:** o G-code fatiado (ele é gerado de novo ao abrir), as senhas e os dados da impressora, o histórico de impressão.
- **Cuidado:** os perfis personalizados vão dentro do .3mf — então, se você abrir o projeto noutro computador, os perfis chegam junto. Mas se o outro computador não tiver a impressora instalada, o programa pede para instalar o perfil da impressora antes.

**Exemplo:** você quer que um amigo imprima a sua peça com as mesmas configurações. Envie o .3mf: ele abre, fatia e imprime — com os seus perfis, as suas cores e os seus suportes. Enviar só o STL é enviar só o modelo: o amigo vai ter que adivinhar as configurações.

> **Dica:** o .3mf é um arquivo ZIP com outro nome: dá para abrir com qualquer descompactador e ver o que tem dentro. Não edite o conteúdo na mão — mas, se um .3mf corromper, descompactar e ver o que sobrou pode salvar o modelo.

## 2.23 Navegação 3D: girar, aproximar e enquadrar a vista

A vista 3D da mesa tem os seus próprios controles — e dominar eles é metade da fluência no programa:

| Ação | Como fazer |
|---|---|
| Girar a vista | Arrastar com o botão esquerdo (em área vazia) ou o botão direito |
| Aproximar / afastar | Roda do mouse (botão 4 aproxima, botão 5 afasta) |
| Mover a vista (pan) | Arrastar com o botão do meio, ou Shift + arrastar |
| Enquadrar a mesa | Tecla F |
| Vista superior | Tecla 3 (ou o botão Top no canto inferior esquerdo) |
| Vista frontal | Tecla 1 |
| Vista lateral | Tecla 2 |
| Vista isométrica | O botão do cubo no canto inferior esquerdo |

O controle que mais confunde é o giro: arrastar com o botão esquerdo sobre um objeto move o objeto; arrastar sobre a área vazia gira a vista. Se você tentar girar a vista e o objeto se mexer, clique primeiro numa área vazia da mesa — ou use o botão direito, que sempre gira a vista.

> **Dica:** antes de capturar uma imagem da tela (para documentar ou pedir ajuda), afaste o cursor para um canto vazio: o cursor do mouse aparece na captura e distrai. E enquadre com F antes de capturar — a mesa inteira visível vale mais que um detalhe cortado.

# Capítulo 3 — Impressora, perfis e filamento: o que cada perfil controla

## 3.1 Os três perfis (e por que são três)

Tudo o que o OrcaSlicer decide sobre uma impressão vem de três perfis separados, que se combinam na hora de fatiar:

| Perfil | O que controla | Exemplo neste guia |
|---|---|---|
| **Impressora** | Mesa, bico, limites mecânicos, tipo de mesa | Bambu Lab X1 Carbon, bico 0,4 mm |
| **Filamento** | Temperatura, fluxo, retração, resfriamento, preço | Bambu PLA Basic @BBL X1C |
| **Processo** | Altura de camada, paredes, preenchimento, velocidade | 0.20mm Standard @BBL X1C |

A separação existe para você trocar um sem mexer nos outros: a mesma impressora imprime PLA e PETG (troca o filamento), o mesmo PLA pode ser impresso fino ou grosso (troca o processo). Quando algo sai errado, a primeira pergunta é "qual dos três perfis está errado?" — e cada capítulo deste guia responde para um deles.

![Seletor de impressora: Bambu Lab X1 Carbon, variante 0,4 e bico 0,4 Standard](imagens/cap-03-01.png)

## 3.2 A impressora de referência: Bambu Lab X1 Carbon

A X1 Carbon é uma impressora fechada (CoreXY) da Bambu Lab, com bico de até 300 °C, mesa aquecida, câmara fechada e o sistema AMS de troca de filamento. O perfil dela no OrcaSlicer já vem com tudo: área de impressão de 256 × 256 × 256 mm, bico padrão 0,4 mm, mesa "Bambu Cool Plate" e os limites de velocidade que o Capítulo 7 detalha.

A variante **0.4** é o diâmetro do bico. O OrcaSlicer oferece variantes 0,2, 0,4, 0,6 e 0,8 mm para a X1 Carbon — e cada variante tem seus próprios perfis de processo (um perfil "0.20mm Standard" para bico 0,4 não serve para bico 0,2). Trocar o bico físico sem trocar a variante no programa é um dos erros mais comuns de iniciante: o programa continua calculando larguras de linha para o bico antigo.

**Exemplo:** com bico 0,4 mm, a largura de linha padrão é 0,42 mm e a altura de camada do perfil Standard é 0,2 mm. Com bico 0,2 mm, a altura padrão cai para 0,08–0,12 mm e a impressão fica muito mais lenta — em troca de detalhes mais finos.

> **Dica:** o perfil da impressora também define quais filamentos aparecem na lista. O PLA Basic da Bambu aparece porque a X1 Carbon o suporta; um filamento de 300 °C não apareceria para uma impressora de bico limitado a 260 °C.

## 3.3 Outras marcas: o OrcaSlicer não é só para Bambu

O assistente de primeiro uso oferece impressoras de dezenas de marcas: Creality (Ender, K1), Prusa (MK3, MK4, XL), Anycubic (Kobra, Photon para resina não — só FDM), Elegoo (Neptune), Voron, Qidi, Flashforge, Artillery, AnkerMake, entre outras. Os perfis ficam em pastas por fabricante dentro do programa (BBL, Creality, Prusa e assim por diante).

Duas diferenças práticas para quem não tem Bambu:

- **Sem AMS:** impressoras comuns têm um só extrusor. O OrcaSlicer adapta: a aba Multimaterial continua existindo, mas a torre de purga e a troca de filamento não se aplicam (Capítulo 10).
- **Sem rede Bambu:** o envio é por cartão SD ou por Wi-Fi próprio da impressora (OctoPrint, Klipper/Mainsail). O botão Print plate exporta o G-code em vez de enviar.

**Exemplo:** para uma Creality Ender-3 V3, o assistente oferece o perfil pronto com mesa 220 × 220 × 250 mm e bico 0,4 mm. Os capítulos 4 a 9 deste guia valem iguais — os valores padrão mudam (a Ender é mais lenta que a X1 Carbon), mas os parâmetros são os mesmos.

## 3.4 O perfil de filamento: o que vem dentro

Clique no lápis ao lado do filamento (na aba Prepare) para abrir o editor. Ele tem sete abas — Filament, Cooling, Setting Overrides, Advanced, Multimaterial, Dependencies e Notes — e dois botões no topo, Direct Drive SF e Direct Drive HF (o tipo de extrusora; SF é o padrão para a X1 Carbon).

A aba Filament começa com as informações básicas do **Bambu PLA Basic @BBL X1C**:

![Editor de filamento, aba Filament: tipo PLA, fabricante Bambu Lab, diâmetro 1,75 mm, densidade 1,26, preço 15,99/kg e temperaturas recomendadas](imagens/cap-03-02.png)

| Campo | Valor |
|---|---|
| Type | PLA |
| Vendor | Bambu Lab |
| Filament trimming length | 5 mm |
| Diameter | 1,75 mm |
| Density | 1,26 g/cm³ |
| Shrinkage (XY) | 100% |
| Shrinkage (Z) | 100% |
| Price | 15,99 money/kg |
| Softening temperature | 45 °C |
| Idle temperature | 0 °C |
| Recommended nozzle temperature | Mín. 190 °C / Máx. 240 °C |

Três desses campos merecem atenção:

- **Diameter (1,75 mm):** é o diâmetro real do filamento. Se o seu filamento mede 1,73 mm no paquímetro, o fluxo fica 2% abaixo do esperado — e a peça sai com falhas no topo. Meça e corrija aqui.
- **Density (1,26 g/cm³):** é o que o programa usa para converter metros de filamento em gramas — e, com o preço, em custo. Se a densidade estiver errada, o peso estimado erra junto.
- **Price (15,99/kg):** é o que alimenta o "Cost: 0,26" da estimativa. Troque pelo preço que você pagou e o custo por peça passa a ser real.

> **Dica:** nunca edite o perfil original da Bambu. Clique no ícone de disquete no topo do editor e salve como um perfil próprio ("PLA Marca X — preto", por exemplo). Assim você pode voltar ao original quando quiser, e cada marca de filamento ganha o seu perfil calibrado.

## 3.5 Trocar de filamento

O seletor de filamento, na aba Prepare, mostra os filamentos disponíveis para a impressora selecionada. Clicando na seta, abre a lista:

![Seletor de filamento aberto: o perfil Bambu PLA Basic @BBL X1C disponível para a X1 Carbon](imagens/cap-03-04.png)

Para a X1 Carbon com os perfis padrão, a lista traz o **Bambu PLA Basic @BBL X1C**. Outros filamentos aparecem quando você os adiciona: no assistente de primeiro uso, 14 já vêm marcados (Generic PLA e Generic PLA High Speed entre eles), e o menu de filamentos permite instalar os 464 perfis disponíveis — de PLA, PETG, ABS, ASA, TPU, PA-CF e PET-CF, de vários fabricantes.

**Exemplo:** trocou o rolo de PLA preto por um PETG? Troque o filamento no seletor *antes* de fatiar. O programa muda sozinho a temperatura do bico (220 °C → 255 °C, tipicamente), a temperatura da mesa e a velocidade do ventilador. Fatiar com o filamento errado é a causa mais comum de peça que não gruda na mesa ou que sai com fios.

## 3.6 O perfil de processo

O perfil de processo é o seletor logo abaixo do filamento: **0.20mm Standard @BBL X1C**. O nome diz tudo: altura de camada 0,20 mm, qualidade Standard, para a Bambu Lab X1 Carbon. O programa traz vários perfis prontos para cada impressora — tipicamente 0,08 mm (Extra Fine), 0,12 mm (Fine), 0,16 mm (High Quality), 0,20 mm (Standard), 0,24 mm e 0,28 mm (Draft) — e cada um muda dezenas de parâmetros de uma vez.

A regra é simples: **camada mais fina = mais detalhe e mais tempo**. Uma peça de 30 mm de altura tem 150 camadas a 0,2 mm e 375 camadas a 0,08 mm — duas vezes e meia o tempo de impressão. Para peças funcionais, 0,2 mm é o padrão certo; para miniaturas e peças com texto, 0,12 mm ou 0,08 mm.

> **Atenção:** o perfil de processo pertence à impressora e ao bico. Se você trocar a variante de 0,4 para 0,2 mm, o perfil "0.20mm Standard" some da lista e dá lugar aos perfis de bico 0,2. Não tente forçar um perfil de outro bico.

## 3.7 Criar um perfil próprio

A qualquer momento você pode salvar as configurações atuais como um perfil novo:

1. Ajuste os parâmetros nas abas Quality, Strength, Speed, Support, Multimaterial ou Others.
2. Clique no ícone de **disquete** ao lado do seletor de perfil.
3. Dê um nome ("0.20mm PLA rápido", por exemplo) e salve.

O perfil novo aparece na lista, com o seu nome, e pode ser exportado e compartilhado. Os perfis ficam guardados na pasta de configuração do programa (`~/.config/OrcaSlicer/` no Linux) — faça backup dela se os seus perfis forem importantes.

**Exemplo:** depois de calibrar o seu PLA (Capítulo 8), salve um perfil de filamento com o flow ratio e o pressure advance medidos, e um perfil de processo com a velocidade que a sua impressora aguenta sem perder qualidade. Daí em diante, é só escolher os dois perfis e fatiar.

## 3.8 Guia de filamentos: qual usar para cada peça

O OrcaSlicer traz 464 perfis de filamento, mas quase tudo o que você vai imprimir usa um destes sete:

| Filamento | Bico | Mesa | Ventilador | Uso | Cuidado |
|---|---|---|---|---|---|
| **PLA / PLA Basic** | 190–240 °C | 35–55 °C | Alto | Peças decorativas, protótipos, tudo que não sofre calor nem esforço | Amolece a 50–60 °C; não use no carro no sol |
| **PLA High Speed** | 190–240 °C | 35–55 °C | Alto | O mesmo PLA, formulado para imprimir mais rápido | Precisa de impressora rápida para valer a pena |
| **PETG** | 230–265 °C | 70–85 °C | Médio | Peças funcionais, resistentes a impacto e a intempéries | Faz fios com facilidade; seque bem antes de usar |
| **ABS** | 245–280 °C | 90–110 °C | Baixo/desligado | Peças técnicas, resistentes a calor (até ~90 °C) | Empena sem câmara fechada; emite fumos — ventile |
| **ASA** | 245–280 °C | 90–110 °C | Baixo | Como o ABS, mas resistente a UV (peças externas) | Como o ABS: câmara fechada e ventilação |
| **TPU** | 210–240 °C | 40–60 °C | Baixo | Peças flexíveis (capas, vedações, pneus) | Imprima devagar (20–30 mm/s); não use retração longa |
| **PA-CF / PET-CF** | 260–300 °C | 80–100 °C | Baixo | Peças estruturais com fibra de carbono | Desgasta o bico comum — use bico de aço endurecido |

**Exemplo:** uma peça para o painel do carro (sol + calor) pede ASA, não PLA — o PLA amolece a 60 °C e a peça deforma no primeiro dia de sol. Uma capa de celular pede TPU (flexível); um suporte de prateleira pede PETG (resistente a impacto); um protótipo rápido pede PLA (fácil e barato).

> **Atenção:** filamento com fibra de carbono (PA-CF, PET-CF) ou com vidro desgasta o bico de latão em poucas impressões. Troque o bico por um de aço endurecido antes de usar — e avise no perfil da impressora, porque o desgaste muda o diâmetro real do bico.

## 3.9 Bicos e variantes: quando trocar

A X1 Carbon aceita bicos de 0,2, 0,4, 0,6 e 0,8 mm — e cada um muda o que a impressora consegue fazer:

| Bico | Altura de camada típica | Uso | Tempo relativo |
|---|---|---|---|
| 0,2 mm | 0,08–0,12 mm | Miniaturas, textos pequenos, detalhes finos | 2,5× mais lento |
| 0,4 mm | 0,12–0,28 mm | Uso geral — o padrão deste guia | Referência |
| 0,6 mm | 0,2–0,4 mm | Peças grandes e rápidas, com detalhe aceitável | ~40% mais rápido |
| 0,8 mm | 0,3–0,6 mm | Peças grandes, vasos, protótipos rápidos | ~60% mais rápido |

Trocar o bico físico exige trocar a variante no programa (o seletor Variant, ao lado da impressora) — senão o programa calcula tudo para o bico antigo. E cada variante tem os seus perfis de processo: um perfil "0.20mm Standard" de bico 0,4 não aparece quando a variante é 0,2.

**Exemplo:** para imprimir um vaso grande de 200 mm, o bico 0,8 mm com camada 0,4 mm termina em menos da metade do tempo do bico 0,4 mm — e a peça fica até mais forte, porque as linhas são mais grossas. Para uma miniatura de 30 mm com olhos e boca, o bico 0,2 mm é obrigatório: o 0,4 mm não resolve os detalhes.

## 3.10 Gerenciar perfis: importar, exportar e fazer backup

Os perfis de impressora, filamento e processo ficam na pasta de configuração do programa (`~/.config/OrcaSlicer/` no Linux, `%APPDATA%/OrcaSlicer` no Windows, `~/Library/Application Support/OrcaSlicer` no macOS). Para levar os seus perfis para outro computador:

1. No programa, use o menu de predefinições (File → Preset Bundle) para exportar um pacote com os perfis escolhidos.
2. No outro computador, importe o mesmo pacote.
3. Ou copie a pasta de configuração inteira — ela tem tudo, incluindo o histórico de projetos recentes.

**Exemplo:** você calibrou o PLA da marca X em casa e quer usar os mesmos perfis no computador do trabalho. Exporte o Preset Bundle com o perfil de filamento e o de processo, importe no outro computador e os valores (flow 0,96, PA 0,03, temperatura 215 °C) vão junto. É o jeito de não recalibrar tudo duas vezes.

> **Dica:** faça backup da pasta de configuração antes de atualizar o OrcaSlicer para uma versão nova. Atualizações quase nunca apagam perfis — mas "quase nunca" não é "nunca".

---

## 3.11 O editor de filamento, aba por aba

O editor de filamento (lápis ao lado do filamento, na aba Prepare) tem sete abas. As quatro primeiras são as que você vai abrir de verdade; as três últimas, quase nunca.

**Filament.** Os dados de identidade: tipo (PLA, PETG, ABS...), fabricante, densidade, diâmetro, preço por quilo e as temperaturas recomendadas de bico e mesa. A densidade e o preço alimentam o cálculo de custo da Preview: se o preço estiver errado, o custo estimado sai errado — mas a impressão não muda. A densidade errada, por outro lado, muda a estimativa de peso. **O que é:** a ficha de identidade do rolo. **Quando mexer:** quando cadastrar um filamento de outra marca. **Valor inicial:** copie do rótulo do rolo.

**Cooling.** As regras de resfriamento: velocidade mínima e máxima do ventilador, quando ligar o ventilador, e o tempo mínimo por camada. PLA quer ventilador forte; ABS quer ventilador fraco ou desligado; PETG fica no meio. **O que é:** quanto vento o bico recebe. **Quando mexer:** quando a peça empenar (ABS) ou quando o balanço sair ruim (PLA). **Valor inicial:** o do perfil da marca.

**Setting Overrides.** Substitui valores do perfil de processo só para este filamento: retração, temperatura, velocidade volumétrica máxima. É aqui que mora o **Max volumetric speed** — o limite de quanto plástico o filamento consegue derreter por segundo. **O que é:** exceções do filamento sobre o processo. **Quando mexer:** quando um filamento específico entupir ou sair com falhas que os outros não têm. **Valor inicial:** não mexa sem um sintoma.

**Advanced.** O miolo técnico: **Flow ratio** (o multiplicador de extrusão), **Pressure advance** (o valor K, em segundos), **Retraction** (distância e velocidade), **Z-hop** e as temperaturas por estágio. É a aba da calibração: os resultados dos testes do menu Calibration são anotados aqui. **O que é:** os ajustes finos do filamento. **Quando mexer:** depois de calibrar, com o número medido na mão. **Valor inicial:** o do perfil; anote o original antes de mudar.

**Multimaterial.** Os volumes de purga e o comportamento na troca de filamento (capítulo 10). **Dependencies.** De quais perfis de impressora este filamento depende. **Notes.** Um campo livre para anotar: marca, lote, data de abertura do rolo, se já foi seco.

> **Dica:** o editor de filamento tem dois botões no topo — **Direct Drive SF** e **Direct Drive HF**. Eles mudam o tipo de extrusora que o perfil descreve. SF (standard flow) é o padrão da X1 Carbon; HF (high flow) é para bicos de alto fluxo. Se você não trocou o bico, não troque o botão.

## 3.12 Pressure advance e o valor K: o que é, de onde vem, onde anotar

O pressure advance (no OrcaSlicer, o **Pressure advance** do editor de filamento, medido em segundos) compensa o atraso entre o comando de extrusão e a saída real do plástico. O filamento é elástico: quando o bico acelera, a pressão sobe e sai plástico demais no canto; quando desacelera, a pressão cai e falta plástico no início da linha. O resultado sem compensação são cantos inchados e inícios de linha falhados — exatamente o problema 11.3.

O valor é o **K** (ou, no Orca, o tempo em segundos). Para a X1 Carbon com PLA, o padrão fica perto de **0,02 s**. Cada combinação de filamento e bico tem o seu: PETG costuma pedir mais, TPU muito mais, e bico gasto pede outro valor. O teste do menu Calibration → Pressure advance gera uma peça com vários valores e você escolhe o que deixa os cantos mais limpos (capítulo 8.14).

**O que é:** a compensação do atraso de pressão no bico. **Quando mexer:** depois de rodar o teste de pressure advance — nunca no chute. **Valor inicial:** 0,02 s (PLA, X1C). **Exemplo:** cantos inchados com PLA novo: rode o teste, encontre 0,035 s, anote no editor de filamento → Advanced → Pressure advance. Se o valor piorar os cantos, volte ao anterior — o teste tem cerca de 10% de variação entre rodadas, então não persiga a terceira casa decimal.

> **Atenção:** o pressure advance da impressora Bambu (calibração automática por micro-lidar) e o do perfil de filamento são coisas diferentes. A calibração automática da impressora vale para aquela impressão; o valor no perfil vale sempre. Se os dois discordarem, o da impressora vence naquela impressão — e o guia recomenda confiar no valor medido pelo teste manual quando você imprime o mesmo filamento sempre.

## 3.13 Filamento de outra marca no perfil genérico

Nem todo rolo é Bambu Lab — e o OrcaSlicer sabe disso. Para cada tipo (PLA, PETG, ABS...), existe um perfil **Generic** (por exemplo, "Generic PLA"). Ele é o ponto de partida honesto para qualquer marca: temperaturas médias, retração média, fluxo 1,0. Funciona para a primeira impressão; a calibração (capítulo 8) refina depois.

O passo a passo para cadastrar um rolo novo:

1. No seletor de filamento, clique no ícone de edição e escolha **Add/Remove filaments**.
2. Marque o tipo genérico correspondente (Generic PLA, Generic PETG...) e confirme.
3. Abra o editor do filamento novo e ajuste: fabricante, preço por quilo, temperaturas do rótulo do rolo.
4. Imprima um cubo de calibração (capítulo 13.1). Se sair bom, o perfil genérico serve. Se sair com fios ou falhas, rode os testes do menu Calibration.
5. Quando os valores estiverem bons, salve o perfil com o nome da marca (**Save as new**): "PLA Esun Preto", por exemplo. Da próxima vez, é só selecionar.

**Exemplo:** um PLA de marca nacional com temperatura recomendada de 200–220 °C. O Generic PLA vem com 220 °C de bico — dentro da faixa, mas no topo. Se a peça sair com fios, baixe para 210 °C e rode a torre de temperatura (capítulo 8.13) para achar o ponto certo daquele rolo.

> **Dica:** anote na aba Notes do perfil: marca, cor, lote e a data em que o rolo foi aberto. Filamento aberto há meses absorve umidade — e quando a peça começar a sair com bolhas (problema 11.18), a primeira suspeita é a idade do rolo, não o perfil.

## 3.14 O que o perfil de impressora controla — e o que ele não controla

O perfil de impressora (o seletor no topo do painel esquerdo) carrega mais do que o nome da máquina. Ele define: o tamanho da mesa e a altura máxima de impressão, o diâmetro do bico e as variantes disponíveis, o tipo de extrusora (direct drive ou Bowden), as velocidades máximas que a máquina aceita, o G-code de início e fim, e se há AMS, câmera e lidar.

O que ele **não** controla: a qualidade da peça (isso é do perfil de processo), o comportamento do filamento (perfil de filamento) e a sua mesa — nivelamento, limpeza e aderência são físicos, não de software. Um perfil de impressora errado gera erros óbvios: peça maior que a mesa, G-code que a impressora não entende, temperatura de mesa que a máquina não alcança.

**Exemplo:** trocar a impressora de X1 Carbon para Ender-3 no seletor muda o tamanho da mesa de 256 × 256 mm para 220 × 220 mm. Um modelo de 250 mm que cabia antes passa a não caber — e o programa avisa com a peça em vermelho na mesa. O aviso é do perfil de impressora, não do modelo.

> **Atenção:** o G-code de início e fim vem do perfil de impressora e é código que a máquina executa antes e depois de cada impressão (aquecer, purgar, estacionar o bico). Não edite essas linhas sem saber o que cada comando faz: um G-code de início errado pode jogar o bico contra a mesa. Se precisar mudar alguma coisa ali, copie o original para um arquivo de texto antes.

## 3.15 Guardar rolos: umidade, poeira e o saco com sílica

Filamento é plástico que absorve água — e a umidade é o defeito mais comum e menos diagnosticado da impressão 3D. Um rolo aberto, guardado fora do saco por um mês, já absorve umidade suficiente para estragar a impressão (bolhas, estalos, fios, fragilidade).

As regras de guarda:

- **Rolo em uso:** pode ficar na impressora ou no AMS por alguns dias. Se a sua região for úmida, não deixe o rolo aberto por mais de uma semana sem imprimir.
- **Rolo guardado:** saco plástico fechado com sílica (os sachês que vêm na embalagem original). Sem sílica, o saco só protege da poeira — não da umidade.
- **Rolo úmido:** seque antes de usar (capítulo 8.15). Não tente "imprimir mesmo assim e ver no que dá" — o resultado é previsível e ruim.
- **PA (nylon) e TPU:** os mais sensíveis. O nylon absorve umidade em horas, não em dias. Guarde sempre fechado, seque sempre antes de usar.
- **PLA e PETG:** os mais tolerantes, mas não imunes. PLA aberto há três meses numa cidade úmida já imprime com bolhas.

**Exemplo:** você imprimiu bem com um PLA em janeiro, guardou o rolo aberto na prateleira e em março a mesma peça sai com bolhas e estalos. O perfil não mudou, a impressora não mudou — o rolo absorveu umidade. Seis horas a 45 °C no secador e o rolo volta a imprimir como em janeiro.

> **Dica:** compre sílica reutilizável (a que muda de cor quando satura) e um pote hermético para cada rolo aberto. O custo é menor que um rolo perdido — e a sílica pode ser regenerada no forno. Anote na etiqueta do pote: material, cor, data de abertura.

## 3.16 Perfis de impressora da comunidade: quando usar (e quando desconfiar)

Além dos perfis oficiais que vêm com o programa, a comunidade publica perfis para impressoras que o OrcaSlicer ainda não traz — ou com ajustes refinados para uma máquina específica. Eles circulam no GitHub, em fóruns e nos grupos de impressão 3D, geralmente como arquivos `.json` ou pacotes de perfis.

Antes de instalar um perfil da comunidade, confira:

1. **A origem:** perfil publicado no repositório oficial do OrcaSlicer ou por um autor conhecido vale mais que um arquivo solto num fórum.
2. **A versão:** perfis feitos para a versão 2.2 podem não funcionar na 2.5.5 — os nomes de parâmetros mudam.
3. **O G-code de início e fim:** leia as linhas antes de imprimir. Um G-code de início que não é da sua máquina pode jogar o bico contra a mesa. Compare com o G-code do perfil oficial da impressora mais parecida.
4. **O teste:** a primeira impressão com um perfil novo é sempre um cubo de calibração — nunca uma peça de 5 horas.

**Exemplo:** você tem uma impressora nova que não está na lista oficial. Um perfil da comunidade para ela existe no GitHub, com 200 estrelas e comentários recentes. Instale, leia o G-code de início, imprima o cubo — e, se sair bom, salve o perfil com o seu nome. Se sair errado, o problema pode ser o perfil ou a impressora: volte ao perfil genérico da marca mais parecida e compare.

> **Atenção:** perfil de comunidade não é perfil oficial — ninguém garante que está certo. O programa confia no que você instala. Se um perfil pedir para executar um script ou um comando estranho, não instale: perfil de impressora é configuração, não programa.

## 3.17 Quando criar um perfil novo de impressora

O OrcaSlicer traz dezenas de impressoras prontas — mas a sua pode não estar na lista, ou pode ter uma modificação (bico diferente, mesa maior, extrusora trocada). Nesses casos, crie um perfil novo: **Printer → Add/Remove printers → Create new** (ou copie o perfil da impressora mais parecida e ajuste).

O que ajustar num perfil novo, em ordem de importância:

1. **O tamanho da mesa e a altura máxima:** se errar aqui, o programa deixa você fatiar uma peça maior que a mesa — e a impressora tenta imprimir fora da área.
2. **O diâmetro do bico:** se você trocou o bico fisicamente, o perfil precisa saber — senão o fatiamento usa a largura de linha errada.
3. **O tipo de extrusora (direct drive ou Bowden):** define a retração padrão. Direct drive usa retração curta (0,5–1 mm); Bowden usa retração longa (4–6 mm).
4. **O G-code de início e fim:** copie do perfil da impressora mais parecida e ajuste o tamanho da mesa nas linhas de purga.
5. **As velocidades máximas:** o perfil da impressora mais parecida já traz valores seguros. Não suba sem testar.

**Exemplo:** você trocou o bico da Ender-3 de 0,4 mm para 0,6 mm. Crie um perfil novo (ou uma variante) com nozzle 0,6 mm: a largura de linha padrão sobe para 0,62 mm, a altura de camada máxima sobe para 0,45 mm — e as peças saem mais rápido, com menos detalhe. Sem o perfil novo, o programa continuaria fatiando para bico 0,4 mm e a peça sairia com as paredes erradas.

> **Atenção:** depois de criar o perfil, imprima o cubo de calibração antes de qualquer peça real. Um perfil novo com um número errado (mesa, bico, retração) gera defeitos que parecem "da peça" — e a causa é o perfil.

# Capítulo 4 — Qualidade: altura de camada, paredes, topo e base

## 4.1 A aba Quality, de cima a baixo

A aba Quality, no modo Advanced, tem oito seções: Layer height, Line width, Seam, Precision, Ironing, Wall generator, Walls and surfaces, Bridging e Overhangs. É a aba mais longa do programa — e a que mais influencia o aspecto da peça. Os valores abaixo são os do perfil **0.20mm Standard @BBL X1C**, lidos na tela.

![Aba Quality, parte superior: altura de camada, largura de linha, costura e precisão](imagens/cap-04-01.png)

## 4.2 Layer height — altura de camada

| Parâmetro | Valor padrão |
|---|---|
| Layer height | 0,2 mm |
| First layer height | 0,2 mm |
| Mixed color sublayer | Desmarcado |

A altura de camada é a espessura de cada fatia. Ela define a resolução vertical da peça: a 0,2 mm, uma parede inclinada mostra degraus visíveis de 0,2 mm; a 0,08 mm, os degraus quase somem — mas a impressão leva 2,5 vezes mais tempo.

A **First layer height** (primeira camada) vale a pena deixar igual à altura normal na maioria dos casos. Uma primeira camada mais grossa (0,25–0,3 mm) ajuda a compensar uma mesa levemente desnivelada; uma mais fina melhora a aderência em mesas bem niveladas.

**Exemplo:** o cubo de demonstração tem 30 mm de altura. A 0,2 mm, são 150 camadas — o número que aparece no indicador de camada da Preview ("150 / 30.00"). A 0,12 mm seriam 250 camadas e o tempo subiria de 36 para cerca de 55 minutos.

> **Dica:** a altura de camada não pode passar de 75% do diâmetro do bico. Com bico 0,4 mm, o teto é 0,3 mm — acima disso o filamento não é "amassado" contra a camada anterior e a adesão entre camadas cai.

## 4.3 Line width — largura de linha

| Parâmetro | Valor padrão |
|---|---|
| Default | 0,42 mm |
| First layer | 0,5 mm |
| Outer wall | 0,42 mm |
| Inner wall | 0,45 mm |
| Top surface | 0,42 mm |
| Sparse infill | 0,45 mm |
| Internal solid infill | 0,42 mm |
| Support | 0,42 mm |
| Bridge | 100% |

A largura de linha é a largura do "fio" de plástico que o bico deposita. O padrão é um pouco acima do diâmetro do bico (0,42 mm para bico 0,4 mm): o filamento é levemente esmagado ao sair, o que melhora a adesão entre linhas vizinhas.

A **First layer** é mais larga (0,5 mm) de propósito: uma linha mais larga na primeira camada aumenta a área de contato com a mesa e melhora a aderência. A **Inner wall** (0,45 mm) é mais larga que a **Outer wall** (0,42 mm) porque a parede interna não precisa de acabamento — pode ser mais grossa e mais rápida.

**Exemplo:** paredes finas (menos de 0,8 mm de espessura) com linha de 0,42 mm viram uma única parede. Se a sua peça tem paredes de 1 mm e você quer duas paredes, reduza a largura para 0,4 mm — ou aceite que o programa vai preencher o miolo com gap infill.

## 4.4 Seam — a costura

| Parâmetro | Valor padrão |
|---|---|
| Seam position | Aligned |
| Staggered inner seams | Desmarcado |
| Seam gap | 10% |
| Scarf joint seam (beta) | None |
| Role based wipe speed | Marcado |
| Wipe speed | 80% |
| Wipe on loops | Desmarcado |
| Wipe before external loop | Desmarcado |

A costura (seam) é o ponto onde cada camada começa e termina — e onde o bico para e recomeça a extrusão. Ela sempre deixa uma marquinha. A **Seam position** decide onde essa marca fica:

- **Aligned:** todas as camadas começam no mesmo ponto — a marca vira uma linha vertical discreta, fácil de esconder num canto.
- **Rear:** no fundo da peça (o lado oposto à câmera).
- **Nearest / Random:** espalha a marca, o que disfarça em peças orgânicas mas deixa pontinhos em todo lugar.

**Exemplo:** no cubo de demonstração, a costura Aligned fica numa das arestas verticais — praticamente invisível. Em um vaso redondo, a mesma configuração cria uma linha vertical visível do lado de fora; aí vale testar a posição Rear ou pintar a costura manualmente (ferramenta de pintura de costura na barra de ferramentas).

> **Dica:** o **Scarf joint seam** (beta) é um recurso novo que sobrepõe o início e o fim da camada em vez de deixar um ponto — promete costuras quase invisíveis em peças cilíndricas. Ainda está em beta: teste em uma peça pequena antes de confiar.

## 4.5 Precision — precisão

| Parâmetro | Valor padrão |
|---|---|
| Slice gap closing radius | 0,049 mm |
| Resolution | 0,012 mm |
| Arc fitting | Enabled |
| X-Y hole compensation | 0 mm |
| X-Y contour compensation | 0 mm |
| Elephant foot compensation | 0,15 mm |
| Elephant foot compensation layers | 1 |
| Precise wall | Marcado |
| Precise Z height | Desmarcado |
| Convert holes to polyholes | Desmarcado |

![Aba Quality, meio: precisão, ironing e gerador de paredes](imagens/cap-04-02.png)

A seção Precision tem os ajustes que mais parecem "mágicos" — e dois deles resolvem problemas clássicos:

- **Elephant foot compensation (0,15 mm):** a primeira camada tende a "espalhar" na mesa (o famoso pé de elefante). O programa encolhe a primeira camada em 0,15 mm para compensar. Se a base da sua peça continua maior que o resto, aumente para 0,2–0,3 mm.
- **X-Y hole compensation:** furos impressos sempre saem menores que o modelo (o plástico contrai e o bico arredonda as bordas). Um furo de 3 mm para um parafuso M3 pode sair com 2,7 mm. Coloque 0,1–0,2 mm aqui e o furo volta ao tamanho certo — sem precisar redesenhar a peça.
- **X-Y contour compensation:** o mesmo, para o contorno externo. Útil quando a peça precisa encaixar em outra com folga precisa.

**Exemplo:** o plugue de demonstração (22 × 22 × 9,8 mm) foi desenhado para encaixar no cubo. Se o encaixe ficar apertado, 0,1 mm de X-Y hole compensation no furo do cubo (ou -0,1 mm de contour no plugue) resolve sem redesenhar nada.

## 4.6 Ironing — passar a ferro

| Parâmetro | Valor padrão |
|---|---|
| Ironing type | No ironing |

O ironing (passar a ferro) é uma passada extra do bico quente sobre o topo da peça, sem extrudar (ou extrudando muito pouco), para alisar a superfície. O resultado é um topo liso e brilhante — e um tempo de impressão maior.

As opções são: No ironing (desligado), Top surfaces (só o topo), Topmost surface (só a última camada) e All solid surfaces. Para peças que ficam em exposição, "Top surfaces" vale o tempo extra; para peças funcionais que ninguém vê, deixe desligado.

**Exemplo:** a tampa de uma caixa impressa a 0,2 mm, com ironing no topo, fica com a superfície quase lisa ao toque. Sem ironing, as linhas de 0,42 mm ficam visíveis e perceptíveis ao dedo.

## 4.7 Wall generator e Walls and surfaces

| Parâmetro | Valor padrão |
|---|---|
| Wall generator | Classic |
| Walls printing order | Inner/Outer |
| Print infill first | Desmarcado |
| Wall loop direction | Counter clockwise... |
| Top surface flow ratio | 1 |
| Bottom surface flow ratio | 1 |
| Only one wall on first layer | Desmarcado |
| Only one wall on top surfaces | Marcado |
| One wall threshold | 300% |
| Avoid crossing walls | Desmarcado |
| Small area flow compensation (beta) | Desmarcado |

![Aba Quality, parte inferior: paredes e superfícies, bridging](imagens/cap-04-03.png)

O **Wall generator** tem duas opções: Classic e Arachne. O Classic usa larguras de linha fixas (0,42 mm); o Arachne varia a largura para preencher paredes de espessura irregular — melhor para peças com paredes finas e detalhes pequenos, mas pode gerar mais deslocamentos. Para peças comuns, o Classic é previsível e rápido.

**Walls printing order** (Inner/Outer) imprime a parede interna antes da externa: a externa fica apoiada na interna e o acabamento melhora. A ordem inversa (Outer/Inner) dá paredes externas mais precisas dimensionalmente, mas com risco de a parede externa "cair" para dentro em balanços.

**Only one wall on top surfaces** (marcado) faz o programa usar uma só parede nas superfícies de topo — o que deixa o topo mais limpo, sem a linha de junção entre duas paredes.

## 4.8 Bridging e Overhangs — pontes e balanços

| Parâmetro | Valor padrão |
|---|---|
| Bridge flow ratio | 1 |
| Internal bridge flow ratio | 1 |
| External bridge density | 100% |
| Internal bridge density | 100% |
| Thick external bridges | Desmarcado |
| Thick internal bridges | Marcado |
| Extra bridge layers (beta) | Disabled |
| Filter out small internal bridges | Filter |
| Bridge counterbore holes | None |
| Detect overhang walls | Marcado |
| Print unsupported walls last | Desmarcado |
| Make overhangs printable | Desmarcado |
| Extra perimeters on overhangs | Desmarcado |
| Reverse on even | Desmarcado |

![Aba Quality, fim: bridging e overhangs](imagens/cap-04-04.png)

Uma **bridge** (ponte) é um trecho impresso no ar, entre dois apoios — como o topo de uma janela ou a alça de uma peça. O programa estica o filamento de um lado ao outro; com resfriamento bom e velocidade certa (Capítulo 7), a ponte sai reta.

**Detect overhang walls** (marcado) faz o fatiador identificar paredes inclinadas sem apoio e tratá-las com mais cuidado. **Make overhangs printable** é o recurso que "dobra" a geometria para criar apoio — útil, mas muda o modelo; use só quando o balanço for impossível de outro jeito.

**Exemplo:** a esfera de demonstração tem a parte de baixo em balanço total — por isso o fatiador coloca brim e imprime a base com cuidado. Sem detecção de overhang, a base da esfera sairia com fios soltos.

> **Atenção:** ponte e balanço não são a mesma coisa. Ponte tem apoio dos dois lados; balanço tem apoio de um lado só. Pontes de até 20–30 mm saem bem em PLA com resfriamento; balanços acima de 45° quase sempre precisam de suporte (Capítulo 6).

## 4.9 A primeira camada, em detalhes

A primeira camada decide se a impressão dá certo — e ela depende de quatro coisas: nivelamento, temperatura, velocidade e largura de linha.

**Nivelamento.** A X1 Carbon nivela a mesa sozinha antes de imprimir (o sensor toca a mesa em vários pontos). Se a primeira camada sair falhada num canto e boa no outro, o nivelamento pode estar desatualizado — rode o nivelamento de novo no menu da impressora. Em impressoras sem nivelamento automático, nivele na mão com o método do papel: o papel deve arrastar com uma leve resistência entre o bico e a mesa.

**Temperatura.** A mesa a 35 °C (Cool Plate) é suficiente para PLA. Se a peça descolar, suba 5 °C — mas confira a placa: cada placa tem a sua temperatura (Capítulo 8.2), e subir demais amolece a base.

**Velocidade.** A First layer speed de 50 mm/s é um bom equilíbrio. Para a primeira peça do dia, ou para uma peça grande, desça para 30 mm/s: a camada mais lenta adere melhor, e o custo é de segundos.

**Largura de linha.** A First layer de 0,5 mm (mais larga que o padrão 0,42 mm) aumenta a área de contato com a mesa. Se a primeira camada tiver buracos entre as linhas, suba para 0,55 mm.

**Exemplo:** a base do plugue de demonstração (22 × 22 mm) é pequena e adere fácil. Uma base de 200 × 200 mm é outra história: qualquer canto desnivelado vira um descolamento. Para peças grandes, use brim de 5 mm junto com a primeira camada lenta — os dois juntos seguram quase tudo.

## 4.10 Qual altura de camada usar

| Altura | Camadas (peça 30 mm) | Tempo relativo | Uso |
|---|---|---|---|
| 0,08 mm | 375 | 2,5× | Miniaturas, textos, peças de exposição |
| 0,12 mm | 250 | 1,7× | Peças com detalhes, protótipos de qualidade |
| 0,16 mm | 188 | 1,25× | Bom equilíbrio para peças visíveis |
| 0,20 mm | 150 | 1× | Padrão — uso geral |
| 0,24 mm | 125 | 0,8× | Peças funcionais, pouco detalhe |
| 0,28 mm | 107 | 0,7× | Protótipos rápidos, peças grandes |

**Exemplo:** o cubo de demonstração a 0,08 mm leva ~90 minutos e fica com a superfície quase lisa; a 0,28 mm leva ~26 minutos e as camadas ficam visíveis. Para um protótipo que você vai lixar depois, 0,28 mm é a escolha certa; para a peça final que fica em exposição, 0,12 mm.

> **Dica:** a altura de camada não precisa ser igual em toda a peça. O OrcaSlicer permite altura variável por camada (adaptive layer height, na barra de ferramentas): camadas finas nas curvas e grossas nas retas. É o melhor dos dois mundos — detalhe onde precisa, velocidade onde não precisa.

## 4.11 Pintar a costura

A costura Aligned (Capítulo 4.4) coloca a marca no mesmo lugar em todas as camadas — mas "o mesmo lugar" nem sempre é o melhor lugar. A ferramenta de pintura de costura permite escolher onde a costura fica, pintando direto no modelo:

1. Selecione o objeto na mesa.
2. Na barra de ferramentas, clique no ícone de pintura de costura (o pincel).
3. Pinte a aresta ou a região onde você quer a costura — de preferência um canto, uma aresta traseira ou uma reentrância.
4. Fatia e confira na Preview: a costura deve seguir a região pintada.

**Exemplo:** um vaso redondo com a costura Aligned fica com uma linha vertical visível na frente. Pintando a costura na parte de trás do vaso, a linha some da vista — e a peça fica limpa dos dois lados que importam.

---

## 4.12 Wall generator: Classic x Arachne

O **Wall generator** (seção Walls and surfaces, aba Quality) decide como o programa transforma as paredes do modelo em linhas de filamento. São dois algoritmos:

- **Classic:** cada parede vira um número inteiro de linhas de largura fixa (0,42 mm no padrão). Se a espessura da parede não for múltiplo da largura de linha, sobra um vão no meio — que o programa preenche com *gap infill* (um preenchimento fino) ou deixa vazio. É o comportamento tradicional, previsível, e o padrão do perfil 0.20mm Standard.
- **Arachne:** a largura de linha varia ao longo da parede para preencher a espessura exata, sem vão e sem gap infill. Paredes de espessura "estranha" (1 mm, 1,3 mm) saem sólidas, sem o miolo oco do Classic. É o algoritmo mais moderno — e o padrão do PrusaSlicer há anos.

**O que é:** o algoritmo que converte paredes em linhas. **Quando mexer:** quando a peça tiver paredes finas com espessura que não é múltiplo de 0,42 mm, ou quando o gap infill deixar a parede fraca. **Valor inicial:** Classic (o do perfil). **Exemplo:** uma caixa com parede de 1 mm. No Classic, cabem duas linhas de 0,42 mm e sobram 0,16 mm de vão — o programa preenche com gap infill, e a parede fica com uma linha fraca no meio. No Arachne, as duas linhas alargam para 0,5 mm cada e a parede sai sólida. Para peças funcionais com paredes finas, o Arachne vale o teste.

> **Dica:** trocar o Wall generator muda o tempo e o consumo: o Arachne costuma gastar um pouco mais de filamento nas paredes, porque preenche os vãos que o Classic deixava vazios. Compare o tempo e o peso na Preview antes de decidir — a diferença aparece no resumo do fatiamento.

## 4.13 Quando a parede some: paredes finas e o limite do bico

Toda impressora tem uma espessura mínima de parede: com bico 0,4 mm e linha de 0,42 mm, uma parede precisa ter pelo menos ~0,42 mm para existir. Paredes mais finas que isso simplesmente somem no fatiamento — o programa não consegue desenhar uma linha ali, e a peça sai sem aquele detalhe. O sintoma é traiçoeiro: o modelo está certo na mesa, a Preview mostra a parede faltando, e a peça impressa vem com um buraco onde deveria haver parede.

As saídas, em ordem de preferência:

1. **Detect thin walls** (na aba Quality, seção Walls and surfaces): o programa força a extrusão de paredes mais finas que a largura de linha, espremendo o filamento. Funciona para detalhes — não para paredes estruturais.
2. **Reduzir a largura de linha:** com linha de 0,4 mm ou 0,35 mm, paredes de 0,4 mm passam a existir. O preço é o tempo: linhas mais finas demoram mais.
3. **Trocar o bico:** bico 0,2 mm imprime paredes de 0,2 mm. É a solução para miniaturas e peças com detalhes muito finos.
4. **Engrossar o modelo:** se você modelou a peça, aumente a parede para 0,8 mm (duas linhas). É a solução definitiva — e a mais barata.

**Exemplo:** um suporte com uma aba de 0,3 mm de espessura. No fatiamento padrão, a aba some. Com Detect thin walls ligado, ela aparece — fina e frágil, mas presente. Se a aba precisa aguentar peso, a resposta certa é redesenhar com 0,8 mm.

> **Atenção:** a Preview é a fonte da verdade. Antes de imprimir qualquer peça com detalhes finos, abra a Preview, ative a vista de linhas (Line type) e confira se todas as paredes aparecem. O que não aparece na Preview não aparece na mesa — e descobrir isso depois de 2 horas de impressão é o pior jeito de aprender.

## 4.14 Ironing em detalhes: quando vale, quanto custa, como ajustar

O ironing (capítulo 4.6) tem quatro ajustes quando você muda o tipo de No ironing para Top surfaces ou outro. Eles ficam na seção Ironing, aba Quality:

| Parâmetro | Padrão | O que faz |
|---|---|---|
| Ironing type | No ironing | Quais superfícies são alisadas |
| Ironing flow | 10% | Quanto plástico sai durante o alisamento |
| Ironing spacing | 0,1 mm | A distância entre as passadas do bico |
| Ironing speed | 30 mm/s | A velocidade da passada |

**O que é:** uma passada extra do bico quente sobre o topo, alisando a superfície. **Quando mexer:** quando o topo da peça fica visível e precisa de acabamento — tampas, caixas, peças de exposição. **Valor inicial:** Top surfaces, flow 10%, spacing 0,1 mm, speed 30 mm/s. **Exemplo:** a tampa de uma caixa 100 × 100 mm. Sem ironing, o topo mostra as linhas de 0,42 mm. Com ironing, o topo sai liso ao toque e quase sem linhas visíveis — e a impressão leva uns 10 minutos a mais.

Os erros clássicos do ironing: **flow alto demais** (acima de 15%) deixa o topo com excesso de plástico e marcas; **spacing grande demais** deixa faixas sem alisar; **velocidade alta demais** não dá tempo de o plástico fundir e alisar. Se o topo sair pior com ironing do que sem, o culpado é quase sempre o flow — baixe para 5% e teste de novo.

> **Dica:** o ironing só alisa superfícies planas e horizontais. Superfícies inclinadas e curvas não são tocadas — e não adianta ligar o ironing esperando que ele alise uma esfera. Para peças curvas, o acabamento vem da altura de camada baixa (capítulo 4.10), não do ferro.

## 4.15 A ordem de impressão das paredes: dentro para fora, ou fora para dentro?

A seção Walls and surfaces tem o ajuste **Walls printing order**: Inner/Outer (o padrão) ou Outer/Inner. A diferença parece pequena — e não é:

- **Inner/Outer (dentro para fora):** o programa imprime primeiro as paredes internas e depois a externa. A parede externa é impressa por último, apoiada nas internas — o que dá mais precisão dimensional e menos defeito na superfície. É o padrão, e o certo para a maioria das peças.
- **Outer/Inner (fora para dentro):** a parede externa sai primeiro, e as internas a sustentam por dentro. O acabamento externo fica melhor (a parede externa não é "empurrada" pelas internas), mas a dimensão externa pode ficar um pouco maior — e balanços saem piores, porque a parede externa não tem apoio quando é impressa.

**O que é:** a ordem em que as paredes são impressas. **Quando mexer:** quando a superfície externa sair com defeitos que parecem "empurrões" (Inner/Outer causa isso em peças com paredes finas) — teste Outer/Inner. **Valor inicial:** Inner/Outer. **Exemplo:** uma peça com parede fina (0,8 mm) e texto em relevo na lateral. Com Inner/Outer, o texto sai com pequenas ondulações — a parede interna empurra a externa. Com Outer/Inner, o texto sai limpo, porque a externa foi impressa primeiro, sem nada empurrando por trás.

Dois ajustes vizinhos que completam o quadro:

- **Print infill first:** imprime o preenchimento antes das paredes. Ajuda em peças com preenchimento denso, mas pode piorar a parede externa (o preenchimento empurra a parede). Deixe desligado, salvo motivo concreto.
- **Avoid crossing walls:** o bico evita cruzar as paredes nos deslocamentos, para não deixar marcas na superfície. Deixa a impressão mais lenta — vale para peças de exposição, não para peças funcionais.

> **Dica:** a ordem das paredes é um daqueles ajustes que você muda uma vez, vê o resultado e nunca mais mexe. Teste numa peça pequena com texto em relevo: imprima metade com Inner/Outer e metade com Outer/Inner (dois projetos, mesma peça) e compare lado a lado. A diferença é visível a olho nu.

## 4.16 Topo e base: cascas, padrão sólido e o teto que afunda

As cascas de topo e base (Top/bottom shells, aba Strength) são as camadas sólidas que fecham a peça por cima e por baixo. O padrão é 5 no topo e 3 na base (no perfil 0.20mm Standard, são 5 e 4 — confira no seu perfil). Elas têm duas funções: dar acabamento e sustentar a peça.

O problema clássico é o **teto que afunda**: quando o topo da peça é uma superfície plana grande sobre preenchimento esparso, as primeiras camadas sólidas do topo afundam nos vãos do preenchimento e saem onduladas. As saídas:

- **Mais cascas no topo:** de 5 para 7–8, o topo ganha rigidez e o afundamento some. O custo é tempo e filamento.
- **Preenchimento mais denso logo abaixo do topo:** o ajuste **Infill combination** e o **Top solid infill** com mais densidade sustentam o topo. Ou use o padrão **Lightning** só onde precisa.
- **Altura de camada menor no topo:** a seção **Variable layer height** (na Preview, com o botão direito na barra de camadas) permite camadas mais finas só no topo — o acabamento melhora sem aumentar o tempo da peça inteira.

**O que é:** as camadas sólidas que fecham a peça. **Quando mexer:** quando o topo sair ondulado ou com o preenchimento aparecendo (problema 11.4). **Valor inicial:** 5 no topo, 3–4 na base. **Exemplo:** uma caixa com tampa plana de 100 × 100 mm. Com 5 cascas no topo, o centro da tampa afunda 0,5 mm e mostra o desenho do preenchimento. Com 8 cascas, a tampa sai plana — e o tempo sobe 6 minutos.

> **Dica:** o padrão do preenchimento sólido do topo (**Top surface pattern**: Rectilinear, Monotonic, Concentric) também importa: o **Monotonic** deixa as linhas todas na mesma direção e o topo sai mais uniforme; o **Concentric** segue o contorno e fica bonito em peças redondas. Teste o Monotonic numa tampa plana — a diferença aparece na luz.

## 4.17 Altura de camada variável: detalhe onde precisa, velocidade onde não precisa

A **altura de camada variável** (Variable layer height) é o ajuste que resolve o dilema "qualidade ou tempo": em vez de uma altura só para a peça inteira, você usa camadas finas onde há detalhe (curvas, texto, topo) e camadas grossas onde não há (paredes retas, miolo).

Na aba Preview, o botão de altura de camada variável (na barra de camadas, à direita) abre um gráfico: o eixo vertical é a altura da peça, e a curva mostra a altura de camada em cada ponto. Arraste a curva para baixo (camada fina) nas regiões de detalhe e para cima (camada grossa) nas regiões lisas — ou use o botão **Adaptive** (automático) e o **Smooth** (suavizar).

**O que é:** alturas de camada diferentes ao longo da peça. **Quando mexer:** em peças com detalhe só numa parte (um busto: o rosto precisa de camada fina, a base não). **Valor inicial:** Adaptive, com o limite de 0,08 mm (mínimo) e 0,28 mm (máximo) para bico 0,4 mm. **Exemplo:** um busto de 120 mm. Com 0,2 mm em tudo: 1h40, rosto com degraus visíveis. Com altura variável (0,08 mm no rosto, 0,28 mm na base): 1h30, rosto liso — e mais rápido que o modo uniforme, porque a base grossa compensa o rosto fino.

> **Dica:** a altura de camada variável muda o tempo estimado — e o programa mostra o novo tempo na hora. Compare o tempo antes e depois: se a variável não economizar tempo nem melhorar o acabamento, volte para a altura fixa. O recurso vale quando há uma região de detalhe clara; numa peça uniforme, ele não ajuda.

# Capítulo 5 — Resistência: preenchimento, paredes e orientação da peça

## 5.1 A aba Strength, de cima a baixo

A aba Strength tem quatro seções: Walls, Top/bottom shells, Infill e Advanced. Ela decide o quanto a peça aguenta — e quanto filamento ela consome. Os valores abaixo são os do perfil **0.20mm Standard @BBL X1C**.

![Aba Strength, parte superior: paredes, cascas de topo e base, e o início do preenchimento](imagens/cap-05-01.png)

## 5.2 Walls — paredes

| Parâmetro | Valor padrão |
|---|---|
| Wall loops | 2 |
| Alternate extra wall | Desmarcado |
| Detect thin walls | Desmarcado |

**Wall loops** é o número de voltas de parede (perímetros). Com 2, a peça tem duas paredes de 0,42 mm de cada lado — cerca de 0,84 mm de casca. É o ajuste isolado que mais influencia a resistência: uma peça com 4 paredes e 10% de preenchimento é mais forte que uma com 2 paredes e 50% de preenchimento, e usa menos filamento.

- **2 paredes:** padrão, bom para peças decorativas e protótipos.
- **3–4 paredes:** peças funcionais, suportes, engrenagens, peças que sofrem esforço.
- **5+ paredes:** peças estruturais, ganchos, peças que prendem parafuso.

**Exemplo:** o cubo de demonstração com 2 paredes e 15% de preenchimento aguenta bem o manuseio. Se fosse um suporte de prateleira, suba para 4 paredes antes de mexer no preenchimento — o ganho de resistência por grama de filamento é maior.

**Detect thin walls** (desmarcado) faz o programa imprimir paredes mais finas que a largura de linha — útil para textos e detalhes pequenos que, sem ele, simplesmente somem do fatiamento. Marque quando um detalhe fino não aparecer na Preview.

## 5.3 Top/bottom shells — cascas de topo e base

| Parâmetro | Valor padrão |
|---|---|
| Top shell layers | 5 |
| Top shell thickness | 1 mm |
| Top paint penetration layers | 5 |
| Top surface density | 100% |
| Top surface pattern | Monotonic... |
| Top layer direction | -1° |
| Top surface expansion | 0 mm |
| Top expansion wall margin | 0 mm |
| Top expansion direction | Inward and O... |
| Bottom shell layers | 3 |
| Bottom shell thickness | 0 mm |
| Bottom paint penetration layers | 3 |
| Bottom surface density | 100% |
| Bottom surface pattern | Monotonic |
| Bottom layer direction | -1° |
| Top/Bottom solid infill/wall overlap | 25% |

As cascas (shells) são as camadas sólidas que fecham a peça em cima e embaixo. Com 5 camadas de topo a 0,2 mm, o topo tem 1 mm de plástico maciço — o suficiente para não deixar ver o preenchimento por baixo. Com 3 camadas de base, a parte de baixo fica fechada sem gastar muito filamento.

**Top surface pattern** (Monotonic) é o desenho das linhas do topo: Monotonic imprime todas as linhas na mesma direção, o que dá o acabamento mais uniforme. As alternativas (Monotonic Line, Concentric, Hilbert Curve) mudam o aspecto visual — Concentric faz círculos concêntricos, bonito em peças redondas; Hilbert Curve faz um desenho em zigue-zague que disfarça as linhas.

**Exemplo:** se o topo da sua peça mostra furinhos ou o desenho do preenchimento por baixo, aumente as Top shell layers para 6 ou 7. Se o topo está bom, não mexa — cada camada sólida a mais é filamento e tempo.

## 5.4 Infill — preenchimento

| Parâmetro | Valor padrão |
|---|---|
| Sparse infill density | 15% |
| Fill Multiline | 1 |
| Sparse infill pattern | Grid |
| Sparse infill direction | 45° |
| Sparse infill rotation template | (vazio) |
| Maximum length of the infill anchor | ~20 mm or % |
| Sparse infill anchor length | ~400% mm or % |
| Internal solid infill pattern | Monotonic |
| Solid infill direction | 45° |
| Solid infill rotation template | (vazio) |
| Apply gap fill | Nowhere |
| Filter out tiny gaps | 0 mm |
| Infill/wall overlap | 15% |

![Aba Strength, meio: preenchimento e configurações avançadas](imagens/cap-05-02.png)

O **Sparse infill density** (15%) é a densidade do miolo da peça. 15% é o equilíbrio do perfil Standard: leve, rápido e suficiente para sustentar o topo. A tabela abaixo ajuda a escolher:

| Densidade | Uso |
|---|---|
| 0% (oco) | Vasos em modo espiral, peças decorativas que não precisam de força |
| 10–15% | Peças decorativas e protótipos (padrão) |
| 20–30% | Peças funcionais com esforço moderado |
| 40–60% | Peças estruturais, suportes de carga |
| 100% | Peças que precisam de massa ou que serão furadas/rosqueadas |

O **padrão** Grid é o mais rápido e o mais comum. Outros padrões: Gyroid (mais resistente em todas as direções, mais lento), Honeycomb (colmeia, bonito e forte), Cubic (bom para peças que sofrem compressão), Lightning (só sustenta o topo, o mais econômico). O padrão Lightning é o truque de economia do Capítulo 12: ele imprime o mínimo necessário para segurar as camadas de cima.

**Infill/wall overlap** (15%) é o quanto o preenchimento "entra" na parede — o que cola os dois. Se o topo soltar da parede (delaminação), aumente para 20–25%.

## 5.5 Advanced — o resto da aba

| Parâmetro | Valor padrão |
|---|---|
| Align directions to model | Desmarcado |
| Insert solid layers | (vazio) |
| External bridge infill direction | 0° |
| Internal bridge infill direction | 0° |
| Relative bridge angle | Desmarcado |
| Minimum sparse infill threshold | 15 mm² |
| Infill combination | Desmarcado |
| Detect narrow internal solid infills | Marcado |
| Ensure vertical shell thickness | All |

**Infill combination** (desmarcado) é um recurso de economia: ele combina várias camadas de preenchimento em uma só, mais grossa, quando a peça é alta e o preenchimento não precisa de detalhe. Em uma peça de 100 mm com 15% de infill, combinar de 2 em 2 camadas corta o tempo de preenchimento quase pela metade — sem perder resistência.

**Ensure vertical shell thickness** (All) garante que as paredes laterais tenham a espessura mínima mesmo em regiões inclinadas — o que evita paredes "ocas" em peças com curvas.

## 5.6 Orientação: a resistência está na direção das camadas

Nenhum parâmetro da aba Strength muda tanto a resistência quanto a **orientação da peça na mesa**. A impressão 3D é forte ao longo das camadas e fraca entre elas: uma peça puxada na direção Z (vertical) rompe entre camadas com muito menos força que a mesma peça puxada no plano XY.

**Exemplo:** um gancho impresso em pé (o esforço puxa as camadas para separar) quebra fácil; o mesmo gancho impresso deitado (o esforço puxa ao longo das linhas) aguenta várias vezes mais. Antes de aumentar paredes e preenchimento, gire a peça: use o gizmo Rotate (R) e coloque o esforço principal no plano da mesa.

> **Dica:** a regra de ouro é: a direção do esforço tem que acompanhar as linhas, nunca atravessá-las. Se não der para orientar a peça assim, aumente as paredes — elas são contínuas ao longo da peça e seguram o esforço melhor que o preenchimento.

## 5.7 Padrões de preenchimento em detalhes

Cada padrão de preenchimento tem um comportamento diferente. A tabela resume os cinco mais usados:

| Padrão | Velocidade | Resistência | Uso |
|---|---|---|---|
| **Grid** | Rápido | Boa em X e Y, fraca em Z | Padrão — uso geral |
| **Gyroid** | Médio | Igual em todas as direções | Peças que sofrem esforço de vários lados |
| **Honeycomb** | Médio | Boa, com aspecto bonito | Peças visíveis por dentro, colmeia |
| **Cubic** | Médio | Boa em compressão | Peças que suportam peso em cima |
| **Lightning** | Muito rápido | Só sustenta o topo | Peças decorativas, economia máxima |
| **Triangles** | Rápido | Boa em cisalhamento | Peças com esforço lateral |
| **Concentric** | Médio | Fraca, mas flexível | Peças flexíveis (TPU) |

**Exemplo:** um suporte de prateleira (esforço vertical, compressão) pede Cubic a 30%. Um brinquedo que cai no chão (impacto de vários lados) pede Gyroid a 20%. Uma luminária decorativa pede Lightning a 15% — o topo fica sustentado e o filamento some do miolo.

> **Dica:** o padrão Gyroid é o favorito da comunidade por um motivo: ele é o único que resiste igual em todas as direções, porque as paredes do preenchimento se cruzam em três dimensões. Se você só puder lembrar de um padrão além do Grid, lembre do Gyroid.

## 5.8 Peças ocas, sólidas e o meio-termo

Nem toda peça precisa de miolo. As três estratégias:

- **Oca (0% de preenchimento):** só paredes, topo e base. Leve e rápida — mas frágil e com o topo afundando se for grande. Use em vasos (com Spiral vase) e peças decorativas pequenas.
- **Sólida (100%):** plástico maciço. Forte e pesada — e cara. Use só onde há parafuso, rosca ou esforço concentrado.
- **O meio-termo (10–30%):** o padrão. O miolo sustenta o topo e dá rigidez, e o peso fica baixo.

**Exemplo:** o plugue de demonstração (22 × 22 × 9,8 mm) com 15% de preenchimento é leve e resistente o suficiente para encaixar e desencaixar. Com 100%, ele pesaria o triplo e demoraria o dobro — sem nenhum ganho prático, porque o esforço dele é pequeno.

## 5.9 Modificadores: configurações diferentes em regiões diferentes

Um modificador é um objeto invisível que muda as configurações só na região onde ele está. O uso clássico: uma peça que precisa ser sólida só onde vai o parafuso.

1. Selecione o objeto e clique com o botão direito → Add Modifier → Cube (ou outra primitiva).
2. Posicione e escale o cubo modificador sobre a região do parafuso.
3. Com o modificador selecionado, mude as configurações (por exemplo, Sparse infill density 100%).
4. Fatia: só a região dentro do cubo fica sólida; o resto continua com 15%.

**Exemplo:** um suporte com dois furos para parafusos: coloque um modificador cilíndrico em cada furo, com 100% de preenchimento e 4 paredes. Os parafusos mordem em plástico maciço, e o resto da peça continua leve. É o truque que separa uma peça amadora de uma peça bem projetada.

---

## 5.10 A receita de resistência por uso: paredes + preenchimento juntos

Paredes e preenchimento não são independentes: a resistência real da peça é a soma dos dois. A tabela abaixo é a receita prática — o ponto de partida para cada tipo de peça, com o perfil 0.20mm Standard @BBL X1C:

| Peça | Paredes | Preenchimento | Cascas topo/base | Por quê |
|---|---|---|---|---|
| Enfeite, miniatura | 2 | 10–15% | 3 / 3 | Leve e barato; ninguém apoia peso nela |
| Utilidade leve (organizador, suporte de cabo) | 3 | 15–20% | 4 / 3 | Aguenta uso diário sem pesar |
| Peça funcional (suporte, gancho, encaixe) | 4 | 25–30% | 5 / 4 | A parede carrega; o miolo sustenta |
| Peça de esforço (engrenagem, braço, suporte de monitor) | 5–6 | 40–50% | 5 / 5 | Rigidez máxima sem virar tijolo |
| Peça que vai levar pancada | 4 | 30% gyroid | 5 / 4 | Gyroid absorve impacto sem rachar |

**O que é:** a combinação de paredes e preenchimento para cada uso. **Quando mexer:** antes de fatiar qualquer peça funcional — a receita padrão (2 paredes, 15%) é para enfeite. **Valor inicial:** a linha da tabela que corresponde ao uso. **Exemplo:** um gancho para pendurar fone de ouvido (uns 300 g). Com 2 paredes e 15%, ele quebra na segunda semana. Com 4 paredes e 30% gyroid, ele aguenta anos — e gasta só 8 g de filamento a mais.

> **Dica:** se você só puder mexer em um número, mexa nas paredes. Dobrar as paredes de 2 para 4 aumenta a resistência muito mais do que dobrar o preenchimento de 15% para 30% — e custa menos filamento. O preenchimento é o miolo; a parede é a estrutura.

## 5.11 Peças com rosca, encaixe e furo: a resistência está no desenho do fatiamento

Peças que precisam encaixar em outra coisa — roscas, pinos, furos para parafuso — pedem atenção extra em três ajustes:

- **X-Y hole compensation** (Quality → Precision): furos impressos saem menores que o modelo. Um furo de 3 mm para parafuso M3 sai com ~2,7 mm. Compense 0,1–0,2 mm e o parafuso entra sem forçar. Sem compensação, você lixa o furo — ou o parafuso não entra.
- **Walls no furo:** um furo cercado por só 2 paredes racha quando o parafuso aperta. Para furos de fixação, use 4–5 paredes — ou um modificador cilíndrico ao redor do furo com mais paredes (capítulo 5.9).
- **Orientação do furo:** furo vertical (eixo Z) sai redondo e preciso; furo horizontal (no plano XY) sai ovalado, porque as camadas formam degraus no teto do furo. Se a precisão do furo importa, oriente a peça para o furo ficar vertical — ou imprima o furo menor e alargue com broca depois.

**Exemplo:** uma caixa com tampa de encaixe. A tampa tem um ressalto de 0,4 mm que entra na caixa. Se o encaixe sair apertado, 0,1 mm de X-Y hole compensation no furo da caixa (ou -0,1 mm de contour no ressalto) resolve sem redesenhar. Se sair folgado, o problema é o contrário: reduza a compensação ou aumente o ressalto no modelo.

> **Atenção:** rosca impressa diretamente (parafuso e porca impressos) só funciona com altura de camada baixa (0,12 mm ou menos) e folga generosa no modelo (0,2–0,3 mm por lado). Com 0,2 mm de camada, a rosca sai com degraus e trava. Para roscas que precisam funcionar de verdade, o caminho é imprimir o furo e usar inserto metálico rosqueado a quente.

## 5.12 O preenchimento como estrutura: gyroid, grid, honeycomb e companhia

O padrão de preenchimento não é decoração — é a estrutura interna da peça. Cada padrão distribui a força de um jeito:

| Padrão | Força | Velocidade | Quando usar |
|---|---|---|---|
| **Grid** | Média, igual nos dois eixos | Rápido | O padrão geral; bom para quase tudo |
| **Gyroid** | Alta, igual em todas as direções | Médio | Peças de esforço e impacto; o melhor custo-benefício de resistência |
| **Honeycomb** | Alta | Lento | Peças que precisam de rigidez com pouco material |
| **Triangles** | Média-alta | Médio | Peças planas com carga no plano |
| **Cubic** | Média | Rápido | Peças grandes, onde o peso importa |
| **Lightning** | Baixa (só sustenta o topo) | Muito rápido | Enfeites: sustenta o teto com o mínimo de material |
| **Concentric** | Baixa | Rápido | Peças flexíveis ou decorativas |

Dois detalhes que o guia precisa registrar: o **gyroid** é o único padrão que é forte em todas as direções — os outros são fortes num eixo e fracos no outro. E o **lightning** não é preenchimento estrutural: ele só cria o suporte mínimo para o topo não afundar. Uma peça com lightning não aguenta peso — mas gasta metade do filamento.

**O que é:** o desenho do miolo da peça. **Quando mexer:** quando a peça for funcional (gyroid) ou quando o custo mandar (lightning). **Valor inicial:** grid 15% (o do perfil). **Exemplo:** o mesmo suporte de celular com 20% grid e 20% gyroid. O grid imprime em 1h10 e aguenta o celular parado. O gyroid imprime em 1h18 e aguenta o celular sendo encaixado e retirado todo dia, sem rachar na base. Para uma peça que você manuseia, os 8 minutos valem.

> **Dica:** o padrão de preenchimento aparece na Preview (vista de linhas). Antes de imprimir uma peça funcional, confira se o miolo está onde você espera — especialmente em peças com paredes finas, onde o preenchimento pode não caber e a parede fica oca.

## 5.13 Peças ocas com dreno: quando oco é melhor que sólido

Nem toda peça precisa de miolo: vasos, luminárias, caixas e reservatórios podem ser impressos ocos — sem preenchimento e com poucas paredes. O modo **Spiral vase** (capítulo 9.4) é o caso extremo, mas há um meio-termo útil: peça oca com paredes normais e **0% de preenchimento**.

O problema da peça oca é a água (ou o ar) presa dentro: se a peça for fechada, o ar interno expande com o calor e pode rachar a peça — ou o filamento úmido dentro dela. A solução é o **furo de dreno**: um furo pequeno (2–3 mm) na base da peça, que deixa o ar sair e a água escorrer. Alguns modelos já vêm com o dreno; se o seu não tiver, faça o furo com a ferramenta Cut ou modele um cilindro de dreno.

**O que é:** imprimir a peça sem miolo, com saída de ar. **Quando mexer:** vasos, luminárias, peças decorativas ocas. **Valor inicial:** 3 paredes, 0% infill, 3 cascas no topo e na base. **Exemplo:** um vaso de 150 mm de altura. Sólido com 15% de preenchimento: 90 g e 4 horas. Oco com 0%: 45 g e 2h30 — e o vaso continua firme, porque a parede é a estrutura. A economia é de metade do filamento e do tempo.

> **Atenção:** peça oca sem dreno e fechada pode rachar com o calor — e, se for guardar líquido, vaza pelas micro-falhas entre camadas. Para vaso que vai receber água de verdade, o caminho é imprimir oco e impermeabilizar por dentro (resina ou verniz), ou imprimir com paredes grossas (5–6) e aceitar o peso.

## 5.14 A resistência da primeira camada: a base decide tudo

A primeira camada é a fundação da peça: se ela falhar, nada acima presta. Três coisas decidem a qualidade da primeira camada — e nenhuma delas está na aba Strength:

1. **A altura da primeira camada** (Quality → Layer height → First layer height): 0,2 mm no padrão. Uma primeira camada mais grossa (0,25–0,3 mm) compensa a mesa levemente desnivelada; uma mais fina (0,15 mm) melhora a aderência em mesa bem nivelada.
2. **A largura da primeira camada** (Quality → Line width → First layer): 0,5 mm no padrão — mais larga que as outras, de propósito, para aumentar a área de contato com a mesa.
3. **A velocidade da primeira camada** (Speed → First layer speed): 30 mm/s no padrão. Devagar é o que faz a peça grudar: o plástico tem tempo de aderir à mesa antes de o bico puxar para o próximo trecho.

O teste da primeira camada é visual e tátil: ela deve sair como uma folha uniforme, sem falhas, sem ondulações e sem as linhas se separando. Se as linhas se separarem, a primeira camada está alta demais (o bico longe da mesa) ou fria demais. Se a camada sair com o bico "raspando" e o plástico transbordando, o bico está perto demais.

**Exemplo:** uma peça grande que solta no meio da impressão. Antes de culpar o brim ou a temperatura da mesa, olhe a primeira camada: se as linhas estão separadas, o problema é a altura do bico — nivele a mesa e tente de novo. Nenhum brim segura uma primeira camada mal feita.

> **Dica:** imprima um teste de primeira camada (um quadrado fino de 100 × 100 mm, uma camada só) sempre que trocar a mesa, o bico ou a impressora de lugar. São 5 minutos que evitam 5 horas de impressão perdida.

## 5.15 O preenchimento e o tempo: a conta que decide a densidade

A densidade do preenchimento é o ajuste que mais muda o tempo de impressão — e a conta é direta: dobrar a densidade quase dobra o tempo do miolo. Mas o miolo é só parte da impressão: numa peça com paredes grossas, o preenchimento é uma fração pequena do tempo total.

A tabela abaixo mostra o efeito real (peça de teste 50 × 50 × 50 mm, 3 paredes, 0,2 mm, PLA, X1C):

| Preenchimento | Tempo | Filamento | Resistência |
|---|---|---|---|
| 0% (oco) | 32 min | 18 g | Baixa (só as paredes) |
| 10% | 38 min | 22 g | Enfeite |
| 15% | 41 min | 24 g | Uso leve |
| 30% | 48 min | 30 g | Funcional |
| 50% | 58 min | 38 g | Esforço |
| 100% (sólido) | 1h25 | 62 g | Máxima (e cara) |

A leitura: de 15% para 30%, o tempo sobe 7 minutos e o filamento 6 g — e a resistência quase dobra. De 50% para 100%, o tempo sobe 27 minutos e o filamento 24 g — e a resistência sobe pouco, porque a peça já era rígida com 50%. O ponto doce para peças funcionais é 25–35%: acima disso, você paga muito por pouco ganho.

> **Dica:** 100% de preenchimento raramente vale a pena: a peça sólida é pesada, cara e lenta — e, na maioria dos casos, 50% com 5 paredes é tão resistente quanto. A exceção é a peça que precisa ser maciça de verdade (um peso, um calço, uma peça que vai ser usinada depois).

# Capítulo 6 — Suportes: normal, árvore e orgânico — quando usar cada um

## 6.1 A aba Support, de cima a baixo

A aba Support tem cinco seções: Support, Raft, Filament for Supports, Support Ironing e Advanced. Os valores abaixo são os do perfil **0.20mm Standard @BBL X1C** — repare que o suporte vem **desligado** por padrão: é você quem decide quando ligar.

![Aba Support, parte superior: tipo de suporte, ângulo limite, raft e filamento de suporte](imagens/cap-06-01.png)

## 6.2 Enable support — ligar ou não ligar

| Parâmetro | Valor padrão |
|---|---|
| Enable support | Desmarcado |
| Type | Tree (auto) |
| Style | Default (Grid/... |
| Threshold angle | 30° |
| Threshold overlap | 50% |
| First layer density | 90% |
| First layer expansion | 2 mm |
| On build plate only | Desmarcado |
| Ignore small overhangs | Marcado |

A pergunta "preciso de suporte?" se responde com o **Threshold angle** (30°): qualquer superfície inclinada mais de 30° em relação à vertical ganha suporte. Na prática, paredes até 45° imprimem sem suporte em PLA; acima de 60°, o suporte é quase obrigatório. O valor de 30° é conservador — o programa prefere colocar suporte a arriscar.

**Exemplo:** a esfera de demonstração tem a metade de baixo em balanço. Com o suporte ligado, o programa apoiaria a base da esfera; com ele desligado (padrão), a base sai com fios — mas, como a esfera é pequena, o defeito é mínimo. Para uma esfera de 100 mm, o suporte seria obrigatório.

## 6.3 Type — árvore ou normal

| Tipo | Quando usar |
|---|---|
| **Tree (auto)** | Quase sempre. O suporte cresce como uma árvore, com tronco fino e galhos que tocam só onde precisa. Usa menos filamento, marca menos a peça e sai mais fácil. |
| **Normal** | Peças com grandes áreas planas em balanço (o fundo de uma caixa, por exemplo). O suporte normal é uma grade que sustenta a área inteira. |
| **Tree (manual)** | Quando você quer desenhar onde a árvore nasce (pintura de suporte). |
| **Organic** | Variação da árvore com galhos mais finos, para peças orgânicas e miniaturas. |

**Exemplo:** um boneco com o braço estendido: o suporte em árvore toca só embaixo do braço e do queixo, com dois troncos finos. O suporte normal colocaria uma grade embaixo do boneco inteiro — mais filamento, mais marca e mais trabalho para remover.

> **Dica:** o tipo Tree (auto) é o padrão do OrcaSlicer por um motivo: na maioria das peças ele é melhor que o normal em tudo — menos filamento, menos marca, remoção mais fácil. Só troque para Normal quando a área em balanço for grande e plana.

## 6.4 Raft — a jangada

| Parâmetro | Valor padrão |
|---|---|
| Raft layers | 0 |

O raft é uma "jangada" de plástico impressa embaixo da peça, para aumentar a aderência em mesas problemáticas ou peças com pouca área de contato. Com 0 camadas, ele está desligado — e deve ficar assim na maioria dos casos. A X1 Carbon com a Cool Plate não precisa de raft para PLA.

Quando ligar: peças muito altas e estreitas (que podem tombar), filamentos que empenam (ABS, ASA) ou mesas gastas. Comece com 2–3 camadas de raft.

## 6.5 A interface do suporte — onde ele gruda e onde solta

| Parâmetro | Valor padrão |
|---|---|
| Top Z distance | 0,2 mm |
| Bottom Z distance | 0,2 mm |
| Support wall loops | 0 |
| Base pattern | Default |
| Base pattern spacing | 2,5 mm |
| Pattern angle | 0° |
| Top interface layers | ~2 |
| Bottom interface layers | ~2 |
| Interface pattern | Default |
| Top interface spacing | 0,5 mm |
| Bottom interface spacing | 0,5 mm |
| Normal support expansion | 0 mm |
| Support/object XY distance | 0,35 mm |
| Support/object first layer gap | 0,2 mm |
| Don't support bridges | Desmarcado |

![Aba Support, parte inferior: distâncias Z, camadas de interface e distâncias XY](imagens/cap-06-02.png)

A **Top Z distance** (0,2 mm) é a folga entre o topo do suporte e a peça: é ela que permite remover o suporte depois. Se a folga for 0, o suporte solda na peça e não sai; se for grande demais (0,3 mm), a superfície apoiada fica com fios soltos. 0,2 mm é o equilíbrio para camada de 0,2 mm — e a regra é: a folga deve ser igual à altura de camada.

As **interface layers** (2 em cima e 2 embaixo) são camadas mais densas no contato com a peça: elas dão uma superfície lisa para a peça apoiar, em vez da grade espaçada do resto do suporte. A **Support/object XY distance** (0,35 mm) é a folga lateral: sem ela, o suporte grudaria na parede da peça.

**Exemplo:** o suporte saiu junto com um pedaço da peça? Aumente a Top Z distance para 0,25 mm e a XY distance para 0,4 mm. A superfície apoiada ficou com fios e buracos? Diminua a Top Z distance para 0,15 mm e aumente as Top interface layers para 3.

> **Atenção:** nunca coloque Top Z distance em 0 esperando "mais qualidade". O suporte vai soldar na peça e você vai arrancar um pedaço dela ao remover. A folga é o que separa suporte de peça.

## 6.6 Filamento de suporte e ironing de suporte

| Parâmetro | Valor padrão |
|---|---|
| Support/raft base | Default |
| Support/raft interface | Default |
| Ironing Support Interface | Desmarcado |

Com uma impressora de um só filamento, o suporte é impresso com o mesmo material da peça. Com AMS (ou outro sistema de dois materiais), você pode usar um filamento de suporte dedicado — ou, melhor ainda, um filamento **solúvel** (PVA para PLA, BVOH): o suporte dissolve em água e a superfície apoiada fica perfeita. Nesse caso, escolha o material solúvel em "Support/raft interface".

O **Ironing Support Interface** passa o bico quente sobre a interface do suporte para alisá-la — o que melhora a superfície da peça que apoia nela. Custa tempo, mas vale para peças visíveis.

## 6.7 Pintar suporte: onde colocar e onde não colocar

O OrcaSlicer permite pintar as áreas que precisam de suporte (e as que não precisam) direto no modelo:

1. Selecione o objeto na mesa.
2. Na barra de ferramentas, clique no ícone de pintura de suporte.
3. Pinte as faces que devem ter suporte (ou bloqueie as que não devem).

**Exemplo:** uma peça com um furo na lateral: o fatiador quer colocar suporte dentro do furo, mas o suporte lá dentro é impossível de remover. Pinte o furo como "sem suporte" e deixe o suporte só no balanço externo. É o tipo de ajuste que economiza horas de pós-processamento.

---

## 6.8 Suporte orgânico (tree) em detalhes: quando ele é a melhor escolha

O suporte **tree** (árvore, chamado de "orgânico" na interface em português) cresce como galhos a partir da mesa e toca a peça só nos pontos necessários. Ele usa menos filamento que o normal, marca menos a superfície e sai mais fácil — e é o padrão recomendado para a maioria das peças orgânicas e miniaturas.

Os ajustes que importam, na aba Support:

| Parâmetro | Padrão | O que faz |
|---|---|---|
| Tree support branch diameter | 2 mm | A espessura dos galhos (mais grosso = mais firme) |
| Tree support branch diameter angle | 5° | O ângulo de abertura dos galhos |
| Tree support branch distance | 1 mm | A distância entre galhos vizinhos |
| Tree support tip diameter | 0,4 mm | A espessura da ponta que toca a peça (mais fina = marca menor) |
| Tree support with organic | Marcado | Galhos que se ramificam organicamente |

**O que é:** suportes em forma de árvore, com contato mínimo. **Quando mexer:** miniaturas, bustos, peças orgânicas, qualquer peça onde o suporte normal marcaria demais. **Valor inicial:** o do perfil (branch 2 mm, tip 0,4 mm). **Exemplo:** um busto de 100 mm de altura. Com suporte normal, a parte de trás sai marcada com a grade do suporte. Com tree, só alguns pontos tocam o queixo e o nariz — e a marca some com uma lixada leve.

O limite do tree: ele não sustenta superfícies planas grandes. Um teto plano de 50 × 50 mm precisa de suporte normal — os galhos finos não seguram o peso e o teto afunda. A regra é simples: **superfície curva ou inclinada → tree; superfície plana e grande → normal**.

> **Atenção:** o suporte tree demora mais para fatiar e, em peças muito grandes, pode gerar galhos que balançam durante a impressão. Se um galho cair no meio da impressão, a parte que ele sustentava afunda. Para peças altas com tree, confira na Preview se todos os galhos chegam à mesa ou a outra parte firme da peça.

## 6.9 Quando o suporte estraga a peça: interface, distância Z e remoção

A qualidade da superfície que tocou o suporte depende de três números — e os três estão na aba Support:

- **Top Z distance (0,2 mm no padrão):** a folga vertical entre o topo do suporte e a peça. Folga pequena (0,1 mm) gruda mais e sustenta melhor, mas o suporte sai com dificuldade e marca a peça. Folga grande (0,3 mm) solta fácil, mas a superfície apoiada sai com fios e ondulações. 0,2 mm é o meio-termo que funciona para PLA.
- **Interface layers (2–3 no padrão):** as camadas densas no topo do suporte, que formam uma "cama" para a peça. Mais camadas de interface = superfície apoiada mais lisa. O custo é tempo e filamento.
- **Interface pattern:** o desenho da interface — *Rectilinear* é o padrão; *Concentric* segue o contorno da peça e marca menos em superfícies curvas.

**O que é:** o ajuste fino do contato entre suporte e peça. **Quando mexer:** quando a superfície apoiada sair feia (aumente as interface layers) ou quando o suporte não sair (aumente o Top Z distance). **Valor inicial:** Top Z 0,2 mm, 2 interface layers, Rectilinear. **Exemplo:** a base de um vaso apoiada em suporte. Com Top Z 0,1 mm, a base sai lisa mas o suporte só sai com alicate — e arranca pedaços. Com Top Z 0,2 mm e 3 interface layers, a base sai levemente marcada e o suporte sai com a mão.

> **Dica:** a superfície que tocou o suporte nunca vai ficar igual ao resto da peça. Se aquela superfície vai ficar visível, oriente a peça para o suporte tocar o lado escondido (a base, o fundo, o interior). A orientação certa vale mais que qualquer ajuste de interface.

## 6.10 Suporte pintado e bloqueadores: controle total de onde vai suporte

A pintura de suporte (ferramenta Paint, na barra de ferramentas) e os bloqueadores são as duas formas de dizer ao programa exatamente onde o suporte pode e não pode ir:

- **Pintar suporte:** com o pincel de suporte, você pinta as faces que precisam de apoio. O programa só gera suporte onde você pintou. É a forma mais precisa — e a mais trabalhosa.
- **Bloqueador de suporte (support blocker):** um modificador (cubo, cilindro ou esfera) colocado sobre a peça. Dentro dele, o suporte não é gerado. Serve para proteger uma área que o suporte marcaria, ou para impedir que o suporte cresça num vão onde ele não cabe.
- **Enforcer (reforçador):** o inverso — um modificador onde o suporte é gerado mesmo que o ângulo não pedisse. Útil para um balanço de 40° que, na prática, afunda sem apoio.

O fluxo recomendado: deixe o suporte automático ligado (threshold 30°), fatie, abra a Preview e procure as marcas de suporte. Se houver suporte onde não deveria (marcando uma superfície visível), coloque um bloqueador. Se faltar suporte onde a superfície afundou, coloque um enforcer. Duas iterações resolvem 90% dos casos.

**Exemplo:** uma peça com um balanço de 50° na frente (precisa de suporte) e uma curva suave atrás (o suporte automático marca, mas não precisa). Bloqueador atrás, suporte normal na frente — e a parte de trás sai limpa.

> **Dica:** o bloqueador e o enforcer são objetos na mesa — aparecem no painel Objects e podem ser movidos, escalados e apagados. Se você esquecer um bloqueador no projeto e reimprimir meses depois, o suporte vai faltar no mesmo lugar. Confira o painel Objects antes de salvar o projeto.

## 6.11 Suporte em PETG, ABS e materiais difíceis

O suporte se comporta diferente em cada material — e o que funciona para PLA pode falhar para PETG:

- **PETG:** gruda mais que PLA — inclusive no suporte. O suporte de PETG sai com mais dificuldade e marca mais a peça. A saída é aumentar o Top Z distance para 0,25–0,3 mm e usar 2–3 interface layers. Ou, melhor ainda: imprimir o suporte em PLA (com AMS, filamento de suporte diferente) — o PLA não gruda no PETG, e o suporte sai limpo.
- **ABS / ASA:** o suporte de ABS gruda pouco — e às vezes de menos: o suporte solta no meio da impressão e a peça afunda. A saída é diminuir o Top Z distance para 0,15 mm e usar suporte normal (mais firme que o tree).
- **TPU:** o suporte de TPU é um problema à parte — o material flexível não sustenta nada. Peças em TPU devem ser orientadas para não precisar de suporte. Se precisar, use suporte normal com interface densa e aceite que a superfície vai sair marcada.

**O que é:** o ajuste do suporte por material. **Quando mexer:** quando trocar de material e o suporte passar a sair diferente. **Valor inicial:** o do perfil do material. **Exemplo:** uma peça em PETG com suporte tree. Com Top Z 0,2 mm (o padrão do PLA), o suporte sai arrancando pedaços da peça. Com Top Z 0,3 mm, o suporte sai com a mão — e a superfície apoiada sai um pouco mais áspera, mas inteira.

> **Dica:** o filamento de suporte solúvel (PVA para PLA, HIPS para ABS) existe e funciona — mas custa caro e exige AMS e secagem rigorosa. Para 99% das peças, o suporte comum bem ajustado resolve. Guarde o filamento solúvel para a peça que realmente precisa dele.

## 6.12 O suporte e a torre de purga juntos: quando os dois disputam a mesa

Em impressões multicolor com suporte, a mesa fica disputada: o suporte ocupa espaço, a torre de purga ocupa espaço, e a peça precisa caber no que sobrou. O OrcaSlicer posiciona a torre automaticamente, mas em mesas cheias ela pode cair em cima do suporte — ou o suporte pode cair em cima da torre.

As soluções, em ordem:

1. **Mova a torre:** arraste a torre de purga na mesa (ela é um objeto como outro qualquer) para um canto livre.
2. **Reduza a torre:** a torre só precisa ser grande o bastante para purgar — em peças com poucas trocas, uma torre menor basta (Multimaterial → Prime tower width).
3. **Desligue a torre:** com Flush into infill ligado (capítulo 10.10), a purga vai para dentro do preenchimento — e a torre some da mesa. Só vale quando o preenchimento é denso o bastante para absorver a purga.
4. **Imprima o suporte e a peça em placas separadas:** não — o suporte pertence à placa da peça. A separação certa é por objeto, não por placa.

**Exemplo:** um letreiro em duas cores com suporte tree. A torre de purga cai no canto, o suporte cresce ao lado — e os dois se encontram no meio da impressão. Arrastar a torre para o canto oposto resolve — e a impressão segue sem colisão.

> **Atenção:** a torre de purga e o suporte são impressos nas mesmas camadas que a peça. Se a torre cair (aderência ruim), ela pode derrubar o suporte — e a peça junto. Brim na torre (a torre tem a sua própria base) e mesa limpa valem para os dois.

## 6.13 A distância XY do suporte: o vão lateral que evita a cola

Além da distância vertical (Top Z distance, capítulo 6.9), o suporte tem uma distância **horizontal**: o **XY distance** (na aba Support, seção Advanced) é o vão entre o suporte e a parede lateral da peça. O padrão é 0,5 mm — e ele existe por um motivo: sem o vão, o suporte gruda na lateral da peça e, ao remover, arranca pedaços da parede.

Quando mexer no XY distance:

- **Suporte grudando na lateral:** aumente para 0,7–1 mm. O suporte fica mais longe da parede e sai mais fácil — mas sustenta um pouco pior as bordas.
- **Borda do balanço caindo:** diminua para 0,3 mm. O suporte chega mais perto da borda e sustenta melhor — mas pode grudar na lateral.
- **Peças pequenas:** o XY distance de 0,5 mm pode ser maior que o próprio detalhe. Em miniaturas, 0,3 mm é o ponto de partida.

**O que é:** o vão lateral entre o suporte e a peça. **Quando mexer:** quando o suporte grudar na lateral ou quando a borda do balanço cair. **Valor inicial:** 0,5 mm. **Exemplo:** uma peça com um balanço de 60° e uma parede fina ao lado. Com XY 0,5 mm, o suporte sustenta o balanço sem tocar a parede. Com XY 0,2 mm, o suporte gruda na parede — e, ao remover, a parede racha.

> **Dica:** o XY distance e o Top Z distance trabalham juntos: os dois são "folgas" que facilitam a remoção à custa de um pouco de sustentação. Se o suporte sair fácil demais e a superfície apoiada sair ruim, aperte os dois um pouco (Top Z 0,15 mm, XY 0,3 mm). Se o suporte não sair, afrouxe os dois (Top Z 0,25 mm, XY 0,7 mm).

# Capítulo 7 — Velocidade e aceleração: onde ganhar tempo sem perder qualidade

## 7.1 A aba Speed, de cima a baixo

A aba Speed só existe no modo **Advanced** — é um dos motivos para usá-lo. Ela tem seis seções: First layer speed, Other layers speed, Overhang speed, Travel speed, Acceleration, Jerk (XY) e Advanced. Os valores abaixo são os do perfil **0.20mm Standard @BBL X1C** para a X1 Carbon — uma impressora rápida; impressoras comuns usam valores bem menores.

![Aba Speed, parte superior: velocidade da primeira camada e das outras camadas](imagens/cap-07-01.png)

## 7.2 First layer speed — a primeira camada manda na aderência

| Parâmetro | Valor padrão |
|---|---|
| First layer | 50 mm/s |
| First layer infill | 105 |
| First layer travel speed | 100% |
| Number of slow layers | 0 |

A primeira camada é impressa devagar (50 mm/s) de propósito: é ela que gruda a peça na mesa. Se a primeira camada descolar, nada mais importa — a impressão inteira falha. A **First layer infill** (105) é um multiplicador: o preenchimento da primeira camada vai 5% mais rápido que o resto dela.

**Exemplo:** a peça descola da mesa no meio da impressão? Antes de trocar a mesa ou passar cola, reduza a First layer para 30–40 mm/s. A camada mais lenta adere melhor — e o custo é de segundos, porque é só a primeira camada.

## 7.3 Other layers speed — a velocidade de cada parte

| Parâmetro | Valor padrão |
|---|---|
| Outer wall | 200 mm/s |
| Inner wall | 300 mm/s |
| Small perimeters | 50% |
| Small perimeters threshold | 0 mm |
| Sparse infill | 270 mm/s |
| Internal solid infill | 250 mm/s |
| Top surface | 200 mm/s |
| Gap infill | 250 mm/s |
| Support | 150 mm/s |
| Support interface | 80 mm/s |
| Small support perimeters | 50% |
| Small support perimeters threshold | 0 mm |

A lógica é: **o que aparece, devagar; o que não aparece, rápido**. A parede externa (200 mm/s) é mais lenta que a interna (300 mm/s) porque é ela que você vê — qualquer vibração aparece nela. O preenchimento (270 mm/s) é rápido porque fica escondido. O suporte (150 mm/s) é lento porque precisa de precisão para não encostar na peça; a interface do suporte (80 mm/s) é a mais lenta de todas, porque é ela que define a qualidade da superfície apoiada.

**Small perimeters** (50%) reduz a velocidade em perímetros pequenos — textos, detalhes finos, furos pequenos. Um texto de 3 mm impresso a 300 mm/s vira uma mancha; a 150 mm/s, fica legível.

## 7.4 Overhang speed — devagar no balanço

| Parâmetro | Valor padrão |
|---|---|
| Slow down for overhangs | Marcado |
| Slow down for curled perimeters | Desmarcado |
| Overhang speed (10% / 25% / 50% / 75%) | 50 / 30 / 10 mm/s ou % |
| Bridge | 50 mm/s (External), 150% (Internal) |

Quanto maior o balanço (a inclinação sem apoio), mais devagar o bico vai: a 10% de balanço, 50% da velocidade; a 75% de balanço, só 10%. O filamento precisa de tempo para esfriar e endurecer antes de cair — e velocidade baixa é o que dá esse tempo.

**Exemplo:** o balanço da esfera de demonstração sai melhor com "Slow down for overhangs" marcado (padrão). Se você desmarcar para ganhar tempo, a base da esfera sai com fios — o Capítulo 11 mostra como identificar.

## 7.5 Travel speed, aceleração e jerk

| Parâmetro | Valor padrão |
|---|---|
| Travel | 500 mm/s |
| Normal printing (aceleração) | 10000 mm/s² |
| Outer wall (aceleração) | 5000 mm/s² |
| Inner wall (aceleração) | 0 mm/s² |
| Bridge (aceleração) | 50% |
| Sparse infill (aceleração) | 100% |
| Internal solid infill (aceleração) | 100% |
| First layer (aceleração) | 500 mm/s² |
| First layer travel (aceleração) | 6000 mm/s² |
| Top surface (aceleração) | 2000 mm/s² |
| Travel (aceleração) | 10000 mm/s² |
| Jerk (XY) Default | 0 mm/s |
| Jerk Outer wall / Inner wall / Infill / Top surface / First layer | 9 mm/s |
| Jerk First layer travel | 100% |
| Jerk Travel | 12 mm/s |
| Extrusion rate smoothing | 0 mm³/s² |

![Aba Speed, parte inferior: velocidade de deslocamento, aceleração, jerk e suavização de extrusão](imagens/cap-07-02.png)

A **Travel speed** (500 mm/s) é a velocidade do bico quando ele não está extrudando — viajando entre um ponto e outro. No projeto de demonstração, o Travel foi 27,3% do tempo total: é o maior item da tabela. Subir a Travel speed é o jeito mais fácil de cortar tempo em peças com vários objetos separados — mas acima de 500 mm/s a X1 Carbon começa a vibrar e a qualidade cai.

A **aceleração** é o quanto o bico acelera e freia. 10000 mm/s² parece muito, mas é o padrão da X1 Carbon (impressora CoreXY rígida). A aceleração da parede externa é menor (5000 mm/s²) para não vibrar na parte visível; a da primeira camada é bem menor (500 mm/s²) para não sacudir a peça recém-grudada.

O **jerk** é a variação instantânea de velocidade nas mudanças de direção. Valores altos deixam a impressão mais rápida, mas causam ringing (ondulação nas paredes, Capítulo 11). 9 mm/s nas paredes e 12 mm/s no deslocamento é o equilíbrio do perfil.

> **Dica:** se a sua impressora vibra ou faz barulho nas curvas, não reduza a velocidade máxima — reduza a aceleração e o jerk primeiro. A velocidade máxima quase nunca é alcançada em peças pequenas; a aceleração é o que manda no tempo real.

## 7.6 Onde ganhar tempo de verdade

A tentação é aumentar todas as velocidades — mas o ganho real vem de outro lugar:

1. **Altura de camada maior:** de 0,2 para 0,28 mm, o tempo cai ~30%. É o maior ganho isolado.
2. **Menos paredes e menos preenchimento:** de 4 paredes para 2, e de 30% para 15% de infill, o tempo cai ~20% em peças grandes.
3. **Travel speed:** em mesas com vários objetos, subir de 300 para 500 mm/s corta minutos.
4. **Velocidade da parede externa por último:** ela define o acabamento. Aumente as outras primeiro.

**Exemplo:** o projeto de demonstração leva 36m23s. Só trocando a camada para 0,28 mm (perfil Draft), ele cai para cerca de 26 minutos — com perda visível de qualidade nas curvas da esfera. Para um protótipo rápido, vale; para a peça final, não.

## 7.7 A velocidade volumétrica e o limite real

A velocidade em mm/s engana: o que o bico realmente faz é derreter plástico, e o limite é volumétrico (mm³/s). A conta é simples:

**fluxo = velocidade × altura de camada × largura de linha**

Para o perfil Standard (0,2 mm × 0,42 mm), cada 100 mm/s de velocidade pedem 8,4 mm³/s de fluxo. O limite do PLA Basic é 21 mm³/s — ou seja, a velocidade máxima real é 250 mm/s, não os 300 mm/s configurados na parede interna. O programa sabe disso e reduz o fluxo sozinho quando o pedido passa do limite — por isso aumentar a velocidade além de certo ponto não adianta nada.

| Velocidade pedida | Fluxo pedido (0,2 × 0,42 mm) | O que acontece |
|---|---|---|
| 100 mm/s | 8,4 mm³/s | Dentro do limite, vai a 100 mm/s |
| 200 mm/s | 16,8 mm³/s | Dentro do limite, vai a 200 mm/s |
| 250 mm/s | 21,0 mm³/s | No limite exato |
| 300 mm/s | 25,2 mm³/s | O programa reduz para 21 mm³/s (equivale a 250 mm/s) |

**Exemplo:** a parede interna está configurada a 300 mm/s, mas na prática roda a 250 mm/s por causa do limite volumétrico. Para ir mais rápido de verdade, é preciso subir o limite — e o limite só sobe com bico maior, temperatura maior ou filamento High Speed.

## 7.8 Peças pequenas e peças grandes pedem velocidades diferentes

Em peças pequenas, o bico nunca chega à velocidade máxima: ele acelera, freia e muda de direção antes de atingir os 300 mm/s. A aceleração e o jerk mandam no tempo — não a velocidade. Em peças grandes, com linhas longas e retas, a velocidade máxima é atingida e manda no tempo.

**Exemplo:** o cubo de 30 mm tem linhas de 30 mm: a 10000 mm/s² de aceleração, o bico precisa de 4,5 mm para chegar a 300 mm/s e mais 4,5 mm para frear — sobram 21 mm em velocidade máxima. Já uma parede de 200 mm passa a maior parte do tempo a 300 mm/s. Por isso, em peças pequenas, reduzir a aceleração de 10000 para 5000 mm/s² quase não muda o tempo — mas melhora muito a qualidade.

## 7.9 Modo silencioso e modo esporte

As impressoras Bambu têm três modos de velocidade no painel: Silent (silencioso, 50% da velocidade), Standard (100%) e Sport (124%). O modo é aplicado por cima do G-code — ou seja, a estimativa do OrcaSlicer vale para o modo Standard. Se você imprimir no modo silencioso, o tempo real é o dobro do estimado; no modo esporte, 20% mais rápido.

**Exemplo:** a impressão de demonstração (36m23s no Standard) leva ~72 minutos no silencioso e ~29 minutos no esporte. Use o silencioso à noite (menos barulho) e o esporte para protótipos rápidos — nunca para a peça final, porque a qualidade cai.

---

## 7.10 Aceleração na prática: o número que decide se a peça vibra

A velocidade é o teto; a **aceleração** é quanto tempo o bico leva para chegar lá. Numa peça com muitos detalhes pequenos, o bico quase nunca atinge a velocidade máxima — ele acelera, freia, vira, acelera de novo. É por isso que dobrar a velocidade de 200 para 400 mm/s às vezes só tira 10% do tempo: o gargalo é a aceleração, não a velocidade.

Os valores do perfil 0.20mm Standard @BBL X1C, na aba Speed:

| Parâmetro | Padrão | O que faz |
|---|---|---|
| Acceleration — Outer wall | 5000 mm/s² | Aceleração da parede externa (a que mais afeta o acabamento) |
| Acceleration — Inner wall | 10000 mm/s² | Aceleração das paredes internas |
| Acceleration — Sparse infill | 10000 mm/s² | Aceleração do preenchimento |
| Acceleration — Top surface | 5000 mm/s² | Aceleração do topo |

**O que é:** a taxa com que o bico ganha velocidade. **Quando mexer:** quando a peça sair com ringing (ondulação perto dos cantos, problema 11.14) — baixe a aceleração da parede externa. **Valor inicial:** o do perfil. **Exemplo:** um cubo com letras em relevo sai com ondulação ao lado de cada letra. Baixar a aceleração da parede externa de 5000 para 3000 mm/s² limpa a ondulação — e o tempo sobe só 3 minutos numa impressão de 1 hora.

> **Dica:** aceleração alta demais também desgasta a impressora: correias, rolamentos e a estrutura vibram mais. Numa impressora de mesa (Ender, por exemplo), os valores da X1 Carbon são altos demais — o perfil da impressora já traz valores adequados. Não copie aceleração de um perfil de impressora para outro.

## 7.11 O limite volumétrico e o gargalo do hotend

Toda impressora tem um limite físico: o bico só derrete uma certa quantidade de plástico por segundo. Esse limite é a **velocidade volumétrica máxima** (Max volumetric speed), em mm³/s, e fica no perfil de filamento (Setting Overrides). Para PLA na X1 Carbon, o padrão é **21 mm³/s**. Acima disso, o plástico sai frio e mal fundido — a peça fica fraca e com falhas, por mais que a velocidade esteja "dentro do perfil".

A conta é simples: velocidade (mm/s) × altura de camada (mm) × largura de linha (mm) = fluxo (mm³/s). Com camada 0,2 mm e linha 0,42 mm, 250 mm/s dão 21 mm³/s — exatamente o limite. É por isso que a X1 Carbon imprime a 250 mm/s com camada 0,2 mm e não mais rápido: o gargalo é o hotend, não os motores.

**O que é:** o máximo de plástico derretido por segundo. **Quando mexer:** quando trocar de filamento (cada material tem o seu) ou de bico (bico de alto fluxo derrete mais). **Valor inicial:** 21 mm³/s (PLA, X1C). **Exemplo:** você subiu a velocidade da parede interna para 400 mm/s esperando ganhar tempo. O fatiador limitou o fluxo em 21 mm³/s — e o tempo não mudou. O ganho real viria de um bico de alto fluxo (HF) ou de uma camada mais fina com velocidade maior.

> **Atenção:** o teste de Max flowrate do menu Calibration mede esse limite para o seu filamento e o seu bico. Se o teste disser 15 mm³/s e o perfil disser 21, o perfil está mentindo — e as impressões vão sair com sub-extrusão nas partes rápidas. Anote o valor medido no perfil de filamento.

## 7.12 Imprimir devagar de propósito: quando lento é melhor

Velocidade nem sempre é o objetivo. Há peças em que imprimir devagar é a decisão certa:

- **Primeira camada:** sempre devagar (20–30 mm/s). É ela que decide se a peça gruda ou solta — e nenhuma economia de 2 minutos vale uma impressão perdida.
- **Peças pequenas:** com pouco tempo por camada, o plástico não esfria antes da próxima camada. A solução é o **tempo mínimo por camada** (Cooling): o programa desacelera sozinho para dar tempo de esfriar. Forçar velocidade em peça pequena deforma a peça.
- **Filamentos difíceis:** TPU imprime a 25–40 mm/s; sem isso, o filamento flexível enrosca na extrusora. PETG agradece 60–80 mm/s nas paredes externas.
- **Acabamento:** parede externa a 60–80 mm/s sai visivelmente mais lisa que a 200 mm/s. Para uma peça de exposição, a parede externa lenta é o acabamento mais barato que existe.

**Exemplo:** um vaso decorativo com parede externa a 200 mm/s sai com as linhas visíveis e brilho irregular. O mesmo vaso, com a parede externa a 80 mm/s e o resto no padrão, sai com a superfície uniforme — e leva só 12 minutos a mais.

> **Dica:** a velocidade da parede externa é o ajuste de acabamento mais barato do programa. Antes de comprar filamento premium ou trocar o bico, teste a parede externa mais lenta numa peça pequena. A diferença aparece na primeira impressão.

## 7.13 Input Shaping: a compensação de vibração (Klipper e Bambu)

Toda impressora vibra quando o bico muda de direção rápido — e a vibração aparece na peça como ringing (ondulação perto dos cantos, problema 11.14). O **Input Shaping** é a compensação: o firmware (ou o fatiador) ajusta o movimento para cancelar a vibração antes que ela aconteça.

No OrcaSlicer, o Input Shaping aparece em dois lugares:

- **No perfil da impressora:** as impressoras Bambu já vêm com os valores medidos (o micro-lidar mede a vibração da máquina). Para Klipper, os valores vêm da calibração do Klipper (o teste de ressonância com acelerômetro).
- **No menu Calibration → Input Shaping:** o teste que mede a vibração e sugere os valores — para impressoras que não têm a medição automática.

**O que é:** a compensação da vibração da máquina. **Quando mexer:** quase nunca — os valores que vêm com o perfil da impressora já estão certos. **Valor inicial:** o do perfil. **Exemplo:** uma peça com ringing persistente mesmo com a aceleração baixa. Se a impressora for Klipper sem Input Shaping calibrado, o teste do menu Calibration mede a frequência de ressonância e o programa passa a compensar — e o ringing some sem precisar baixar a velocidade.

> **Atenção:** Input Shaping não é mágica: ele compensa a vibração, mas não corrige mesa frouxa, correia frouxa ou estrutura bamba. Se a impressora vibrar por motivo mecânico, o Input Shaping mascara o sintoma — e o problema volta pior. Aperte a mecânica primeiro; calibre o Input Shaping depois.

## 7.14 Jerk: o que é e quando mexer

O **jerk** é a variação instantânea de velocidade nas mudanças de direção — o "tranco" que o bico dá ao virar uma esquina. No OrcaSlicer, ele aparece na aba Speed (só no modo Advanced) como **Jerk** por tipo de movimento (parede externa, interna, preenchimento, deslocamento).

Na prática, o jerk é o parceiro da aceleração: a aceleração decide quanto tempo o bico leva para ganhar velocidade; o jerk decide se ele pode mudar de direção sem desacelerar. Jerk alto (20 mm/s) é rápido e vibra; jerk baixo (5 mm/s) é lento e suave.

**O que é:** o tranco permitido nas mudanças de direção. **Quando mexer:** quase nunca — os valores do perfil da impressora já estão certos, e o jerk errado causa ringing ou lentidão sem aviso. **Valor inicial:** o do perfil. **Exemplo:** uma peça com muitos cantos vivos (um cubo com letras) sai com ringing mesmo com a aceleração baixa. Baixar o jerk da parede externa de 15 para 8 mm/s limpa o ringing — e o tempo sobe menos que baixar a aceleração.

> **Dica:** nas impressoras Bambu, o jerk é gerenciado pelo firmware e o valor do perfil é mais uma sugestão que uma ordem. Se mudar o jerk não fizer diferença nenhuma na peça, não é bug — é o firmware ignorando o valor. Nesse caso, o ajuste que funciona é a aceleração (capítulo 7.10).

## 7.15 A velocidade de deslocamento (travel): o tempo que não imprime nada

A **travel speed** (velocidade de deslocamento) é a velocidade com que o bico se move sem extrudar — de um ponto a outro da peça, entre paredes, entre objetos. Ela não afeta a qualidade da peça (o bico não está imprimindo), mas afeta o tempo: numa peça com muitos deslocamentos (várias partes separadas, muito suporte), o travel pode ser 20–30% do tempo total.

O padrão da X1 Carbon é 500 mm/s — rápido, e o certo para a máquina. Em impressoras de mesa (Ender, por exemplo), o padrão é 150–200 mm/s. Subir o travel além do perfil da impressora não adianta: a máquina não alcança a velocidade pedida e o tempo não muda — e, pior, o bico pode perder passos e deslocar as camadas (problema 11.6).

**O que é:** a velocidade do bico quando não está extrudando. **Quando mexer:** quase nunca — o valor do perfil da impressora é o limite seguro da máquina. **Valor inicial:** o do perfil. **Exemplo:** uma placa com 8 chaveiros separados. O travel entre eles é grande — e o tempo total tem 25% de deslocamento. Subir o travel de 150 para 250 mm/s numa Ender economiza 5 minutos — mas, se a correia estiver frouxa, o bico perde passos e os chaveiros saem deslocados. O ganho não vale o risco: aperte a correia primeiro.

> **Dica:** o travel alto demais também espalha fios: o bico se move rápido e o filamento residual escorre. Se a peça sair com fios e a retração já estiver calibrada, o culpado pode ser o travel — baixe 20% e teste.

# Capítulo 8 — Temperatura, retração e fluxo: o trio do acabamento

## 8.1 Por que esses três andam juntos

Temperatura, retração e fluxo formam o trio que define o acabamento: a temperatura decide se o plástico sai fluido ou pastoso; a retração decide se ele vaza quando não deve; o fluxo decide se sai a quantidade certa. Eles se influenciam: aumentar a temperatura sem ajustar a retração gera fios; aumentar o fluxo sem ajustar a temperatura gera sub-extrusão. Por isso este capítulo trata dos três juntos — e termina com a calibração, que é o jeito certo de acertar os três para cada filamento.

Os valores abaixo são os do perfil **Bambu PLA Basic @BBL X1C**, lidos no editor de filamento.

## 8.2 Temperatura do bico e da mesa

| Parâmetro | Valor padrão |
|---|---|
| Nozzle — First layer | 220 °C |
| Nozzle — Other layers | 220 °C |
| Cool Plate (SuperTack) — First layer / Other layers | 45 °C / 45 °C |
| Cool Plate — First layer / Other layers | 35 °C / 35 °C |
| Textured Cool Plate — First layer / Other layers | 40 °C / 40 °C |
| Engineering Plate — First layer / Other layers | 0 °C / 0 °C |
| Smooth PEI Plate / High Temp Plate — First layer / Other layers | 55 °C / 55 °C |
| Textured PEI Plate — First layer / Other layers | 55 °C / 55 °C |
| Chamber temperature — Target / Minimal | 0 °C / 0 °C |

![Editor de filamento: flow ratio, pressure advance, temperatura da câmara, temperatura do bico e da mesa por tipo de placa](imagens/cap-08-07.png)

![Editor de filamento: temperaturas da mesa para os demais tipos de placa e velocidade volumétrica máxima de 21 mm³/s](imagens/cap-08-08.png)

O bico a 220 °C é o meio da faixa recomendada para o PLA Basic (190–240 °C, conforme o campo "Recommended nozzle temperature" do editor). A mesa muda com o tipo de placa: 35 °C na Cool Plate comum, 45 °C na SuperTack, 55 °C nas placas PEI — porque cada superfície gruda de um jeito. A Engineering Plate usa 0 °C (mesa fria) porque é uma placa de engenharia para materiais que não precisam de mesa aquecida.

**Exemplo:** a peça descolou no meio da impressão? Antes de subir a temperatura da mesa, confira qual placa está selecionada em Plate Settings (Capítulo 2.4) e qual temperatura o perfil usa para ela. Imprimir na Cool Plate com a temperatura da PEI (55 °C) deixa o PLA mole demais na base — o famoso pé de elefante do Capítulo 4.

> **Dica:** a temperatura "certa" varia por marca e até por cor de filamento. O teste da torre de temperatura (seção 8.7) acha o valor exato para o seu rolo em 20 minutos — e vale mais que qualquer tabela.

## 8.3 Flow ratio e pressure advance

| Parâmetro | Valor padrão |
|---|---|
| Flow ratio | 0,98 |
| Enable pressure advance | Desmarcado |
| Pressure advance | 0,02 |
| Enable adaptive pressure advance (beta) | Desmarcado |

O **Flow ratio** (0,98) é o multiplicador de extrusão: o programa calcula quanto filamento a peça precisa e multiplica por 0,98. O valor é menor que 1 porque o perfil da Bambu já foi calibrado na fábrica — o filamento Bambu PLA Basic extruda 2% a mais que o teórico. Para um filamento genérico, o valor costuma ficar entre 0,95 e 1,05, e o teste de Flow ratio (seção 8.7) acha o exato.

O **Pressure advance** (0,02) compensa o atraso da pressão no bico: quando o bico acelera, a pressão demora a subir; quando freia, demora a cair. O resultado, sem compensação, são cantos inchados e falhas no início das linhas. O valor 0,02 é típico de direct drive (o extrusor fica em cima do bico, como na X1 Carbon); em impressoras Bowden (tubo longo entre extrusor e bico), o valor fica entre 0,3 e 0,6.

**Exemplo:** os cantos do cubo de demonstração saem inchados, como se tivessem uma bolha? Aumente o pressure advance de 0,02 para 0,03–0,04. Os cantos saem com falha, como se faltasse plástico? Diminua para 0,01. O teste de Pressure advance (seção 8.7) mostra isso visualmente, sem chute.

## 8.4 Velocidade volumétrica máxima

| Parâmetro | Valor padrão |
|---|---|
| Max volumetric speed | 21 mm³/s |

A velocidade volumétrica máxima é o quanto de plástico o bico consegue derreter por segundo. 21 mm³/s é o limite do PLA Basic no bico 0,4 mm da X1 Carbon. O programa usa esse número como teto: mesmo que a velocidade pedida seja maior, ele reduz o fluxo para não passar de 21 mm³/s — o que evita sub-extrusão em impressões rápidas.

**Exemplo:** você aumentou a velocidade de impressão para 400 mm/s e a peça saiu com falhas? O limite volumétrico é o culpado: a 400 mm/s com camada 0,2 mm e linha 0,42 mm, o fluxo pedido é 33,6 mm³/s — bem acima dos 21 mm³/s que o bico derrete. O teste de Max flowrate (seção 8.7) mede o limite real do seu filamento.

## 8.5 Retração: o fim dos fios

A retração fica na aba **Setting Overrides** do editor de filamento — o nome diz: são ajustes que sobrescrevem o padrão da impressora para aquele filamento.

| Parâmetro | Valor padrão |
|---|---|
| Length | 0,8 mm |
| Z-hop height | 0,4 mm |
| Z-hop type | Auto |
| Only lift Z above | 0 mm |
| Only lift Z below | 249 mm |
| On surfaces | All Surfaces |
| Retraction speed | 30 mm/s |
| Deretraction speed | 30 mm/s |
| Extra length on restart | 0 mm |
| Travel distance threshold | 1 mm |
| Retract on layer change | Marcado |
| Wipe while retracting | Marcado |
| Wipe distance | 2 mm |
| Retract amount before wipe | 0% |
| Retract amount after wipe | 0% |
| Long retraction when cut (beta) | Marcado |
| Retraction distance when cut | 18 mm |
| Retraction Length (Toolchange) | 2 mm |
| Extra length on restart (Toolchange) | 0 mm |

![Editor de filamento, aba Setting Overrides: comprimento de retração 0,8 mm, Z-hop 0,4 mm e velocidades](imagens/cap-08-10.png)

![Editor de filamento, aba Setting Overrides: velocidades de retração, limpeza e retração longa no corte](imagens/cap-08-09.png)

A retração puxa o filamento para trás (0,8 mm) antes de cada deslocamento, para o plástico não vazar e formar fios entre as partes. 0,8 mm é pouco — e é o certo para direct drive: o filamento está a centímetros do bico, então um puxão curto basta. Em Bowden, a retração típica é 4–6 mm.

O **Z-hop** (0,4 mm) levanta o bico durante o deslocamento, para ele não raspar na peça. O **Wipe** (2 mm) limpa o bico na parede antes de retrair — o que reduz ainda mais os fios.

**Exemplo:** a peça saiu com teias finas entre as partes (stringing)? Suba a retração de 0,8 para 1,2 mm e o wipe para 3 mm. Se aparecerem falhas no início das linhas (o filamento demora a voltar), desça a retração para 0,6 mm — retração demais também causa problema.

> **Atenção:** retração não resolve filamento úmido. Se os fios persistirem com retração alta, seque o filamento — PLA úmido forma fios e bolhas que nenhum ajuste de retração tira.

## 8.6 Resfriamento (aba Cooling)

A aba Cooling do editor de filamento controla o ventilador de peça: a velocidade mínima e máxima, em que camada o ventilador liga, e o resfriamento para pontes e balanços. Para PLA, o ventilador fica alto (a peça precisa esfriar rápido para não deformar); para ABS e ASA, fica baixo ou desligado (resfriamento rápido racha a peça).

A regra geral: **PLA gosta de vento, ABS odeia vento, PETG fica no meio**. Se a sua peça de PLA deforma nas curvas, aumente o ventilador; se a peça de ABS racha entre camadas, diminua.

## 8.7 O menu Calibration — os cinco testes

O menu **Calibration** fica na barra de título do programa (o ícone de grade ao lado do "File"). Ele só funciona na aba **Prepare**. Os itens, de cima para baixo, são:

![Menu Calibration aberto: Temperature, Max flowrate, Pressure advance, Flow ratio, Retraction, Cornering, Input Shaping, VFA e Calibration Guide](imagens/cap-02-08.png)

| Item do menu | O que descobre | Onde o resultado é salvo |
|---|---|---|
| Temperature | A melhor temperatura do bico | Filamento → Print temperature |
| Max flowrate | O máximo que o bico derrete | Filamento → Max volumetric speed |
| Pressure advance | A compensação de pressão | Filamento → Flow ratio and Pressure Advance |
| Flow ratio | O multiplicador de extrusão | Filamento → Flow ratio |
| Retraction | A menor retração sem fios | Filamento → Setting Overrides → Retraction |
| Cornering | O comportamento em curvas | (avançado) |
| Input Shaping | A compensação de vibração (Klipper) | Impressora → Input shaping |
| VFA | As vibrações verticais (Vertical Fine Artifacts) | (diagnóstico) |
| Calibration Guide | O guia oficial de calibração | (documentação) |

A ordem importa: cada teste depende do anterior. A ordem recomendada pelo próprio OrcaSlicer é **Temperature → Max flowrate → Pressure advance → Flow ratio → Retraction**. Calibrar o pressure advance antes da temperatura, por exemplo, dá um valor errado — porque a viscosidade do plástico muda com a temperatura.

> **Dica:** cada teste cria um **projeto novo**, com o modelo de teste na mesa e as configurações aplicadas. Se você estava com um projeto aberto, salve-o antes — o projeto de teste substitui a mesa.

### Teste 1 — Temperature (torre de temperatura)

O diálogo oferece os tipos de filamento (PLA, ABS/ASA, PETG, PCTG, TPU, PA-CF, PET-CF e Custom) e os campos: Start temp (230 °C), End temp (190 °C), Temp step (5 °C) e "Auto-scale for nozzle" (marcado — a torre é desenhada para bico 0,4 mm e é redimensionada para o seu bico).

![Diálogo de calibração de temperatura: PLA, de 230 °C a 190 °C, passo de 5 °C, auto-escala para o bico marcada](imagens/cap-08-05.png)

Ao clicar em OK, o programa gera a torre: uma pilha de blocos, cada um impresso a uma temperatura diferente — 230 °C embaixo, caindo 5 °C por bloco até 190 °C em cima, com a temperatura gravada em cada bloco.

![Torre de temperatura gerada na mesa: blocos de 230 °C a 190 °C, com a temperatura gravada em cada nível](imagens/cap-08-06.png)

Depois de imprimir, escolha o bloco com a melhor adesão entre camadas, o menor stringing e a melhor ponte — e anote a temperatura dele no perfil do filamento (Nozzle → Other layers).

### Teste 2 — Max flowrate

O teste imprime uma peça que vai aumentando o fluxo até a qualidade cair. Meça a altura onde a falha começa: o fluxo máximo é o valor inicial + (altura × passo). Anote no campo Max volumetric speed do filamento.

### Teste 3 — Pressure advance

O diálogo oferece o tipo de extrusora (DDE para direct drive, Bowden) e o método (PA Tower, PA Line ou PA Pattern), com Start PA 0, End PA 0,1 e PA step 0,002.

![Diálogo de calibração de pressure advance: extrusora DDE, método PA Tower, de 0 a 0,1, passo 0,002](imagens/cap-02-09.png)

O método Pattern é o mais fácil de ler: imprima, procure o canto mais nítido (sem inchaço e sem falha) e anote o valor. Marque "Enable pressure advance" no filamento e digite o valor.

### Teste 4 — Flow ratio

O teste imprime placas com diferentes multiplicadores de fluxo. Escolha a placa com o topo mais liso (sem excesso e sem falhas) e ajuste o Flow ratio — por exemplo, de 0,98 para 0,96.

### Teste 5 — Retraction

O teste imprime torres com retrações crescentes. Procure a menor retração sem fios — e anote no campo Length da aba Setting Overrides.

## 8.8 A aba Calibration — quando calibrar (e quando não calibrar)

A aba Calibration (Capítulo 2.8) explica em texto o que o menu faz na prática. A mensagem central é: **a calibração é quase sempre desnecessária** para filamentos da Bambu e perfis oficiais, que já vêm calibrados de fábrica. Ela só vale a pena quando:

1. Você usa um filamento de marca ou modelo novo, ou o filamento está úmido;
2. O bico foi trocado ou está gasto;
3. A temperatura ou a velocidade volumétrica máxima mudou no perfil do filamento.

E há um aviso honesto: os resultados têm cerca de 10% de variação entre calibrações, então não persiga a terceira casa decimal. O objetivo é um valor bom o suficiente — não um valor perfeito.

**Exemplo:** comprou um PLA de uma marca nova e a peça saiu com topo áspero e fios? Rode os cinco testes em ordem (cerca de 1h30 no total, incluindo as impressões) e salve os resultados no perfil do filamento. Da próxima vez que usar esse rolo, é só escolher o perfil — a calibração é por filamento, não por impressão.

## 8.12 O passo a passo completo da calibração de um filamento novo

Esta seção junta tudo: o procedimento inteiro para calibrar um filamento novo, do início ao fim, com tempo e material estimados. Reserve uma tarde — o trabalho é de 1h30 a 2h, contando as impressões.

**Antes de começar:** seque o filamento (Capítulo 8.10), confira o bico (limpo, sem entupimento) e anote os valores atuais do perfil. Você vai precisar deles para comparar.

**Teste 1 — Temperatura (20 minutos, ~10 g).** Calibration → Temperature. Escolha o tipo do filamento e confirme Start temp, End temp e Temp step (para PLA: 230 → 190 °C, passo 5 °C). Deixe "Auto-scale for nozzle" marcado. Imprima a torre, leia como em 8.9 e anote a temperatura vencedora no perfil (Nozzle → First layer e Other layers).

**Teste 2 — Max flowrate (15 minutos, ~8 g).** Calibration → Max flowrate. O teste imprime uma peça que acelera o fluxo progressivamente. Meça a altura onde a qualidade cai: o fluxo máximo é o valor inicial + (altura em mm × passo). Anote no campo Max volumetric speed. Se o valor medido for muito diferente do perfil (por exemplo, 15 mm³/s em vez de 21), o filamento é mais lento que o esperado — e as velocidades do processo precisam cair junto.

**Teste 3 — Pressure advance (10 minutos, ~4 g).** Calibration → Pressure advance. Escolha o método Pattern (o mais fácil de ler) e o tipo de extrusora (DDE para a X1 Carbon). Imprima, procure o canto mais nítido e anote o valor. Marque "Enable pressure advance" no filamento e digite o valor. Se o melhor canto estiver no extremo da escala (0 ou 0,1), repita o teste com uma faixa diferente.

**Teste 4 — Flow ratio (15 minutos, ~12 g).** Calibration → Flow ratio. Escolha o método Pass 1 Coarse para uma primeira aproximação e depois o Pass 2 Fine para refinar. Imprima as placas, escolha a de topo mais liso e ajuste o Flow ratio — por exemplo, de 0,98 para 0,96. Se o topo da placa escolhida ainda tiver falhas, o problema pode ser a temperatura (volte ao teste 1) e não o fluxo.

**Teste 5 — Retraction (10 minutos, ~3 g).** Calibration → Retraction. O teste imprime torres com retrações crescentes. Procure a menor retração sem fios e anote no campo Length da aba Setting Overrides. Se nenhuma torre sair sem fios, o filamento está úmido — seque e repita.

**Depois dos testes:** salve o perfil de filamento com um nome próprio ("PLA Marca X — preto — calibrado") e imprima o cubo de calibração (Projeto 1) com ele. Meça o cubo: se estiver em 30,00 mm nos três eixos, a calibração está pronta. Se não estiver, volte ao teste correspondente — a calibração é iterativa, não linear.

| Teste | Tempo | Filamento | Onde anota |
|---|---|---|---|
| Temperature | ~20 min | ~10 g | Filamento → Print temperature |
| Max flowrate | ~15 min | ~8 g | Filamento → Max volumetric speed |
| Pressure advance | ~10 min | ~4 g | Filamento → Pressure advance |
| Flow ratio | ~15 min | ~12 g | Filamento → Flow ratio |
| Retraction | ~10 min | ~3 g | Filamento → Setting Overrides → Retraction |
| **Total** | **~70 min** | **~37 g** | |

**Exemplo:** um rolo de PLA de marca nova calibrado com este procedimento: temperatura 215 °C (em vez de 220), fluxo máximo 19 mm³/s (em vez de 21), PA 0,035 (em vez de 0,02), flow ratio 0,96 (em vez de 0,98) e retração 1,0 mm (em vez de 0,8). O cubo de teste saiu em 30,00 mm — e todas as peças seguintes com esse perfil saíram certas de primeira.

> **Dica:** anote os resultados no campo Notes do perfil de filamento (Capítulo 9.6), com a data: "Calibrado 28/12/2026 — temp 215, MVS 19, PA 0,035, flow 0,96, retr 1,0". Quando o rolo acabar e você comprar outro da mesma marca, compare: se os números mudarem muito, o lote mudou — e vale recalibrar.

## 8.9 Como ler a torre de temperatura

Depois de imprimir a torre (Capítulo 8.7), segure-a na mão e avalie cada bloco, de baixo para cima, com estes critérios — nesta ordem:

1. **Adesão entre camadas.** Tente quebrar um bloco com a mão. O bloco que quebra fácil está frio demais; o que não quebra está bom.
2. **Stringing.** Olhe os fios entre os blocos. O bloco com menos fios está na temperatura certa ou abaixo dela.
3. **Ponte.** Cada bloco tem uma pequena ponte. A ponte mais reta indica a temperatura ideal — quente demais, a ponte cai; fria demais, a ponte falha.
4. **Superfície.** O bloco com a superfície mais lisa e brilhante (sem ser derretida) é o candidato.

**Exemplo:** na torre de PLA (230–190 °C), o bloco de 230 °C costuma ter a ponte caída e fios; o de 190 °C quebra fácil entre camadas; o de 210–220 °C costuma ser o equilíbrio — e é por isso que o perfil usa 220 °C. Se o seu melhor bloco for o de 205 °C, anote 205 °C no perfil do filamento.

> **Dica:** a torre é um guia, não uma sentença. Se dois blocos ficarem empatados, escolha o mais quente — a adesão entre camadas vale mais que um fio a menos, porque fio se resolve com retração e adesão fraca não se resolve com nada.

## 8.10 Filamento úmido: o inimigo invisível

O filamento absorve umidade do ar — e o PLA úmido é a causa mais comum de fios, bolhas e estalos (Capítulo 11.18). Os sinais: a peça estala durante a impressão, a superfície tem bolhinhas, e os fios persistem mesmo com retração alta.

**Como secar:**

| Filamento | Temperatura | Tempo |
|---|---|---|
| PLA | 45–50 °C | 4–6 horas |
| PETG | 60–65 °C | 4–6 horas |
| ABS / ASA | 70–80 °C | 4–6 horas |
| TPU | 50–55 °C | 4–6 horas |
| PA (nylon) | 70–80 °C | 8–12 horas |

Use uma estufa de filamento, um desidratador de alimentos adaptado ou o forno elétrico no mínimo (com termômetro — forno desregulado derrete o rolo). Depois de seco, guarde em caixa fechada com sílica, ou na embalagem a vácuo original.

**Exemplo:** um rolo de PLA aberto há três meses no litoral faz fios que nenhum ajuste de retração tira. Depois de 5 horas a 50 °C na estufa, os fios somem — e a retração pode até voltar para 0,8 mm.

## 8.11 Resfriamento por material

O ventilador de peça é o que define se a peça sai nítida ou deformada — e cada material pede um comportamento:

| Material | Ventilador | Por quê |
|---|---|---|
| PLA | 80–100% | Precisa esfriar rápido para não deformar nas curvas e pontes |
| PLA High Speed | 100% | Como o PLA, com mais vento ainda |
| PETG | 40–60% | Vento demais deixa a peça frágil entre camadas |
| ABS / ASA | 0–20% | Vento racha a peça; a câmara fechada faz o trabalho |
| TPU | 30–50% | Vento moderado — demais deixa a peça rígida |
| PA-CF | 0–30% | Como o ABS: pouco vento, câmara quente |

**Exemplo:** a ponte da esfera de demonstração sai reta com o ventilador a 100% (PLA). Se você imprimir a mesma esfera em ABS com o ventilador a 100%, a ponte sai reta — mas a peça racha entre camadas. O resfriamento é sempre um compromisso entre a ponte e a adesão — e o perfil de cada material já traz o compromisso certo.

---

## 8.13 A torre de temperatura: como interpretar o resultado

A torre de temperatura (menu Calibration → Temperature) é uma peça só, impressa em andares — cada andar numa temperatura diferente, de 5 em 5 °C. Depois de impressa, você lê a torre como um gráfico físico:

- **O andar mais frio com boa adesão entre camadas** é o ponto ideal. Abaixo dele, as camadas descolam com a unha e a peça quebra fácil.
- **Fios (stringing) entre os andares** indicam temperatura alta demais para aquele filamento.
- **Brilho e cor:** PLA mais quente sai mais brilhante; mais frio, mais fosco. A diferença é estética — mas em peça de exposição, conta.
- **Ponte e balanço:** o andar que faz a melhor ponte (o teste inclui um pequeno balanço) é o que equilibra temperatura e resfriamento.

**O que é:** o teste que acha a temperatura certa de um filamento. **Quando mexer:** sempre que abrir um rolo de marca nova. **Valor inicial:** o meio da faixa do rótulo. **Exemplo:** um PLA com faixa de 190–230 °C. A torre de 230 a 190 mostra: a 230, fios e brilho excessivo; a 190, camadas que descolam; a 210, adesão boa e quase nenhum fio. A temperatura certa é 210 °C — anote no perfil de filamento.

> **Dica:** a torre é impressa com o ventilador e a velocidade do perfil — por isso o resultado vale para o seu perfil, não em abstrato. Se você mudar a velocidade depois, a temperatura ideal pode mudar junto. Refaça a torre quando mudar o perfil de processo, não só quando mudar o filamento.

## 8.14 Pressure advance: o teste e a leitura

O teste de pressure advance (menu Calibration → Pressure advance) imprime uma peça com linhas em vários valores de K, lado a lado. A leitura é visual: procure a linha onde os cantos ficam limpos — sem excesso de plástico no canto e sem falha no início da linha. Os valores vêm impressos na própria peça (ou na legenda do G-code gerado), então é só comparar.

O passo a passo:

1. Gere o teste com o filamento que você quer calibrar (o menu pede o filamento e o bico).
2. Imprima e deixe esfriar — a leitura com a peça quente engana.
3. Olhe os cantos com luz lateral: o valor certo é o que deixa o canto reto, sem "barriga" e sem buraco.
4. Anote o valor no editor de filamento → Advanced → Pressure advance.
5. Imprima um cubo de calibração para confirmar: se os cantos melhoraram, o valor está certo.

**O que é:** o teste que mede o K do filamento. **Quando mexer:** quando os cantos saírem inchados ou falhados, ou quando trocar de filamento ou de bico. **Valor inicial:** 0,02 s (PLA, X1C). **Exemplo:** com PLA novo, os cantos saem com uma "barriga" de plástico. O teste mostra que 0,035 s deixa os cantos retos. Anotado no perfil, o próximo cubo sai com os cantos limpos — e a diferença aparece até numa foto de celular.

> **Atenção:** o teste tem cerca de 10% de variação entre rodadas (o próprio programa avisa na aba Calibration). Não persiga a terceira casa decimal: se o teste disser 0,032 s numa vez e 0,036 s na outra, anote 0,034 s e siga em frente. A diferença entre 0,032 e 0,036 é invisível na peça.

## 8.15 Secar filamento: quando, como e quanto tempo

Filamento úmido é a causa mais subestimada de defeito de impressão — e a mais fácil de resolver. PLA, PETG e principalmente PA (nylon) absorvem umidade do ar. O sintoma é inconfundível: estalos e bolhas durante a impressão, superfície áspera, fios, e peças frágeis (problema 11.18).

| Filamento | Temperatura de secagem | Tempo |
|---|---|---|
| PLA | 45 °C | 4–6 horas |
| PETG | 65 °C | 4–6 horas |
| ABS / ASA | 70 °C | 4–6 horas |
| TPU | 50 °C | 4–6 horas |
| PA (nylon) | 70–80 °C | 6–12 horas |

As formas de secar: secador de filamento (o ideal — controla temperatura e tempo), forno elétrico com termostato confiável (nunca forno a gás, e nunca acima da temperatura da tabela), ou a própria impressora com a mesa aquecida e o rolo numa caixa fechada (o improviso que funciona para PLA). Depois de seco, guarde o rolo em saco com sílica — ou ele absorve umidade de novo em poucos dias.

**O que é:** remover a umidade absorvida pelo filamento. **Quando mexer:** quando a peça sair com bolhas e estalos, ou quando o rolo ficou aberto por semanas. **Valor inicial:** a tabela acima. **Exemplo:** um PETG aberto há dois meses, guardado fora do saco, imprime com estalos e superfície áspera. Seis horas a 65 °C no secador e a próxima peça sai lisa e silenciosa — o mesmo rolo, o mesmo perfil.

> **Dica:** pese o rolo antes e depois de secar, se tiver balança de cozinha. Um rolo de 1 kg pode perder 5–15 g de água — e essa é a prova de que a secagem funcionou. Se o peso não mudou, o problema não era umidade.

## 8.16 VFA: os artefatos de frequência vertical

**VFA** (Vertical Fine Artifacts) são ondulações finas e regulares na parede da peça — linhas horizontais bem juntas, que aparecem em intervalos regulares e não somem com a mudança de velocidade. São causadas pela vibração do motor do extrusor em certas velocidades: o motor "pulsando" numa frequência que ressoa com a estrutura.

O teste do menu Calibration → VFA imprime uma torre em várias velocidades e mostra em qual faixa o artefato aparece. A leitura é visual: procure a faixa da torre onde as ondulações somem — essa é a velocidade "limpa" para aquele motor e aquele filamento.

**O que é:** a ondulação fina e regular causada pela ressonância do motor. **Quando mexer:** quando a parede sair com ondulações regulares que não são ringing (o ringing é perto dos cantos; o VFA é na parede inteira). **Valor inicial:** o teste indica a faixa limpa — geralmente basta evitar uma faixa estreita de velocidade. **Exemplo:** a parede de uma caixa sai com ondulações finas a cada 2 mm. O teste VFA mostra que o artefato aparece entre 90 e 110 mm/s de parede externa. Mudando a parede externa para 80 mm/s (ou 130 mm/s), a ondulação some — sem mudar mais nada.

> **Dica:** VFA é um problema de hardware que se resolve por software (evitando a velocidade da ressonância). Se o artefato aparecer em todas as velocidades, o problema não é VFA — é o bico gasto, a correia frouxa ou o filamento úmido. Confira esses três antes de culpar a frequência.

## 8.17 O teste de retração: como ler o resultado

O teste de retração (menu Calibration → Retraction) imprime duas torres finas, lado a lado, com um vão entre elas — em vários valores de retração. A leitura é direta: procure o valor em que os fios entre as torres somem.

O passo a passo:

1. Gere o teste com o filamento que você quer calibrar.
2. Imprima e espere esfriar.
3. Olhe o vão entre as torres: o valor certo é o primeiro (o menor) em que não há fios. Valores maiores que o necessário também não deixam fios — mas causam outros problemas (falhas no início da linha, entupimento).
4. Anote o valor no editor de filamento → Advanced → Retraction length.

**O que é:** o teste que mede a retração certa do filamento. **Quando mexer:** quando a peça sair com fios (stringing, problema 11.2). **Valor inicial:** 0,8 mm (PLA, direct drive, X1C). **Exemplo:** um PETG com fios entre as partes. O teste mostra: 0,8 mm deixa fios; 1,2 mm deixa poucos; 1,6 mm deixa zero. Anote 1,6 mm — e, se a peça passar a sair com falhas no início da linha, volte para 1,4 mm e aceite um fio ou outro.

> **Atenção:** a retração certa depende do filamento, do bico e da temperatura — não só do filamento. Se você mudar a temperatura depois de calibrar a retração, refaça o teste: filamento mais quente precisa de mais retração. E filamento úmido precisa de secagem, não de retração (capítulo 8.15).

## 8.18 O fluxo volumétrico e o bico de alto fluxo (HF)

O limite de 21 mm³/s do PLA na X1 Carbon (capítulo 7.11) é o limite do **bico padrão** (SF, standard flow). O bico de alto fluxo (**HF**, high flow) derrete mais plástico por segundo — e o perfil de filamento tem o botão para trocar (editor de filamento, topo: Direct Drive SF / Direct Drive HF).

Com o bico HF, o Max volumetric speed sobe (para PLA, de 21 para ~28–30 mm³/s, dependendo do filamento) — e a impressora imprime mais rápido sem sub-extrusão. O preço: o bico HF custa mais, e a qualidade em detalhes muito finos pode ser um pouco pior (o fluxo maior é menos preciso em linhas finas).

**O que é:** o bico que derrete mais plástico por segundo. **Quando mexer:** quando o tempo de impressão for o gargalo e as peças forem grandes e simples. **Valor inicial:** SF (o padrão); HF só depois de trocar o bico fisicamente. **Exemplo:** uma caixa grande, sem detalhes, que leva 4 horas com o bico SF. Com o bico HF e o perfil ajustado, ela leva 3h10 — e a qualidade é a mesma, porque a peça não tem detalhe fino.

> **Atenção:** trocar o botão SF/HF no perfil sem trocar o bico fisicamente é o erro clássico: o programa passa a pedir mais fluxo do que o bico consegue derreter — e a peça sai com sub-extrusão. O botão descreve o hardware; se o hardware não mudou, o botão não muda.

# Capítulo 9 — Acabamento: costura, ironing e superfícies

## 9.1 A aba Others — saia, brim e modos especiais

A aba Others reúne o que não coube nas outras abas: Skirt, Brim, Special mode, Fuzzy skin, G-code output e scripts. Os valores abaixo são os do perfil **0.20mm Standard @BBL X1C**.

![Aba Others, parte superior: saia, brim, modo especial e fuzzy skin](imagens/cap-08-01.png)

## 9.2 Skirt — a saia

| Parâmetro | Valor padrão |
|---|---|
| Skirt loops | 0 |
| Skirt type | Combined |
| Skirt minimum extrusion length | 0 mm |
| Skirt distance | 2 mm |
| Skirt start point | -135° |
| Skirt speed | 50 mm/s |
| Skirt height | 1 layers |
| Draft shield | Disabled |

A saia (skirt) é um contorno impresso ao redor da peça, sem tocá-la, antes da primeira camada. Ela serve para purgar o bico e estabilizar o fluxo antes da peça começar. Com 0 voltas, ela está desligada — o padrão da X1 Carbon, que purga o bico no canto da mesa antes de imprimir.

Quando ligar: impressoras sem purga automática, ou quando você troca de filamento e quer garantir que o bico esteja cheio antes da peça. 1–2 voltas bastam.

O **Draft shield** é uma parede fina ao redor da peça, que protege contra correntes de ar — útil para ABS e ASA em impressoras abertas.

## 9.3 Brim — a aba

| Parâmetro | Valor padrão |
|---|---|
| Brim type | Auto |
| Brim width | 5 mm |
| Brim-object gap | 0,1 mm |
| Brim flow ratio | 1 |
| Brim follows compensated outline | Desmarcado |
| Combine brims | Desmarcado |

O brim é uma "aba" de plástico grudada na base da peça, que aumenta a área de contato com a mesa. Com o tipo **Auto**, o programa coloca brim só quando acha necessário — no projeto de demonstração, o brim apareceu na Preview (em verde) porque a esfera e o plugue têm pouca área de contato com a mesa.

O **Brim-object gap** (0,1 mm) é a folga entre o brim e a peça: é ele que permite arrancar o brim depois sem danificar a peça. Se o brim não sair, aumente o gap para 0,15–0,2 mm; se a peça descolar mesmo com brim, diminua para 0,05 mm.

**Exemplo:** uma peça alta e estreita (um poste de 10 × 10 × 100 mm) tomba fácil sem brim. Com Brim width de 5–8 mm, a base fica larga o suficiente para segurar — e o brim sai com um puxão depois de impresso.

> **Dica:** brim não é raft. O brim é uma camada só, grudada na lateral da base; o raft é uma jangada embaixo da peça inteira (Capítulo 6). Brim resolve aderência; raft resolve mesa desnivelada e empenamento.

## 9.4 Special mode — modo espiral e sequência

| Parâmetro | Valor padrão |
|---|---|
| Slicing Mode | Regular |
| Print sequence | By layer |
| Intra-layer order | Default |
| Spiral vase | Desmarcado |
| Timelapse | Traditional |

O **Spiral vase** (vaso espiral) é o modo mais divertido do programa: ele imprime a peça em uma espiral contínua, subindo sem parar — uma só parede, sem costura, sem preenchimento e sem topo. É o modo dos vasos, luminárias e peças decorativas ocas. Para usar: a peça precisa ter paredes verticais contínuas e o modo exige 0% de preenchimento.

O **Timelapse** (Traditional) controla como o programa gera os arquivos de timelapse nas Bambu com câmera: Traditional tira uma foto por camada (com a pausa do bico); Smooth faz o bico sair do caminho sem pausar.

## 9.5 Fuzzy skin — pele texturizada

| Parâmetro | Valor padrão |
|---|---|
| Fuzzy skin | Painted only |
| Fuzzy skin generator mode | Displacement |
| Fuzzy skin noise type | Classic |
| Fuzzy skin point distance | 0,8 mm |
| Fuzzy skin thickness | 0,3 mm |
| Apply fuzzy skin to first layer | Desmarcado |

O fuzzy skin (pele difusa) deixa a superfície da peça com uma textura áspera, parecida com couro ou com lixa fina — ótima para esconder as linhas de camada e dar aderência (cabos de ferramenta, capas de celular, peças que se segura na mão). Com "Painted only", ele só é aplicado onde você pintar (ferramenta de pintura na barra de ferramentas); para aplicar na peça inteira, mude para "All walls".

**Exemplo:** uma capa de controle remoto com fuzzy skin de 0,3 mm de espessura fica com grip e sem nenhuma linha de camada visível. O custo é um pouco mais de tempo e uma superfície que não aceita lixa depois.

## 9.6 G-code output — o fim da aba

| Parâmetro | Valor padrão |
|---|---|
| Reduce infill retraction | Marcado |
| Verbose G-code | Desmarcado |
| Label objects | Marcado |
| Exclude objects | Desmarcado |
| Filename format | {input_filename_base}_{filament_type}... |

![Aba Others, meio: saída de G-code, mudança de G-code por função e scripts de pós-processamento](imagens/cap-08-02.png)

O **Label objects** (marcado) escreve comentários no G-code identificando cada objeto (`; stop printing object OrcaCube_v2.drc id:0 copy 0`) — é o que permite à impressora excluir um objeto com problema no meio da impressão (o recurso de "excluir objeto" da Bambu). O **Reduce infill retraction** evita retrações desnecessárias dentro do preenchimento, o que corta o tempo em peças grandes.

O fim da aba traz os campos de **Change extrusion role G-code** (G-code personalizado por tipo de extrusão), **Post-processing Scripts** (scripts que rodam sobre o G-code depois de gerado), **Slicing Pipeline Plugin** (com o botão "+ Add plugin"), **Plugin Configuration** (Capabilities → Configure...) e **Notes** (anotações livres do perfil).

![Aba Others, fim: scripts de pós-processamento, plug-ins de fatiamento e notas](imagens/cap-08-03.png)

> **Dica:** o campo Notes é o lugar para anotar o que você descobriu sobre o perfil: "PLA marca X, rolo de março, flow 0,96 medido". Daqui a seis meses, você vai agradecer.

## 9.7 Pintura: costura, fuzzy skin e suporte na mesma ferramenta

A barra de ferramentas tem três pincéis que funcionam do mesmo jeito — clique no modelo e pinte:

| Ferramenta | O que pinta | Uso |
|---|---|---|
| Pintura de costura | Onde a costura fica | Esconder a costura num canto (Capítulo 4.11) |
| Pintura de fuzzy skin | Onde a textura áspera vai | Grip só no cabo, liso no resto (Capítulo 9.5) |
| Pintura de suporte | Onde o suporte pode ou não ir | Bloquear suporte dentro de furos (Capítulo 6.7) |

**Exemplo:** um cabo de ferramenta: pinte fuzzy skin só no cabo (para o grip) e deixe a cabeça lisa (para o acabamento). Pinte a costura na parte de trás do cabo. Bloqueie o suporte no furo do parafuso. Três pinturas, uma peça — e cada uma resolve um problema que nenhum parâmetro global resolveria.

> **Dica:** a pintura tem tamanho de pincel ajustável (na barra de ferramentas, ao lado do pincel). Use o pincel grande para áreas e o pequeno para detalhes — e o modo de borracha para corrigir.

## 9.8 Timelapse: registrar a impressão

O parâmetro Timelapse (Traditional) controla como o programa gera os arquivos de timelapse nas impressoras com câmera:

- **Traditional:** a cada camada, o bico sai do caminho e a câmera tira uma foto. O vídeo final mostra a peça crescendo — mas a pausa em cada camada alonga a impressão e pode deixar uma marquinha.
- **Smooth:** o bico sai do caminho sem pausar, e a foto é tirada em movimento. O vídeo fica igualmente bom, sem alongar a impressão.

**Exemplo:** para registrar o vaso em modo espiral (Projeto 3), use o Smooth: o vaso cresce em espiral contínua e o timelapse mostra a espiral subindo sem interrupção. Para uma peça funcional, desligue o timelapse — a pausa do Traditional pode deixar marcas nas paredes.

---

## 9.9 A costura em modos avançados: scarf joint e costura pintada

Além da posição (Aligned, Rear, Nearest, Random), a costura tem dois recursos avançados que valem o aprendizado:

**Scarf joint seam (beta).** Em vez de terminar a linha num ponto e recomeçar, o programa sobrepõe o fim e o início da camada num chanfro — como uma junta em escada. O resultado é uma costura quase invisível em peças cilíndricas (vasos, copos, tubos), onde a costura alinhada deixa uma linha vertical evidente. O preço: o recurso está em beta e, em peças com muitas curvas, pode gerar pequenos defeitos. **O que é:** a sobreposição do início e do fim da camada. **Quando mexer:** em peças cilíndricas onde a costura incomoda. **Valor inicial:** None (desligado); teste Scarf joint numa peça pequena antes de confiar.

**Costura pintada.** Com a ferramenta Paint → Seam, você desenha na peça onde a costura pode ficar (verde) e onde não pode (vermelho). É o controle total: a costura vai para a parte de trás, para dentro de um vão, para a aresta menos visível. **O que é:** a escolha manual do lugar da costura. **Quando mexer:** quando a costura automática cai no meio da frente da peça. **Valor inicial:** pinte de vermelho as faces visíveis e deixe o resto livre. **Exemplo:** um vaso com uma alça: a costura alinhada cai na frente do vaso. Pintando a frente de vermelho e a traseira de verde, a costura vai para trás — e o vaso fica limpo na prateleira.

> **Dica:** a costura pintada vale também para peças funcionais: uma costura sobre uma superfície de encaixe cria uma saliência que atrapalha o encaixe. Pinte o encaixe de vermelho e a costura vai para outro lugar.

## 9.10 Fuzzy skin avançado: onde aplicar e onde não aplicar

O fuzzy skin (capítulo 9.5) tem três ajustes na seção Fuzzy skin, aba Others:

| Parâmetro | Padrão | O que faz |
|---|---|---|
| Fuzzy skin | None | Onde aplicar: None, Outside walls, All walls, Custom |
| Fuzzy skin thickness | 0,3 mm | A profundidade da textura |
| Fuzzy skin point distance | 0,8 mm | A distância entre os "pelos" da textura |

**O que é:** uma textura áspera aplicada na superfície, imitando grip ou lixa. **Quando mexer:** em cabos, empunhaduras e peças que precisam de grip — ou para esconder defeitos de superfície. **Valor inicial:** Outside walls, thickness 0,3 mm, point distance 0,8 mm. **Exemplo:** o cabo de uma ferramenta impresso liso escorrega na mão suada. Com fuzzy skin, o cabo ganha grip — e a peça continua funcional.

Onde **não** aplicar: superfícies de encaixe (a textura muda a dimensão), roscas, e peças que precisam deslizar uma na outra. E nunca em toda a peça sem testar: o fuzzy skin aumenta o tempo e o consumo, e numa peça grande a diferença aparece.

> **Atenção:** o fuzzy skin pode ser pintado por região (Paint → Fuzzy skin). Pinte só o cabo, não a peça inteira: o grip fica onde a mão pega, e o resto da peça continua liso e preciso.

## 9.11 Timelapse e a câmera: registrar a impressão

Se a sua impressora tem câmera (X1 Carbon tem), o OrcaSlicer pode gravar um timelapse da impressão: a cada camada, o bico volta para a posição de estacionamento e a câmera tira uma foto. O resultado é um vídeo da peça "crescendo" sozinha. O ajuste fica na aba Others → Timelapse, ou no diálogo de envio para a impressora (Print plate → Timelapse).

As opções:

- **Traditional:** o bico estaciona a cada camada para a foto. O vídeo sai limpo, mas a impressão demora mais — e cada parada deixa uma pequena marca na costura.
- **Smooth (sem estacionar):** a câmera grava continuamente e o programa monta o vídeo. Mais rápido, mas o bico aparece no vídeo.

**O que é:** o vídeo acelerado da impressão. **Quando mexer:** quando quiser mostrar a peça sendo impressa — ou diagnosticar um defeito que só aparece em certa camada. **Valor inicial:** desligado para peças funcionais; Traditional para vídeos. **Exemplo:** uma impressão falhou na camada 80 e você não sabe por quê. O timelapse mostra a camada 80 sendo impressa — e você vê o suporte caindo, o filamento enroscando, ou a peça soltando da mesa.

> **Dica:** o timelapse tradicional aumenta o tempo de impressão e pode piorar a costura (cada parada é uma oportunidade de fio e marca). Não ligue o timelapse numa peça funcional que precisa de acabamento perfeito — grave o timelapse na segunda impressão, não na primeira.

## 9.12 G-code de início e fim: o que o programa faz antes e depois

Toda impressão começa com um ritual: aquecer o bico e a mesa, purgar o filamento, limpar o bico, nivelar a mesa. Esse ritual é o **G-code de início**, que vem do perfil de impressora (Machine G-code, nas configurações da impressora). O **G-code de fim** desliga os aquecedores, estaciona o bico e, em algumas impressoras, apresenta a peça.

Você quase nunca precisa mexer ali — mas precisa saber que existe, por três motivos:

1. **A purga inicial** (a linha que a impressora faz na borda da mesa antes de começar) vem do G-code de início. Se a purga não sair, o começo da peça sai falhado — e o problema não é o perfil, é o G-code ou o bico entupido.
2. **O tempo de aquecimento** conta no tempo total: a impressora aquece a mesa e o bico antes de começar, e isso leva minutos. A estimativa da Preview inclui esse tempo.
3. **O G-code personalizado** (aba Others → G-code output) permite inserir comandos em pontos específicos: pausar numa camada (para trocar o filamento ou embutir um objeto), tocar um som, mudar a temperatura no meio da impressão.

**Exemplo:** você quer embutir um ímã dentro de uma peça. Na aba Others, adicione uma pausa na camada do compartimento do ímã (o comando `M601` ou a pausa por camada do Orca). A impressora para, você coloca o ímã, aperta continuar — e a peça fecha por cima dele.

> **Atenção:** nunca edite o G-code de início ou fim sem copiar o original antes. Um comando errado ali pode jogar o bico contra a mesa ou contra a peça. Se você não sabe o que um comando G-code faz, não mexa — pesquise o comando antes, e teste numa impressão curta.

## 9.13 Depois da impressão: lixar, colar e pintar a peça

O acabamento não termina quando a impressora para. O pós-processamento é o que separa uma peça "impressa" de uma peça "pronta":

- **Remover o suporte e o brim:** com alicate de corte rente e estilete. O brim sai puxando com cuidado; se deixar rebarba, lixe a base.
- **Lixar:** lixa d'água 220 para tirar as marcas de suporte e a costura, 400 para alisar, 800+ para preparar para pintura. Lixe sempre com a peça seca e, de preferência, com água — o pó de PLA e ABS não faz bem ao pulmão.
- **Colar:** peças grandes impressas em partes se colam com supercola (cianoacrilato) para PLA e PETG, ou com acetona (ABS) e cola de PVC. Para juntas estruturais, use cola epóxi de dois componentes.
- **Pintar:** primer (fundo) antes da tinta — o primer preenche as linhas de camada e a tinta adere. Tinta acrílica em spray funciona bem; duas demãos finas valem mais que uma grossa.
- **Alisar com vapor (só ABS):** o vapor de acetona alisa a superfície do ABS e deixa brilho. Funciona, mas a acetona é tóxica e inflamável — faça ao ar livre, com máscara, e nunca perto de chama.

**Exemplo:** um busto impresso em PLA, com suporte tree. Depois de remover o suporte, lixar com 220 e 400, passar primer e pintar com acrílico: o busto sai com acabamento de peça comprada — e ninguém diz que foi impresso em casa.

> **Atenção:** lixar e pintar mudam as dimensões da peça — lixa tira material, tinta adiciona. Para peças com encaixe preciso, faça o pós-processamento antes de testar o encaixe, ou deixe folga no modelo para a tinta.

## 9.14 A costura e o modo espiral: a peça sem costura

O modo **Spiral vase** (capítulo 9.4) é o único modo de impressão sem costura: a peça é impressa numa espiral contínua, sem início nem fim de camada — e, portanto, sem a marca da costura. É por isso que vasos em modo espiral saem com a superfície perfeita: não há ponto de parada.

O preço: o modo espiral só funciona para peças ocas, com uma só parede, sem topo e sem preenchimento. Não dá para fazer um suporte de celular em modo espiral — mas dá para fazer um vaso, uma luminária ou um porta-trecos.

**O que é:** a impressão contínua, sem costura. **Quando mexer:** quando a peça for um vaso ou objeto oco e a costura incomodar. **Valor inicial:** Spiral vase ligado, 1 parede, 0% infill, 0 cascas no topo. **Exemplo:** um vaso de 120 mm em modo espiral, com altura de camada 0,2 mm: a superfície sai lisa, sem nenhuma marca vertical — e a impressão leva 40 minutos, contra 1h20 no modo normal com costura alinhada.

> **Dica:** o modo espiral exige que o modelo seja "à prova de espiral": paredes com espessura constante, sem detalhes que precisem de mais de uma parede, base fechada. Se o modelo tiver uma saliência ou um furo, o modo espiral falha — e o programa avisa. Nesse caso, volte ao modo normal e use a costura pintada (capítulo 9.9).

## 9.15 O efeito escada em superfícies inclinadas e curvas: como suavizar

Uma impressora 3D não imprime curvas — ela empilha camadas retas. Numa parede vertical, isso não aparece: cada camada fica exatamente sobre a anterior. Mas numa superfície inclinada ou curva, cada camada avança um pouquinho para o lado em relação à anterior — e a superfície vira uma escada, com degraus visíveis ao olho e ao toque. É o **efeito escada** (stair-stepping), e ele é o limite mais visível do acabamento em impressão 3D: nenhum parâmetro de temperatura ou velocidade resolve, porque ele vem da geometria do fatiamento.

A esfera do projeto de demonstração mostra o efeito no lugar clássico: perto do topo e perto da base, onde a superfície é quase horizontal, os degraus são largos e evidentes; no meio da esfera, onde a superfície é quase vertical, eles somem. A regra é simples: **quanto mais horizontal a superfície, maior o degrau**. Com camada de 0,2 mm, o tamanho do degrau em cada ângulo é, aproximadamente:

| Ângulo da superfície | Largura do degrau (camada 0,2 mm) | Visibilidade |
|---|---|---|
| 10° (quase deitada) | ~1,13 mm | Muito visível |
| 20° | ~0,55 mm | Visível |
| 30° | ~0,35 mm | Visível de perto |
| 45° | ~0,20 mm | Discreto |
| 60° | ~0,12 mm | Quase invisível |
| 80° (quase em pé) | ~0,03 mm | Invisível |

A conta é geométrica: o degrau horizontal é a altura de camada dividida pela tangente do ângulo. Por isso uma rampa suave de 15° com camada de 0,2 mm tem degraus de ~0,75 mm — dá para sentir com a unha — enquanto a mesma rampa com camada de 0,08 mm tem degraus de ~0,3 mm. O efeito escada não é um defeito da sua impressora: é o preço de fatiar uma curva em fatias retas. A pergunta não é "como eliminar", e sim "onde vale suavizar".

**O que é:** os degraus que aparecem em superfícies inclinadas e curvas porque cada camada é reta. **Quando mexer:** quando a superfície inclinada for a parte visível da peça — o topo de uma esfera, a rampa de um suporte, o domo de uma tampa. **Valor inicial:** camada de 0,2 mm com altura de camada variável nas regiões de inclinação suave (abaixo). **Exemplo:** a esfera do projeto de demonstração, com 60 mm de diâmetro. Impressa com 0,2 mm em tudo, o topo sai com degraus de ~1 mm, visíveis a um metro de distância. Com altura de camada variável (0,08 mm no topo e na base, 0,2 mm no meio), os degraus do topo caem para ~0,4 mm — e a peça leva quase o mesmo tempo, porque só o topo e a base ficam mais finos.

As quatro formas de suavizar, na ordem do menor para o maior custo:

**1. Altura de camada variável (o melhor custo-benefício).** É o ajuste do capítulo 4.17: na aba Preview, o botão de altura de camada variável abre o gráfico por altura da peça. Arraste a curva para baixo (camada fina) nas regiões onde a superfície é quase horizontal — o topo de uma esfera, a rampa suave — e deixe a camada grossa nas paredes verticais, onde o degrau não existe. O botão **Adaptive** faz isso sozinho, e o **Smooth** suaviza as transições. É a ferramenta certa para o efeito escada porque ela ataca exatamente onde o degrau é grande e poupa tempo onde ele não existe. Numa peça com uma curva só no topo, a altura variável resolve sem aumentar o tempo total.

**2. Girar a peça (de graça, quando funciona).** O degrau depende do ângulo em relação à mesa — e o ângulo muda quando você gira a peça. Uma rampa de 20° impressa deitada tem degraus de ~0,55 mm; a mesma rampa impressa em pé vira uma parede quase vertical, sem degrau visível — mas aí ela precisa de suporte (capítulo 6) e a base fica menor. Vale quando a face que importa pode ficar vertical ou deitada na mesa. Não vale quando girar a peça cria um balanço pior que o degrau, ou quando a peça precisa da orientação original por resistência (capítulo 5.6). Antes de girar, olhe a peça na Preview com o controle de camadas: o fatiador mostra os degraus antes de imprimir.

**3. Camada mais fina na peça inteira (o mais simples, o mais caro).** Baixar a altura de camada de 0,2 mm para 0,12 mm reduz todos os degraus quase pela metade — mas aumenta o número de camadas em ~67%, e o tempo sobe junto. Vale para peças pequenas de exposição (um busto, uma miniatura), onde a qualidade manda e o tempo é curto. Não vale para peças grandes ou funcionais: o ganho visual não paga as horas a mais. E há um limite: abaixo de 0,08 mm com bico de 0,4 mm, a camada fica tão fina que qualquer variação de fluxo aparece — o acabamento piora em vez de melhorar (capítulo 4.2).

**4. Lixar depois (o único que apaga o degrau por completo).** Quando o degrau precisa sumir de verdade — uma peça de exposição, um presente — o acabamento é manual: lixa 220 para tirar o degrau, 400 para uniformizar, e primer ou verniz para selar (capítulo 9.13). O custo é o seu tempo, não o da impressora. Para peças pintadas, é o caminho padrão: a tinta esconde o que resta do degrau.

O que **não** resolve o efeito escada: o **ironing** (capítulo 4.14) só alisa superfícies planas no topo — numa curva, não há superfície plana para passar o ferro. O **fuzzy skin** (capítulo 9.10) esconde o degrau atrás de uma textura, mas troca um defeito por outro: a peça fica áspera em toda a superfície. E **mais paredes** não mudam nada — o degrau está na geometria das camadas, não na espessura da parede. Se alguém sugerir "aumenta a temperatura" para o efeito escada, ignore: temperatura muda adesão entre camadas, não a forma delas.

Há dois casos em que o degrau incomoda além da aparência. O primeiro é o **texto em superfície inclinada**: letras gravadas numa rampa ou num domo saem deformadas pelos degraus — cada letra vira uma escadinha, e o texto fica ilegível mesmo com camada fina. Se o modelo tem texto, coloque-o numa face plana e vertical (capítulo 2.10, gizmos) ou grave-o numa placa separada, deitada na mesa. O segundo é a **superfície que guia alguma coisa**: uma rampa por onde outra peça desliza, um encaixe curvo, um trilho. Ali o degrau não é estética — é atrito: a peça guiada trava em cada degrau. Nesses casos, a solução é a altura de camada variável no trecho do contato, ou lixar só o trecho (capítulo 9.13) — e, no desenho, preferir ângulos acima de 45°, onde o degrau já é discreto pela tabela acima. Uma rampa de 30° que guia uma peça é um problema; a mesma rampa de 50° é só um acabamento.

> **Dica:** antes de imprimir, confira o efeito escada na Preview: arraste a barra de camadas até o topo da curva e olhe de lado. Os degraus aparecem no modelo fatiado exatamente como vão sair na peça — é a prévia mais fiel que existe. Se o degrau incomodar na Preview, vai incomodar na peça; se não incomodar na Preview, não vai incomodar depois. Cinco segundos de olhar valem uma impressão inteira.

> **Atenção:** não persiga degraus invisíveis. O efeito escada só importa na superfície que alguém vai ver e tocar. Degrau na base (que fica na mesa), no interior (que ninguém vê) ou numa peça funcional (onde a resistência manda) não é problema — é geometria. Suavizar tudo custa tempo em toda impressão; suavizar só a face visível custa tempo só nela. A diferença entre um iniciante e um experiente, aqui, é saber qual face importa.

# Capítulo 10 — Multicolor e AMS: cores, trocas e desperdício

## 10.1 A aba Multimaterial

A aba Multimaterial controla o que acontece quando a impressão usa mais de um filamento — seja para cores, seja para material de suporte. Os valores abaixo são os do perfil **0.20mm Standard @BBL X1C**.

![Aba Multimaterial: torre de purga, filamento por função, prevenção de vazamento e descarga](imagens/cap-10-01.png)

## 10.2 Prime tower — a torre de purga

| Parâmetro | Valor padrão |
|---|---|
| Enable | Marcado |
| Skip points | Marcado |
| Enable tower interface features | Desmarcado |
| Internal ribs | Desmarcado |
| Width | 35 mm |
| Brim width | ~3 mm |
| Infill gap | 150% |
| Wall type | Rib |
| Extra rib length | 0 mm |
| Rib width | 8 mm |
| Fillet wall | Marcado |
| No sparse layers (beta) | Desmarcado |
| Combine sparse layers | Desmarcado |

A torre de purga (prime tower) é uma torre impressa ao lado da peça, onde o bico "limpa" e estabiliza o fluxo a cada troca de filamento. Sem ela, a primeira linha depois da troca sai com a cor misturada ou com falha. A largura padrão é 35 mm — suficiente para purgar e estabilizar.

O **Skip points** (marcado) faz a torre pular as camadas que não precisam de purga (quando a troca não acontece naquela camada), economizando filamento. O **Wall type** Rib usa paredes com nervuras, que dão estabilidade à torre sem gastar muito material.

**Exemplo:** uma peça com 3 cores e 100 trocas de filamento usa mais filamento na torre e na purga do que na peça em si. É o custo da impressão multicolor — e o motivo pelo qual vale agrupar as cores por camada (pintar por camada em vez de por objeto) sempre que possível.

## 10.3 Filament for Features — qual filamento faz o quê

| Parâmetro | Valor padrão |
|---|---|
| Outer walls | Default |
| Inner walls | Default |
| Infill | Default |
| Internal solid infill | Default |
| Top surface | Default |
| Bottom surface | Default |
| Wipe tower | Default |

Aqui você decide qual filamento imprime cada parte da peça: as paredes externas com o filamento 1, o preenchimento com o filamento 2 (mais barato), o topo com o filamento 3. É o recurso que permite imprimir uma peça com o exterior em PLA colorido e o interior em PLA barato — ou com o suporte em material solúvel (Capítulo 6).

## 10.4 Ooze prevention e Flush options

| Parâmetro | Valor padrão |
|---|---|
| Enable (ooze prevention) | Desmarcado |
| Flush into objects' infill | Desmarcado |
| Flush into objects' support | Marcado |

O **Ooze prevention** (desmarcado) reduz a temperatura do bico parado, para ele não vazar filamento enquanto espera a vez. O **Flush into objects' support** (marcado) usa o suporte como lugar de purga: em vez de jogar filamento fora na torre, o programa purga dentro do suporte — que vai para o lixo de qualquer jeito. É uma economia real em impressões multicolor com suporte.

## 10.5 O AMS e o mapeamento de filamento

O AMS (Automatic Material System) da Bambu é o alimentador de até 4 rolos (16 com 4 unidades em cadeia). Na aba Prepare, cada posição do AMS aparece como um slot numerado — e o diálogo Print plate mostra o mapeamento: qual filamento do projeto vai para qual slot do AMS.

Quando o mapeamento não bate (o projeto pede PLA Basic e o slot tem PETG), o filamento aparece com o ponto de exclamação vermelho que vimos no Capítulo 1.6 — e o botão Send fica cinza até você corrigir. Clique no filamento no diálogo e escolha o slot certo.

**Exemplo:** projeto com 2 cores (preto e branco) e AMS com 4 slots: coloque o preto no slot 1, o branco no slot 2 e deixe os outros dois livres. O programa purga a troca entre eles na torre — e o tempo de impressão quase dobra em relação à versão de uma cor só. Multicolor é bonito; barato, não é.

## 10.6 Sem AMS: o que ainda dá para fazer

Sem AMS, o OrcaSlicer ainda permite multicolor manual: o programa pausa a impressão na camada escolhida (comando de pausa no G-code) e você troca o filamento na mão. É o jeito de imprimir uma peça com a base de uma cor e o topo de outra, sem nenhum acessório.

Para pausar: na aba Preview, arraste o controle de camada até a camada da troca, clique com o botão direito no controle e escolha "Add pause". O programa insere o comando de pausa no G-code — e a impressora para e espera você trocar o filamento.

> **Dica:** a troca manual funciona melhor com camadas grossas e trocas poucas (1–3). Para muitas trocas, o AMS (ou a paciência) é obrigatório.

## 10.7 Volumes de purga: quanto filamento vai para o lixo

Cada troca de filamento purga uma quantidade de material para limpar o bico da cor anterior. O volume de purga é configurado no diálogo de impressão (ou nas configurações de purga do AMS) e depende da combinação de cores:

| Troca | Volume típico | Por quê |
|---|---|---|
| Claro → escuro | Pouco (~100 mm³) | O escuro cobre o claro fácil |
| Escuro → claro | Muito (~300–500 mm³) | O escuro contamina o claro |
| Cor → cor parecida | Médio (~150 mm³) | Pouca contaminação visível |
| PLA → material de suporte | Médio (~200 mm³) | Materiais diferentes não se misturam bem |

**Exemplo:** uma peça com 100 trocas de preto para branco purga ~40 g de filamento — mais que a peça inteira (16 g). É por isso que, em multicolor, a ordem das cores importa: agrupe as trocas por camada e coloque as cores claras por último, quando possível.

> **Dica:** o volume de purga pode ser reduzido com a torre de purga menor e com o "Flush into objects' infill" (Capítulo 10.4), que joga a purga dentro do preenchimento. Mas não zere a purga: a contaminação de cor é pior que o desperdício.

## 10.8 Mapeamento de filamento passo a passo

Quando o diálogo Print plate mostra o ponto de exclamação vermelho no filamento, o mapeamento está errado. Para corrigir:

1. No diálogo Print plate, clique no filamento com o aviso.
2. O programa mostra os slots do AMS (ou os filamentos carregados) — escolha o slot com o filamento certo.
3. Se o filamento certo não estiver em nenhum slot, troque o rolo na impressora e clique no botão de atualizar (a seta circular ao lado do seletor de impressora).
4. O aviso some e o botão Send fica disponível.

**Exemplo:** o projeto pede "PLA Basic" e o AMS tem "PLA Basic preto" no slot 1 e "PETG" no slot 2. O programa pode não reconhecer "PLA Basic preto" como "PLA Basic" — clique no filamento e escolha o slot 1 manualmente. O nome não precisa ser igual; o material e a cor precisam.

---

## 10.9 Pintura de cores: pincel, altura e preenchimento

A pintura de cores (ferramenta Paint → Colour) é como se pinta um modelo 3D no OrcaSlicer. São quatro ferramentas:

| Ferramenta | O que faz |
|---|---|
| **Brush (pincel)** | Pinta a face onde o pincel toca, com tamanho ajustável |
| **Fill (preenchimento)** | Pinta a região inteira delimitada por arestas (como o balde de tinta) |
| **Height range** | Pinta tudo entre duas alturas — ideal para faixas e letras em relevo |
| **Smart fill** | Detecta regiões planas e pinta cada uma com uma cor |

O fluxo de trabalho: selecione o filamento (cor) na paleta, escolha a ferramenta, pinte o modelo. Cada cor pintada vira uma troca de filamento na impressão — e cada troca custa purga (capítulo 10.7). Por isso, pinte com economia: duas ou três cores por peça é o ponto doce; cinco cores já dobram o tempo e o desperdício.

**Exemplo:** um chaveiro com o nome em relevo. Com Height range, selecione a altura das letras e pinte de branco; o resto fica preto. Uma troca de filamento por camada nas camadas das letras — e o nome sai branco sobre o preto, sem AMS complicado.

> **Dica:** antes de pintar, confira a vista da Preview por cor (Colour scheme → Filament). É ali que você vê se a pintura ficou onde queria — e quantas trocas ela vai custar. Se a pintura gerou 40 trocas, volte e simplifique: pinte por Height range em vez de pincel livre.

## 10.10 Purga: a matemática do desperdício

Cada troca de filamento gera purga — o filamento da cor anterior que precisa sair do bico antes da nova cor entrar. A purga vai para dois lugares: a **torre de purga** (prime tower) e o **poço de purga** (o "cocô" de filamento que a impressora expele na lateral). Os volumes são configuráveis na aba Multimaterial → Flush options:

| Parâmetro | Padrão | O que faz |
|---|---|---|
| Flush volume (multiplicador) | 1,0 | O volume de purga por troca (multiplica a tabela de cores) |
| Flush into infill | Desmarcado | Purga dentro do preenchimento, em vez de na torre |
| Flush into support | Desmarcado | Purga dentro do suporte |

A regra prática: **trocar de preto para branco custa mais purga que de branco para preto** — o preto contamina o branco, o branco quase não contamina o preto. A tabela de flush do programa já leva isso em conta: a purga de preto→branco é maior que a de branco→preto. Se você pintar a peça com as cores em ordem (do claro para o escuro), a purga total cai.

**O que é:** o filamento descartado a cada troca de cor. **Quando mexer:** quando o desperdício incomodar — reduza o multiplicador com cuidado, ou ligue Flush into infill. **Valor inicial:** 1,0. **Exemplo:** uma peça em duas cores com 20 trocas. Com flush 1,0, a purga é de ~15 g — quase o peso da peça. Com Flush into infill ligado, parte dessa purga vai para dentro do preenchimento (onde ninguém vê) e o desperdício cai pela metade.

> **Atenção:** flush baixo demais contamina a cor nova: o branco sai cinza, o amarelo sai esverdeado. Se a cor nova sair manchada, o problema é purga insuficiente — suba o multiplicador para 1,2 ou 1,5 e teste de novo. A economia de purga tem limite: a cor precisa sair limpa.

## 10.11 Pausa manual e troca de filamento sem AMS

Sem AMS, a impressão multicolor ainda é possível — com pausa manual. O OrcaSlicer insere uma pausa no G-code numa camada escolhida: a impressora para, você troca o filamento na mão, aperta continuar, e a impressão segue com a cor nova. O comando fica na aba Others → G-code output, ou no menu de contexto da barra de camadas da Preview (clique com o botão direito na camada → Add pause).

O passo a passo:

1. Fatie a peça e abra a Preview.
2. Na barra de camadas (à direita), encontre a camada onde a cor muda.
3. Clique com o botão direito → **Add pause**.
4. Fatie de novo e envie para a impressora.
5. Na hora da pausa, troque o filamento, purgue o resto da cor antiga na mão (extruda um pouco até sair a cor nova limpa) e continue.

**O que é:** a troca de cor manual, sem AMS. **Quando mexer:** quando quiser duas cores sem ter AMS. **Valor inicial:** uma pausa por mudança de cor. **Exemplo:** o chaveiro do capítulo 10.9 (nome branco sobre base preta). Uma pausa na camada das letras: troca o preto pelo branco, continua — e o nome sai branco. Duas cores, zero purga, zero torre.

> **Dica:** a pausa manual funciona melhor quando a troca é por camada inteira (a peça inteira muda de cor a partir dali). Trocar de cor várias vezes no meio da mesma camada, sem AMS, é impraticável — cada troca é uma pausa, e a peça esfria entre elas.

## 10.12 AMS: carregar, descarregar e secar os rolos

O AMS (Automatic Material System) da Bambu Lab é a caixa com até 4 rolos que troca o filamento sozinha. No OrcaSlicer, o AMS aparece na aba Device (quando a impressora está conectada) e no mapeamento de filamento (capítulo 10.8). O essencial para o dia a dia:

- **Carregar:** empurre o filamento até o AMS "pegar" — ele puxa sozinho até o bico. O AMS identifica o filamento pelo RFID (rolos Bambu) ou você informa o tipo na tela.
- **Descarregar:** no Device, clique no slot e em Unload. Nunca puxe o filamento à força com o bico quente — o AMS tem o seu próprio ciclo de descarga.
- **Secar:** o AMS não seca o filamento — ele só guarda. Rolos úmidos continuam úmidos dentro do AMS. Seque o rolo antes de colocar no AMS (capítulo 8.15).
- **Filamento quebrado dentro do AMS:** acontece com PLA velho e quebradiço. O AMS avisa o erro no Device; o procedimento é abrir a tampa, retirar o pedaço e carregar de novo. Não force: o tubo interno do AMS é delicado.
- **Um AMS, quatro rolos; dois AMS, oito:** a X1 Carbon aceita até 4 unidades de AMS (16 rolos). Para a maioria dos projetos, um AMS basta — 4 cores cobrem quase tudo.

**Exemplo:** você quer imprimir um letreiro em 3 cores (preto, branco e vermelho). Carregue os três rolos no AMS (slots 1, 2 e 3), mapeie cada cor no OrcaSlicer (capítulo 10.8) e imprima. O AMS troca sozinho — e a única coisa que você faz é retirar a torre de purga no final.

> **Dica:** deixe sempre um slot do AMS com o filamento que você mais usa (o PLA preto, por exemplo). Assim, as impressões de uma cor só não precisam de mapeamento — o programa usa o slot 1 por padrão.

## 10.13 A torre de purga: tamanho, posição e quando desligar

A **prime tower** (torre de purga) é a torre impressa ao lado da peça em impressões multicolor: a cada troca de filamento, o bico purga o resto da cor anterior na torre, em vez de na peça. Os ajustes ficam na aba Multimaterial:

| Parâmetro | Padrão | O que faz |
|---|---|---|
| Prime tower width | 30 mm | A largura da torre (maior = mais purga por camada) |
| Prime tower position | Automática | Onde a torre fica na mesa |
| Prime volume | 45 mm³ | O volume purgado na torre a cada troca |

**O que é:** a torre onde o bico limpa a cor anterior. **Quando mexer:** quando a torre cair (aumente a largura ou a base) ou quando ela gastar filamento demais (diminua o prime volume com cuidado). **Valor inicial:** o do perfil. **Exemplo:** uma peça em 3 cores com 30 trocas. A torre consome ~20 g de filamento — quase o peso da peça. Com Flush into infill ligado e a torre desligada, o desperdício cai para ~5 g — mas a cor pode sair contaminada nas primeiras camadas de cada troca.

Quando desligar a torre: peças com poucas trocas (2–3), peças com preenchimento denso (que absorve a purga) e peças onde a contaminação de cor não importa (o interior, por exemplo). Quando manter: peças com muitas trocas, peças com cores claras (o branco mostra qualquer contaminação) e peças de exposição.

> **Dica:** a torre de purga também serve como "sentinela": se a torre cair ou sair mal impressa, a peça provavelmente também está com problema — a torre é impressa nas mesmas condições. Olhe a torre durante a impressão: ela conta o que está acontecendo com a peça.

## 10.14 O que o AMS não aceita: TPU, filamento abrasivo e o carretel externo

O AMS (capítulos 10.5 e 10.12) é um alimentador: ele empurra o filamento por tubos, por um distribuidor (hub) e por engrenagens, com curvas fechadas no caminho. Filamento rígido e liso passa sem sentir. Mas três tipos de filamento não passam bem — e insistir neles é a forma mais rápida de travar o AMS no meio de uma impressão. A regra é simples: **o AMS foi feito para filamento rígido; o que foge disso vai pelo carretel externo**.

**O que é:** os limites do AMS — o que ele não alimenta direito e a alternativa (o carretel externo, atrás da impressora). **Quando mexer:** quando o filamento for flexível, abrasivo ou o rolo não couber no AMS. **Valor inicial:** filamento rígido no AMS; TPU e abrasivo no carretel externo. **Exemplo:** uma capa de celular em TPU (o exemplo do capítulo 3.8). No AMS, o TPU dobra dentro do tubo e a impressão para na segunda camada, com o AMS acusando falha de carga. No carretel externo, com 25 mm/s e retração de 0,5 mm, a mesma capa sai inteira em 40 minutos.

**TPU — o caso mais claro: não vai no AMS.** O TPU é flexível: quando o AMS empurra, o filamento dobra dentro do tubo em vez de avançar — como empurrar uma corda. O resultado é a falha de carga no meio da impressão, ou o filamento enrolado dentro do distribuidor, que exige desmontar o AMS para tirar. A Bambu Lab não recomenda TPU no AMS, e o motivo é mecânico, não de ajuste: nenhum parâmetro do fatiador resolve um filamento que dobra no tubo. A saída é o **carretel externo**: a X1 Carbon tem um suporte de rolo atrás da impressora, e o filamento vai direto para a entrada da extrusora, sem passar pelo AMS. No fatiador, nada muda — o perfil de TPU é o mesmo; o que muda é o caminho físico do filamento. E o TPU tem as suas próprias regras, que já apareceram neste guia: imprima devagar (25–40 mm/s, capítulo 7.8), com retração curta (0,5–1 mm, capítulo 11.22) e o filamento seco (50 °C por 4–6 horas, capítulo 8.15) — TPU úmido dobra ainda mais fácil.

**Filamento abrasivo — vai no AMS, mas cobra o preço.** PA-CF, PET-CF, PLA-CF e os filamentos com madeira ou brilho (glow) têm partículas duras que desgastam tudo o que tocam: o bico (capítulo 3.8 — use bico de aço endurecido), os tubos de PTFE e as engrenagens internas do AMS. O AMS aceita esses filamentos e imprime com eles — mas cada metro que passa lixa um pouco as peças internas, e o desgaste aparece como falha de carga intermitente meses depois, quando já não dá para saber a causa. Para uso ocasional (uma peça em PA-CF por mês), o AMS aguenta sem drama. Para uso frequente, o carretel externo poupa o AMS: o filamento abrasivo passa só pelo tubo curto até a extrusora, e o bico de aço endurecido faz o resto do trabalho. A conta é prática: trocar um tubo de PTFE é barato; abrir o AMS para trocar engrenagem gasta é um trabalho.

**Rolos que não cabem — o problema que parece bobo e trava tudo.** O AMS foi desenhado para rolos de 1 kg no padrão Bambu. Três casos dão problema: **rolo de papelão** (o papelão solta pó e fibra, que entopem o caminho, e o rolo escorrega nos roletes — use os anéis adaptadores ou transfira o filamento para um carretel plástico); **rolo maior que 1 kg ou mais largo** (não fecha a tampa do AMS — e a tampa precisa fechar, porque o AMS também seca o filamento); e **filamento mal enrolado** (o rolo com voltas cruzadas trava no meio da impressão, com o AMS puxando e o rolo não girando). Nenhum desses é defeito do AMS: é o rolo errado para o compartimento. O carretel externo aceita rolos de vários tamanhos e não tem tampa para fechar — é o lugar desses casos.

| Filamento / rolo | No AMS? | Por quê | O que fazer |
|---|---|---|---|
| PLA, PETG, ABS, ASA | Sim | Rígido e liso — o caso para o qual o AMS foi feito | Use o AMS normalmente |
| TPU | Não | Flexível — dobra no tubo e trava | Carretel externo, 25–40 mm/s, retração 0,5–1 mm |
| PA-CF, PET-CF, PLA-CF | Sim, com ressalva | Abrasivo — desgasta tubos e engrenagens do AMS | Uso ocasional no AMS; uso frequente no carretel externo + bico de aço |
| Madeira, glow | Sim, com ressalva | Abrasivo leve — mesmo raciocínio do CF | Igual ao CF |
| Rolo de papelão | Com adaptador | Solta pó, escorrega nos roletes | Anéis adaptadores ou transferir para carretel plástico |
| Rolo maior que 1 kg | Não | Não cabe / não fecha a tampa | Carretel externo |

**Como usar o carretel externo, na prática.** O suporte fica atrás da impressora: encaixe o rolo, passe o filamento pelo tubo até a entrada da extrusora e selecione o filamento na tela da impressora. No OrcaSlicer, o fatiamento é igual — o programa não sabe (nem precisa saber) onde o rolo está fisicamente; o perfil de filamento é o mesmo. Duas diferenças para lembrar: **o carretel externo não seca o filamento** — o AMS tem dessecante e controle de umidade, o suporte externo não; se o filamento for sensível à umidade (nylon, TPU), seque antes de usar (capítulo 8.15). E **não há troca automática de cor** no carretel externo: uma impressão multicolor com o rolo externo precisa de pausa manual (capítulo 10.11) — o AMS é o que faz a troca sozinha. Para uma peça de uma cor só, isso não faz diferença nenhuma.

E se o AMS engasgar com um filamento bom, que deveria passar? Antes de culpar o filamento, confira três coisas, nesta ordem: o **rolo está bem assentado** nos roletes (um rolo torto ou mal encaixado gira aos trancos e o AMS interpreta como falha); o **tubo de PTFE está sem dobra fechada** (o tubo que sai do AMS faz uma curva até a impressora — se ele dobrou em ângulo agudo, o filamento trava ali, não no AMS); e o **dessecante do AMS** (o AMS seco alimenta melhor: filamento úmido fica mais flexível e mais propenso a dobrar no caminho — capítulo 8.10). Nove em dez "falhas do AMS" são uma dessas três — e nenhuma delas é o filamento errado. O filamento errado é o que falha sempre, do mesmo jeito, no mesmo lugar; o resto é caminho.

> **Dica:** se o AMS acusar falha de carga e você não souber por quê, tire o rolo e olhe a ponta do filamento: se ela estiver dobrada em "L" ou mastigada pelas engrenagens, o filamento dobrou no tubo — é o sintoma clássico de TPU (ou de PLA muito úmido e quebradiço) no AMS. Troque para o carretel externo e o problema some na hora. E guarde o rolo que deu problema com uma etiqueta: "só externo".

> **Atenção:** nunca force o filamento no AMS — nem empurrando com a mão, nem mandando carregar de novo várias vezes seguidas. Cada tentativa mói um pouco mais o filamento dentro do distribuidor, e o pedaço que fica lá dentro é o que exige desmontar o AMS. Se a carga falhar duas vezes, pare, tire o rolo e olhe o caminho do filamento: o problema está visível em nove de dez casos — tubo dobrado, ponta mastigada ou rolo travado.

# Capítulo 11 — 20 problemas comuns, com causa e solução

Cada problema abaixo segue o mesmo formato: **sintoma**, **causa provável** e **solução**. Comece sempre pela solução mais simples e barata — na maioria dos casos, o problema está no filamento, na primeira camada ou em um parâmetro que você acabou de mudar.

## 11.0 Como diagnosticar: o método em três perguntas

Antes de abrir a lista de problemas, faça três perguntas. Elas resolvem metade dos casos sem precisar ler nenhuma ficha:

**1. O problema apareceu de repente ou sempre existiu?** Se apareceu de repente, algo mudou: o filamento (rolo novo, rolo úmido), a temperatura ambiente, o bico (gasto ou entupido) ou um parâmetro que você mexeu. Volte o que mudou. Se sempre existiu, é configuração — e a ficha certa está abaixo.

**2. O problema está em toda a peça ou só em um lugar?** Em toda a peça, o culpado é um ajuste global (temperatura, fluxo, velocidade). Só em um lugar (um canto, uma altura, uma face), o culpado é local (suporte, costura, orientação, resfriamento).

**3. O problema se repete com outro filamento e outro modelo?** Se sim, o problema está na impressora (bico, mesa, mecânica). Se não, está no filamento ou no modelo — e a solução é calibrar o filamento (Capítulo 8) ou reparar o modelo.

**Exemplo:** a peça saiu com fios. Pergunta 1: apareceu de repente? Sim — troquei o rolo ontem. Pergunta 2: em toda a peça? Sim. Pergunta 3: com outro filamento? Não testei. Diagnóstico: o rolo novo está úmido ou precisa de mais retração. Ação: secar o filamento e, se persistir, subir a retração (ficha 11.2). Tempo total de diagnóstico: dois minutos — contra horas tentando ajustar parâmetros no escuro.

> **Dica:** guarde uma peça boa de referência — o cubo de calibração do Projeto 1, por exemplo. Quando um problema aparecer, imprima o cubo: se o cubo sair bom, o problema está no modelo novo; se o cubo sair ruim, o problema está na impressora ou no filamento. É o teste mais rápido que existe.

## 11.1 A peça não gruda na mesa

**Sintoma:** a primeira camada solta, enrola no bico ou a peça descola no meio da impressão.

**Causa provável:** mesa suja ou com gordura, primeira camada rápida demais, temperatura da mesa baixa, ou Z-offset alto (bico longe demais da mesa).

**Solução:** lave a mesa com água e detergente neutro (nada de álcool isopropílico em placa PEI — ele deixa resíduo), seque bem e tente de novo. Reduza a First layer speed para 30 mm/s. Confira se a placa selecionada em Plate Settings é a que está na impressora — a temperatura da mesa muda com a placa (Capítulo 8.2). Se nada resolver, um brim de 5 mm (Capítulo 9.3) segura quase tudo.

## 11.2 Fios finos entre as partes (stringing)

**Sintoma:** teias finas de plástico ligando uma parte à outra, como teia de aranha.

**Causa provável:** retração curta demais, temperatura alta demais ou filamento úmido.

**Solução:** suba a retração de 0,8 para 1,2 mm (Capítulo 8.5) e o wipe para 3 mm. Se não resolver, baixe o bico 5 °C. Se ainda persistir, seque o filamento: PLA úmido faz fios que nenhum ajuste tira. O teste de Retraction do menu Calibration acha o valor mínimo sem fios.

## 11.3 Cantos inchados e falhas no início da linha

**Sintoma:** os cantos da peça têm uma bolha de plástico, ou falta plástico logo depois do canto.

**Causa provável:** pressure advance desajustado — a pressão do bico não acompanha a aceleração.

**Solução:** rode o teste de Pressure advance (Capítulo 8.7) e anote o valor no filamento. Cantos inchados pedem um PA maior (de 0,02 para 0,03); cantos com falha pedem um PA menor (de 0,02 para 0,01).

## 11.4 Topo com furinhos ou com o preenchimento aparecendo

**Sintoma:** o topo da peça mostra buracos ou o desenho do preenchimento por baixo.

**Causa provável:** poucas camadas sólidas de topo, ou fluxo baixo no topo.

**Solução:** aumente as Top shell layers de 5 para 6 ou 7 (Capítulo 5.3). Se o problema for fluxo, suba o Top surface flow ratio de 1 para 1,05. Confira também o Flow ratio do filamento com o teste de Flow ratio (Capítulo 8.7).

## 11.5 Peça empenada (warping)

**Sintoma:** os cantos da peça levantam da mesa durante a impressão, e a base fica torta.

**Causa provável:** contração do plástico ao esfriar — comum em ABS, ASA e PETG, raro em PLA.

**Solução:** use brim de 8 mm ou raft de 3 camadas (Capítulos 9.3 e 6.4). Para ABS/ASA, feche a impressora (ou a câmara) e desligue o ventilador de peça. Se a peça for grande e plana, imprima com a mesa 5 °C mais quente.

## 11.6 Camadas deslocadas (layer shift)

**Sintoma:** a peça sai "cortada" — uma parte deslocada para o lado a partir de certa altura.

**Causa provável:** o bico bateu na peça (empenamento, suporte solto, ou peça que soltou da mesa), ou a correia/mecânica falhou.

**Solução:** confira se a peça está bem grudada (11.1) e se não há suporte solto no caminho do bico. Reduza a Travel speed e a aceleração (Capítulo 7.5). Se o deslocamento se repete na mesma altura, verifique as correias e as polias da impressora.

## 11.7 Sub-extrusão: falhas e paredes fracas

**Sintoma:** a peça tem falhas, linhas separadas e parece frágil; o topo tem buracos.

**Causa provável:** fluxo baixo, bico parcialmente entupido, filamento com diâmetro menor que o configurado, ou velocidade acima do limite volumétrico.

**Solução:** confira o diâmetro real do filamento com o paquímetro e corrija no editor (Capítulo 3.4). Faça o teste de Max flowrate (Capítulo 8.7) e veja se a velocidade pedida passa do limite. Se o bico estiver entupido, faça uma limpeza a frio (cold pull) com nylon ou PLA.

## 11.8 Sobre-extrusão: peça inchada e áspera

**Sintoma:** a peça sai maior que o modelo, com superfície áspera, bolhas e o bico arrastando no topo.

**Causa provável:** fluxo alto demais, ou temperatura alta demais.

**Solução:** rode o teste de Flow ratio (Capítulo 8.7) e ajuste — por exemplo, de 0,98 para 0,95. Baixe o bico 5 °C. Se o topo estiver áspero, ative o ironing (Capítulo 4.6).

## 11.9 Pé de elefante

**Sintoma:** a base da peça é visivelmente mais larga que o resto.

**Causa provável:** a primeira camada foi esmagada contra a mesa (bico perto demais) ou a mesa está quente demais.

**Solução:** aumente o Elephant foot compensation de 0,15 para 0,2–0,3 mm (Capítulo 4.5). Confira a temperatura da mesa para a placa usada (Capítulo 8.2). Se a base estiver muito espalhada, o Z-offset está baixo — suba o bico um pouco.

## 11.10 Costura visível no meio da peça

**Sintoma:** uma linha vertical de marquinhas numa face visível.

**Causa provável:** a Seam position está no lugar errado para aquela peça.

**Solução:** mude a Seam position para Rear (a costura vai para o fundo) ou pinte a costura num canto (ferramenta de pintura de costura). Para peças cilíndricas, teste o Scarf joint seam (beta) — Capítulo 4.4.

## 11.11 Suporte que não sai (ou que sai junto com a peça)

**Sintoma:** o suporte está soldado na peça, ou arranca um pedaço dela ao remover.

**Causa provável:** Top Z distance zerada ou pequena demais, ou XY distance pequena.

**Solução:** suba a Top Z distance para 0,25 mm e a Support/object XY distance para 0,4 mm (Capítulo 6.5). Se a superfície apoiada ficar ruim, aumente as Top interface layers para 3 em vez de diminuir a folga.

## 11.12 Suporte que não sustenta (superfície com fios)

**Sintoma:** a superfície apoiada sobre o suporte sai com fios soltos e buracos.

**Causa provável:** Top Z distance grande demais, ou poucas interface layers.

**Solução:** diminua a Top Z distance para 0,15 mm e suba as Top interface layers para 3. Se o suporte for do tipo árvore, confira se os galhos chegam até a área — às vezes é preciso pintar suporte manual (Capítulo 6.7).

## 11.13 Pontes caindo (bridging ruim)

**Sintoma:** a ponte (trecho impresso no ar) cai no meio, formando uma cortina de fios.

**Causa provável:** velocidade de ponte alta, resfriamento fraco ou ponte longa demais.

**Solução:** reduza a Bridge speed para 25–30 mm/s e suba o ventilador para o máximo na ponte. Se a ponte tiver mais de 30 mm, considere girar a peça ou colocar suporte.

## 11.14 Ringing (ondulação nas paredes)

**Sintoma:** linhas onduladas nas paredes, sempre depois de um canto ou detalhe — como um eco.

**Causa provável:** vibração da impressora em aceleração alta.

**Solução:** reduza a aceleração da parede externa (de 5000 para 3000 mm/s²) e o jerk (de 9 para 6 mm/s) — Capítulo 7.5. Se a impressora tiver Klipper, rode o teste de Input Shaping do menu Calibration.

## 11.15 Bico entupido no meio da impressão

**Sintoma:** a extrusão para de repente, o extrusor faz "tec-tec" e a peça continua oca.

**Causa provável:** filamento com sujeira, temperatura baixa para o material, ou retração excessiva puxando filamento derretido para a zona fria.

**Solução:** pare a impressão, esquente o bico 10 °C acima da temperatura de impressão e empurre o filamento na mão. Se não sair, faça um cold pull. Reduza a retração se o entupimento se repetir no mesmo ponto.

## 11.16 Peça frágil, quebra entre camadas

**Sintoma:** a peça quebra com facilidade, sempre entre duas camadas.

**Causa provável:** temperatura baixa, resfriamento forte demais, ou filamento úmido.

**Solução:** suba o bico 5–10 °C e reduza o ventilador de peça. Para ABS/ASA, desligue o ventilador e feche a câmara. Se a peça precisa de força na direção Z, reoriente-a (Capítulo 5.6) — nenhuma temperatura resolve uma orientação errada.

## 11.17 Espaguete (a impressão virou uma massa de fios)

**Sintoma:** no meio da impressão, a peça soltou da mesa e o bico passou a depositar filamento no ar.

**Causa provável:** a peça descolou (11.1) ou o suporte caiu.

**Solução:** cancele a impressão — não há como salvar. Antes da próxima, resolva a aderência (lave a mesa, use brim, reduza a velocidade da primeira camada). Nas Bambu, o detector de espaguete (M981, visível no G-code) pode pausar sozinho.

## 11.18 Bolhas e estalos durante a impressão

**Sintoma:** o filamento estala ao sair do bico e a peça tem bolhas na superfície.

**Causa provável:** filamento úmido — água virando vapor dentro do bico.

**Solução:** seque o filamento (estufa a 45–50 °C por 4–6 horas para PLA, ou desidratador de filamento). Guarde os rolos em caixa fechada com sílica. Não adianta ajustar temperatura ou fluxo: filamento úmido só se resolve secando.

## 11.19 Furos menores que o modelo

**Sintoma:** um furo de 3 mm sai com 2,7 mm e o parafuso não entra.

**Causa provável:** contração do plástico e arredondamento do bico nas bordas do furo.

**Solução:** use o X-Y hole compensation (Capítulo 4.5): 0,1–0,2 mm devolve o furo ao tamanho certo sem redesenhar a peça. Para encaixes precisos, imprima um teste pequeno antes da peça final.

## 11.20 A impressão demora muito mais que o estimado

**Sintoma:** o tempo real é bem maior que os 36m23s da estimativa.

**Causa provável:** a estimativa não conta o aquecimento, a purga e as pausas — e a impressora pode estar mais lenta que o perfil (aceleração real menor que a configurada).

**Solução:** some 5–10 minutos de preparo (aquecimento + purga + nivelamento) ao tempo estimado. Se a diferença for maior, confira se a impressora está no modo silencioso (que reduz a velocidade) ou se o perfil de processo é de outra impressora.

---

## 11.21 Quando nada resolve: o checklist de 10 minutos

Se você passou por todos os 20 problemas acima e a peça continua saindo errada, o defeito provavelmente não está no parâmetro que você está mexendo. Faça este checklist, em ordem — ele resolve a maioria dos casos "misteriosos":

1. **O filamento está seco?** Estalos e bolhas durante a impressão denunciam umidade. Seque o rolo (capítulo 8.15) antes de mexer em qualquer parâmetro.
2. **O bico está gasto?** Bico de latão dura ~500 g de PLA e muito menos com filamento abrasivo (madeira, fibra de carbono, glow). Bico gasto alarga o furo e a extrusão fica imprecisa — nenhum parâmetro compensa.
3. **A mesa está limpa?** Gordura de dedo mata a aderência. Lave a mesa com água e detergente neutro, seque bem — e não toque na área de impressão depois.
4. **O modelo está certo?** Abra o STL num visualizador: paredes com espessura zero, faces invertidas e modelos não-manifold geram fatiamento estranho. O OrcaSlicer tem a ferramenta de reparo (clique com o botão direito no objeto → Fix model).
5. **O perfil é o certo?** Confira os três seletores da aba Prepare: impressora, filamento e processo. Um perfil de PETG com filamento PLA na máquina é o erro mais comum de quem troca de rolo sem trocar o perfil.
6. **A impressão anterior estava boa?** Se sim, o que mudou desde então? Filamento novo, bico novo, atualização do programa, mesa trocada — a mudança recente é a suspeita número um.
7. **O G-code é o que você acha que é?** Re-fatie. Um G-code antigo, de um perfil antigo, impresso por engano, explica defeitos que "não fazem sentido".
8. **A impressora está nivelada e as correias tensionadas?** Nivelamento e tensão de correia são físicos: nenhum parâmetro do fatiador corrige mesa torta ou correia frouxa.
9. **O ambiente mudou?** Corrente de ar, queda de temperatura ambiente, impressora perto de janela aberta — ABS e ASA sentem tudo isso. Feche a impressora (ou o cômodo) e teste de novo.
10. **Você mudou uma coisa de cada vez?** Se você mudou cinco parâmetros de uma vez, não sabe qual deles resolveu — ou piorou. Volte ao perfil padrão, confirme que a peça sai boa, e mude um parâmetro por vez.

> **Dica:** anote o que você mudou. Um caderno (ou um arquivo de texto) com "data, peça, filamento, o que mudou, o que aconteceu" vale mais que qualquer guia: em um mês, você tem o seu próprio manual de calibração — com os números da sua impressora, do seu filamento e do seu ambiente.

## 11.22 Defeitos por material: o que cada filamento faz de errado

Alguns defeitos são do material, não do perfil — e o diagnóstico muda conforme o filamento:

| Material | Defeito típico | Causa | Solução |
|---|---|---|---|
| PLA | Quebra entre camadas | Temperatura baixa ou ventilador forte demais | Suba 5–10 °C no bico |
| PLA | Fios (stringing) | Temperatura alta ou retração curta | Baixe 5 °C, suba a retração 0,2 mm |
| PETG | Fios abundantes | Filamento úmido (quase sempre) | Seque o rolo; suba a retração |
| PETG | Peça frágil | Ventilador forte demais | Baixe o ventilador para 30–50% |
| PETG | Gruda demais na mesa | Mesa lisa sem desmoldante | Cola bastão ou mesa texturizada |
| ABS / ASA | Empenamento | Resfriamento rápido ou corrente de ar | Feche a impressora; mesa a 100 °C |
| ABS / ASA | Rachadura entre camadas | Temperatura ambiente baixa | Impressora fechada; bico 250–260 °C |
| TPU | Enrosca na extrusora | Velocidade alta demais | 25–40 mm/s; retração mínima |
| TPU | Fios | Retração longa demais (puxa o filamento flexível) | Retração curta (0,5–1 mm) e lenta |
| PA (nylon) | Bolhas e estalos | Umidade (o nylon absorve muito rápido) | Seque 6–12 h a 70–80 °C antes de usar |
| PA (nylon) | Empenamento forte | Contração alta | Mesa 80–100 °C; impressora fechada |

A regra geral: **quando o defeito aparece só com um material, o problema é o material** — não o perfil geral. Troque o filamento por um PLA conhecido e imprima a mesma peça: se sair boa, o perfil está certo e o material precisa de ajuste (ou de secagem).

> **Dica:** tenha sempre um rolo de PLA "de referência" — um PLA de marca conhecida, seco e guardado. Ele é o seu controle: se a peça sair boa com ele e ruim com o outro filamento, o problema é o outro filamento. Sem um controle, você fica mexendo no perfil sem saber se o problema é o perfil ou o rolo.

## 11.23 O defeito que só aparece em peças grandes

Alguns defeitos não aparecem no cubo de calibração — só em peças grandes, depois de horas de impressão. Os três mais comuns:

- **Empenamento tardio:** a peça gruda bem nas primeiras horas e solta na hora 5. A causa é o resfriamento gradual da mesa nas bordas (a mesa é mais quente no centro) ou a contração acumulada do material. A solução é o brim largo (8–10 mm) e, para ABS/ASA, a impressora fechada.
- **Camada fraca no meio da peça:** uma camada que descola no meio de uma impressão longa, sem motivo aparente. A causa costuma ser uma variação de temperatura ambiente (o cômodo esfriou à noite) ou o filamento que absorveu umidade durante a impressão (o rolo ficou aberto por horas). A solução é a impressora fechada e o rolo seco.
- **O bico entope depois de horas:** o filamento degrada dentro do bico quente parado (em impressões com muitas pausas ou trocas). A solução é o **retraction** ajustado e, em impressões muito longas, uma purga periódica.

**Exemplo:** uma peça de 8 horas que falha na hora 6, sempre no mesmo lugar. O cubo de calibração sai perfeito — porque ele leva 30 minutos e não chega na condição que causa o defeito. O diagnóstico é imprimir a peça em duas metades (com a ferramenta Cut) e ver se a metade de baixo sai boa: se sair, o problema é o tempo — e a solução é dividir a peça ou melhorar o ambiente.

> **Dica:** para peças grandes, faça um "teste de escala": imprima a peça com 50% de escala (metade do tempo, um quarto do filamento) e veja se o defeito aparece. Se aparecer, o problema é o modelo ou o perfil — e você descobre em 2 horas, não em 8.

## 11.24 O filamento quebrou dentro do tubo (ou no AMS): como tirar e como evitar

**Sintoma:** no meio da impressão, a extrusora começa a estalar e a peça sai com falhas — ou para de sair filamento de uma vez, com o bico se movendo no ar. Ou, antes de começar: o AMS acusa falha de carga e o rolo não gira. Quando você puxa o filamento, ele vem só até certo ponto — e um pedaço ficou para trás, dentro do tubo de PTFE ou dentro do AMS.

**Causa provável:** o filamento quebrou. PLA velho ou úmido fica quebradiço como espaguete seco: ele aguenta o rolo parado, mas quebra na primeira curva fechada do tubo ou no distribuidor do AMS. Os culpados habituais, em ordem: **filamento úmido ou velho** (PLA aberto há semanas, PLA silk e PLA-CF são os mais frágeis — capítulo 3.15); **filamento parado carregado por dias** (o trecho dentro do tubo vai absorvendo umidade e ressecando, e quebra quando o AMS puxa de novo); **curva fechada no tubo** (o tubo de PTFE dobrado num ângulo agudo é o ponto onde o filamento quebra); e **impressão com muita retração** (o vai-e-vem constante fatiga o filamento no mesmo ponto, até ele partir — capítulo 8.5).

**Solução:** tire o pedaço antes de tentar imprimir de novo — um fragmento dentro do tubo trava a próxima carga também. O procedimento, do mais simples ao mais trabalhoso:

1. **Tente descarregar pela tela da impressora.** Pause a impressão (ou cancele, se ela já falhou) e peça o descarregamento (unload). Se o pedaço ainda estiver ao alcance das engrenagens, ele sai sozinho — é o caso mais comum, e resolve em um minuto.
2. **Se não sair, desconecte o tubo.** Solte o tubo de PTFE na ponta da extrusora e na ponta do AMS (os conectores são de encaixe rápido: empurre o anel e puxe o tubo). Com o tubo solto, empurre o fragmento para fora com um pedaço novo de filamento, como uma vareta — ou puxe com um alicate de bico fino, se a ponta estiver ao alcance. Não use nada de metal pontudo dentro do tubo: um risco no PTFE vira um ponto de atrito permanente.
3. **Se o pedaço estiver dentro do AMS,** abra a tampa, retire o rolo e olhe o caminho interno: o fragmento costuma estar no distribuidor (hub) ou na entrada de um dos tubos. Empurre-o para fora com um pedaço de filamento novo, no sentido da saída — nunca para dentro. Se ele estiver preso nas engrenagens, gire o rolete interno com a mão para liberar, sem forçar.
4. **Se o pedaço estiver dentro da extrusora ou do bico,** aqueça o bico até a temperatura de impressão do filamento e empurre um pedaço novo por cima: o filamento derretido empurra o fragmento para fora pelo bico. Se nem isso resolver, o caso virou entupimento — e o procedimento é o da ficha 11.15 (bico entupido).
5. **Depois de tirar, confira o tubo.** Um tubo de PTFE com a ponta mastigada ou com uma dobra marcada é o próximo ponto de quebra: corte a ponta danificada (2–3 cm, com corte reto) ou troque o tubo. Tubo barato quebrado duas vezes não é azar — é tubo gasto.

**Como evitar que aconteça de novo:** seque o filamento antes de usar (capítulo 8.15 — PLA a 45 °C por 4–6 horas tira a umidade que deixa ele quebradiço) e guarde o rolo fechado com sílica quando não estiver usando (capítulo 3.15). Não deixe filamento carregado no AMS por semanas sem imprimir: se a impressora vai ficar parada, descarregue o rolo. Evite curvas fechadas no tubo de PTFE — o tubo deve fazer curvas suaves, sem dobrar em ângulo agudo. E filamento sabidamente quebradiço (PLA silk, PLA-CF, um rolo velho que já quebrou uma vez) vai pelo carretel externo (capítulo 10.14): o caminho é mais curto e sem o distribuidor do AMS no meio.

Onde procurar, pelo sintoma — porque o lugar da quebra diz a causa:

| Onde quebrou | O que procurar | Causa mais provável |
|---|---|---|
| Na curva do tubo, perto do AMS | O tubo dobrado em ângulo agudo | Tubo mal posicionado |
| Dentro do AMS (distribuidor) | Ponta mastigada pelas engrenagens | Filamento flexível demais no AMS (TPU) ou rolo travado |
| Na entrada da extrusora | Fragmento curto, com a ponta amassada | Retração excessiva fatigando o filamento no mesmo ponto |
| Em qualquer lugar, com o rolo velho | Filamento que quebra ao dobrar com a mão | Rolo úmido ou velho — secar ou descartar |

Se o filamento quebrar ao dobrar com a mão — faça o teste: dobre um pedaço de 10 cm; PLA bom dobra e volta, PLA quebradiço estala e parte — o rolo está condenado para impressões longas, mesmo depois de seco. Secar devolve parte da flexibilidade, mas um rolo que já ficou quebradiço nunca volta a ser novo: use-o em peças curtas, no carretel externo, e compre o próximo rolo antes que ele acabe. E anote: rolos de PLA silk e de PLA com fibra são os que mais quebram — não por defeito, mas por natureza do material. Quem imprime muito com eles aprende a guardar o rolo fechado e a não deixar o filamento carregado parado.

Quando o fragmento não sai nem empurrando, o tubo é o problema: um tubo de PTFE velho fica com a parede interna áspera, e o fragmento trava no atrito em vez de deslizar. Nesse caso, não insista — troque o trecho do tubo. O tubo de PTFE é consumível e barato: corte um pedaço novo no mesmo comprimento, com as pontas retas (um corte torto deixa rebarba, e a rebarba é o próximo ponto de travamento). E, ao reconectar, empurre o tubo até o fundo do conector: um tubo mal encaixado deixa um degrau interno, e o filamento bate no degrau a cada carga. Se o mesmo tubo já travou duas vezes, troque o tubo inteiro, não só o trecho: o desgaste é no tubo todo, e o próximo travamento vai ser no trecho que você não trocou.

**Exemplo:** um rolo de PLA silk aberto há três semanas, carregado no AMS. Na terceira impressão, a extrusora estala e a peça falha na metade. O descarregamento não sai — o filamento quebrou dentro do tubo, na curva perto do AMS. Solução: desconectar o tubo, empurrar o fragmento com um pedaço novo de PLA, secar o rolo (45 °C, 4 horas) e, daí em diante, usar esse rolo só no carretel externo. Tempo total do conserto: dez minutos. Tempo perdido se tentasse "só mandar imprimir de novo": uma impressão falhada inteira — e o fragmento continuaria lá dentro.

> **Dica:** guarde um pedaço curto de filamento rígido (15 cm de PLA) ao lado da impressora, como "vareta de empurrar". Ele serve para empurrar fragmentos para fora do tubo e para testar se o caminho está livre: se a vareta passa do AMS até a extrusora sem travar, o caminho está limpo. É a ferramenta mais barata da bancada — e a que mais evita desmontagem.

> **Atenção:** se o filamento quebrou duas vezes no mesmo lugar, o problema não é o filamento — é o lugar. Um tubo dobrado, um conector com rebarba ou um rolete gasto do AMS quebram qualquer filamento, até o novo. Troque o trecho do tubo ou o conector antes de culpar o rolo: filamento bom em caminho ruim quebra igual.

# Capítulo 12 — Economia de filamento: onde cortar sem enfraquecer a peça

## 12.1 O custo de uma peça

Toda peça tem um custo de filamento — e o programa mostra ele antes de imprimir (Capítulo 1.5). O projeto de demonstração custa 0,26 (na moeda do perfil, com o PLA a 15,99/kg) e usa 16,20 g. A pergunta deste capítulo é: dá para gastar menos sem estragar a peça?

A resposta é sim, quase sempre — e os três maiores gastos são, nesta ordem: **preenchimento, paredes e suporte**. A tabela abaixo mostra o efeito de cada ajuste no projeto de demonstração (valores aproximados, com camada 0,2 mm):

| Ajuste | Filamento | Tempo | Efeito na peça |
|---|---|---|---|
| Padrão (2 paredes, 15% Grid) | 16,20 g | 36m23s | Referência |
| Infill 15% → 10% | ~15,1 g | ~34 min | Quase nenhum |
| Infill Grid → Lightning | ~13,8 g | ~33 min | Topo sustentado, miolo oco |
| Paredes 2 → 3 | ~17,5 g | ~39 min | Mais forte |
| Camada 0,2 → 0,28 mm | ~16,2 g | ~26 min | Menos detalhe, mesmo peso |
| Sem brim | ~16,0 g | ~36 min | Menos aderência |

**Exemplo:** o maior corte de filamento vem do preenchimento Lightning: ele imprime só o necessário para sustentar o topo, e o miolo fica praticamente oco. Para uma peça decorativa, a economia é de ~15% sem nenhuma perda visível.

## 12.2 Preenchimento: a densidade certa

A densidade de 15% do perfil Standard já é econômica. Subir para 30% ou 50% só vale quando a peça sofre esforço — e, mesmo assim, vale mais subir as paredes primeiro (Capítulo 5.2). A regra prática:

- Peça decorativa: 10–15% Grid ou Lightning.
- Peça funcional: 20–30% Grid ou Gyroid.
- Peça estrutural: 40%+ Gyroid ou Cubic, com 4 paredes.

> **Dica:** o padrão Lightning é o campeão de economia, mas não serve para peças que serão furadas ou rosqueadas depois — não há material onde o parafuso morder. Para essas, use 100% nas regiões de furo (pinte o modificador de preenchimento) e 15% no resto.

## 12.3 Paredes e cascas: menos, mas no lugar certo

Cada parede a mais custa filamento em toda a lateral da peça. Antes de aumentar as paredes, pergunte: a peça precisa de força na lateral ou no topo? Se for no topo, aumente as Top shell layers; se for na lateral, aumente as paredes. E se a peça for decorativa, 2 paredes bastam.

O **Top/Bottom solid infill/wall overlap** (25%) também influi: ele é o quanto o topo sólido entra na parede. Reduzir para 15% economiza um pouco, mas enfraquece a junção — não vale a pena.

## 12.4 Orientação e suporte: o desperdício escondido

O suporte é filamento jogado fora — e, em peças com muito balanço, pode custar mais que a peça. Antes de ligar o suporte, tente:

1. **Girar a peça:** um balanço de 60° vira uma parede vertical se você girar a peça 30°.
2. **Cortar a peça em duas:** imprima as metades separadas e cole depois — cada metade sem suporte.
3. **Pintar o suporte:** só onde é indispensável (Capítulo 6.7).

**Exemplo:** um boneco com o braço estendido usa ~20% do filamento em suporte de árvore. Girando o boneco deitado, o braço vira uma parede vertical e o suporte some — a peça fica pronta com 20% menos filamento e sem marca de suporte.

## 12.5 O preço do filamento no custo final

O custo estimado (0,26 no projeto de demonstração) usa o preço do perfil (15,99/kg). Se o seu PLA custou 89,90/kg, o custo real é 1,46 — e a conta muda: um protótipo de 16 g custa 1,46, e uma peça de 200 g custa 18,00. Atualize o preço no editor de filamento (Capítulo 3.4) e use a estimativa para decidir se vale imprimir um protótipo ou ir direto para a peça final.

**Exemplo:** imprimir o cubo de demonstração 5 vezes para testar ajustes custa ~8,00 de filamento. Imprimir uma torre de temperatura (Capítulo 8.7) custa ~2,00 — e acerta a temperatura de uma vez. Testar com o modelo certo é mais barato que testar com a peça final.

## 12.6 Calculadora de custo: quanto custa a sua peça

O custo de uma peça tem três componentes — e só o primeiro aparece na estimativa do programa:

**1. Filamento.** Peso em gramas × preço por grama. Com o PLA a 89,90/kg, cada grama custa 0,09. O cubo de demonstração (16,20 g) custa 1,46 de filamento.

**2. Energia.** A X1 Carbon consome ~100–150 W em média durante a impressão. Em 36 minutos (0,6 h), são ~0,08 kWh — a R$ 0,90/kWh, cerca de 0,07. Irrelevante para peças pequenas; relevante para impressões de 20 horas (~2,50 de energia).

**3. Desgaste e falhas.** Bico, mesa, correias e o risco de uma impressão falhar no meio. A regra prática é somar 10–20% sobre o custo de filamento para cobrir o desgaste — e imprimir um protótipo antes da peça final para não perder uma impressão longa.

| Peça | Filamento | Energia | Desgaste (15%) | Total |
|---|---|---|---|---|
| Cubo de demonstração (16 g, 36 min) | 1,46 | 0,07 | 0,22 | ~1,75 |
| Suporte de celular (60 g, 2 h) | 5,39 | 0,25 | 0,81 | ~6,45 |
| Vaso espiral (25 g, 1 h) | 2,25 | 0,13 | 0,34 | ~2,72 |
| Peça grande (200 g, 8 h) | 17,98 | 1,00 | 2,70 | ~21,68 |

**Exemplo:** uma peça de 200 g custa ~21,68 para imprimir em casa. Se a mesma peça custa 45,00 pronta na loja, imprimir vale a pena; se custa 15,00, comprar é mais barato — a menos que a peça seja personalizada ou não exista à venda.

## 12.7 Quando vale imprimir e quando vale comprar

A impressão 3D vale a pena quando a peça é personalizada, não existe à venda, precisa de ajuste rápido ou é um protótipo. Não vale quando a peça é padronizada, barata e disponível — um parafuso, um conector, uma tampa comum.

**Exemplo:** um suporte de celular sob medida para o seu modelo de telefone não existe à venda — imprimir é a única opção. Um suporte genérico de celular custa 10,00 na loja e 6,45 para imprimir — imprimir só vale se você quiser o modelo exato que desenhou. A conta muda quando a peça é única: aí, o preço de imprimir é sempre menor que o preço de não ter a peça.

---

## 12.8 O custo do tempo de impressora

Filamento não é o único custo: o tempo de impressora também custa. Energia elétrica, desgaste da máquina e — principalmente — o seu tempo esperando. Uma impressão de 8 horas que poderia levar 5 é um custo real, mesmo que o filamento seja o mesmo.

Os três maiores sumidouros de tempo, em ordem:

1. **Altura de camada:** de 0,12 mm para 0,2 mm, o tempo cai quase pela metade — e a peça continua boa para a maioria dos usos. A camada fina só vale quando o acabamento exige.
2. **Preenchimento:** de 50% para 20%, o tempo cai 20–30% numa peça grande. O preenchimento é o miolo — e miolo demais é tempo jogado fora.
3. **Velocidade da parede externa:** a parede externa é a parte mais lenta da impressão (porque precisa de qualidade). Subir a velocidade da parede interna e do preenchimento, mantendo a externa lenta, é o melhor compromisso: a peça sai rápida e bonita.

**Exemplo:** um organizador de 150 × 100 × 40 mm. No perfil padrão (0,2 mm, 15%, parede externa 200 mm/s): 3h10. Com camada 0,2 mm, 15%, parede externa 120 mm/s e preenchimento a 300 mm/s: 2h35 — e o acabamento continua bom, porque a parede externa é a única parte que você vê.

> **Dica:** o tempo estimado aparece no resumo do fatiamento (Preview → rodapé). Antes de imprimir, compare duas ou três variações de perfil: o tempo estimado é preciso o bastante para decidir. Não imprima no escuro.

## 12.9 Imprimir em lote: a mesa cheia

Imprimir várias peças de uma vez — a mesa cheia — economiza tempo e energia: o aquecimento da mesa e do bico acontece uma vez só, e a impressora trabalha sem parar. Mas tem armadilhas:

- **Uma peça solta estraga as outras:** se uma peça descolar da mesa no meio da impressão, o bico pode arrastá-la e derrubar as vizinhas. Em lote, a aderência precisa ser perfeita em todas as peças — brim em todas, mesa limpa.
- **O tempo por peça cai, mas o risco sobe:** um lote de 8 peças que falha na hora 6 perde 8 peças. Um lote de 4 peças que falha perde 4. Para peças importantes, imprima em lotes menores.
- **A ordem importa:** o OrcaSlicer tem o modo **Print sequence → By object** (na aba Others): ele imprime um objeto inteiro antes de passar ao próximo, em vez de imprimir todos por camada. Com isso, se uma peça falhar, as anteriores já estão prontas. O limite é a altura: o bico precisa passar por cima das peças já impressas sem bater nelas.

**Exemplo:** 8 chaveiros iguais. Por camada (o padrão): 2h, e se um soltar, os 8 vão juntos. Por objeto: 2h10, e se o quinto soltar, os quatro primeiros já estão prontos na mesa. Para produção em série, o modo por objeto vale os 10 minutos.

> **Atenção:** no modo por objeto, as peças precisam de espaçamento — o bico e o conjunto do extrusor passam por cima das peças prontas. O programa avisa se as peças estiverem perto demais. Respeite o aviso: um bico batendo numa peça pronta quebra as duas.

## 12.10 Restos de filamento: o que fazer com o fim do rolo

Todo rolo termina com 10–20 g que não dão para uma peça inteira — e esses restos se acumulam. O que fazer com eles:

- **Juntar restos da mesma cor e material:** emenda-se o filamento com um soldador de filamento (ou com um isqueiro e cuidado) e usa-se o rolo emendado para peças pequenas. A emenda precisa ser lisa — se ficar com calombo, entope o bico.
- **Imprimir peças pequenas:** chaveiros, clips, suportes de cabo — as peças de 5–10 g são o destino natural dos fins de rolo.
- **Usar como filamento de suporte:** o resto de PLA serve como suporte para peças de PETG (o PLA não gruda no PETG e sai fácil). É o reaproveitamento mais útil que existe.
- **Não misturar materiais:** resto de PLA com resto de PETG não se mistura — são plásticos diferentes, com temperaturas diferentes. Guarde separado por material e cor.

**Exemplo:** três fins de rolo de PLA preto (15 g cada). Emendados, dão 45 g — o bastante para um suporte de celular pequeno. Ou, sem emenda: três chaveiros de 12 g, um por resto. O lixo zero é mais trabalhoso que jogar fora — mas o filamento custa, e o resto é filamento bom.

> **Dica:** pese os restos e anote na etiqueta: "PLA preto, 15 g". Quando precisar de uma peça pequena, você sabe exatamente qual resto serve — sem precisar pesar de novo.

## 12.11 O custo da energia elétrica: quanto custa imprimir

A impressora consome energia — e, em impressões longas, o custo aparece na conta de luz. Os números, para a X1 Carbon:

| Situação | Consumo | Custo (R$ 0,90/kWh) |
|---|---|---|
| Aquecendo (bico + mesa) | ~300 W | — |
| Imprimindo PLA | ~100–150 W | ~R$ 0,12/hora |
| Imprimindo ABS (mesa 100 °C) | ~200–250 W | ~R$ 0,20/hora |
| Em espera (standby) | ~10 W | ~R$ 0,01/hora |

Uma impressão de 5 horas em PLA custa ~R$ 0,60 de energia — menos que o filamento da peça. Em ABS, a mesma impressão custa ~R$ 1,00. O custo da energia é pequeno perto do filamento — mas, em produção em série (a impressora rodando 12 horas por dia), ele soma: 30 dias × 12 horas × R$ 0,15 = R$ 54 por mês.

**Exemplo:** você imprime 20 peças por mês, 3 horas cada, em PLA. Energia: 60 horas × R$ 0,12 = R$ 7,20. Filamento: 20 peças × 40 g × R$ 0,10/g = R$ 80. A energia é 8% do custo total — relevante, mas não é onde está a economia. A economia está no filamento (capítulos 12.2–12.4) e no tempo (capítulo 12.8).

> **Dica:** desligue a impressora da tomada quando não estiver usando — o standby consome pouco, mas consome sempre. E, se a sua impressora fica ligada 24 horas "só por garantia", o standby de um mês custa mais que uma impressão inteira.

## 12.12 O custo das impressões que dão errado: quanto custa falhar (e como falhar menos)

Toda impressão que falha cobra três vezes: o filamento que foi para o lixo, a energia que a impressora gastou e o tempo da máquina — que é o único que não volta. A boa notícia é que falhar é barato em dinheiro e caro em tempo; e a má notícia é que a maioria das falhas é evitável com cinco minutos de atenção no começo. A conta deste capítulo usa os números que já apareceram no guia: o projeto de demonstração usa 16,20 g de PLA (R$ 0,26, com o quilo a R$ 15,99) e leva 36 minutos, e a energia custa ~R$ 0,12 por hora em PLA (capítulo 12.11).

**O que é:** o custo real de uma impressão falhada — e as três prevenções que custam quase nada. **Quando mexer:** quando as falhas passarem de uma em cada dez impressões, ou quando uma falha tardia comer uma noite inteira de impressão. **Valor inicial:** falhar menos de 10% das vezes é normal; acima de 20%, há algo sistemático para corrigir. **Exemplo:** uma peça de 200 g e 8 horas que falha na hora 6. O desperdício é de ~150 g de filamento (R$ 2,40), ~R$ 0,70 de energia e 6 horas de máquina — e, pior, a peça que você precisava para amanhã não existe. A mesma peça, com um teste em escala de 50% antes (2 horas, um quarto do filamento), teria revelado o problema por R$ 0,60.

A tabela abaixo mostra o custo mensal das falhas para uma rotina de 10 impressões por mês, com peças médias de 40 g e 3 horas (filamento R$ 0,64 + energia R$ 0,36 por peça; uma falha aos 80% desperdiça ~R$ 0,80 em material e energia):

| Taxa de falha | Falhas por mês | Custo em material/energia | Tempo de máquina perdido |
|---|---|---|---|
| 10% (normal) | 1 | ~R$ 0,80 | ~2,5 horas |
| 20% (atenção) | 2 | ~R$ 1,60 | ~5 horas |
| 30% (há algo errado) | 3 | ~R$ 2,40 | ~7,5 horas |
| 50% (pare e investigue) | 5 | ~R$ 4,00 | ~12,5 horas |

Os valores em reais são pequenos — e é isso que engana. O custo que importa é o tempo: a 30% de falha, você perde quase um dia de impressão por mês, e a peça que falha é sempre a que tinha prazo. E a tabela piora com peças grandes: uma peça de 300 g e 12 horas que falha aos 90% desperdiça ~R$ 4,30 em material e 11 horas de máquina — mais que um dia inteiro de produção. A economia deste capítulo não está no filamento: está em não perder a noite.

**As três prevenções que custam quase nada.** Em ordem de retorno:

**1. Olhe os primeiros 5 minutos.** A primeira camada decide a impressão (capítulo 4.9): se ela está grudada, uniforme e sem levantar nas bordas, a impressão quase sempre vai até o fim. Fique perto da impressora nos primeiros 5 minutos — ou olhe pela câmera, se houver — e cancele sem dó se a primeira camada estiver ruim. Cancelar aos 5 minutos custa gramas; cancelar às 3 horas custa a peça. É a prevenção mais barata que existe, e a mais ignorada.

**2. Teste em escala menor antes da peça grande.** O "teste de escala" do capítulo 11.23: imprima a peça com 50% de escala (metade do tempo, um quarto do filamento) e veja se o defeito aparece. Se aparecer, o problema é o modelo ou o perfil — e você descobre em 2 horas, não em 8. Vale para toda peça acima de 4 horas ou 100 g, e para todo modelo baixado que você nunca imprimiu. O teste não precisa ser bonito: é um teste, não a peça.

**3. Calibre o filamento uma vez, em vez de reimprimir dez.** Um rolo sem calibração é uma loteria: cada impressão pode falhar por temperatura, fluxo ou retração (capítulo 8). A calibração completa de um filamento novo leva cerca de 1 hora (capítulo 8.12) — e paga-se na primeira impressão que não falha. Rolo novo, sem calibração, em peça grande: é a combinação que mais produz falhas tardias neste guia.

**A falha mais cara é a tardia — e ela tem prevenção própria.** A peça que falha na hora 6 de 8 (capítulo 11.23) não falha por azar: falha por empenamento tardio, por camada fraca no meio ou por filamento que absorveu umidade durante a impressão. As prevenções são as mesmas do capítulo 11.23 — brim largo (8–10 mm), impressora fechada para ABS/ASA, rolo seco — mais uma: **não estreie um modelo, um filamento e um perfil novo na mesma impressão longa**. Estreie um de cada vez, numa peça curta. Se a peça longa falhar, você não sabe qual dos três foi — e reimprime no escuro.

**Exemplo:** você imprime 20 peças por mês, 3 horas cada, em PLA. Com 10% de falha, o custo é de ~R$ 1,60 por mês em material e energia e ~5 horas de máquina — aceitável. Com 30%, são ~R$ 4,80 e ~15 horas — e, na prática, duas peças que você precisava e não tem. A diferença entre os dois cenários não é a impressora: é olhar a primeira camada, testar em escala e calibrar o rolo. Três hábitos, zero custo, e a taxa de falha cai para um dígito na maioria dos casos.

Nem toda falha custa o mesmo — e a hora em que ela acontece decide o preço. A tabela abaixo usa a peça média do exemplo (40 g, 3 horas, R$ 1,00 de custo total em material e energia):

| Quando falha | O que se perde | Custo aproximado | Como evitar |
|---|---|---|---|
| Nos primeiros 5 minutos (primeira camada) | Gramas de filamento | ~R$ 0,05 | Olhar a primeira camada e cancelar cedo |
| Na primeira hora | ~15 g + 1 hora | ~R$ 0,35 | Teste em escala; calibração do filamento |
| Na metade (1h30) | ~20 g + 1h30 | ~R$ 0,55 | Suporte e orientação revisados antes |
| Na hora 5 de 8 (falha tardia) | ~150 g + 5 horas | ~R$ 3,00 | Brim largo, rolo seco, dividir a peça |

A leitura da tabela é direta: a falha barata é a que acontece cedo, e a falha cara é a que acontece tarde. Por isso o hábito que mais economiza não é um parâmetro — é **cancelar cedo**: uma primeira camada ruim cancelada aos 5 minutos custa R$ 0,05; a mesma peça, deixada na esperança de que "se ajeite sozinha", custa R$ 1,00 às 3 horas. Nenhuma impressão ruim se ajeita sozinha — a primeira camada é o destino da peça. E o segundo hábito que mais economiza é **não imprimir à noite, sem supervisão, uma peça que nunca foi impressa**: a primeira vez de um modelo é de dia, com você por perto. A segunda vez pode ser à noite.

Há ainda a falha que não se vê na hora — e é a mais cara de todas. A peça termina, parece perfeita, e quebra na primeira semana de uso: uma delaminação interna, uma camada fraca no meio que não apareceu por fora (capítulo 11.16). O custo, aí, não é só a reimpressão: é a peça que falhou segurando alguma coisa, ou o prazo que estourou porque a peça "pronta" não prestava. A prevenção é a mesma deste capítulo — calibração do filamento e teste de carga antes de confiar — e o teste é simples: force a peça com a mão, no sentido em que ela vai trabalhar, antes de colocá-la em uso. Se ela estalar, melhor estalar na sua mão que na parede.

> **Dica:** anote as falhas — data, modelo, filamento, em que hora falhou e por quê. Três ou quatro anotações revelam o padrão: "sempre falha com esse rolo", "sempre falha depois da hora 5", "sempre falha com esse modelo". Sem anotação, cada falha parece azar; com anotação, a causa aparece sozinha. Um caderno ao lado da impressora vale mais que qualquer parâmetro novo.

> **Atenção:** depois de uma falha, não mude três parâmetros de uma vez. Troque um, reimprima (ou faça o teste em escala) e veja se resolveu — é o método do capítulo 11.0. Mudar temperatura, retração e velocidade juntos pode até "resolver", mas você não sabe o que resolveu — e, na próxima peça, o problema volta, porque o ajuste certo nunca foi identificado. Uma falha investigada vale mais que dez reimpressões no escuro.

# Capítulo 13 — Exemplos práticos passo a passo

Os dez projetos abaixo usam só o que este guia já ensinou — e só modelos que já estão no programa ou que você monta com primitivas. Faça na ordem: cada um treina uma habilidade que o próximo usa.

## 13.1 Projeto 1 — O cubo de calibração (30 minutos)

**O que você aprende:** montar a mesa, fatiar, ler a estimativa e medir a peça pronta.

**Modelo:** Add Primitive → Cube (o OrcaCube_v2.drc, 30 × 30 × 30 mm). É o mesmo cubo do projeto de demonstração.

**Passo a passo:**

1. Botão direito na mesa → Add Primitive → Cube. O cubo aparece no centro da mesa.
2. Confira os perfis: Printer Bambu Lab X1 Carbon, Filament PLA Basic, Process 0.20mm Standard @BBL X1C.
3. Clique em **Slice plate**. A estimativa deve ficar perto de: 12–15 minutos e ~7 g de filamento (o cubo sozinho, sem a esfera e o plugue).
4. Na Preview, confira a primeira camada: ela deve cobrir a base do cubo sem falhas.
5. Imprima (Print plate ou exporte o G-code para o cartão SD).
6. Depois de impresso, meça o cubo com o paquímetro nos três eixos. O alvo é 30,00 mm em X, Y e Z.

**Como interpretar o resultado:**

- **30,00 mm em tudo:** a impressora está calibrada. Pode confiar nas medidas.
- **30,2 mm em X e Y, 30,0 em Z:** sobre-extrusão ou pé de elefante. Rode o teste de Flow ratio (Capítulo 8.7) e confira o Elephant foot compensation (Capítulo 4.5).
- **29,7 mm em X e Y:** sub-extrusão ou encolhimento. Confira o Flow ratio e o diâmetro do filamento (Capítulo 3.4).
- **30,0 em X e Y, 29,8 em Z:** a altura de camada real é menor que a configurada — confira o Z-offset e a calibração do eixo Z.

**Exemplo:** o cubo de demonstração deste guia mediu 30,00 × 30,00 × 30,00 mm na primeira impressão — e foi o que validou todos os valores padrão citados nos capítulos anteriores. Se o seu cubo medir diferente, não é o guia que está errado: é a sua impressora pedindo calibração, e o Capítulo 8 mostra como fazer.

## 13.2 Projeto 2 — A esfera e o teste de balanço (40 minutos)

**O que você aprende:** quando o suporte é necessário e quando ele só atrapalha.

**Modelo:** Add Primitive → Sphere (25,6 mm de diâmetro).

**Passo a passo:**

1. Adicione a esfera na mesa. Ela aparece no centro.
2. Fatia **sem** suporte (o padrão). Na Preview, repare na base da esfera: as primeiras camadas são impressas no ar, e o programa marca as linhas de overhang.
3. Imprima e observe a base: ela sai áspera, com fios — mas a esfera fica inteira.
4. Agora ligue o suporte: aba Support → Enable support, Type Tree (auto), Threshold angle 30°. Fatia de novo e compare o tempo e o filamento na estimativa.
5. Imprima com suporte, remova-o e compare as duas esferas: a com suporte tem a base mais limpa, mas com marcas de contato; a sem suporte tem a base áspera, mas sem marcas.

**Como interpretar o resultado:**

- **Esfera pequena (até ~30 mm):** o suporte quase não faz diferença — o balanço é curto e o PLA se sustenta. Imprima sem suporte e poupe tempo.
- **Esfera grande (acima de 50 mm):** o suporte é obrigatório — sem ele, a base desaba.
- **Meio-termo:** use o suporte em árvore com Threshold angle de 45° em vez de 30°: ele só apoia o pior do balanço e usa menos filamento.

**Exemplo:** a esfera de demonstração (25,6 mm) foi impressa sem suporte no projeto deste guia e ficou boa — a base tem uma leve aspereza, visível só de perto. É o tipo de decisão que você passa a tomar no olho: peça pequena e redonda, sem suporte; peça grande ou com base plana, com suporte.

## 13.3 Projeto 3 — O vaso em modo espiral (1 hora)

**O que você aprende:** o modo Spiral vase, a parede única e o acabamento de superfície.

**Modelo:** Add Primitive → Cylinder, com 60 mm de diâmetro e 100 mm de altura. Para mudar o tamanho: selecione o cilindro, pressione S (Scale) e ajuste Z para 100 mm e X/Y para 60 mm.

**Passo a passo:**

1. Adicione o cilindro e ajuste o tamanho para 60 × 60 × 100 mm.
2. Na aba Others, marque **Spiral vase**.
3. Na aba Strength, confirme: Wall loops 1 (o modo espiral usa uma parede só) e Sparse infill density 0% (o vaso é oco).
4. Na aba Quality, coloque a altura de camada em 0,2 mm e o Top shell layers em 0 (o vaso não tem topo).
5. Fatia e confira na Preview: a peça deve ser uma casca contínua, sem costura e sem topo.
6. Imprima. O resultado é um vaso leve, translúcido (se o filamento for translúcido) e com a superfície lisa.

**Como interpretar o resultado:**

- **Parede lisa e contínua:** o modo espiral funcionou. A peça tem uma só parede de 0,42 mm — frágil, mas bonita.
- **Vazamento na base:** a primeira camada não fechou. Aumente o Bottom shell layers para 4–5.
- **Parede com falhas:** o fluxo está baixo para o modo espiral. Suba o flow ratio em 0,02.

**Exemplo:** um vaso de 60 × 100 mm em modo espiral usa ~25 g de filamento e leva ~1 hora — contra ~90 g e 3 horas no modo normal com 15% de preenchimento. É a maior economia de filamento deste guia, e o motivo pelo qual o modo espiral é o favorito para peças decorativas.

> **Atenção:** o modo espiral não aceita topo nem preenchimento. Se a peça precisar de fundo, use o Bottom shell layers; se precisar de tampa, imprima a tampa separada.

## 13.4 Projeto 4 — O suporte de celular funcional (2 horas)

**O que você aprende:** peça funcional com paredes grossas, suporte e orientação.

**Modelo:** monte com primitivas: um cubo achatado para a base (100 × 70 × 10 mm) e um segundo cubo inclinado para o encosto (100 × 70 × 8 mm, girado 60° no eixo X). Use o gizmo Rotate (R) para inclinar o encosto e o Move (M) para encostá-lo na base.

**Passo a passo:**

1. Adicione o primeiro cubo (a base) e escale para 100 × 70 × 10 mm.
2. Adicione o segundo cubo (o encosto), escale para 100 × 70 × 8 mm e gire 60° no eixo X com o gizmo Rotate.
3. Mova o encosto até encostar na traseira da base.
4. Na aba Strength, coloque **Wall loops 4** e **Sparse infill density 25%** — é uma peça que vai segurar peso.
5. Na aba Support, ligue o suporte Tree (auto): o encosto inclinado tem balanço na parte de trás.
6. Fatia e confira na Preview: o suporte deve aparecer só atrás do encosto, não embaixo da base.
7. Imprima, remova o suporte e teste com o celular.

**Como interpretar o resultado:**

- **O celular fica firme:** as 4 paredes e os 25% de infill seguram o peso. A peça está boa.
- **O encosto flexiona:** aumente as paredes para 5 ou o infill para 35% — ou imprima o encosto deitado (gire 90° e imprima na horizontal: as linhas ficam ao longo do esforço, Capítulo 5.6).
- **Marca de suporte visível:** lixe a área com lixa 220 e depois 400. A marca some e a superfície fica lisa.

**Exemplo:** este é o primeiro projeto "útil" do guia — e o primeiro que alguém vai querer usar de verdade. Guarde o `.3mf` com o nome `suporte-celular.3mf`: quando alguém pedir um igual, é só abrir, trocar a cor do filamento e imprimir.

## 13.5 Projeto 5 — A peça em duas cores com pausa manual (1h30)

**O que você aprende:** multicolor sem AMS, usando a pausa na troca de camada.

**Modelo:** Add Primitive → Cube (30 × 30 × 30 mm). Vamos imprimir a base com uma cor e o topo com outra.

**Passo a passo:**

1. Adicione o cubo e fatie com o filamento 1 (por exemplo, PLA preto).
2. Na aba Preview, arraste o controle de camada até a camada 75 (metade da altura, 15 mm).
3. Clique com o botão direito no controle de camada e escolha **Add pause**.
4. Imprima com o filamento 1. Na camada 75, a impressora pausa.
5. Troque o filamento pelo filamento 2 (por exemplo, PLA branco) e retome a impressão.
6. O resultado é um cubo com a base preta e o topo branco, com a troca exata na camada 75.

**Como interpretar o resultado:**

- **Troca limpa, sem mistura:** a pausa funcionou e a purga manual foi suficiente. Empurre um pouco de filamento na troca para limpar o bico antes de retomar.
- **Uma linha de cor misturada na troca:** o bico não foi purgado o suficiente. Na próxima, extruda 20–30 mm de filamento na troca antes de retomar.
- **A camada da troca com falha:** o bico esfriou durante a pausa. Retome rápido, ou suba a temperatura de espera.

**Exemplo:** a mesma técnica faz letreiros (base de uma cor, letras de outra), peças com o logo embutido e brinquedos em duas cores — tudo sem AMS. O limite é o número de trocas: 1–3 trocas são práticas; acima disso, o AMS vale o investimento.

## 13.6 Roteiro de 7 dias — do zero ao primeiro projeto próprio

Se você está começando agora, siga este roteiro. Cada dia tem uma tarefa e um resultado concreto.

| Dia | Tarefa | Resultado |
|---|---|---|
| **1** | Instalar o OrcaSlicer, fazer o assistente, montar o projeto de demonstração e fatiar | Primeira estimativa: 36m23s, 16,20 g |
| **2** | Imprimir o cubo de calibração (Projeto 1) e medir com o paquímetro | Medidas anotadas; primeira peça na mão |
| **3** | Gerar e imprimir a torre de temperatura (Capítulo 8.7) | A temperatura certa do seu PLA |
| **4** | Rodar os testes de Flow ratio e Pressure advance | Flow e PA anotados no perfil do filamento |
| **5** | Imprimir a esfera com e sem suporte (Projeto 2) | O critério de quando usar suporte |
| **6** | Imprimir o vaso em espiral e o suporte de celular (Projetos 3 e 4) | Duas peças úteis prontas |
| **7** | Escolher um modelo próprio (um modelo baixado ou desenhado) e imprimir com os perfis calibrados | O primeiro projeto 100% seu |

**Exemplo:** no fim do dia 7, você tem: um perfil de filamento calibrado para o seu PLA, um perfil de processo que você entende, dois testes de calibração impressos e três peças úteis. É mais que suficiente para imprimir qualquer modelo baixado da internet com confiança.

> **Dica:** guarde todos os `.3mf` dos projetos — inclusive os de teste. Quando um problema aparecer no futuro, você reabre o arquivo de teste e compara: se o cubo de calibração sair certo e a peça nova sair errada, o problema está no modelo novo, não na impressora.

---

## 13.7 Projeto 6 — O organizador com encaixes (3 horas)

Este projeto junta tudo o que o guia ensinou sobre resistência, encaixe e economia: um organizador de mesa com três compartimentos, tampa de encaixe e divisórias. O modelo pode ser qualquer organizador com tampa — o importante é o processo.

**Passo 1 — O modelo.** Importe o organizador e a tampa. No painel Objects, confira que são dois objetos separados — a tampa precisa de configurações próprias.

**Passo 2 — Orientação.** O organizador deitado (abertura para cima) imprime sem suporte e com as paredes na direção certa. A tampa, deitada com o ressalto para cima, também não precisa de suporte. Se a tampa precisar de suporte, vire-a: o ressalto para baixo pede suporte e marca o encaixe.

**Passo 3 — Resistência.** Organizador: 4 paredes, 20% gyroid, 4 cascas no topo e 3 na base. Tampa: 3 paredes, 15% grid — ela não carrega peso. O encaixe é a parte crítica: confira o X-Y hole compensation (0,1 mm) se a tampa entrar apertada no teste.

**Passo 4 — Encaixe.** Imprima primeiro só a tampa e a borda do organizador? Não — imprima o organizador inteiro, mas pause a impressão na camada do encaixe para testar? O teste prático é mais simples: imprima o organizador e a tampa juntos, e teste o encaixe depois de frio. Se a tampa não entrar, 0,1 mm de X-Y hole compensation resolve (capítulo 5.11). Se entrar folgada, o problema é o modelo — e a solução é imprimir a tampa com 101% de escala no eixo XY.

**Passo 5 — Acabamento.** Ironing no topo da tampa (Top surfaces): a tampa é a parte visível do organizador. O corpo não precisa — ninguém vê o topo dos compartimentos.

**Resultado esperado:** organizador firme, tampa que encaixa com um "clic" suave, sem folga e sem forçar. Tempo: ~3 horas. Filamento: ~120 g. Se a tampa não encaixar de primeira, não redesenhe: ajuste a compensação e reimprima só a tampa (30 minutos) — o organizador já está pronto.

> **Dica:** para peças com encaixe, imprima um "teste de encaixe" primeiro: um pedacinho do encaixe (20 × 20 mm) com as mesmas configurações. Cinco minutos de teste economizam três horas de reimpressão.

## 13.8 Projeto 7 — A peça em PETG para uso externo (2 horas)

PETG é o filamento para peças que vão para fora de casa: resiste ao sol, à água e a temperaturas mais altas que o PLA. Este projeto é um suporte de mangueira (ou qualquer peça de jardim/varanda) — e o processo mostra as diferenças do PETG.

**Passo 1 — O filamento.** Selecione Generic PETG (ou o perfil da marca) e confira: bico 230–250 °C, mesa 70–80 °C. O PETG gruda mais na mesa que o PLA — e pode grudar demais em mesa lisa. Se a sua mesa for lisa (PEI liso), passe uma camada fina de cola bastão ou use a mesa texturizada.

**Passo 2 — Resfriamento.** PETG quer menos ventilador que PLA: 30–50% no máximo. Ventilador forte demais deixa a peça frágil (as camadas não aderem) e com aspecto fosco. No perfil de filamento → Cooling, confira o fan speed: se estiver em 100%, baixe para 50%.

**Passo 3 — Velocidade.** PETG não gosta de pressa: parede externa a 60–80 mm/s, preenchimento a 150 mm/s. Mais rápido que isso, o PETG deixa fios e a superfície fica áspera.

**Passo 4 — Retração.** PETG faz mais stringing que PLA. Se a peça sair com fios, aumente a retração em 0,5 mm de cada vez (capítulo 8.5) — e seque o filamento: PETG úmido é o maior gerador de fios que existe.

**Passo 5 — O teste.** Imprima um cubo de calibração em PETG antes da peça final. O cubo confirma: temperatura, retração e resfriamento. Se o cubo sair bom, a peça sai boa — o PETG é previsível quando o perfil está certo.

**Resultado esperado:** peça firme, com as camadas bem aderidas, sem fios, pronta para o sol e a chuva. Tempo: ~2 horas. Filamento: ~80 g. Se a peça empenar, o culpado é o resfriamento ou a corrente de ar — feche a impressora e tente de novo.

> **Atenção:** PETG grudado demais na mesa arranca pedaços do revestimento ao remover a peça. Espere a mesa esfriar antes de tirar a peça — o PETG solta sozinho quando a mesa esfria. Puxar a peça quente é o jeito mais rápido de estragar a mesa.

## 13.9 Projeto 8 — O brinquedo articulado (2h30)

Um brinquedo articulado — um robozinho, um dinossauro, uma figura com juntas — é o projeto que ensina tolerância: as juntas precisam ter folga suficiente para mexer e justa o bastante para não cair. É o teste definitivo de precisão da sua impressora.

**Passo 1 — O modelo.** Use um modelo articulado "print-in-place" (impresso já montado, com as juntas no lugar). Esses modelos vêm com a folga certa desenhada — 0,3–0,5 mm por junta. Não escale o modelo: a folga foi calculada para o tamanho original.

**Passo 2 — Altura de camada.** 0,12–0,16 mm. As juntas são pequenas e precisam de resolução — com 0,2 mm, as camadas formam degraus que travam a junta.

**Passo 3 — Paredes e preenchimento.** 3 paredes, 15% gyroid. O brinquedo precisa ser leve e resistente a quedas — e o gyroid absorve o impacto.

**Passo 4 — Suporte.** Nenhum — o modelo print-in-place é desenhado para não precisar de suporte. Se o fatiador pedir suporte, a orientação está errada: vire o modelo até o suporte sumir.

**Passo 5 — A primeira mexida.** Depois de frio, mexa as juntas com cuidado: a primeira vez é dura, porque as camadas grudam levemente. Force devagar, junta por junta, até soltar. Se uma junta não soltar, não force — corte com estilete na linha da junta.

**Resultado esperado:** o brinquedo mexe todas as juntas, fica em pé e aguenta brincadeira. Tempo: ~2h30. Filamento: ~60 g. Se as juntas saírem grudadas, a causa é quase sempre a altura de camada (alta demais) ou o flow ratio (alto demais) — baixe um dos dois e tente de novo.

> **Dica:** o brinquedo articulado é o melhor teste de calibração que existe: se ele sair mexendo, a sua impressora está calibrada. Guarde o primeiro que sair bom como referência — e compare os próximos com ele.

## 13.10 Projeto 9 — A luminária em modo espiral (1h30)

A luminária é o projeto que junta o modo espiral (capítulo 9.14) com um uso real: um abajur impresso em modo espiral, com uma lâmpada LED dentro. O PLA translúcido (ou o "natural") deixa a luz passar — e o resultado é uma luminária que parece comprada.

**Passo 1 — O modelo.** Use um modelo de luminária oco, com paredes de espessura constante e sem detalhes que precisem de mais de uma parede. O modelo precisa ser "à prova de espiral" (capítulo 9.14): se tiver saliência, o modo espiral falha.

**Passo 2 — Modo espiral.** Na aba Others, ligue o **Spiral vase**. O programa ajusta sozinho: 1 parede, 0% infill, 0 cascas no topo, base fechada com 3–4 cascas.

**Passo 3 — Altura de camada.** 0,2 mm para uma luminária de 150 mm — a espiral é contínua e a camada não aparece como degrau. Para uma luminária menor e mais detalhada, 0,12 mm.

**Passo 4 — O filamento.** PLA translúcido ou natural (o PLA branco comum bloqueia a luz). A temperatura é a do PLA normal — o translúcido não pede nada diferente.

**Passo 5 — A montagem.** Depois de impressa, coloque uma lâmpada LED (nunca incandescente — o calor derrete o PLA) dentro da luminária, com um soquete impresso ou comprado. A base da luminária precisa de um furo para o cabo — modele o furo ou faça com a ferramenta Cut.

**Resultado esperado:** uma luminária que acende e ilumina por igual, sem nenhuma marca de costura na superfície. Tempo: ~1h30. Filamento: ~50 g. Se a luz sair manchada, o problema é a espessura da parede (variando) — e a solução é o modo espiral com altura de camada menor.

> **Atenção:** nunca coloque lâmpada incandescente ou halógena dentro de uma peça impressa em PLA — o calor passa de 60 °C e o PLA amolece. Use LED, que esquenta pouco. E nunca deixe a luminária acesa sem supervisão nas primeiras vezes: confira se a peça não esquenta.

## 13.11 Projeto 10 — O gancho de parede com rosca (2h30)

O gancho de parede é o projeto que junta tudo o que os capítulos 5, 6 e 11 ensinaram: uma peça funcional, que aguenta peso, com rosca impressa e suporte — e que, no fim, está pendurada na parede da sua casa, segurando alguma coisa de verdade. A peça tem duas partes: a **base**, com dois furos para parafusos, e o **braço do gancho**, que rosqueia na base. Imprimir as duas partes separadas (em vez de uma peça só) é a decisão que faz o projeto funcionar: cada parte é orientada do jeito que ela precisa, e a rosca é impressa na vertical, onde ela sai limpa.

**Passo 1 — O modelo.** Use um modelo de gancho de parede com rosca — há vários gratuitos nos repositórios do capítulo 1.9 — ou monte com primitivas: uma base de 60 × 80 × 8 mm com dois furos de 5 mm (para parafuso com bucha) e um braço em forma de "J" com um pino roscado na ponta. A rosca impressa não precisa ser métrica de precisão: um filete grosso, com passo de 2 mm, rosqueia à mão e aguenta o peso. Se o modelo tiver rosca fina demais (passo menor que 1 mm), troque de modelo: rosca fina impressa não rosqueia — ela esfarela.

**Passo 2 — O material.** PETG é o material certo aqui (capítulo 3.8): ele aguenta peso sem quebrar, não amolece com o calor de um ambiente fechado e tem uma pequena flexibilidade, que é o que um gancho precisa — ele cede um pouco em vez de estalar. PLA serve para cargas leves (até ~1 kg, num lugar fresco), mas não use PLA atrás de uma porta que pega sol: o PLA amolece a 60 °C e o gancho entorta. Para um gancho de casaco ou de mochila, PETG; para um gancho de chaveiro, PLA basta.

**Passo 3 — Orientação: cada parte do seu jeito.** Imprima a **base deitada** na mesa: os furos ficam verticais (furos verticais saem limpos, sem suporte dentro — capítulo 11.19) e a face que encosta na parede fica lisa. Imprima o **braço em pé**, com a rosca para cima: a rosca impressa na vertical sai com o filete certinho, camada por camada, como uma escada em espiral. Se imprimir o braço deitado, a rosca vira uma série de balanços — e não rosqueia. Use a ferramenta Cut (capítulo 2.2) se o modelo vier como uma peça só: corte na junção entre base e braço e imprima as duas partes em placas separadas.

**Passo 4 — Parâmetros.** Na aba Strength: **4 paredes** e **30% Gyroid** — o gancho trabalha na flexão, e parede é o que segura flexão (capítulo 5.2). Na aba Quality: altura de camada **0,2 mm** (rosca com 0,2 mm tem filete visível e funcional; camada mais grossa deixa o filete grosseiro demais). Na aba Support: **suporte em árvore (Tree)** só sob a curva do "J" — pinte o suporte (capítulo 6.7) para ele não aparecer no resto da peça. Na aba Speed: **60 mm/s nas paredes externas** — PETG com pressa faz fios e a rosca sai áspera. E um brim de **5 mm** na base, se a sua mesa já deixou uma peça soltar antes (capítulo 9.3).

**Passo 5 — O teste da rosca (antes da peça inteira).** Antes de imprimir o braço inteiro, imprima só um pedaço da rosca — um cilindro roscado de 10 mm de altura, com a mesma rosca do modelo. São 10 minutos, e é o teste que decide o projeto: rosqueie o pedaço na base (ou numa porca impressa de teste). Se rosquear macio, imprima o braço inteiro. Se travar, não force: ajuste o **X-Y hole compensation** (capítulo 4.5) em 0,1 mm ou reduza o diâmetro do pino roscado em 0,2 mm no modelo, e teste de novo. Rosca impressa sempre sai um pouco mais apertada que o modelo — o plástico expande e o filete engrossa. Um teste de 10 minutos poupa 2h30 de reimpressão.

**Passo 6 — Montagem e teste de carga.** Depois de impressas, limpe o suporte do braço e rosqueie-o na base à mão — sem ferramenta, sem força: se precisar de alicate, a rosca está apertada demais e vai espanar com o uso. Fixe a base na parede com bucha e parafuso pelos dois furos (o furo deve ter o parafuso com a cabeça embutida, para a base encostar reta na parede). Teste de carga: pendure 1 kg por uma hora; depois, o peso real. Um gancho em PETG, com 4 paredes e 30% Gyroid, segura 2–3 kg sem drama — mas teste com o peso real antes de confiar a mochila a ele.

**Passo 7 — Acabamento da rosca (o detalhe que decide se o gancho dura).** Uma rosca recém-impressa tem as cristas do filete ásperas — e é essa aspereza que trava o rosqueamento e desgasta a rosca a cada uso. Passe uma lixa 400, de leve, só nas cristas do filete do pino (capítulo 9.13): duas ou três passadas bastam, sem arredondar o filete. Depois, rosqueie e desrosqueie o braço na base umas dez vezes, à mão: esse "amaciamento" assenta o filete e tira o que restou de aspereza. Se a rosca chiar ou soltar pó branco (PLA), lixe mais um pouco — o pó é o filete se desgastando, e uma rosca que solta pó na montagem vai folgar com o uso. Em PETG, o amaciamento é mais rápido e o filete dura mais; em PLA, repita o teste de rosqueamento depois de uma semana de uso — se folgar, reimprima o braço com o pino 0,1 mm mais grosso.

**Variação — gancho duplo e versão sem rosca.** O mesmo projeto rende duas variações úteis. O **gancho duplo** é uma base mais larga (120 mm) com dois braços: imprima os dois braços iguais e rosqueie nos dois lados da base — é o gancho de casaco e mochila, lado a lado. A base mais larga precisa de quatro furos (um em cada canto) para não girar na parede com o peso dos dois lados. A **versão sem rosca** é para carga maior: em vez do pino roscado, o braço tem um furo passante e é fixado na base com um parafuso M5 e uma porca — a rosca impressa some e a fixação vira metal. É a versão para pendurar mais de 3 kg, ou para quem não quer depender da tolerância da rosca impressa. Nos dois casos, os parâmetros são os mesmos (PETG, 4 paredes, 30% Gyroid) — só muda a junção.

**Resultado esperado:** um gancho funcional, com a rosca rosqueando macio e a base firme na parede. Tempo: ~2h30 (base 40 minutos, braço 1h50). Filamento: ~45 g de PETG. Se a rosca não rosquear, o culpado é a tolerância (passo 5) — não o material. Se o braço quebrar na curva, o culpado é a orientação das camadas (capítulo 5.6): a curva do "J" precisa de paredes, não de preenchimento — suba para 5 paredes e reimprima. E, se o gancho for para o banheiro, prefira PETG ou ASA a PLA: o banheiro sem ventilação é úmido e quente, e o PLA absorve umidade com o tempo e perde resistência — o gancho que segurava 2 kg passa a segurar 1 kg, sem avisar. PETG aguenta a umidade do banheiro sem sentir.

> **Dica:** imprima a base e o braço em cores diferentes — a base na cor da parede (discreta) e o braço numa cor de destaque. É o mesmo projeto, mas parece comprado. E, se tiver AMS, é a chance de usar o Filament for Features (capítulo 10.3) sem desperdício de purga: cada parte é uma cor só, sem troca no meio da camada.

> **Atenção:** nunca pendure num gancho impresso algo que, ao cair, machuca ou quebra — um capacete, uma panela, uma criança puxando. Plástico impresso tem resistência, mas não tem a previsibilidade do metal: ele pode ceder devagar, sem avisar. Gancho impresso é para carga leve e estática — casaco, mochila, chaveiro, toalha. Para o resto, use metal.

# Apêndice A — Os parâmetros do OrcaSlicer explicados um a um

Este apêndice explica os parâmetros do programa um a um, na ordem em que aparecem nas abas. Cada ficha traz o que o parâmetro faz, o valor padrão (perfil 0.20mm Standard @BBL X1C, impressora X1 Carbon, PLA Basic) e quando mexer nele. Use como consulta: procure o nome do parâmetro e leia a ficha.

## A.1 Quality — altura de camada e largura de linha

### Layer height

O que é: a espessura de cada camada impressa. Padrão: 0,2 mm. Quando mexer: para mais detalhe, desça para 0,12 ou 0,08 mm; para imprimir mais rápido, suba para 0,24 ou 0,28 mm. O limite é 75% do diâmetro do bico.

### First layer height

O que é: a espessura da primeira camada. Padrão: 0,2 mm. Quando mexer: suba para 0,25–0,3 mm se a mesa estiver levemente desnivelada; desça para 0,15 mm se quiser mais aderência em mesa bem nivelada.

### Mixed color sublayer

O que é: divide a primeira camada em subcamadas quando há troca de cor nela. Padrão: desmarcado. Quando mexer: marque em impressões multicolor com troca de cor na primeira camada.

### Line width — Default

O que é: a largura padrão da linha de extrusão. Padrão: 0,42 mm (bico 0,4 mm). Quando mexer: raramente — só para paredes muito finas ou para compensar um bico gasto.

### Line width — First layer

O que é: a largura da linha na primeira camada. Padrão: 0,5 mm. Quando mexer: suba para 0,55–0,6 mm se a peça descolar; desça se a primeira camada espalhar demais.

### Line width — Outer wall

O que é: a largura da parede externa (a que você vê). Padrão: 0,42 mm. Quando mexer: desça para 0,4 mm em peças com detalhes finos na superfície; suba para 0,45 mm se a parede externa tiver falhas.

### Line width — Inner wall

O que é: a largura da parede interna. Padrão: 0,45 mm. Quando mexer: quase nunca — a parede interna não precisa de acabamento.

### Line width — Top surface

O que é: a largura da linha no topo da peça. Padrão: 0,42 mm. Quando mexer: desça para 0,4 mm se o topo tiver falhas entre linhas.

### Line width — Sparse infill

O que é: a largura da linha do preenchimento esparso. Padrão: 0,45 mm. Quando mexer: suba para 0,5 mm para preencher mais rápido; desça se o preenchimento aparecer no topo.

### Line width — Internal solid infill

O que é: a largura da linha do preenchimento sólido interno. Padrão: 0,42 mm. Quando mexer: raramente.

### Line width — Support

O que é: a largura da linha do suporte. Padrão: 0,42 mm. Quando mexer: suba para 0,5 mm se o suporte quebrar ao remover.

### Line width — Bridge

O que é: a largura da linha nas pontes, em porcentagem da largura padrão. Padrão: 100%. Quando mexer: suba para 110–120% se a ponte cair; desça para 90% se a ponte ficar grossa demais.

## A.2 Quality — costura e precisão

### Seam position

O que é: onde fica a costura (o ponto de início/fim de cada camada). Padrão: Aligned. Quando mexer: mude para Rear se a costura estiver numa face visível; use Random em peças orgânicas para disfarçar.

### Staggered inner seams

O que é: espalha a costura das paredes internas em vez de alinhá-las. Padrão: desmarcado. Quando mexer: marque se a parede interna mostrar uma linha fraca no mesmo lugar.

### Seam gap

O que é: a folga deixada na costura, em porcentagem da largura de linha. Padrão: 10%. Quando mexer: suba para 15–20% se a costura formar uma bolha; desça para 5% se formar um buraco.

### Scarf joint seam (beta)

O que é: sobrepõe o início e o fim da camada em vez de deixar um ponto — costura quase invisível. Padrão: None. Quando mexer: teste em peças cilíndricas; ainda está em beta, confira o resultado antes de confiar.

### Role based wipe speed

O que é: ajusta a velocidade de limpeza conforme o tipo de linha. Padrão: marcado. Quando mexer: desmarque só se a limpeza estiver causando falhas.

### Wipe speed

O que é: a velocidade da limpeza do bico, em porcentagem. Padrão: 80%. Quando mexer: suba para 100% se houver fios; desça para 60% se a limpeza arrastar plástico.

### Wipe on loops

O que é: limpa o bico ao fechar cada volta de parede. Padrão: desmarcado. Quando mexer: marque em peças com muitas paredes separadas e fios entre elas.

### Wipe before external loop

O que é: limpa o bico antes de imprimir a parede externa. Padrão: desmarcado. Quando mexer: marque se a parede externa começar com uma bolha.

### Slice gap closing radius

O que é: o raio usado para fechar pequenos vãos no fatiamento. Padrão: 0,049 mm. Quando mexer: quase nunca — só em modelos com geometria problemática.

### Resolution

O que é: a resolução mínima dos detalhes no fatiamento. Padrão: 0,012 mm. Quando mexer: suba para 0,02 mm em modelos muito detalhados que demoram para fatiar; desça para 0,008 mm em miniaturas.

### Arc fitting

O que é: converte sequências de segmentos em arcos (G2/G3), o que suaviza curvas. Padrão: Enabled. Quando mexer: desative se a impressora não suportar arcos ou se as curvas saírem com falhas.

### X-Y hole compensation

O que é: compensa o encolhimento dos furos — aumenta os furos no modelo. Padrão: 0 mm. Quando mexer: coloque 0,1–0,2 mm quando um furo sair menor que o modelo (Capítulo 11.19).

### X-Y contour compensation

O que é: compensa o tamanho do contorno externo da peça. Padrão: 0 mm. Quando mexer: coloque valores negativos pequenos (-0,05 a -0,1 mm) quando a peça precisar encaixar com folga.

### Elephant foot compensation

O que é: encolhe as primeiras camadas para compensar o espalhamento na mesa. Padrão: 0,15 mm. Quando mexer: suba para 0,2–0,3 mm se a base continuar maior que o resto (Capítulo 11.9).

### Elephant foot compensation layers

O que é: quantas camadas sofrem a compensação de pé de elefante. Padrão: 1. Quando mexer: suba para 2 se o espalhamento afetar mais de uma camada.

### Precise wall

O que é: melhora a precisão dimensional das paredes. Padrão: marcado. Quando mexer: desmarque só se o fatiamento ficar muito lento.

### Precise Z height

O que é: ajusta a altura Z para compensar a espessura real da camada. Padrão: desmarcado. Quando mexer: marque em peças com muitas camadas finas que precisam de altura exata.

### Convert holes to polyholes

O que é: converte furos circulares em polígonos para imprimir mais rápido. Padrão: desmarcado. Quando mexer: marque em peças com muitos furos pequenos.

## A.3 Quality — ironing, paredes, pontes e balanços

### Ironing type

O que é: o tipo de passada de ferro no topo (No ironing, Top surfaces, Topmost surface, All solid surfaces). Padrão: No ironing. Quando mexer: use Top surfaces em peças que ficam em exposição (Capítulo 4.6).

### Wall generator

O que é: o algoritmo que gera as paredes (Classic ou Arachne). Padrão: Classic. Quando mexer: use Arachne em peças com paredes de espessura irregular ou detalhes finos.

### Walls printing order

O que é: a ordem de impressão das paredes (Inner/Outer ou Outer/Inner). Padrão: Inner/Outer. Quando mexer: use Outer/Inner se a dimensão externa for crítica.

### Print infill first

O que é: imprime o preenchimento antes das paredes em cada camada. Padrão: desmarcado. Quando mexer: marque em peças com balanços internos — o preenchimento sustenta a parede.

### Wall loop direction

O que é: a direção de impressão das paredes (horária ou anti-horária). Padrão: Counter clockwise. Quando mexer: raramente — só se a parede externa mostrar defeito direcional.

### Top surface flow ratio

O que é: o multiplicador de fluxo só no topo. Padrão: 1. Quando mexer: suba para 1,05 se o topo tiver falhas; desça para 0,95 se o topo ficar áspero.

### Bottom surface flow ratio

O que é: o multiplicador de fluxo só na base. Padrão: 1. Quando mexer: suba para 1,05 se a base tiver falhas.

### Only one wall on first layer

O que é: usa uma só parede na primeira camada. Padrão: desmarcado. Quando mexer: marque em peças com a primeira camada detalhada.

### Only one wall on top surfaces

O que é: usa uma só parede nas superfícies de topo. Padrão: marcado. Quando mexer: desmarque se o topo precisar de mais resistência.

### One wall threshold

O que é: a espessura abaixo da qual o programa usa uma só parede. Padrão: 300%. Quando mexer: desça para 200% se paredes finas sumirem.

### Avoid crossing walls

O que é: evita que o bico cruze as paredes em deslocamentos (reduz fios e marcas). Padrão: desmarcado. Quando mexer: marque em peças com fios na superfície — o tempo aumenta um pouco.

### Small area flow compensation (beta)

O que é: compensa o fluxo em áreas muito pequenas. Padrão: desmarcado. Quando mexer: marque em miniaturas com detalhes que somem.

### Bridge flow ratio

O que é: o multiplicador de fluxo nas pontes. Padrão: 1. Quando mexer: suba para 1,1 se a ponte cair; desça para 0,9 se ficar grossa.

### Internal bridge flow ratio

O que é: o multiplicador de fluxo nas pontes internas. Padrão: 1. Quando mexer: como o Bridge flow ratio.

### External bridge density

O que é: a densidade das pontes externas. Padrão: 100%. Quando mexer: desça para 80% se a ponte ficar pesada; suba para 120% se ficar fraca.

### Internal bridge density

O que é: a densidade das pontes internas. Padrão: 100%. Quando mexer: como a External bridge density.

### Thick external bridges

O que é: usa pontes externas mais grossas (mais camadas). Padrão: desmarcado. Quando mexer: marque em pontes longas que caem.

### Thick internal bridges

O que é: usa pontes internas mais grossas. Padrão: marcado. Quando mexer: desmarque se a ponte interna ficar saliente.

### Extra bridge layers (beta)

O que é: adiciona camadas extras nas pontes. Padrão: Disabled. Quando mexer: ative em pontes críticas que caem mesmo com os outros ajustes.

### Filter out small internal bridges

O que é: ignora pontes internas muito pequenas. Padrão: Filter. Quando mexer: mude para Disabled se uma ponte pequena sumir.

### Bridge counterbore holes

O que é: como tratar os furos escareados em pontes. Padrão: None. Quando mexer: raramente.

### Detect overhang walls

O que é: identifica paredes em balanço e as trata com cuidado. Padrão: marcado. Quando mexer: nunca desmarque — sem ele, os balanços saem com fios.

### Print unsupported walls last

O que é: imprime as paredes sem apoio por último, para elas esfriarem apoiadas. Padrão: desmarcado. Quando mexer: marque em peças com balanços que deformam.

### Make overhangs printable

O que é: altera a geometria para criar apoio em balanços impossíveis. Padrão: desmarcado. Quando mexer: só quando o balanço não tem solução — ele muda o modelo.

### Extra perimeters on overhangs

O que é: adiciona paredes extras nos balanços. Padrão: desmarcado. Quando mexer: marque em balanços que ficam fracos.

### Reverse on even

O que é: inverte a direção de impressão em camadas pares. Padrão: desmarcado. Quando mexer: raramente — só para uniformizar a superfície em peças específicas.

## A.4 Strength — paredes, cascas e preenchimento

### Wall loops

O que é: o número de voltas de parede (perímetros) da peça. Padrão: 2. Quando mexer: suba para 3–4 em peças funcionais e 5+ em peças estruturais; é o ajuste que mais aumenta a resistência por grama de filamento.

### Alternate extra wall

O que é: alterna uma parede extra entre camadas para reforçar a junção. Padrão: desmarcado. Quando mexer: marque em peças que quebram entre camadas.

### Detect thin walls

O que é: imprime paredes mais finas que a largura de linha. Padrão: desmarcado. Quando mexer: marque quando um detalhe fino (texto, nervura) não aparecer na Preview.

### Top shell layers

O que é: o número de camadas sólidas no topo. Padrão: 5. Quando mexer: suba para 6–7 se o topo mostrar o preenchimento por baixo (Capítulo 11.4).

### Top shell thickness

O que é: a espessura total do topo sólido. Padrão: 1 mm. Quando mexer: o programa calcula a partir das camadas; ajuste as camadas, não a espessura.

### Top paint penetration layers

O que é: quantas camadas a pintura de cor penetra no topo. Padrão: 5. Quando mexer: suba se a cor pintada não aparecer no topo.

### Top surface density

O que é: a densidade das linhas do topo. Padrão: 100%. Quando mexer: desça para 90% se o topo ficar com excesso de material.

### Top surface pattern

O que é: o desenho das linhas do topo (Monotonic, Concentric, Hilbert Curve). Padrão: Monotonic. Quando mexer: use Concentric em peças redondas e Hilbert Curve para disfarçar as linhas.

### Top layer direction

O que é: o ângulo das linhas do topo. Padrão: -1°. Quando mexer: raramente — só para alinhar o desenho do topo com a peça.

### Top surface expansion

O que é: o quanto o topo sólido se expande para além da parede. Padrão: 0 mm. Quando mexer: suba para 0,2–0,5 mm se o topo soltar da parede.

### Bottom shell layers

O que é: o número de camadas sólidas na base. Padrão: 3. Quando mexer: suba para 4–5 se a base ficar com falhas.

### Bottom surface pattern

O que é: o desenho das linhas da base. Padrão: Monotonic. Quando mexer: como o Top surface pattern.

### Top/Bottom solid infill/wall overlap

O que é: o quanto o topo e a base sólidos entram na parede. Padrão: 25%. Quando mexer: suba para 30% se o topo soltar da parede; desça para 15% para economizar um pouco.

### Sparse infill density

O que é: a densidade do preenchimento. Padrão: 15%. Quando mexer: 10% para peças decorativas, 20–30% para funcionais, 40%+ para estruturais (Capítulo 5.4).

### Sparse infill pattern

O que é: o desenho do preenchimento (Grid, Gyroid, Honeycomb, Cubic, Lightning). Padrão: Grid. Quando mexer: use Gyroid para resistência em todas as direções e Lightning para economia máxima.

### Sparse infill direction

O que é: o ângulo das linhas do preenchimento. Padrão: 45°. Quando mexer: raramente — 45° é o equilíbrio entre resistência e tempo.

### Internal solid infill pattern

O que é: o desenho do preenchimento sólido interno. Padrão: Monotonic. Quando mexer: raramente.

### Solid infill direction

O que é: o ângulo do preenchimento sólido. Padrão: 45°. Quando mexer: raramente.

### Apply gap fill

O que é: onde aplicar o preenchimento de vãos (Nowhere, Everywhere, etc.). Padrão: Nowhere. Quando mexer: use Everywhere em peças com vãos finos que ficam ocos.

### Filter out tiny gaps

O que é: ignora vãos menores que o valor. Padrão: 0 mm. Quando mexer: suba para 0,2 mm se o programa tentar preencher vãos insignificantes.

### Infill/wall overlap

O que é: o quanto o preenchimento entra na parede. Padrão: 15%. Quando mexer: suba para 20–25% se o topo ou o preenchimento soltar da parede.

### Align directions to model

O que é: alinha a direção do preenchimento com a orientação do modelo. Padrão: desmarcado. Quando mexer: marque em peças longas para o preenchimento acompanhar o comprimento.

### Minimum sparse infill threshold

O que é: a área mínima para o programa colocar preenchimento esparso. Padrão: 15 mm². Quando mexer: desça para 5 mm² se regiões pequenas ficarem ocas.

### Infill combination

O que é: combina várias camadas de preenchimento em uma só, mais grossa. Padrão: desmarcado. Quando mexer: marque em peças altas para cortar o tempo de preenchimento quase pela metade.

### Detect narrow internal solid infills

O que é: detecta regiões sólidas estreitas e as preenche corretamente. Padrão: marcado. Quando mexer: nunca desmarque.

### Ensure vertical shell thickness

O que é: garante a espessura mínima das paredes verticais. Padrão: All. Quando mexer: mude para None só se as paredes ficarem grossas demais em peças inclinadas.

## A.5 Speed — velocidades, aceleração e jerk

### First layer speed

O que é: a velocidade da primeira camada. Padrão: 50 mm/s. Quando mexer: desça para 30 mm/s se a peça descolar; suba para 60 mm/s se a aderência estiver boa e você quiser ganhar tempo.

### First layer infill

O que é: o multiplicador de velocidade do preenchimento da primeira camada. Padrão: 105. Quando mexer: desça para 100 se a primeira camada tiver falhas.

### Outer wall speed

O que é: a velocidade da parede externa. Padrão: 200 mm/s. Quando mexer: desça para 100–150 mm/s se a superfície tiver ringing ou falhas; suba para 250 mm/s se a qualidade permitir.

### Inner wall speed

O que é: a velocidade da parede interna. Padrão: 300 mm/s. Quando mexer: suba para ganhar tempo — a parede interna não aparece.

### Sparse infill speed

O que é: a velocidade do preenchimento. Padrão: 270 mm/s. Quando mexer: suba até o limite volumétrico do filamento (Capítulo 8.4).

### Top surface speed

O que é: a velocidade do topo. Padrão: 200 mm/s. Quando mexer: desça para 150 mm/s se o topo ficar áspero.

### Support speed

O que é: a velocidade do suporte. Padrão: 150 mm/s. Quando mexer: desça para 100 mm/s se o suporte encostar na peça.

### Support interface speed

O que é: a velocidade da interface do suporte. Padrão: 80 mm/s. Quando mexer: desça para 60 mm/s se a superfície apoiada ficar ruim.

### Overhang speed

O que é: a velocidade em balanços, por grau de inclinação. Padrão: 50/30/10 mm/s. Quando mexer: desça os valores se o balanço cair; suba se o balanço estiver bom e você quiser tempo.

### Bridge speed

O que é: a velocidade nas pontes. Padrão: 50 mm/s (externa), 150% (interna). Quando mexer: desça para 25–30 mm/s se a ponte cair (Capítulo 11.13).

### Travel speed

O que é: a velocidade de deslocamento sem extrudar. Padrão: 500 mm/s. Quando mexer: suba para 600 mm/s em mesas com muitos objetos separados; desça se a impressora vibrar.

### Acceleration — Normal printing

O que é: a aceleração padrão de impressão. Padrão: 10000 mm/s². Quando mexer: desça para 5000 mm/s² se a impressora vibrar; suba se a mecânica aguentar.

### Acceleration — Outer wall

O que é: a aceleração da parede externa. Padrão: 5000 mm/s². Quando mexer: desça para 3000 mm/s² se a parede externa tiver ringing.

### Jerk (XY)

O que é: a variação instantânea de velocidade nas mudanças de direção. Padrão: 9 mm/s nas paredes, 12 mm/s no deslocamento. Quando mexer: desça para 6 mm/s se houver ringing (Capítulo 11.14).

### Extrusion rate smoothing

O que é: suaviza as variações de fluxo para evitar falhas. Padrão: 0 mm³/s². Quando mexer: suba para 5–10 mm³/s² em peças com muitas mudanças de velocidade.

## A.6 Support — suportes

### Enable support

O que é: liga ou desliga o suporte. Padrão: desmarcado. Quando mexer: ligue quando houver balanço acima de 45–60° (Capítulo 6.2).

### Support Type

O que é: o tipo de suporte (Tree auto, Normal, Tree manual, Organic). Padrão: Tree (auto). Quando mexer: use Normal para grandes áreas planas em balanço.

### Threshold angle

O que é: o ângulo a partir do qual o programa coloca suporte. Padrão: 30°. Quando mexer: suba para 45° para colocar menos suporte; desça para 20° para mais suporte.

### Threshold overlap

O que é: a sobreposição mínima para o programa considerar que há apoio. Padrão: 50%. Quando mexer: raramente.

### First layer density

O que é: a densidade da primeira camada do suporte. Padrão: 90%. Quando mexer: desça para 70% se o suporte grudar na mesa.

### On build plate only

O que é: coloca suporte só onde ele nasce na mesa (não sobre a peça). Padrão: desmarcado. Quando mexer: marque para evitar suporte apoiado na peça.

### Ignore small overhangs

O que é: ignora balanços muito pequenos. Padrão: marcado. Quando mexer: desmarque se um balanço pequeno cair.

### Raft layers

O que é: o número de camadas de raft (jangada). Padrão: 0. Quando mexer: use 2–3 em peças que tombam ou empenam (Capítulo 6.4).

### Top Z distance

O que é: a folga entre o topo do suporte e a peça. Padrão: 0,2 mm. Quando mexer: suba para 0,25 mm se o suporte soldar na peça; desça para 0,15 mm se a superfície apoiada ficar ruim.

### Bottom Z distance

O que é: a folga entre a base do suporte e a mesa. Padrão: 0,2 mm. Quando mexer: como a Top Z distance.

### Top/Bottom interface layers

O que é: o número de camadas densas no contato do suporte com a peça. Padrão: 2. Quando mexer: suba para 3 se a superfície apoiada ficar ruim.

### Support/object XY distance

O que é: a folga lateral entre o suporte e a peça. Padrão: 0,35 mm. Quando mexer: suba para 0,4–0,5 mm se o suporte grudar na lateral da peça.

### Don't support bridges

O que é: não coloca suporte embaixo de pontes. Padrão: desmarcado. Quando mexer: marque se o programa colocar suporte onde uma ponte resolveria sozinha.

## A.7 Multimaterial, Others e Filamento

### Prime tower — Enable

O que é: liga a torre de purga em impressões multicolor. Padrão: marcado. Quando mexer: desmarque só em impressões de uma cor.

### Prime tower — Width

O que é: a largura da torre de purga. Padrão: 35 mm. Quando mexer: suba para 45 mm se a troca de cor sair misturada; desça para 25 mm para economizar.

### Flush into objects' support

O que é: purga o filamento dentro do suporte em vez de na torre. Padrão: marcado. Quando mexer: nunca desmarque — é filamento que iria para o lixo de qualquer jeito.

### Skirt loops

O que é: o número de voltas da saia ao redor da peça. Padrão: 0. Quando mexer: use 1–2 para purgar o bico antes da peça (Capítulo 9.2).

### Brim type

O que é: o tipo de brim (Auto, Always, etc.). Padrão: Auto. Quando mexer: mude para Always em peças que descolam.

### Brim width

O que é: a largura do brim. Padrão: 5 mm. Quando mexer: suba para 8 mm em peças altas e estreitas.

### Spiral vase

O que é: imprime a peça em espiral contínua, com uma só parede. Padrão: desmarcado. Quando mexer: marque para vasos e peças decorativas ocas (Capítulo 13.3).

### Fuzzy skin

O que é: aplica uma textura áspera na superfície. Padrão: Painted only. Quando mexer: mude para All walls para texturizar a peça inteira (Capítulo 9.5).

### Flow ratio

O que é: o multiplicador de extrusão do filamento. Padrão: 0,98 (PLA Basic). Quando mexer: ajuste com o teste de Flow ratio (Capítulo 8.7); faixa típica 0,95–1,05.

### Pressure advance

O que é: a compensação do atraso de pressão no bico. Padrão: 0,02 (direct drive). Quando mexer: ajuste com o teste de Pressure advance (Capítulo 8.7).

### Max volumetric speed

O que é: o máximo de plástico que o bico derrete por segundo. Padrão: 21 mm³/s (PLA Basic). Quando mexer: ajuste com o teste de Max flowrate (Capítulo 8.7).

### Retraction Length

O que é: o quanto o filamento é puxado para trás antes de cada deslocamento. Padrão: 0,8 mm (direct drive). Quando mexer: suba para 1,2 mm se houver fios; desça para 0,6 mm se houver falhas no início das linhas.

### Z-hop height

O que é: o quanto o bico levanta durante os deslocamentos. Padrão: 0,4 mm. Quando mexer: suba para 0,6 mm se o bico raspar na peça; desça para 0,2 mm para ganhar tempo.

### Nozzle temperature

O que é: a temperatura do bico (primeira camada e outras camadas). Padrão: 220 °C / 220 °C (PLA Basic). Quando mexer: ajuste com a torre de temperatura (Capítulo 8.7); faixa do PLA Basic: 190–240 °C.

### Bed temperature

O que é: a temperatura da mesa, por tipo de placa. Padrão: 35 °C (Cool Plate), 45 °C (SuperTack), 55 °C (PEI). Quando mexer: suba 5 °C se a peça descolar; confira a placa selecionada antes.

[ILUSTRAÇÃO: diagrama da anatomia de uma impressão — parede, preenchimento, topo, base, suporte e brim identificados em uma seção transversal]

[ILUSTRAÇÃO: foto de peças impressas de verdade — cubo de calibração, esfera com e sem suporte, vaso em modo espiral e suporte de celular]

[ILUSTRAÇÃO: foto do antes e depois de uma peça com fuzzy skin e de uma peça com ironing no topo]

## A.8 Filament — os parâmetros do perfil de filamento

| Parâmetro | Padrão (PLA Basic) | O que faz | Quando mexer |
|---|---|---|---|
| Nozzle temperature | 220 °C | Temperatura do bico na impressão | Quando trocar de filamento ou quando a torre indicar outro valor |
| Nozzle temperature (first layer) | 220 °C | Temperatura do bico na primeira camada | Quando a primeira camada não grudar |
| Bed temperature | 55 °C | Temperatura da mesa | Conforme o material (PLA 55, PETG 70, ABS 100) |
| Bed temperature (first layer) | 55 °C | Temperatura da mesa na primeira camada | Quando a peça soltar no início |
| Max volumetric speed | 21 mm³/s | O máximo de plástico derretido por segundo | Quando trocar de filamento ou de bico |
| Flow ratio | 1,0 | O multiplicador de extrusão | Depois do teste de flow ratio |
| Pressure advance | 0,02 s | A compensação do atraso de pressão | Depois do teste de pressure advance |
| Retraction length | 0,8 mm | O quanto o filamento recua antes de deslocar | Quando houver stringing |
| Retraction speed | 30 mm/s | A velocidade do recuo | Quase nunca |
| Z-hop | 0,4 mm | O quanto o bico levanta nos deslocamentos | Quando o bico raspar na peça |
| Fan speed (min / max) | 50% / 100% | A faixa de velocidade do ventilador | Conforme o material |
| Min layer time | 4 s | O tempo mínimo por camada | Quando peças pequenas deformarem |
| Density | 1,26 g/cm³ | A densidade do material (para o cálculo de peso) | Quando cadastrar um filamento novo |
| Price | 15,99/kg | O preço do rolo (para o cálculo de custo) | Quando comprar um rolo novo |

## A.9 Cooling — resfriamento por material

O resfriamento é o parâmetro que mais muda entre materiais — e o que mais causa defeito quando está errado:

| Material | Ventilador | Por quê |
|---|---|---|
| PLA | 100% | O PLA precisa esfriar rápido para manter o detalhe |
| PETG | 30–50% | Ventilador forte fragiliza as camadas do PETG |
| ABS / ASA | 0–20% | Ventilador forte empena ABS; quase desligado |
| TPU | 50–100% | O TPU precisa esfriar para não deformar |
| PA (nylon) | 0–30% | Como o ABS: ventilador fraco para não empenar |

Os ajustes de resfriamento ficam no perfil de filamento → Cooling, e os principais são:

- **Fan speed min/max:** a faixa que o programa usa. O programa aumenta o ventilador quando a camada é curta (para esfriar rápido) e reduz quando a camada é longa.
- **Min layer time:** o tempo mínimo que uma camada deve levar. Se a camada for mais rápida que isso, o programa desacelera a impressão para dar tempo de esfriar.
- **Fan speed for overhangs:** o ventilador extra nos balanços — balanço sem vento afunda.
- **Close fan for first layers:** o ventilador desligado nas primeiras camadas, para a peça grudar na mesa.

> **Dica:** se você só lembrar de uma regra de resfriamento, lembre desta: **PLA quer vento, ABS não quer vento**. Todo o resto é ajuste fino.

## A.10 Printer — os parâmetros da impressora que valem conhecer

O perfil de impressora tem centenas de parâmetros, mas só alguns você vai tocar na vida:

| Parâmetro | O que faz | Quando mexer |
|---|---|---|
| Build volume (X/Y/Z) | O tamanho da mesa e a altura máxima | Nunca — vem da impressora |
| Nozzle diameter | O diâmetro do bico | Quando trocar o bico fisicamente |
| Retraction (firmware) | A retração que o firmware faz | Quase nunca — o perfil de filamento manda |
| Max speed (X/Y/Z/E) | As velocidades máximas que a máquina aceita | Nunca — é o limite físico da máquina |
| Start G-code | O ritual de início (aquecer, purgar, nivelar) | Quase nunca — e com cópia do original |
| End G-code | O ritual de fim (desligar, estacionar) | Quase nunca — e com cópia do original |
| Bed shape | O formato da mesa | Nunca |
| Single extruder multimaterial | Se a impressora troca de filamento sozinha | Quando instalar (ou remover) o AMS |

> **Atenção:** o perfil de impressora é o único dos três perfis que descreve hardware real. Um valor errado aqui não gera "peça feia" — gera erro de máquina, G-code inválido ou colisão. Se você não sabe o que um parâmetro de impressora faz, não mexa. O perfil que veio com o programa está certo.

## A.11 Others — skirt, brim, modo especial, fuzzy skin e G-code

| Parâmetro | Padrão | O que faz | Quando mexer |
|---|---|---|---|
| Skirt loops | 1 | As voltas da saia ao redor da peça | Quando a purga inicial falhar |
| Skirt distance | 2 mm | A distância da saia até a peça | Quase nunca |
| Brim type | No brim | O tipo de aba (No brim, Outer brim, Inner brim) | Quando a peça soltar da mesa |
| Brim width | 5 mm | A largura da aba | Quando o brim não segurar a peça |
| Spiral vase | Desmarcado | O modo espiral (uma parede contínua) | Para vasos e peças ocas |
| Print sequence | By layer | A ordem de impressão (por camada ou por objeto) | Para lotes (capítulo 12.9) |
| Fuzzy skin | None | A textura áspera na superfície | Para grip (capítulo 9.10) |
| Fuzzy skin thickness | 0,3 mm | A profundidade da textura | Quando o grip ficar fraco ou forte demais |
| Timelapse | Desmarcado | A gravação do timelapse | Quando quiser registrar a impressão |
| G-code (layer change) | Vazio | Comandos executados a cada camada | Para pausas e trocas manuais |
| Post-processing scripts | Vazio | Scripts executados sobre o G-code | Quase nunca |

## A.12 Developer mode — os parâmetros escondidos (e quando ligar)

O OrcaSlicer esconde uma parte dos seus parâmetros: eles existem, estão no programa, mas não aparecem nas abas — até você ligar o **Developer mode**. É um interruptor nas Preferências (Ctrl+P), na aba **Developer** (capítulo 2.9), e ele existe por um motivo: esses parâmetros são para quem está testando um comportamento novo, seguindo um tutorial avançado ou usando uma impressora especial — e mexer neles sem saber o que fazem é a forma mais rápida de estragar um perfil que funcionava. O modo desenvolvedor não deixa o programa "mais potente": ele deixa o programa mais exposto.

**O que é:** o interruptor que revela os parâmetros marcados como "developer" nas abas de processo, filamento e impressora. **Quando mexer:** quando um tutorial, um problema ou um recurso (como o modo de impressora de esteira, abaixo) pedir um parâmetro que não aparece nas abas. **Valor inicial:** desligado — e continue desligado até precisar. **Exemplo:** você lê que um ajuste de esteira (belt printer) só aparece com a visibilidade Expert ou Developer ligada. Liga o Developer mode, o parâmetro aparece, ajusta, e — se não for usar mais nada dali — pode desligar de novo: os parâmetros revelados não somem do perfil, mas voltam a ficar escondidos.

| Parâmetro | Padrão | O que faz | Quando mexer |
|---|---|---|---|
| Developer mode | Desligado | Mostra os parâmetros marcados como "developer" nas abas de processo, filamento e impressora | Quando um tutorial ou um recurso pedir um parâmetro que não aparece |
| Internal developer mode | Desligado | Liga recursos internos de desenvolvimento do próprio OrcaSlicer | Nunca — só para quem desenvolve o programa |

O mecanismo funciona assim: com o Developer mode desligado, os parâmetros de desenvolvedor não aparecem — e, se você tentar editar um deles por outro caminho (um perfil importado que o contenha, por exemplo), o programa pergunta se quer ligar o Developer mode para editá-lo. Com o modo ligado, eles aparecem nas abas como parâmetros normais, com o mesmo formato dos outros — nada os destaca visualmente, e é por isso que convém anotar o que você mudou: uma semana depois, você não lembra mais qual parâmetro era o escondido. O modo fica gravado nas preferências (o arquivo de configuração guarda `developer_mode`), então ele continua ligado nas próximas vezes que você abrir o programa — até você desligar.

**Como saber se um parâmetro é de desenvolvedor.** Há três sinais. O primeiro é a ausência: você lê num tutorial o nome de um parâmetro, procura nas abas e ele não está lá — nem no modo Advanced (capítulo 1.13). O segundo é o aviso: ao abrir um perfil que contém o parâmetro, o programa pergunta se quer ligar o Developer mode para editá-lo — a pergunta é a confirmação de que o parâmetro existe e está escondido. O terceiro é a documentação: a wiki oficial do OrcaSlicer marca os parâmetros de desenvolvedor, e o changelog de cada versão diz quando um parâmetro novo nasce como "developer" e quando ele é promovido a parâmetro normal. A promoção acontece: um ajuste que era de desenvolvedor numa versão pode virar um ajuste comum na seguinte — e, nesse caso, ele passa a aparecer para todo mundo, sem precisar do modo ligado. Se um tutorial antigo manda ligar o Developer mode para um parâmetro, confira na versão atual (2.5.5): ele pode já ter sido promovido, e o modo não é mais necessário.

**E se o parâmetro sumir numa atualização.** Parâmetros de desenvolvedor não têm a estabilidade dos parâmetros normais: entre uma versão e outra, eles podem mudar de nome, mudar de aba ou desaparecer — porque eram experimentais. Por isso, **não construa um perfil de produção em cima de um parâmetro de desenvolvedor**: se ele sumir na próxima atualização, o perfil carrega com o valor padrão (ou nem carrega), e a peça muda sem aviso. A regra prática é: use o parâmetro de desenvolvedor para testar e aprender; quando descobrir o valor que funciona, anote-o — e, se o parâmetro for promovido a normal, passe a usá-lo pelo caminho normal. E, antes de atualizar o OrcaSlicer, exporte os perfis (capítulo 3.10) e anote os valores dos parâmetros escondidos que você usa: a atualização não apaga o perfil, mas pode apagar o parâmetro — e a anotação é o que permite reconstruir o ajuste do outro lado.

**Perfil compartilhado com ajustes de desenvolvedor.** Se você exportar um perfil (capítulo 3.10) que contém um parâmetro de desenvolvedor e mandar para outra pessoa, o perfil funciona normalmente no computador dela — os valores vão junto e o fatiamento usa os valores guardados, mesmo com o Developer mode desligado. O que ela não consegue, sem ligar o modo, é **editar** aquele parâmetro: ao tentar, o programa pergunta se quer ligar o Developer mode. Na prática, isso significa que um perfil compartilhado pode carregar um ajuste invisível — e quem recebe não vê o ajuste nas abas, nem sabe que ele existe, até tentar mudar alguma coisa por perto. Se você compartilha perfis (num grupo, num fórum, com um amigo), avise quando o perfil usa um parâmetro de desenvolvedor, e diga qual é e por quê: quem recebe decide se liga o modo ou se usa o perfil como está. Um perfil que imprime bem e ninguém sabe por quê é um perfil que ninguém consegue consertar quando parar de imprimir bem.

O caso mais comum em que o Developer mode aparece é a **impressora de esteira (belt printer)**: os ajustes dela pedem o modo de esteira ligado e a visibilidade Expert ou Developer selecionada — sem isso, o programa nem oferece o ajuste. É um recurso de nicho (impressoras com esteira imprimem peças longas em sequência, sem precisar tirar da mesa), e é por isso que ele vive escondido: quem tem uma impressora de esteira sabe onde ligar; quem não tem nunca precisa ver o ajuste.

Há um segundo "Developer mode" que não tem nada a ver com este — e a confusão entre os dois é frequente. As impressoras Bambu Lab têm o seu próprio **Developer mode na impressora** (junto com o LAN mode, nas configurações da impressora): ele permite que o OrcaSlicer use a impressora pela rede local, com funcionalidade completa, sem passar pela nuvem da Bambu. É um ajuste da impressora, não do fatiador — e é ele que o programa pede quando você tenta conectar uma impressora Bambu pela rede local. Ligar o Developer mode no OrcaSlicer não liga o da impressora, e vice-versa: são dois interruptores, em dois lugares, para duas coisas diferentes.

> **Dica:** se você ligou o Developer mode para um ajuste e não vai mais mexer ali, desligue. Não por medo — os parâmetros não fazem nada sozinhos — mas por higiene: com o modo desligado, as abas mostram só o que você usa, e a chance de mudar um parâmetro escondido por engano some. E, antes de ligar, faça backup dos perfis (capítulo 3.10): os parâmetros de desenvolvedor podem mudar de nome ou sumir entre versões, e um perfil que depende deles pode não carregar direito na próxima atualização.

> **Atenção:** o **Internal developer mode** não é uma versão "mais forte" do Developer mode — é o interruptor dos recursos internos de quem desenvolve o OrcaSlicer. Não ligue por curiosidade: ele expõe funções inacabadas, sem documentação e sem garantia de comportamento. Se um tutorial mandar ligar o "internal developer mode", desconfie do tutorial — nenhum ajuste de impressão precisa dele.

## Apêndice B — Glossário

**Aceleração (acceleration):** a taxa com que o bico ganha velocidade. Medida em mm/s². Aceleração alta imprime mais rápido, mas vibra mais.

**Adesão (adhesion):** a força com que a primeira camada gruda na mesa. Sem adesão, a peça solta e vira espaguete.

**AMS (Automatic Material System):** o sistema de troca automática de filamento da Bambu Lab, com até 4 rolos por unidade.

**Brim:** a aba fina ao redor da base da peça, que aumenta a área de contato com a mesa e evita o descolamento.

**Bridge (ponte):** o trecho de filamento impresso no ar entre dois apoios. Pontes curtas saem bem; pontes longas precisam de suporte.

**Calibração (calibration):** o processo de medir e ajustar os parâmetros de um filamento (temperatura, fluxo, pressure advance, retração) para que ele imprima certo.

**Camada (layer):** cada fatia horizontal do modelo. A altura de camada define o detalhe e o tempo de impressão.

**Costura (seam):** a marca vertical onde cada camada começa e termina. Pode ser escondida num canto ou pintada (Capítulo 4.11).

**Elephant foot (pé de elefante):** a base da peça alargada, porque a primeira camada é esmagada contra a mesa. Corrige-se com Elephant foot compensation.

**Fatiar (slice):** transformar o modelo 3D em camadas e gerar o G-code que a impressora executa.

**Filamento (filament):** o plástico em fio que alimenta a impressora. PLA, PETG, ABS, ASA, TPU e PA são os mais comuns (Capítulo 3.8).

**Flow ratio:** o multiplicador de extrusão do filamento. 1,0 é o fluxo nominal; menos que isso subextrui, mais que isso sobreextrui.

**Fuzzy skin:** a textura áspera aplicada na superfície da peça, imitando grip ou lixa.

**G-code:** a linguagem de comandos que a impressora executa (mover, extrudar, aquecer). O fatiador gera o G-code a partir do modelo.

**Infill (preenchimento):** o miolo da peça, entre as paredes. A densidade (15%, por padrão) define peso e resistência.

**Ironing:** o alisamento do topo com o bico quente, que deixa a superfície lisa.

**Jerk:** a variação instantânea de velocidade nas mudanças de direção. Jerk alto é rápido e vibra; jerk baixo é lento e suave.

**Klipper:** o firmware de impressora que o OrcaSlicer suporta nativamente, com funções como Input Shaping e Pressure Advance avançados.

**Overhang (balanço):** a parte do modelo que fica suspensa no ar, sem apoio embaixo. Balanços acima de 45° precisam de suporte.

**Pressure advance:** a compensação do atraso de pressão no bico, que evita o excesso de plástico nos cantos.

**Prime tower (torre de purga):** a torre impressa ao lado da peça em impressões multicolor, onde o bico purga o filamento da cor anterior.

**Raft (jangada):** a base grossa impressa sob a peça, para aderência em peças que tombam ou empenam.

**Retração (retraction):** o recuo do filamento antes de cada deslocamento, para não deixar fios (stringing).

**Seam (costura):** ver Costura.

**Shell (casca):** as camadas sólidas do topo e da base da peça.

**Skirt (saia):** a linha fina ao redor da peça na primeira camada, usada para purgar o bico.

**Spiral vase (vaso espiral):** o modo que imprime a peça em espiral contínua, com uma só parede e sem costura.

**Stringing:** os fios finos de plástico entre partes da peça, causados por retração insuficiente ou filamento úmido.

**Suporte (support):** a estrutura temporária que sustenta balanços e pontes durante a impressão, removida depois.

**Top surface (superfície superior):** as camadas sólidas do topo da peça.

**Volumetric speed (velocidade volumétrica):** o máximo de plástico que o bico derrete por segundo, em mm³/s. É o limite real de velocidade da impressão.

**Wall (parede):** os perímetros da peça — as voltas externas e internas que formam a casca lateral.

**Warping (empenamento):** o levantamento das bordas da peça durante a impressão, causado pelo resfriamento desigual (comum em ABS).

**Z-hop:** o levantamento do bico durante os deslocamentos, para não raspar na peça.

**Arachne:** o algoritmo gerador de paredes que varia a largura de linha para preencher a espessura exata da parede, sem vão no meio.

**Bico (nozzle):** a peça de metal por onde sai o filamento derretido. O diâmetro (0,4 mm no padrão) define a largura mínima de linha e a espessura mínima de parede.

**Bowden:** o tipo de extrusora em que o motor fica longe do bico e empurra o filamento por um tubo. Precisa de mais retração que o direct drive.

**Direct drive:** o tipo de extrusora em que o motor fica junto ao bico. Retração curta e precisa; o padrão das Bambu.

**Enforcer:** um modificador que força a geração de suporte numa região — o inverso do bloqueador.

**Extrusora (extruder):** o conjunto que empurra o filamento para o bico. Direct drive ou Bowden.

**Fan (ventilador):** o ventilador que esfria o plástico recém-depositado. PLA quer vento; ABS não.

**Gap infill:** o preenchimento fino que o programa coloca no vão entre paredes quando a espessura não é múltiplo da largura de linha (no modo Classic).

**Gizmo:** a ferramenta visual de mover, girar e escalar na mesa (teclas M, R, S).

**Hotend:** o conjunto do bico e do bloco aquecedor, onde o filamento derrete.

**Layer shift:** ver Camadas deslocadas (problema 11.6).

**Manifold:** um modelo 3D "fechado", sem buracos na malha. Modelos não-manifold fatiam errado.

**Mesa (bed):** a superfície onde a peça é impressa. Pode ser texturizada (PEI) ou lisa, e é aquecida conforme o material.

**Modifier (modificador):** um objeto (cubo, cilindro, esfera) que muda as configurações só na região que ele cobre.

**Orca Cloud:** o serviço opcional de sincronização de perfis do OrcaSlicer. Funciona offline sem ele.

**Perímetro (perimeter):** o mesmo que parede (wall) — a volta que forma a casca lateral da peça.

**Placa (plate):** cada mesa de impressão do projeto. Um projeto pode ter várias placas.

**Purge (purga):** o filamento descartado na troca de cor ou no início da impressão, para limpar o bico.

**Scarf joint:** a junta em chanfro que sobrepõe o início e o fim da camada, deixando a costura quase invisível (beta).

**Speed Dial:** a busca rápida de comandos do OrcaSlicer (tecla Espaço).

**STL:** o formato de arquivo 3D mais comum — uma malha de triângulos, sem cor e sem configuração.

**3MF:** o formato de projeto do OrcaSlicer — guarda o modelo, as cores, os perfis e as configurações num só arquivo.

**VFA (vertical fine artifacts):** os artefatos de frequência vertical — ondulações finas e regulares na parede, causadas pela vibração do motor.


**Z-seam:** o mesmo que costura (seam) — o ponto onde cada camada começa e termina.

## Apêndice C — Menus e atalhos

### Atalhos de teclado

| Atalho | Ação |
|---|---|
| Ctrl+I | Adicionar modelo |
| Ctrl+O | Abrir projeto (pede para salvar o atual primeiro) |
| Ctrl+S | Salvar projeto |
| Ctrl+P | Preferências |
| Espaço | Open Speed Dial |
| M | Ferramenta Move |
| R | Ferramenta Rotate |
| S | Ferramenta Scale |
| Ctrl+C / Ctrl+V | Copiar / colar objeto |
| Delete | Apagar o objeto selecionado |
| Ctrl+Z / Ctrl+Y | Desfazer / refazer |
| Ctrl+A | Selecionar tudo |
| F | Centralizar a vista na mesa |
| 1 / 2 / 3 | Vista frontal / lateral / superior |

### Menu File

| Item | O que faz |
|---|---|
| Edit | Abrir o editor de texto do G-code |
| View | Alternar as vistas |
| Preferences (Ctrl+P) | Preferências do programa |
| Open Speed Dial (Espaço) | Busca rápida de comandos |
| Preset Bundle | Importar/exportar pacotes de perfis |
| Sync Presets | Sincronizar perfis com a nuvem (Orca Cloud) |
| Plugins | Gerenciar plugins |
| Help | Ajuda e versão |

### Menu de calibração (ícone de grade na barra de título, aba Prepare)

| Item | O que faz |
|---|---|
| Temperature | Torre de temperatura |
| Max flowrate | Fluxo volumétrico máximo |
| Pressure advance | Compensação de pressão |
| Flow ratio | Multiplicador de extrusão |
| Retraction | Teste de retração |
| Cornering | Teste de cantos |
| Input Shaping | Compensação de vibração (submenu) |
| VFA | Artefatos de frequência vertical |
| Calibration Guide | Guia de calibração embutido |

### Menu Edit

| Item | O que faz |
|---|---|
| Undo / Redo | Desfazer / refazer a última ação |
| Copy / Paste | Copiar / colar o objeto selecionado |
| Delete | Apagar o objeto selecionado |
| Select all | Selecionar todos os objetos da mesa |
| Fix model | Reparar a malha do modelo selecionado |

### Menu View

| Item | O que faz |
|---|---|
| Top / Front / Side | Vistas ortográficas da mesa |
| Isometric | Vista isométrica |
| Zoom in / out | Aproximar / afastar a vista |
| Show / hide grid | Mostrar ou esconder a grade da mesa |

### Menu da barra de camadas (Preview, botão direito)

| Item | O que faz |
|---|---|
| Add pause | Pausar a impressão naquela camada |
| Add custom G-code | Inserir G-code naquela camada |
| Change filament | Trocar o filamento a partir daquela camada |

### Abas do editor de filamento

| Aba | Contém |
|---|---|
| Filament | Tipo, fabricante, densidade, preço, temperaturas |
| Cooling | Ventilador, tempo mínimo por camada |
| Setting Overrides | Exceções do filamento sobre o processo |
| Advanced | Flow ratio, pressure advance, retração, Z-hop |
| Multimaterial | Volumes de purga e troca de filamento |
| Dependencies | Perfis de impressora dependentes |
| Notes | Anotações livres sobre o rolo |
