---
title: "Lychee Slicer — Guia Completo"
subtitle: "Do primeiro fatiamento em resina ao domínio das configurações"
lang: pt-BR
date: 2026-12-29
---

---

# Sobre este guia

Este guia é gratuito, sob a licença CC BY-NC-SA 4.0.

Você pode baixar, ler, imprimir e compartilhar de graça, desde que dê os créditos e não use para fins comerciais.

Não pode vender este guia, nem incluí-lo em curso, apostila ou material pago, nem remover os créditos e a licença. Pode adaptar, desde que mantenha a mesma licença.

Baixe sempre a versão atualizada no link oficial: github.com/ils15/tutoriais-impressao-3d

Encontrou alguém vendendo? Denuncie abrindo uma issue no repositório: github.com/ils15/tutoriais-impressao-3d/issues

## Versão coberta e impressora de referência

**Versão coberta: Lychee Slicer 8.0.8** (lançada em 23 de dezembro de 2026). É a versão estável mais recente na data deste guia: o changelog oficial registra a 8.0.8 como a versão que traz o "Final Check", a revisão final da cena antes da exportação, além de correções de suportes, de importação e de fatiamento. Se a sua versão for outra, quase tudo aqui continua valendo, mas os nomes de menu e os valores padrão podem diferir em detalhes. A linha 8 é uma reconstrução completa do programa (novo motor, nova interface) — quem vem da linha 7 vai notar a diferença logo na primeira tela, mas os conceitos são os mesmos.

O Lychee Slicer é o fatiador de resina (MSLA) mais recomendado hoje para hobby e miniaturas. Ele transforma um modelo 3D (`.stl`, `.obj`, `.3mf`, `.lys` e outros) no arquivo que a impressora de resina lê — as imagens de cada camada, os tempos de exposição e os movimentos da mesa e da plataforma. Ele traz perfis de mais de 750 impressoras de resina, é o único dos grandes fatiadores de resina com build atual para Linux e roda também em Windows e macOS.

Este guia cobre **só a edição gratuita, o Lychee Lite**. O Lite é grátis para sempre, mas exige uma conta gratuita da Lychee (para baixar e para usar) e mostra anúncios na exportação. A edição paga, o Lychee Plus, custa € 9,99 por mês e destrava recursos como o Magic Button avançado, a biblioteca e a exportação sem anúncios — nada disso é necessário para acompanhar este guia: tudo o que está aqui funciona no Lite gratuito. Quando um recurso for exclusivo do Plus, o guia avisa.

**Impressora de referência: Elegoo Mars 5 Ultra.** É uma impressora MSLA 9K muito popular, com perfil oficial no Lychee, e é a impressora usada em todas as capturas e em todos os valores deste guia. A resina de referência é a **Elegoo Standard Resin, cinza**, uma resina padrão barata e muito comum — o ponto de partida de quase todo mundo que começa em resina. **Atenção aos valores:** o perfil oficial do Lychee para essa combinação ("Default (official) 50 um", lido na tela) traz exposição normal de 2 s, base de 25 s, 4 camadas de base e 6 de transição — valores diferentes da tabela oficial da Elegoo (2,5 a 3 s / 25 a 35 s / 2 camadas de base). Os valores de referência deste guia (2,5 s, 32 s, 2 camadas de base, 6 de transição) são os da tabela da Elegoo, aplicados num perfil próprio criado no programa ("Elegoo Rapid / Standard Grey (Standard cinza) 50 um") — o Capítulo 3, seção 3.7, explica os dois perfis e como criar o seu. Se a sua impressora for outra, os valores de exposição mudam (cada resina e cada impressora têm os seus), mas o caminho para encontrá-los é o mesmo — o Capítulo 7 ensina a calibrar.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem está começando em resina. Se você já imprime em FDM e está migrando, os Capítulos 1 e 2 situam você no programa, e o Capítulo 8 (segurança) é leitura obrigatória antes da primeira impressão — resina líquida não é filamento, e os cuidados são outros. O Apêndice A explica os parâmetros do programa um a um, para consulta rápida.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

> **Atenção:** impressão em resina envolve resina líquida não curada, que irrita a pele e não pode ir para o ralo nem para o lixo comum. Leia o Capítulo 8 antes de abrir o primeiro frasco. Nenhuma peça deste guia vale uma alergia — e a alergia a resina, uma vez desenvolvida, não some.

---

# Capítulo 1 — Começando

## 1.1 O que é o Lychee Slicer

O Lychee Slicer é um fatiador para impressão 3D em resina, desenvolvido pela Mango 3D (hoje Lychee). Ele pega um modelo 3D e prepara tudo o que a impressora precisa: orienta a peça na plataforma, cria os suportes, escava o interior (para economizar resina), fura os drenos, calcula o tempo de exposição de cada camada e grava o arquivo final (`.ctb`, `.goo`, `.lys` e outros formatos, conforme a impressora).

Se você vem do FDM (Bambu Studio, OrcaSlicer, PrusaSlicer, Cura), a lógica é parecida — modelo, fatiamento, arquivo para a impressora — mas o processo físico é outro: em vez de um bico depositando filamento derretido, uma tela LCD projeta a imagem de cada camada em luz UV, curando a resina líquida camada por camada. Isso muda quase tudo nos parâmetros: não há temperatura de bico, retração ou preenchimento; há tempo de exposição, altura de elevação, velocidade de subida e de descida, e suportes que seguram a peça de cabeça para baixo, pendurada na plataforma.

O que o Lychee tem de diferente:

- **É feito para resina, e só para resina (na prática).** Os perfis, os suportes, a detecção de ilhas e as ferramentas de escavação nasceram para o fluxo MSLA — não são uma adaptação de um fatiador de filamento.
- **750+ impressoras com perfil pronto.** Elegoo, Anycubic, Phrozen, Creality, Uniformation, Prusa (SL1/SL1S) e muitas outras: você escolhe o modelo e o Lychee já sabe o tamanho da mesa, a resolução da tela e os tempos de exposição de partida.
- **Ferramentas que os outros não têm (ou cobram).** Detecção automática de ilhas (as partes que ficariam flutuando sem suporte), suportes automáticos com vários presets, escavação com furos de drenagem, o Magic Button (orientar + suportes + escavar em um clique, no Plus) e o Final Check (revisão da cena antes de exportar, novidade da 8.0.8 — exclusivo do Plus).
- **Roda em Windows, macOS e Linux.** É o único dos grandes fatiadores de resina com build atual para Linux — AppImage e pacote `.deb`. O CHITUBOX, o principal concorrente, não tem build Linux atual.

> **Dica:** se você já usou o CHITUBOX ou o Photon Workshop, vai reconhecer o fluxo — importar, orientar, suportar, escavar, fatiar, exportar. Os nomes mudam e os painéis ficam em lugares diferentes, mas a ordem do trabalho é a mesma. Este guia usa os nomes do Lychee 8.0.8.

## 1.2 Resina (MSLA) em poucas palavras

Uma impressora MSLA tem um tanque (o vat) com resina líquida, uma tela LCD embaixo do tanque e uma plataforma (a build plate) que mergulha na resina. A cada camada, a tela mostra a imagem daquela fatia em luz UV, a resina cura onde a luz bate, a plataforma sobe um pouco para descolar a camada do filme do tanque (o FEP) e desce de novo para a próxima camada. No fim, a peça sai pendurada na plataforma, coberta de resina líquida — e ainda precisa ser lavada e curada antes de usar.

Três consequências práticas, que explicam quase todas as decisões deste guia:

- **A peça imprime de cabeça para baixo, pendurada.** Por isso os suportes são indispensáveis: eles seguram cada parte da peça enquanto ela é puxada para cima, camada por camada. Sem suporte, a peça cai no tanque.
- **A resina líquida é tóxica antes de curar.** Ela irrita pele e olhos, e a alergia se desenvolve com a exposição repetida. Luvas de nitrila, ventilação e óculos não são exagero — são o básico. O Capítulo 8 detalha tudo.
- **A impressão não termina na impressora.** Depois de imprimir vem a lavagem (álcool isopropílico ou água, conforme a resina), a secagem e a cura final sob luz UV. Uma peça mal lavada ou mal curada fica pegajosa, fraca e continua tóxica ao toque.

> **Na prática:** uma miniatura de 28 mm pode levar 2 a 4 horas para imprimir, mais 15 a 30 minutos de lavagem e cura. O tempo de impressão depende quase só da altura da peça (o número de camadas), não de quanto da mesa está ocupada — imprimir uma miniatura ou dez miniaturas juntas, com a mesma altura, leva praticamente o mesmo tempo. É por isso que encher a plataforma vale a pena em resina.

## 1.3 Baixar e instalar

Baixe **somente do site oficial, lychee.co** — a página de download é lychee.co/download-lychee-slicer. Não baixe de sites de terceiros, de links encurtados que alguém postou, nem de "versões desbloqueadas": além do risco de malware, só o site oficial tem a versão atual.

> **Atenção:** em 3 de dezembro de 2026 a Lychee avisou que o instalador do Windows da versão 8.0.5 foi trocado por um arquivo com malware entre 30 de novembro e 3 de dezembro de 2026. O Linux e o macOS **não foram afetados**. O arquivo foi substituído pelo original e o problema não existe na 8.0.8 — mas o episódio mostra por que o download tem que ser sempre do site oficial, e por que vale conferir a versão depois de instalar (Capítulo 1, seção 1.5).

**Windows.** Baixe o instalador 64-bit (`.exe`) da versão 8.0.8 e execute. Na primeira execução o Windows pode mostrar o aviso de aplicativo desconhecido — clique em "Mais informações" e depois em "Executar assim mesmo". O Lychee 8 instala como um aplicativo separado: se você tinha a versão 7, ela continua no computador.

**macOS.** Baixe o `.dmg` da sua arquitetura (arm64 para Apple Silicon, x86_64 para Intel), abra e arraste o Lychee Slicer para a pasta Aplicativos. Na primeira abertura, o macOS pode bloquear o aplicativo: vá em Ajustes do Sistema → Privacidade e Segurança e clique em "Abrir assim mesmo".

**Linux.** O Lychee 8.0.8 para Linux vem como **AppImage x86_64** (cerca de 279 MB) e também como pacote `.deb`. Para o AppImage:

```bash
chmod +x LycheeSlicer-8.0.8-linux-x86_64.AppImage
./LycheeSlicer-8.0.8-linux-x86_64.AppImage
```

Não é preciso instalar nada: o AppImage roda direto. Se o seu sistema não tiver FUSE (o AppImage reclama de "Cannot mount AppImage"), extraia o conteúdo com `./LycheeSlicer-8.0.8-linux-x86_64.AppImage --appimage-extract` e rode `./squashfs-root/AppRun`. O Lychee 8 precisa de uma placa de vídeo com suporte a **Vulkan 1.1** — em máquinas sem GPU dedicada, o driver de software Mesa (Lavapipe) funciona para estudar e fatiar, embora o fatiamento fique mais lento.

**Requisitos mínimos (segundo a Lychee):** Windows 8 64-bit ou superior, macOS 10.14.6 ou superior, ou Linux; 16 GB de RAM; placa de vídeo com WebGL2; monitor de pelo menos 1280×800 (1920×1080 ou mais recomendado). Para impressoras acima de 8K, a Lychee recomenda GPU dedicada com mais memória — o fatiamento de arquivos grandes pesa na placa de vídeo.

## 1.4 A conta gratuita Lychee

O Lychee Slicer exige uma **conta gratuita da Lychee** para baixar e para usar — inclusive no Lite gratuito. A conta é criada no site ou na primeira abertura do programa, com e-mail e senha. Sem login, o programa não abre a área de trabalho.

O que a conta dá, no Lite gratuito:

- Uso completo do fatiador: importar, orientar, suportes automáticos e manuais, escavação, fatiamento e exportação.
- Acesso aos perfis de impressora e de resina da comunidade (a Lychee Library, em parte).
- **30 dias de Plus incluídos** na primeira ativação, para testar os recursos pagos — depois disso, o programa volta sozinho ao Lite, sem cobrar nada.

O que o Lite **não** tem (e o guia marca quando aparecer): o Magic Button completo, alguns presets avançados de suporte, a biblioteca completa e a exportação sem anúncios. Nada disso impede o fluxo deste guia: cada passo aqui é feito com o Lite.

> **Dica:** crie a conta com um e-mail que você realmente usa. É para esse e-mail que vão os avisos de segurança (como o do instalador 8.0.5) e a recuperação de senha. Não use a conta de outra pessoa: os perfis e as licenças ficam vinculados a ela.

## 1.5 A primeira abertura: o assistente de boas-vindas

Na primeira execução, depois do login, o Lychee abre o assistente de boas-vindas. Ele pede três coisas: a sua impressora, a sua resina e o idioma. Vale a pena fazê-lo com calma: as escolhas dele definem os perfis que você vai ver depois. Ele pode ser refeito a qualquer momento — a impressora se troca no painel de impressoras, sem refazer o assistente.

**Passo 1 — Impressora.** A lista traz centenas de modelos, por fabricante. Digite "Mars 5 Ultra" na busca e marque a **Elegoo Mars 5 Ultra**. O Lychee mostra o volume de impressão (153,36 × 77,76 × 165 mm), a resolução da tela (9K, 8520 × 4320) e o formato de arquivo que ela lê (`.ctb`). Se a sua impressora for outra, escolha ela aqui — o resto do guia funciona igual, só os valores de exposição mudam.

**Passo 2 — Resina.** O assistente lista as resinas por fabricante e por tipo. Escolha a **Elegoo Standard Resin** (cinza) — é a resina de referência deste guia. Se você já tem outra resina, escolha ela: o Lychee ajusta os tempos de exposição de partida para a resina escolhida.

**Passo 3 — Idioma e unidades.** O Lychee 8.0.8 tem interface em português (Brasil) — escolha "Português" se ainda não estiver. As unidades são milímetros e segundos, o padrão da impressão 3D.

Ao terminar, o Lychee abre a área de trabalho com a mesa vazia da Mars 5 Ultra. Antes de continuar, confira a versão: no menu principal, o número da versão aparece na tela inicial e em **Ajuda → Sobre**. Tem que ser **8.0.8**. Se for outra, baixe a 8.0.8 no site oficial — as capturas e os valores deste guia foram feitos nela.

## 1.6 O primeiro fatiamento em dez minutos

Você não precisa entender nada de suportes para o primeiro teste. O Lychee tem um modelo de demonstração e um fluxo guiado — siga os passos e fatie uma peça agora:

1. **Importe um modelo.** Arraste um arquivo `.stl` para a janela do Lychee, ou use **Arquivo → Importar**. Para o primeiro teste, qualquer modelo pequeno serve — uma miniatura, um cubo de calibração, um chaveiro. O Lychee aceita `.stl`, `.obj`, `.3mf`, `.lys` e outros formatos.
2. **Centralize na mesa.** Com o modelo selecionado, clique no botão de centralizar (ou pressione a tecla de atalho). O modelo vai para o centro da plataforma.
3. **Adicione suportes automáticos.** No painel de suportes, clique em **Suportes automáticos**. O Lychee analisa o modelo e coloca os suportes onde precisa. Não se preocupe se parecer muito suporte — no começo, suporte demais é melhor que suporte de menos.
4. **Fatie.** Clique no botão **Fatiar** (o grande, no canto inferior). O Lychee calcula cada camada e mostra a pré-visualização camada por camada.
5. **Exporte.** Clique em **Exportar** e salve o arquivo (`.ctb` para a Mars 5 Ultra). No Lite, a exportação mostra um anúncio antes de liberar o arquivo — é o preço da versão gratuita.

Pronto: o arquivo está pronto para ir para o pendrive e para a impressora. Os capítulos seguintes explicam cada um desses passos em detalhe — o que o suporte automático fez, por que a peça precisa ser inclinada, como escolher o tempo de exposição e como saber, antes de imprimir, se vai dar certo.

> **Exemplo:** no computador usado para este guia, o primeiro fatiamento de teste foi um cubo de calibração de 20 mm na Mars 5 Ultra, com a Elegoo Standard Resin cinza: 0,05 mm de altura de camada, 400 camadas, cerca de 50 minutos de impressão estimada (com suportes automáticos e escavação). O arquivo `.ctb` ficou com poucos megabytes. É um bom primeiro teste: barato, rápido e fácil de medir com um paquímetro.

## 1.7 O projeto de demonstração deste guia

Para que você possa repetir cada passo com os mesmos números, este guia usa um projeto de demonstração fixo: **três modelos simples sobre a mesa da Mars 5 Ultra** — um cubo de calibração de 20 mm, uma esfera de 30 mm e um cilindro de 30 mm de diâmetro por 40 mm de altura. Eles são pequenos, imprimem rápido e mostram tudo o que importa: orientação, suportes, escavação e exposição.

Quando o guia disser "repita com o projeto de demonstração", é com esses três modelos. Eles podem ser baixados de qualquer repositório de modelos gratuitos (um cubo de calibração, uma esfera e um cilindro são os modelos mais básicos que existem) ou modelados em minutos em qualquer programa 3D.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

## 1.8 O fluxo de trabalho completo, em uma página

O trabalho em resina tem uma ordem fixa. Decore-a — ela é o esqueleto de todos os capítulos:

1. **Importar** o modelo (Capítulo 2).
2. **Orientar** — inclinar a peça para reduzir a sucção e esconder as marcas dos suportes (Capítulo 3).
3. **Adicionar suportes** — automáticos primeiro, manuais para corrigir (Capítulo 4).
4. **Escavar e furar** — tirar resina do interior e abrir drenos (Capítulo 5).
5. **Escolher a resina e os tempos de exposição** — o perfil certo, calibrado (Capítulos 6 e 7).
6. **Fatiar e revisar** — camada por camada, com o Final Check (Capítulo 9).
7. **Exportar** o arquivo da impressora (Capítulo 9).
8. **Imprimir, lavar e curar** — fora do programa, mas com checklist (Capítulo 10).
9. **Se falhar, diagnosticar** — Capítulo 11, com 20 fichas de problemas.

Pular um passo quase sempre custa uma impressão: peça sem suporte cai no tanque, peça sem dreno racha na cura, exposição errada gruda tudo no FEP. O guia mostra o que acontece quando cada passo é pulado — para você reconhecer o erro na próxima vez.

## 1.9 O que o Lychee não faz (e o que usar no lugar)

- **Não modela.** O Lychee prepara modelos prontos para imprimir; ele não cria modelos 3D. Para modelar, use Blender (grátis), Tinkercad (grátis, no navegador) ou ZBrush (pago, o padrão para miniaturas).
- **Não repara modelos quebrados.** Se o `.stl` vier com buracos ou normais invertidas, o Lychee pode reclamar na importação. Repare antes no próprio Lychee (ele tem uma verificação básica), no Windows 3D Builder, no Meshmixer ou no site do fabricante do modelo.
- **Não controla a impressora durante a impressão.** Depois de exportar, o arquivo vai para o pendrive (ou por Wi-Fi, nas impressoras que suportam) e a impressão é acompanhada no visor da impressora. O Lychee não monitora a impressão em tempo real.
- **Não lava nem cura.** A lavagem e a cura são processos físicos, fora do programa — com estação de lavagem e cura, ou com álcool isopropílico, água e uma lâmpada UV. O Capítulo 10 explica o fluxo.

## 1.10 Erros comuns na primeira execução

**"O programa não abre" (Linux).** O Lychee 8 precisa de Vulkan 1.1. Em máquinas sem GPU dedicada, instale o driver de software Mesa (`mesa-vulkan-drivers`, no Ubuntu/Debian) — o Lavapipe resolve. Sem FUSE, extraia o AppImage (`--appimage-extract`) e rode o `AppRun` extraído. E nunca rode o Lychee como root (administrador): o programa recusa abrir com direitos de administrador — rode com o seu usuário normal.

**"Pede login e não consigo baixar".** O download e o uso exigem a conta gratuita Lychee. Crie a conta no site (lychee.co) e entre com o mesmo e-mail e senha no programa. Se a senha não entrar, redefina no site — o programa usa a mesma conta.

**"Minha impressora não aparece na lista".** O Lychee cobre mais de 750 modelos, mas nem todos. Se a sua não estiver lá, escolha um modelo parecido da mesma marca (mesma resolução de tela e mesmo volume) e ajuste o volume de impressão depois, ou crie um perfil personalizado (Capítulo 3, seção 3.9). Nunca use o perfil de outra marca sem conferir o formato de arquivo que a sua impressora lê.

**"O modelo importado aparece minúsculo ou gigante".** O `.stl` não guarda unidade: um modelo feito em polegadas ou em metros chega no tamanho errado. Use a ferramenta de escala (Capítulo 2) e confira as dimensões no painel — um cubo de calibração deve medir 20 mm, não 20 cm nem 0,02 mm.

## 1.11 Atualizar o programa e os perfis

O Lychee 8 atualiza sozinho: quando há uma versão nova, ele avisa e baixa a atualização. As grandes (como a da 7 para a 8) nem sempre aparecem no atualizador interno — nesse caso, baixe no site oficial. Os perfis de impressora e de resina são atualizados pela nuvem: quando a Lychee publica um perfil novo (ou corrige um tempo de exposição), ele aparece na sua lista sem você precisar reinstalar nada.

> **Dica:** antes de atualizar no meio de um projeto, exporte o arquivo fatiado que já funciona. Atualização de fatiador no meio de uma série de impressões é o jeito mais rápido de descobrir que um valor padrão mudou — e só perceber na terceira peça falhada.

## 1.12 A primeira semana com o Lychee: o que esperar

- **Dia 1:** instale, crie a conta, escolha a impressora e a resina, fatie o cubo de calibração e imprima. Meça o cubo com o paquímetro: ele tem que ter 20 mm. Se não tiver, o Capítulo 7 explica como ajustar.
- **Dia 2–3:** imprima a matriz de calibração de exposição (o Capítulo 7 ensina) e descubra o tempo certo da sua resina na sua impressora. É o ajuste que mais muda a qualidade.
- **Dia 4–5:** brinque com os suportes: gere os automáticos, apague alguns, adicione manuais, veja o que acontece quando uma ilha fica sem suporte. O Capítulo 4 é o mais importante do guia.
- **Dia 6–7:** escave uma peça oca, fure os drenos, imprima e compare o consumo de resina com a peça maciça. O Capítulo 5 mostra a economia real.

No fim da primeira semana, você imprime miniaturas com suportes que saem limpos, exposição calibrada e peças que não racham na cura. O resto do guia é aprofundamento — e consulta, quando algo der errado.

## 1.13 O Lychee e os outros fatiadores: quando usar cada um

O Lychee é o fatiador de resina deste guia — mas não é o único. Os outros guias desta série cobrem os fatiadores de filamento (Bambu Studio, OrcaSlicer, Anycubic Next Slicer, PrusaSlicer, Cura) e os próximos guias de resina cobrem o CHITUBOX, o Photon Workshop, o VoxelDance Tango e o PreForm. A regra de escolha é simples: **o fatiador certo é o que tem o perfil da sua impressora e o fluxo que você entende**. Para resina, o Lychee é o ponto de partida recomendado — e depois de aprender nele, os outros fatiadores de resina são variações do mesmo fluxo (importar, orientar, suportes, escavar, fatiar, exportar).

## 1.14 O que você precisa antes de começar (a lista de compras)

Antes da primeira impressão, tenha: a impressora (Mars 5 Ultra ou a sua), resina (Standard cinza, 500 ml para começar), luvas de nitrila (uma caixa), óculos de segurança, álcool isopropílico (1 litro), um pote para lavar (ou a estação de lavagem e cura), papel toalha, uma espátula de plástico, uma bandeja para a bancada, um paquímetro digital barato e uma lanterninha UV (para curar os drenos tapados e os reparos). Sem a estação de lavagem e cura, dá para começar com potes e uma lâmpada UV — mas a estação vale o investimento na segunda semana, quando o volume de peças aumentar.

## 1.15 Quanto custa começar em resina

Os custos de entrada (valores de referência, variam por loja e por época): a impressora (a Mars 5 Ultra custa na faixa de R$ 2.000 a R$ 2.500 no Brasil), a resina (R$ 130 a R$ 180 o litro), a estação de lavagem e cura (R$ 600 a R$ 1.000), os consumíveis (luvas, álcool, FEP de reserva, R$ 200). O custo por peça, depois disso, é de R$ 1 a R$ 5 de resina por miniatura — e é por isso que a resina vale a pena para quem imprime muito: o investimento inicial se paga em dezenas de peças, não em centenas.

## 1.16 O Lychee no seu computador: roda no meu PC?

O Lychee 8.0.8 roda em Windows 8 64-bit ou superior, macOS 10.14.6 ou superior e Linux (AppImage ou .deb), com 16 GB de RAM e placa de vídeo com WebGL2 e Vulkan 1.1. Na prática: qualquer computador de 2020 para cá roda o Lychee para estudar e fatiar — e para impressoras até 8K, a GPU dedicada é recomendada, mas não obrigatória (o driver de software Mesa funciona, mais devagar). Se o seu computador roda o navegador com várias abas, roda o Lychee. Se ele engasga no navegador, vai engasgar no fatiamento de peças grandes — e aí vale simplificar os modelos (Apêndice A, "Simplificar modelo").

## 1.17 A comunidade: aprender com quem imprime

A impressão em resina tem uma comunidade grande e generosa: o grupo oficial do Lychee Slicer no Facebook, os fóruns de impressão 3D, os canais de miniaturas e os repositórios de modelos gratuitos (Printables, Thingiverse, MyMiniFactory). Use-os para: ver o que os outros imprimem com a sua impressora e a sua resina, pedir ajuda com fotos e valores (Capítulo 11, seção 11.21) e baixar modelos para os projetos do Capítulo 13. E contribua de volta: poste as suas peças, os seus valores calibrados e as suas falhas — a comunidade aprende com quem compartilha.

## 1.18 O guia e as atualizações: como acompanhar

O Lychee muda — e este guia acompanha: baixe sempre a versão atualizada no link oficial (github.com/ils15/tutoriais-impressao-3d). Quando sair uma versão nova do Lychee, confira o changelog oficial (lychee.co/changelogs) e veja o que mudou: os conceitos deste guia continuam, e só os nomes e os lugares mudam. E se você encontrar um erro ou uma tela diferente da do guia, abra uma issue no repositório — é assim que o guia melhora.

## 1.19 Antes de fechar este capítulo: o compromisso

Antes de passar para o Capítulo 2, faça um compromisso consigo: leia o Capítulo 8 (segurança) antes de abrir o primeiro frasco, imprima o cubo de calibração antes da primeira miniatura e anote os valores antes de confiar na memória. Três compromissos, três hábitos — e a impressão em resina deixa de ser tentativa e erro para virar ofício. O resto do guia está aqui para consultar quando precisar — e ele vai estar aqui quando você voltar, na versão atualizada, no link oficial.

---

# Capítulo 2 — Interface do Lychee Slicer: telas, painéis e atalhos

## 2.1 A janela principal, parte por parte

A janela do Lychee 8.0.8 tem três regiões: a **barra superior**, com o menu principal e as ferramentas de cena; a **área 3D central**, onde a mesa e os modelos aparecem; e o **painel direito**, onde ficam os controles da ferramenta ativa. Embaixo, a barra de status mostra o que está selecionado, as dimensões do modelo e a estimativa da impressão.

O fluxo do Lychee é por **estágios**, escolhidos pelos ícones no topo da janela — **Biblioteca** (a loja de modelos), **Layout** (importar, mover, girar, escalar e orientar), **Prepare** (suportes, raft e escavação) e **Exportar** (fatiar, pré-visualizar e exportar). Cada estágio tem a sua própria faixa de ferramentas à esquerda e o seu próprio painel à direita. Não há cinco abas no painel direito, como descreviam as versões antigas do programa: na 8.0.8, os cinco estágios são os ícones do topo e as faixas de ferramentas de cada estágio. Não dá para fatiar antes de orientar, nem exportar antes de fatiar: o programa guia o fluxo.

![A tela inicial do Lychee 8.0.8, com a mesa vazia da Elegoo Mars 5 Ultra e o convite para arrastar arquivos](imagens/cap-01-02.png)

![A Biblioteca do Lychee, com modelos gratuitos e pagos](imagens/cap-01-01.png)

> **Dica:** maximize a janela e use o Lychee em tela cheia nas primeiras semanas. Os painéis são densos e, em janela pequena, os controles de suporte e de exposição ficam escondidos atrás de rolagem. O atalho para tela cheia é F11 na maioria dos sistemas.


## 2.2 A barra superior: menu, ferramentas e vista

No topo da janela ficam o menu principal (Arquivo, Editar, Vista, Ferramentas, Ajuda), a barra de ferramentas de cena (importar, duplicar, espelhar, organizar) e os controles de vista (perspectiva, ortográfica, vista de cima, de frente e de lado). Os ícones são pequenos e sem texto — passe o mouse por cima para ver o nome de cada um.

Os botões que você vai usar todos os dias:

- **Importar** — traz um modelo para a cena. Também funciona arrastar o arquivo para a janela.
- **Duplicar** — copia o modelo selecionado. Em resina, duplicar é o jeito de encher a plataforma: dez miniaturas iguais imprimem no mesmo tempo que uma.
- **Espelhar** — inverte o modelo em um eixo. Útil para pares (mão esquerda e direita, por exemplo).
- **Organizar (arrange)** — distribui os modelos na mesa automaticamente, sem sobreposição.
- **Centralizar** — leva o modelo selecionado para o centro da plataforma.
- **Deletar** — remove o modelo selecionado da cena.

> **Na prática:** o botão de organizar é o primeiro que você aprende a amar e o primeiro que te trai: ele organiza por área ocupada, não por altura de suporte. Depois de organizar, confira se nenhum modelo ficou colado na borda da mesa — a margem de segurança da Mars 5 Ultra é de alguns milímetros, e um suporte fora da área imprimível falha sem avisar.

## 2.3 A área 3D: a mesa, a plataforma e a grade

A área central mostra a mesa de impressão em 3D: a plataforma (em cima, de onde as peças penduram), o tanque (embaixo) e a grade de referência. O Lychee desenha a peça pendurada na plataforma, como ela vai ficar de verdade — de cabeça para baixo. Isso confunde no começo: a "base" da peça, no Lychee, é o lado que toca a plataforma, e a peça cresce para baixo, em direção ao tanque.

Os controles de vista:

- **Girar:** botão esquerdo do mouse arrastando (ou o gizmo de órbita).
- **Mover (pan):** botão direito arrastando, ou a tecla Shift com o botão esquerdo.
- **Zoom:** roda do mouse. O zoom foca no cursor — aponte para o detalhe antes de girar a roda.
- **Enquadrar tudo:** a tecla F, ou o botão de enquadrar na barra de vista.

> **Atenção:** a vista padrão é em perspectiva, que distorce as medidas nas bordas. Para conferir se um suporte está encostando onde devia, troque para a vista ortográfica e olhe de lado — a perspectiva esconde erros de alinhamento que a ortográfica mostra na hora.

## 2.4 O painel direito: os cinco estágios

O painel direito é o coração do Lychee. Ele mostra os controles da ferramenta ativa — e a ferramenta ativa depende do estágio escolhido no topo da janela:

1. **Layout** — importar, mover, girar, escalar e orientar o modelo. É onde a peça é posicionada. As ferramentas ficam na faixa à esquerda (Seleção, Organizar, Mover, Girar, Escala, Copiar, Simetria, Ferramentas, Medida, Luz e Imagem).
2. **Prepare (Preparar)** — suportes automáticos e manuais, ilhas, tipos de suporte, a base (raft) e a escavação. A faixa à esquerda tem Suporte, Curso (raft), Escavação (Hollow), Mostrar e Exterior.
3. **Exportar** — fatiar, pré-visualizar camada por camada e exportar. A faixa à esquerda tem Dividir, Orientar, Fatiar, Imagem, Exportável e Escala IA; o painel direito traz a estimativa de tempo, a impressora, a resina, o formato e o botão de exportação.

Cada estágio só mostra os controles do seu estágio — e o programa não deixa você pular: o botão de fatiar só habilita depois que a cena tem pelo menos um modelo, e a exportação só habilita depois do fatiamento. Essa rigidez é proposital: ela impede os erros mais comuns de quem está começando.

![O estágio Prepare, com o painel de suportes à direita](imagens/cap-04-01.png)

![O estágio Exportar, com a estimativa de impressão e as opções de exportação](imagens/cap-06-02.png)

## 2.5 Mover, girar e escalar: as ferramentas do estágio Layout

Com um modelo selecionado, o estágio **Layout** mostra três grupos de controles na faixa à esquerda: **Mover**, **Girar** e **Escala**. Cada um tem os três eixos (X, Y e Z) e aceita valores digitados — para precisão, digite o número em vez de arrastar na tela.

- **Mover:** desloca o modelo na mesa. O Z é a altura: subir o modelo no Z é o mesmo que afastá-lo da plataforma — e em resina, modelo flutuando sem suporte é modelo no fundo do tanque.
- **Girar:** gira o modelo. A rotação é o ajuste mais importante do Lychee: inclinar a peça em 30 a 45 graus reduz a área de cada camada (menos sucção no FEP) e esconde as marcas dos suportes. O Capítulo 3 explica a rotação em detalhe.
- **Escala:** muda o tamanho. O Lychee mostra as dimensões em milímetros em tempo real — confira sempre: um modelo em polegadas chega 25,4 vezes maior que o esperado.

Os gizmos na área 3D fazem o mesmo que os campos digitados: o gizmo de setas move, o de arcos gira, o de cubos escala. Para trabalho preciso, use os campos; para ajuste rápido, use o gizmo.

![O painel Mover, com a posição X/Y/Z e as opções de centralizar e levantar o objeto](imagens/cap-02-05.png)

![O painel Escala, com as dimensões em milímetros e a escala uniforme](imagens/cap-02-06.png)

![O painel Organizar, com a distância entre objetos e o botão "Arrange this plate"](imagens/cap-02-07.png)

![A ferramenta Copiar, com o número de cópias e a auto-organização](imagens/cap-02-08.png)

> **Dica:** ative o "snap" (encaixe) de rotação em 15 graus nas primeiras semanas: ele evita inclinações estranhas como 37,3 graus, que não ajudam em nada e dificultam repetir o posicionamento depois.

## 2.6 A lista de objetos e o botão direito

Abaixo da área 3D (ou no painel lateral, conforme o layout), fica a **lista de objetos** da cena: cada modelo importado aparece com o nome do arquivo, e cada modelo pode ser mostrado ou escondido (o ícone de olho), renomeado e selecionado. Com vários modelos na mesa, clicar na lista é mais rápido e mais preciso que clicar no modelo na tela.

O **botão direito** sobre um modelo abre o menu de contexto: centralizar, duplicar, espelhar, deletar, orientar automaticamente, adicionar suportes e acessar as propriedades. Quase tudo que a barra superior faz também está no botão direito — decore o caminho que for mais rápido para você.

> **Na prática:** quando a cena tem dez miniaturas iguais, renomeie os objetos na lista ("guerreiro-01", "guerreiro-02"...) antes de começar os suportes. Quando uma falhar na impressão, você vai saber exatamente qual foi — e não vai precisar adivinhar pela posição na mesa.

## 2.7 A barra de status: o que ela conta

A barra inferior mostra, da esquerda para a direita: o que está selecionado e suas dimensões, a posição do cursor na mesa, o número de camadas estimado (depois do fatiamento), o tempo estimado de impressão e o volume de resina estimado. Depois de fatiar, ela mostra também o tamanho do arquivo gerado.

Os três números que importam antes de imprimir: **tempo estimado**, **volume de resina** e **número de camadas**. O tempo é o que define a sua agenda; o volume é o que define o custo (multiplique pelos ml e pelo preço do litro da sua resina); o número de camadas é o que define o risco (mais camadas, mais chances de uma camada falhar).

## 2.8 Preferências (Settings): o que ajustar no primeiro dia

O menu de preferências (o ícone de engrenagem, ou **Arquivo → Preferências**) guarda os ajustes do programa. Os que valem no primeiro dia:

- **Idioma:** Português (Brasil), se ainda não estiver.
- **Unidades:** milímetros, sempre.
- **Pasta de projetos:** onde os arquivos `.lys` (o projeto do Lychee, com cena, suportes e parâmetros) são salvos. Escolha uma pasta que tenha backup — o `.lys` é o seu trabalho, e refazer suportes do zero dói.
- **Qualidade da pré-visualização:** em computadores fracos, baixe a qualidade da vista 3D — o fatiamento continua igual, só a tela fica mais leve.
- **Avisos:** deixe ligados os avisos de ilha sem suporte e de modelo fora da área. Eles são chatos e salvam impressões.

> **Dica:** o Lychee 8.0.8 salva a cena automaticamente antes de um desligamento forçado (novidade da 8.0.7, mantida na 8.0.8) — mas não confie nisso como backup. Salve o projeto com Ctrl+S sempre que terminar uma etapa: depois dos suportes, depois da escavação, depois do fatiamento.

## 2.9 Atalhos que valem decorar

Os atalhos do Lychee seguem o padrão dos programas 3D. Os dez que mais economizam tempo:

- **Ctrl+S** — salvar o projeto (`.lys`).
- **Ctrl+O** — abrir um projeto.
- **Ctrl+Z / Ctrl+Y** — desfazer / refazer. Funciona para suportes e posicionamento.
- **Ctrl+D** — duplicar o modelo selecionado.
- **Delete** — remover o modelo selecionado.
- **F** — enquadrar a cena na tela.
- **Ctrl+A** — selecionar todos os modelos.
- **Espaço** — alternar entre as ferramentas de seleção e movimento (conforme o contexto).
- **Setas do teclado** — mover o modelo selecionado em passos pequenos.
- **Ctrl+scroll** — zoom rápido na área 3D.

A lista completa, com todos os menus e atalhos, está no Apêndice C.

## 2.10 A pré-visualização de camadas: ver antes de imprimir

Depois de fatiar (no estágio Exportar), a área 3D muda para a **pré-visualização de camadas**: um controle deslizante (slider) permite percorrer as camadas uma a uma, do zero até a última, e ver a imagem que a tela LCD vai projetar em cada camada. É a ferramenta de revisão mais importante do Lychee — e a mais ignorada por quem está começando.

O que procurar na pré-visualização:

- **Ilhas:** manchas brancas isoladas, sem conexão com nada — são partes da peça que começam no ar. Cada ilha precisa de um suporte, ou a resina cura solta e vira um floco no tanque.
- **Camadas gigantes:** uma camada que cobre quase toda a mesa de uma vez gera sucção enorme no FEP. Se aparecer, incline mais a peça.
- **Suportes finos demais:** suportes que aparecem como um fio de um pixel na pré-visualização vão falhar na impressão real.

> **Regra de ouro:** nunca exporte sem percorrer a pré-visualização pelo menos uma vez, do começo ao fim, mesmo que rápido. Dez minutos de revisão economizam horas de impressão falhada e um tanque de resina desperdiçada. A 8.0.8 acrescentou o Final Check justamente para formalizar essa revisão — mas atenção: na 8.0.8, o Final Check é exclusivo do Plus (o Capítulo 9 explica). No Lite, a pré-visualização camada por camada é a sua revisão final.

![Pré-visualização de camadas após o fatiamento, com o controle deslizante de camadas à direita](imagens/cap-06-01.png)

## 2.11 Os modos de vista da pré-visualização

Na pré-visualização, o Lychee oferece mais de uma forma de ver as camadas: a imagem da camada (o que a tela projeta), a vista 3D da peça até aquela camada e a vista de corte (cross-section). Alterne entre elas:

- **Imagem da camada:** mostra exatamente o que a impressora vai curar. É a vista da verdade.
- **Vista 3D progressiva:** mostra a peça "crescendo" até a camada atual — boa para entender a geometria.
- **Corte:** corta a peça no plano da camada e mostra o interior — essencial para conferir a escavação e a espessura da parede.

Para peças ocas, o corte é obrigatório: ele mostra se a parede ficou com a espessura certa e se os drenos estão abertos para dentro da cavidade — e não para fora, para o nada.

## 2.12 O detector de ilhas: o melhor amigo do iniciante

O detector de ilhas (Island Detector) analisa a cena fatiada e marca cada ilha — cada região que começa uma camada sem estar conectada a nada. Ele fica na aba de suportes e na pré-visualização, e marca as ilhas com pontos coloridos na área 3D.

O fluxo certo: rode o detector **depois** dos suportes automáticos e **antes** de fatiar. Se sobrar alguma ilha, adicione um suporte manual nela (Capítulo 4, seção 4.7) e rode o detector de novo. Zero ilhas é o objetivo — uma única ilha esquecida vira um pedaço de resina curada flutuando no tanque, que pode furar o FEP na camada seguinte.

> **Atenção:** o detector de ilhas não é perfeito: ele pode marcar como ilha uma região que já tem suporte fino, e pode deixar passar uma ilha muito pequena em um modelo de baixa qualidade. Use-o como checklist, não como veredito — e confirme na pré-visualização camada por camada nas regiões que ele marcou.

## 2.13 Trabalhar com várias peças na mesa

Em resina, o tempo de impressão depende da altura, não da quantidade de peças: encher a plataforma é quase de graça. O Lychee permite dezenas de modelos na mesma cena, e o fluxo é:

1. Importe todos os modelos.
2. Use **Organizar** para distribuir sem sobreposição.
3. Oriente cada um (ou use a orientação automática em todos).
4. Gere os suportes automáticos para a cena inteira de uma vez.
5. Confira as ilhas de cada modelo.
6. Fatie tudo junto e exporte um único arquivo.

O cuidado: modelos de alturas muito diferentes na mesma impressão fazem a plataforma subir e descer para a peça mais alta, e as peças baixas ficam "esperando" — o que é normal e não prejudica nada. O que prejudica é misturar peças com exposições muito diferentes na mesma resina: a exposição é uma só para a impressão inteira.

## 2.14 Salvar o projeto: o arquivo .lys guarda tudo

O projeto do Lychee é o arquivo **`.lys`**: ele guarda os modelos, a posição, os suportes, a escavação, a resina e os parâmetros de exposição. Salve o `.lys` sempre que terminar uma etapa — ele é o que permite reabrir o trabalho amanhã e exportar de novo sem refazer os suportes.

O `.lys` **não** é o arquivo de impressão: a impressora lê o `.ctb` (Mars 5 Ultra) ou o formato dela, gerado na exportação. Guarde os dois: o `.ctb` para imprimir agora, o `.lys` para reimprimir depois (ou para ajustar um parâmetro sem refazer tudo).

> **Dica:** crie uma pasta por projeto, com o `.lys`, o `.ctb` exportado e uma anotação simples (resina, exposição, resultado). Quando uma peça falhar daqui a três meses, você vai saber exatamente o que foi usado — e não vai precisar adivinhar.

## 2.15 O Lychee no Linux, no Windows e no Mac: as diferenças

O Lychee 8.0.8 é o mesmo programa nos três sistemas, com três diferenças práticas:

- **Instalação:** Windows usa `.exe`, macOS usa `.dmg`, Linux usa AppImage ou `.deb`. No Linux, o AppImage não se instala — ele roda direto, e pode ser extraído se faltar FUSE.
- **Atalhos:** no Mac, o Ctrl vira Cmd (Cmd+S para salvar, Cmd+Z para desfazer). Os demais atalhos são iguais.
- **Desempenho:** o fatiamento usa a GPU (Vulkan). No Linux sem GPU dedicada, o Lavapipe (Mesa) funciona, mas o fatiamento de peças grandes fica visivelmente mais lento. No Windows e no Mac com GPU dedicada, o mesmo fatiamento leva uma fração do tempo.

Fora isso, as telas, os menus e os valores são idênticos — as capturas deste guia, feitas no Linux, valem para os três sistemas.

## 2.16 A ferramenta de medição: conferir antes de imprimir

O Lychee tem uma ferramenta de medição (régua) que mostra a distância entre dois pontos do modelo, em milímetros. Use-a para conferir o que o painel de dimensões não mostra: a espessura de uma parede, o diâmetro de um furo, a distância entre dois detalhes. Clique no primeiro ponto, depois no segundo — o Lychee mostra a distância e as diferenças em X, Y e Z.

A medição é o jeito de descobrir, antes de imprimir, que o furo do encaixe tem 2,8 mm em vez de 3 mm, ou que a parede da peça tem 1 mm onde você achava que tinha 2 mm. Cinco minutos de medição economizam uma impressão inteira — e a medição é gratuita, a impressão não.

> **Dica:** meça sempre os encaixes e os furos antes de fatiar. A resina contrai um pouco ao curar (menos de 1%), e um furo de 3 mm pode sair com 2,9 mm. Se o encaixe precisa ser exato, meça o modelo, imprima o cubo de calibração e ajuste a escala ou a exposição antes da peça final.

## 2.17 O histórico de ações: voltar atrás sem medo

O Lychee guarda o histórico das suas ações na cena (o que o Ctrl+Z percorre). O histórico inclui mover, girar, escalar, adicionar e apagar suportes e escavar — mas não inclui o fatiamento (fatiar de novo é barato, e o histórico não precisa guardar). Use o histórico sem medo: experimente uma orientação, veja o resultado, desfaça e tente outra. O custo de experimentar no Lychee é zero; o custo de experimentar na impressora é resina e tempo.

O limite do histórico é a memória: cenas com muitos modelos e muitos suportes geram um histórico grande. Se o Lychee ficar lento depois de muitas ações, salve o projeto, feche e reabra — o histórico recomeça limpo e a memória volta ao normal.

## 2.18 Trabalhar com o Lychee em dois monitores

Se você tem dois monitores, o Lychee permite arrastar os painéis (ou a janela) para organizar o trabalho: a área 3D num monitor, os painéis no outro. Não é um recurso oficial de "painéis flutuantes" — é o comportamento normal de janelas do sistema: maximize a janela principal num monitor e deixe o manual, a tabela de resina ou o navegador com o modelo no outro. Para quem fatia todos os dias, o segundo monitor com a tabela de exposição da resina aberta vale mais que qualquer atalho.

## 2.19 O que fazer quando o Lychee trava

- **Ao importar um modelo muito grande:** o Lychee pode demorar ou travar com um `.stl` de centenas de megabytes. Simplifique o modelo antes de importar (o Meshmixer ou o próprio Lychee, em Ferramentas → Simplificar modelo).
- **Ao girar a peça:** se a vista 3D travar, baixe a qualidade da pré-visualização (Preferências) — o fatiamento não muda, só a tela fica mais leve.
- **Ao fatiar:** se o fatiamento travar, o culpado é quase sempre o modelo (um `.stl` com buracos). Repare o modelo e fatie de novo. A 8.0.5 trouxe mensagens de erro com código de referência quando o fatiamento falha — anote o código.
- **Depois de muitas ações:** salve, feche e reabra (seção 2.17).

> **Atenção:** o Lychee 8.0.8 salva a cena automaticamente antes de um desligamento forçado — mas não confie nisso como backup. Salve com Ctrl+S sempre que terminar uma etapa. O salvamento automático é o airbag; o Ctrl+S é o cinto de segurança.

## 2.20 Acessibilidade e idioma: o Lychee em português

A versão 8.0.8 tem interface em português (Brasil). Se a sua instalação abriu em inglês, troque em Preferências → Idioma → Português. Os nomes dos parâmetros neste guia são os nomes em português do Lychee, com o nome original em inglês entre parênteses — para você achar o ajuste na tela em qualquer dos dois idiomas. Os menus do Apêndice C trazem os dois nomes da mesma forma.

## 2.21 Capturar a tela: como este guia foi feito

As capturas deste guia foram feitas com o Lychee Slicer 8.0.8 rodando em Linux, com a Elegoo Mars 5 Ultra e a Elegoo Standard Resin cinza. Cada captura mostra a tela real do programa, sem retoque — os valores que você vê nas imagens são os valores que o programa mostra. Todas as imagens deste guia são capturas reais do programa em funcionamento; nenhuma imagem foi gerada ou montada.

## 2.22 O Lychee Viewer: ver o arquivo sem o fatiador

O Lychee traz um visualizador separado (o Lychee Viewer) para abrir arquivos `.lys` e `.ctb` sem abrir o fatiador completo — útil para conferir um arquivo exportado antes de levar para a impressora, ou para mostrar a peça para alguém sem expor os parâmetros. O Viewer não edita nada: ele só mostra. É o jeito rápido de responder "o que tem nesse arquivo?" sem abrir o projeto inteiro.

## 2.23 A lista de objetos: o controle da cena

A lista de objetos (Capítulo 2, seção 2.6) é mais que uma lista — é o controle da cena. Por ela, você seleciona um modelo sem clicar na tela (essencial quando há dez miniaturas grudadas), esconde um modelo para fatiar só parte da cena, renomeia para saber qual peça falhou e deleta sem tocar na tela. O hábito de usar a lista em vez do clique na tela é o que separa quem trabalha com uma peça de quem trabalha com dez: na tela, o clique erra; na lista, não.

## 2.24 O botão direito: o menu que resume o programa

O menu de contexto (botão direito sobre um modelo) resume o Lychee: centralizar, duplicar, espelhar, deletar, orientar automaticamente, adicionar suportes e acessar as propriedades. Quase tudo que a barra superior faz também está no botão direito — e o botão direito está sempre onde o seu mouse já está. Decore o caminho que for mais rápido para você: barra superior, botão direito ou atalho — o resultado é o mesmo, e o tempo economizado por dia é o que paga o aprendizado.

## 2.25 O idioma dos nomes: português e inglês lado a lado

Os nomes dos parâmetros neste guia aparecem em português, com o nome original em inglês entre parênteses — porque a interface do Lychee 8.0.8 tem os dois, e porque a maioria dos tutoriais, dos fóruns e das tabelas de resina está em inglês. Quando você ler "Exposure Time 2,5 s" num fórum, é a "Exposição normal" deste guia. Quando ler "Bottom Exposure 32 s", é a "Exposição da base". O Apêndice A traz os dois nomes em cada ficha — use-o como dicionário quando o tutorial em inglês não bater com a sua tela em português.

## 2.26 O Lychee e a nuvem: o que fica online

Os perfis de impressora e de resina, a biblioteca e as atualizações vêm da nuvem da Lychee — por isso o login. Os seus projetos (`.lys`) ficam no seu computador, e o fatiamento é local (não vai para a nuvem). Se a internet cair no meio do fatiamento, nada acontece — o fatiamento continua. Se cair na hora de abrir o programa, o login pode pedir para reconectar. Para quem imprime sem internet, o Lychee funciona offline depois do login — mas os perfis novos e as atualizações precisam da nuvem.

## 2.27 O Lychee e o sistema: arquivos que o programa cria

O Lychee cria pastas no seu computador: os projetos (`.lys`, onde você mandar salvar), os arquivos exportados (`.ctb`, onde você mandar), a configuração (na pasta de configuração do sistema) e o cache (miniaturas, sessões). Nada disso precisa de manutenção — exceto o cache, que pode crescer com o tempo: se o disco encher, limpe o cache nas preferências. E nunca apague a pasta de configuração à mão para "resolver" um problema — você perde os perfis e o login. Para resolver problemas de configuração, use a reinstalação limpa (desinstalar, apagar a pasta de configuração e instalar de novo) — e só depois de exportar os perfis.

## 2.28 O atalho que você vai usar todos os dias

Se você decorar um só atalho deste guia, decore o Ctrl+Z (desfazer). Em resina, o erro mais comum é o movimento acidental: um arrastar que move a peça, um clique que deleta um suporte, uma rotação que inclina o modelo errado. O Ctrl+Z desfaz tudo — e desfaz várias vezes seguidas. O segundo atalho mais útil é o Ctrl+S (salvar o projeto): salve sempre que mudar alguma coisa importante, antes de fatiar. Dois atalhos, dois hábitos — e o programa deixa de ser um lugar onde se perde trabalho.

## 2.29 O Lychee e o outro fatiador: trocar sem medo

Se você já usa outro fatiador de resina (o CHITUBOX, por exemplo), pode trocar para o Lychee sem perder nada: os modelos (`.stl`), os perfis de resina (os valores, que você anota e recria) e os projetos (refaça a cena no Lychee, que é rápido). O que não migra é o arquivo de projeto (`.lys` não abre no CHITUBOX, e vice-versa) — guarde os `.lys` antigos por um tempo, para o caso de precisar reimprimir uma peça antiga sem refazer a cena. A troca de fatiador é um dia de trabalho — e o guia do CHITUBOX (o próximo da série) mostra o caminho inverso.

---

# Capítulo 3 — Impressora, perfis e orientação: o que cada perfil controla

## 3.1 Os três perfis: impressora, resina e exposição

O Lychee organiza o trabalho em três perfis, que se combinam em cada impressão:

- **Perfil de impressora:** o modelo da máquina — volume, resolução da tela, formato do arquivo e o jeito que ela descola cada camada (tilt, lift ou os dois). Você escolhe uma vez e raramente mexe de novo.
- **Perfil de resina:** a resina que está no tanque — marca, tipo e cor. Cada resina tem uma sensibilidade diferente à luz, e é isso que define os tempos de exposição.
- **Perfil de exposição (parâmetros de fatiamento):** os números que o Lychee usa para fatiar — altura de camada, exposição normal e da base, tempos de descanso e a configuração dos suportes. É aqui que você mexe sempre.

Os três juntos formam o "modo de impressão" de uma peça. Trocar de resina sem trocar o perfil de exposição é o erro mais comum de quem começa: a peça sai com a exposição da resina anterior — subexposta (fraca, com suportes que não seguram) ou superexposta (detalhes derretidos, peça grudada no FEP).

> **Dica:** crie um perfil de exposição com o seu nome para cada combinação impressora + resina que você usa ("Mars 5 Ultra — Standard cinza 0,05 mm"). Quando trocar de resina, troque o perfil junto — leva cinco segundos e evita uma impressão inteira no lixo.

![O gerenciador de impressoras e resinas, com a Elegoo Mars 5 Ultra selecionada](imagens/cap-02-01.png)

![Os dados da Mars 5 Ultra: volume 153,36 × 77,76 × 165 mm e tela de 8520 × 4320 px (18 µm)](imagens/cap-02-02.png)

## 3.2 A impressora de referência: Elegoo Mars 5 Ultra

A **Elegoo Mars 5 Ultra** é a impressora de referência deste guia. É uma MSLA compacta, muito popular no Brasil e no mundo, com perfil oficial no Lychee:

| Característica | Mars 5 Ultra |
|---|---|
| Tecnologia | MSLA (LCD + UV 405 nm) |
| Volume de impressão | 153,36 × 77,76 × 165 mm |
| Tela | LCD mono 7", 9K, 8520 × 4320 pixels |
| Pixel XY | 18 × 18 µm |
| Altura de camada | 0,01 a 0,20 mm |
| Velocidade máxima | 150 mm/h |
| Descolamento | Tilt release (o tanque inclina para descolar a camada) |
| Filme | PFA (transparente) |
| Nivelamento | Automático, sem parafusos |
| Formatos de arquivo | `.goo`, `.ctb` |
| Conexão | Wi-Fi e USB (pendrive) |
| Extras | Câmera com IA, sensor de resíduo no tanque, sensor de nível baixo |

O detalhe que mais importa para o fatiamento é o **tilt release**: em vez de levantar a plataforma vários milímetros para descolar a camada do filme (como as impressoras antigas), a Mars 5 Ultra inclina o tanque e descola a camada com um movimento curto. Isso muda os parâmetros de movimento — o Lychee sabe disso pelo perfil e não mostra os ajustes de elevação (lift) que não se aplicam. Se você usa outra impressora com lift tradicional, os parâmetros de elevação aparecem — o Capítulo 6 explica os dois casos.

> **Na prática:** o volume pequeno (153 mm de largura) é o limite real do seu trabalho: uma miniatura de 32 mm com base de 40 mm cabe folgada, mas um busto de 150 mm de altura já ocupa quase toda a altura útil — e peças altas demoram horas. Planeje o tamanho antes de modelar, não depois de fatiar.

## 3.3 Outras impressoras: o Lychee não é só para Elegoo

O Lychee traz perfis de mais de 750 impressoras: Anycubic (Photon Mono, M5s, M7), Phrozen (Sonic Mini, Sonic Mighty), Creality (Halot), Uniformation, Prusa (SL1/SL1S) e muitas outras. O fluxo deste guia vale para todas — o que muda é o volume, a resolução e os tempos de exposição de partida, que o perfil já traz.

Se a sua impressora não estiver na lista, o Lychee permite criar um perfil personalizado (seção 3.9): você informa o volume, a resolução da tela, o formato de arquivo e o tipo de descolamento. Comece copiando o perfil de um modelo parecido da mesma marca — errar o formato de arquivo é o único erro que impede a impressão de começar; errar o volume só corta a peça.

## 3.4 A orientação: o ajuste que decide se a peça imprime

Orientar é inclinar a peça na plataforma. É o ajuste mais importante do Lychee — mais importante que a exposição — porque ele decide três coisas de uma vez:

1. **A sucção no FEP.** Uma camada grande e plana (como a base de uma miniatura virada para baixo) gruda no filme com uma força enorme a cada camada. Inclinar a peça faz cada camada ser uma fatia fina, que descola fácil. É por isso que quase nada em resina imprime "reto" — tudo vai inclinado entre 30 e 45 graus.
2. **Onde ficam as marcas dos suportes.** Os suportes deixam marquinhas onde tocam a peça. Inclinar permite colocar os suportes no lado menos visível (as costas da miniatura, a sola do pé, a parte de dentro).
3. **A qualidade da superfície.** As camadas aparecem como degraus nas superfícies inclinadas — o "efeito escada". Inclinar demais piora a escada em um lado e melhora no outro; o ângulo certo equilibra os dois.

A regra de bolso: **incline entre 30 e 45 graus, com o detalhe mais importante virado para cima** (para longe da plataforma, onde não há suportes). O Lychee tem um botão de orientação automática que sugere um ângulo — use-o como ponto de partida e ajuste à mão.

> **Regra de ouro:** nunca imprima uma superfície grande e plana paralela à plataforma. Uma base de 40 mm de diâmetro, impressa reta, tem uma camada inteira de 40 mm grudando no FEP de uma vez — é a receita para a peça descolar da plataforma e afundar no tanque. Incline 30 graus e a mesma base vira uma sequência de fatias finas.

![O cubo de calibração de 20 mm reto na mesa](imagens/cap-03-01.png)

![O mesmo cubo inclinado a 35 graus no eixo X — repare na altura maior (27 mm) e no formato em losango](imagens/cap-03-02.png)

## 3.5 Orientar à mão: rotação nos três eixos

No estágio Layout, os controles de rotação (Girar) giram o modelo nos eixos X, Y e Z:

- **Rotação em X e Y:** inclinam a peça — é aqui que o ângulo de 30 a 45 graus é aplicado. Gire primeiro em X, depois ajuste em Y.
- **Rotação em Z:** gira a peça sobre ela mesma, sem inclinar — serve para colocar o detalhe importante para o lado certo e para distribuir os suportes.

O fluxo manual: selecione o modelo, digite 30 no campo de rotação X, olhe a peça de lado e veja se a maior superfície plana sumiu. Se ainda houver uma área grande e plana virada para baixo, some mais 10 a 15 graus em Y. Confira na pré-visualização de camadas (Capítulo 9): a maior camada da peça inclinada deve ser uma fração da maior camada da peça reta.

> **Dica:** ative o encaixe (snap) de 15 graus. Ângulos "redondos" (30, 45) são mais fáceis de repetir e de anotar — e quando você descobrir o ângulo perfeito para um tipo de peça, vai querer repetir exatamente o mesmo na próxima.

## 3.6 A orientação automática: o que ela faz (e o que ela não faz)

O botão de orientação automática (Auto-Orient) analisa o modelo e sugere um ângulo que minimiza a área da maior camada e o número de ilhas. É um bom ponto de partida — e só isso. Ela não sabe:

- **Qual lado é a frente da peça.** Ela pode inclinar a miniatura com o rosto para baixo, cheio de suportes. O rosto vai para cima, sempre.
- **Onde você aceita marcas de suporte.** Ela pode colocar os suportes no meio de um detalhe fino, onde a marca vai aparecer.
- **O que é uma superfície plana importante.** Uma base que precisa ficar lisa não pode ir inclinada de qualquer jeito.

Use a orientação automática, olhe o resultado, e ajuste à mão. Depois de algumas peças, você vai orientar à mão direto — e mais rápido que o automático.

## 3.7 O perfil de resina: o que vem dentro

O perfil de resina guarda: o fabricante e o nome da resina, o tipo (padrão, ABS-like, lavável em água, flexível, calcinável e outros), a cor, a densidade (para o cálculo de custo) e os tempos de exposição de partida. Quando você escolhe a resina no Lychee, os tempos de exposição do perfil de fatiamento são preenchidos com os valores daquela resina — é o perfil de resina que "ensina" o Lychee quanto tempo expor.

A resina de referência deste guia é a **Elegoo Standard Resin, cinza** — a resina padrão mais comum do mercado. Os valores de partida dela na Mars 5 Ultra, a 0,05 mm, segundo a tabela oficial da Elegoo, são:

| Parâmetro | Valor de partida |
|---|---|
| Altura de camada | 0,05 mm |
| Exposição normal | 2,5 a 3 s |
| Exposição da base | 25 a 35 s |
| Camadas da base | 2 |
| Tempo de descanso após retração | 0,5 s |
| Temperatura ambiente ideal | 25 a 30 °C |

Esses são valores de partida do fabricante — o Capítulo 7 ensina a calibrar o valor exato da sua resina, no seu ambiente, com uma matriz de calibração. Duas garrafas da mesma resina, em dias diferentes, podem pedir exposições diferentes: a temperatura da sala muda tudo.

> **O perfil oficial do Lychee traz valores diferentes.** O perfil "Default (official) 50 um" que o Lychee oferece para a Mars 5 Ultra com a Standard cinza mostra, na tela: exposição normal de 2 s, base de 25 s, 4 camadas de base e 6 de transição — ou seja, exposição normal menor e o dobro de camadas de base em relação à tabela da Elegoo. Os valores de referência deste guia (2,5 s, 32 s, 2 camadas de base, 6 de transição) são os da tabela da Elegoo, aplicados num perfil próprio criado no programa: "Elegoo Rapid / Standard Grey (Standard cinza) 50 um". Para criá-lo, duplique o perfil oficial no gerenciador de resinas e ajuste os três valores (exposição normal, exposição da base e número de camadas da base) — o perfil oficial fica intacto, como referência.

![O perfil oficial do Lychee: exposição normal 2 s, base 25 s, 4 camadas de base, 6 de transição](imagens/cap-02-03.png)

![O perfil de referência deste guia, criado a partir da tabela da Elegoo: 2,5 s, 32 s, 2 camadas de base, 6 de transição](imagens/cap-02-04.png)

## 3.8 Trocar de resina sem trocar de perfil: o erro clássico

Cada resina tem a sua sensibilidade à luz. Uma resina preta precisa de muito mais exposição que uma cinza (o pigmento bloqueia a luz); uma resina translúcida precisa de menos. Trocar a garrafa no tanque e manter o perfil antigo é o jeito mais comum de estragar uma impressão que "sempre deu certo":

- **Resina mais escura com exposição da clara:** subexposta — suportes fracos, detalhes que não formam, peça que descola da plataforma.
- **Resina clara com exposição da escura:** superexposta — detalhes derretidos, peça grudada no FEP, suportes grossos demais para tirar.

A regra: **trocou a garrafa, trocou o perfil**. Se o Lychee não tiver o perfil da sua resina exata, copie o perfil da resina mais parecida (mesmo fabricante, mesmo tipo, cor mais próxima) e calibre com a matriz do Capítulo 7.

## 3.9 Criar um perfil próprio de impressora ou de resina

Para criar um perfil de impressora: no seletor de impressoras, escolha **Adicionar impressora** (ou duplique um perfil existente parecido) e informe o volume (X, Y, Z em milímetros), a resolução da tela (em pixels), o formato de arquivo e o tipo de descolamento (tilt, lift ou os dois). Salve com um nome claro ("Minha Photon Mono 4 — cópia").

Para criar um perfil de resina: no seletor de resinas, escolha **Adicionar resina**, informe fabricante, nome, tipo, cor e densidade, e copie os tempos de exposição da resina mais parecida. Depois calibre (Capítulo 7) e atualize o perfil com os valores encontrados — o perfil calibrado é o seu patrimônio: ele vale mais que qualquer tabela da internet.

> **Dica:** exporte os seus perfis (o Lychee permite exportar e importar) e guarde uma cópia fora do computador. Perder os perfis calibrados em uma reinstalação é perder semanas de testes.

## 3.10 Gerenciar perfis: importar, exportar e fazer backup

Os perfis ficam na nuvem da sua conta Lychee (por isso o login) e também no computador. Para importar um perfil que alguém te passou (um arquivo de perfil do Lychee), use a opção de importar no seletor de perfis. Para exportar os seus, use a opção de exportar e guarde o arquivo junto com o projeto (`.lys`).

Perfis da comunidade: o Lychee Library e os fóruns têm perfis prontos para quase qualquer combinação impressora + resina. Use-os como ponto de partida, nunca como verdade final — calibre sempre com a sua garrafa, na sua temperatura. Um perfil que funciona no inverno de quem postou pode falhar no verão da sua sala.

## 3.11 O que o perfil de impressora controla — e o que ele não controla

O perfil de impressora controla: o volume (o Lychee não deixa colocar modelo fora da área), a resolução da tela (o fatiamento gera a imagem no tamanho certo), o formato do arquivo e os limites de movimento. Ele **não** controla: a exposição (isso é da resina), a qualidade da sua resina, a temperatura da sala, o estado do FEP nem o nivelamento da plataforma. Quando uma impressão falha, o perfil é o último suspeito — o primeiro é sempre a exposição, os suportes ou o FEP.

## 3.12 A impressora certa para cada peça: quando a Mars 5 Ultra não basta

A Mars 5 Ultra é excelente para miniaturas e peças pequenas — mas o volume de 153 × 77 × 165 mm limita peças grandes. Quando a peça não cabe:

- **Divida a peça** no programa de modelagem (Blender, Meshmixer) em partes que caibam, imprima cada parte e cole depois (com resina líquida e luz UV, ou com cola de cianoacrilato). É o jeito padrão de imprimir bustos e terrenos em impressoras pequenas.
- **Imprima em outra impressora** (uma Saturn, com volume maior) — o perfil muda, a exposição muda, mas o fluxo do Lychee é o mesmo.
- **Não escale a peça para caber** se a escala mudar a função dela: uma miniatura de 32 mm escalada para 28 mm para caber na mesa é uma miniatura errada, não uma miniatura menor.

A regra: **o volume da impressora é um dado, não um problema**. Peças grandes se dividem; peças pequenas se multiplicam (Capítulo 12, seção 12.2).

## 3.13 O perfil de impressão: o que ele guarda (e o que ele não guarda)

O perfil de impressão (ou perfil de fatiamento) guarda: altura de camada, exposições, descansos, movimento e os ajustes de suporte. Ele **não** guarda: a posição dos modelos na mesa, os suportes de uma peça específica, nem a cena. Isso é o projeto (`.lys`). A diferença importa quando você reabre um projeto antigo: o `.lys` traz a cena de volta, mas se o perfil de impressão mudou desde então (porque você calibrou a resina), o projeto usa o perfil atual — e os valores podem ser diferentes dos que você usou na primeira impressão. Anote os valores no projeto (Capítulo 2, seção 2.14) para não depender da memória.

## 3.14 Perfis de resina da comunidade: quando usar (e quando desconfiar)

O Lychee Library e os fóruns têm perfis de resina prontos para quase qualquer combinação. Use-os como ponto de partida — nunca como verdade final. Desconfie de um perfil quando:

- **Ele não diz a temperatura** em que foi calibrado (a exposição muda com a temperatura).
- **Ele não diz a cor exata** da resina (a cor muda a exposição).
- **Ele promete uma exposição muito diferente da tabela do fabricante** (2 s onde a Elegoo diz 2,5 a 3 s, por exemplo) sem explicar o porquê.
- **Ele é para outra impressora** (a exposição da Saturn não é a exposição da Mars).

Um perfil da comunidade que funciona é um atalho; um perfil da comunidade que falha é uma impressão no lixo. Calibre sempre com a sua garrafa, na sua temperatura — o Capítulo 7 ensina em 15 minutos.

## 3.15 A primeira calibração: o que anotar

Na primeira vez que calibrar uma resina, anote: a resina (marca, tipo, cor, lote, se houver), a impressora, a temperatura da sala, a altura de camada, a exposição encontrada e a data. Guarde a anotação na garrafa (etiqueta) e no projeto (`.lys`). Daqui a três meses, quando a garrafa acabar e você comprar outra, a anotação diz por onde começar — e a diferença entre a garrafa velha e a nova aparece na hora, sem adivinhação.

## 3.16 A impressora de resina e a de filamento: conviver com as duas

Muita gente tem as duas — FDM para peças grandes e funcionais, resina para miniaturas e detalhe. As duas convivem bem, com uma regra: **não misture os fluxos**. A resina não vai para a bancada do FDM (contamina o filamento e a mesa), e o pó do FDM (da lixa, do filamento) não vai para o tanque de resina. Tenha uma bancada para cada uma — ou, pelo menos, uma bandeja separada para a resina, que se limpa com álcool e não com o pano do FDM.

## 3.17 A impressora emprestada: usar o perfil de outra pessoa

Quando você usa a impressora de outra pessoa (ou imprime num espaço maker), não copie o perfil dela sem conferir: o perfil traz a exposição da resina dela, a altura de camada dela e os suportes dela. Use o perfil da impressora (o volume, a resolução, o formato) e calibre a resina com a sua garrafa — ou, se a resina for dela, pergunte a exposição que ela usa e anote. Imprimir na impressora dos outros com o seu perfil é o jeito mais rápido de estragar a impressora dos outros.

## 3.18 O que muda quando a impressora muda

Trocar de impressora (da Mars 5 Ultra para uma Saturn, por exemplo) muda: o volume (a peça que cabia pode não caber, ou caber com folga), a resolução (o pixel muda, e o detalhe muda junto), a exposição (a luz é diferente) e o movimento (tilt ou lift). O que não muda: o fluxo (importar, orientar, suportes, escavar, fatiar, exportar), os conceitos (ilha, dreno, sucção) e o Capítulo 11 (as falhas são as mesmas). Quem aprende o Lychee numa impressora aprende o Lychee em todas — e é por isso que este guia usa uma impressora de referência, mas ensina o programa.

## 3.19 O perfil da impressora e a garantia

Usar um perfil de terceiros ou um perfil personalizado não anula a garantia da impressora — a garantia cobre o hardware, não o fatiador. O que anula a garantia é o mau uso do hardware (resina na tela, FEP furado por espátula de metal, plataforma forçada). O Lychee não consegue danificar a impressora pelo perfil: o pior que um perfil errado faz é uma impressão falhada — não uma impressora quebrada. Imprima sem medo de "estragar a impressora com o perfil errado": o risco é a peça, não a máquina.

## 3.20 Quando o Lychee não tem a sua impressora (e nunca vai ter)

Algumas impressoras não estão nem vão estar na lista do Lychee — as muito antigas (sem suporte do fabricante), as muito novas (lançadas ontem) e as de fabricantes que não colaboram com a Lychee. Nesses casos, o perfil personalizado (seção 3.9) é o caminho: copie o perfil da impressora mais parecida (mesma resolução de tela, mesmo volume, mesmo formato de arquivo) e ajuste o volume. E avise a Lychee pelo formulário de contato (o site tem um link "If you don't find your printer, please inform us") — os perfis novos entram na lista por pedido dos usuários.

## 3.21 A impressora e o Wi-Fi: enviar sem pendrive

A Mars 5 Ultra tem Wi-Fi e aceita o arquivo por rede — sem pendrive. O Lychee envia o arquivo pela rede quando a impressora está configurada (o endereço IP e a conexão, no menu de impressoras). O Wi-Fi é prático, mas o pendrive é mais confiável: a rede pode cair no meio do envio e o arquivo chegar corrompido. Para impressões longas, prefira o pendrive; para testes rápidos, o Wi-Fi resolve. E nunca envie por Wi-Fi com a impressora imprimindo outra peça — o envio pode interferir na impressão em curso.

## 3.22 O perfil e o formato: o arquivo que a impressora entende

O formato de saída (`.ctb`, `.goo`) é parte do perfil da impressora — e é o que decide se a impressora lê o arquivo. A Mars 5 Ultra lê `.goo` (o formato nativo da Elegoo) e `.ctb` (o formato universal, suportado pelo Lychee). Na dúvida, use o formato que o perfil sugere: ele é o que a impressora do perfil foi testada para ler. E nunca renomeie a extensão do arquivo à mão (de `.ctb` para `.goo`) — o conteúdo é diferente, e a impressora vai recusar.

## 3.23 A impressora e a tela: o LCD que envelhece

A tela LCD da Mars 5 Ultra (o mono LCD de 9K) envelhece: com o tempo, pixels começam a falhar (ficam sempre acesos ou sempre apagados) e a exposição passa a ser irregular. O sintoma é a falha que aparece sempre no mesmo lugar da mesa, em todas as peças. A solução é trocar a tela (é um item de reposição, vendido pelo fabricante) — e a tela nova traz a exposição de volta. A tela dura 500 a 1.000 horas de impressão, em uso normal. Anote as horas de impressão (o contador está no menu da impressora) e planeje a troca.

---

# Capítulo 4 — Suportes: o que segura a peça no ar

## 4.1 Por que resina precisa de suporte (e FDM nem tanto)

Em resina, a peça imprime pendurada na plataforma, de cabeça para baixo, sendo puxada para cima camada por camada. Cada camada nova precisa estar conectada a alguma coisa — à plataforma, a uma camada anterior ou a um suporte. Se uma parte da peça começa no ar, sem nada embaixo, a resina cura solta e vira um floco no tanque. No FDM, a peça se apoia na camada anterior e na mesa; em resina, não há mesa embaixo — há o tanque.

Por isso os suportes em resina são estruturais, não opcionais: eles são o único caminho entre a peça e a plataforma. Uma miniatura típica tem dezenas de suportes; uma peça grande, centenas. E ao contrário do FDM, onde o suporte é um "andaime" que se tira no fim, em resina o suporte é parte do processo — ele define se a peça imprime ou cai no tanque.

> **Na prática:** se você vem do FDM e acha que "suporte é só para balanço", esqueça. Em resina, suporte é o que segura a peça inteira. O Capítulo 4 inteiro existe porque 8 em cada 10 falhas de impressão em resina são falhas de suporte.

![O cubo inclinado a 35° com os suportes automáticos e a base (raft) na plataforma](imagens/cap-04-02.png)

![O painel de raft (Curso), com os tipos de base disponíveis — alguns são exclusivos do Plus](imagens/cap-04-03.png)

## 4.2 Anatomia de um suporte: base, haste e ponta

Cada suporte do Lychee tem três partes:

- **A base (raft):** a parte que gruda na plataforma. Pode ser uma base individual por suporte ou uma base única (a "jangada") ligando todos os suportes. A base distribui a força de sucção e impede que um suporte sozinho descole da plataforma.
- **A haste (pillar):** o corpo do suporte, que liga a base à ponta. Ela pode ser reta ou ramificada (um suporte grosso que se divide em vários finos perto da peça — o formato de árvore).
- **A ponta (tip):** o ponto de contato com a peça. É uma esfera ou um cone pequeno que toca a superfície. O tamanho da ponta decide o tamanho da marca que fica na peça: ponta fina, marca pequena e suporte mais fraco; ponta grossa, marca maior e suporte mais forte.

O Lychee permite ajustar cada parte separadamente — e o equilíbrio entre elas é o ofício do Capítulo 4: suporte forte o bastante para segurar, fino o bastante para não marcar.

## 4.3 Suportes automáticos: gerar, conferir, corrigir

O fluxo certo com os suportes automáticos tem três passos — gerar, conferir, corrigir — e pular o segundo é o erro mais comum:

1. **Gerar.** No estágio Prepare, escolha um preset (seção 4.4) e clique em **Gerar suportes automáticos**. O Lychee analisa o modelo e coloca os suportes.
2. **Conferir.** Rode o detector de ilhas (Capítulo 2, seção 2.12) e olhe a peça de todos os lados. Procure: ilhas sem suporte, suportes atravessando a peça, suportes no meio de um detalhe fino, suportes que não chegam à plataforma.
3. **Corrigir.** Apague os suportes ruins e adicione manuais onde falta (seção 4.7). Nunca imprima o resultado do automático sem conferir — ele acerta 90%, e os 10% que ele erra são os que derrubam a peça.

> **Dica:** gere os suportes automáticos com a peça já na orientação final. Mudar a orientação depois dos suportes invalida o trabalho — os suportes não acompanham a rotação. Orientação primeiro, suportes depois, sempre.

## 4.4 Os presets de suporte: leve, médio e pesado

O Lychee traz presets de suporte — conjuntos prontos de espessura de haste, tamanho de ponta e densidade. Os três que importam:

- **Leve (Light):** hastes finas, pontas pequenas, poucos suportes. Para miniaturas pequenas e peças leves, onde a marca do suporte precisa ser mínima. Risco: se a peça for mais pesada que o preset aguenta, os suportes rompem no meio da impressão.
- **Médio (Medium):** o ponto de partida para quase tudo. Hastes médias, pontas médias, densidade média. Use o médio até conhecer a sua peça — e só mude se houver um motivo.
- **Pesado (Heavy):** hastes grossas, pontas grandes, muitos suportes. Para peças grandes, pesadas ou com muita sucção. As marcas são maiores, mas a peça não cai. É o preset certo para a primeira impressão de uma peça que você não conhece.

A regra: **comece no médio; se a peça cair, vá para o pesado; se as marcas incomodarem, vá para o leve e compense com mais suportes manuais nos pontos de carga**. O preset não é uma escolha de gosto — é uma escolha de peso e de sucção.

## 4.5 A base (raft): uma só ou uma por suporte

A base dos suportes pode ser:

- **Base única (raft):** uma placa fina ligando todos os suportes, grudada na plataforma. Distribui a força, impede que suportes isolados descolem e facilita a remoção da peça inteira da plataforma de uma vez. É o padrão para miniaturas e a recomendação deste guia para começar.
- **Bases individuais:** cada suporte tem a sua própria basezinha na plataforma. Economiza resina e facilita a remoção de suportes isolados, mas um suporte sozinho descola mais fácil — e um suporte descolado é um suporte que não segura nada.

Para peças grandes, a base única é quase obrigatória: a força de sucção de uma camada grande se distribui por toda a placa, em vez de concentrar em um suporte só.

## 4.6 Suportes em árvore e suportes retos: quando usar cada um

- **Suportes retos (pilares):** vão direto da base até a peça, em linha reta. São fortes e simples, mas ocupam espaço e deixam marcas onde tocam. São o padrão do Lychee.
- **Suportes em árvore (ramificados):** um tronco grosso sai da base e se ramifica em vários galhos finos perto da peça. Eles seguram vários pontos com uma única base, economizam resina e deixam menos marcas — mas são mais frágeis no tronco, e se o tronco romper, todos os galhos caem juntos.

Para miniaturas, os suportes em árvore são os favoritos: vários pontos de apoio com poucas bases na plataforma. Para peças pesadas, os retos são mais seguros: cada ponto tem o seu próprio pilar.

## 4.7 Suportes manuais: colocar onde o automático errou

Para adicionar um suporte manual: no estágio Prepare, ative a ferramenta de suporte manual, clique no ponto da peça que precisa de apoio e arraste até a base (ou até outro suporte). O Lychee desenha o suporte e mostra a ponta em tempo real. Para apagar um suporte: selecione-o e delete, ou use a ferramenta de apagar.

Os lugares que sempre precisam de suporte manual:

- **Ilhas** que o detector marcou depois do automático.
- **Pontas finas** (espadas, antenas, dedos) que o automático ignorou por serem pequenas demais.
- **Bordas de grandes superfícies inclinadas**, onde o automático colocou poucos suportes e a sucção vai puxar a borda para baixo.
- **O primeiro ponto de cada "ilha" de uma peça oca**, onde a parede interna começa.

> **Na prática:** depois do automático, gire a peça e olhe de baixo para cima — a vista de baixo mostra os pontos que começam no ar. É de baixo que as ilhas aparecem. Se você só olhar de cima, vai perder metade delas.

## 4.8 A ponta do suporte: o tamanho da marca

O tamanho da ponta (tip diameter) é o ajuste que mais afeta o acabamento:

- **Ponta de 0,3 a 0,4 mm:** marca quase invisível, ideal para o rosto e para detalhes finos. Mas a ponta fina é fraca — use várias, nunca uma só segurando uma parte pesada.
- **Ponta de 0,5 a 0,6 mm:** o padrão do preset médio. Marca visível, mas pequena, e fácil de lixar depois da cura.
- **Ponta de 0,8 mm ou mais:** para os pontos de carga (onde a peça é pesada ou a sucção é grande). A marca é grande e precisa de lixa — mas a peça não cai.

A regra de bolso: **pontas finas nos detalhes, pontas grossas na carga**. O Lychee permite mudar o tamanho da ponta suporte por suporte — use isso: deixe o automático no médio e engrosse manualmente só os suportes que seguram peso.

## 4.9 Densidade de suportes: quantos são suficientes

A densidade é quantos suportes por área o automático coloca. Poucos suportes: a peça deforma entre eles (a camada "afunda" no vão) e pode romper. Muitos suportes: mais marcas, mais resina gasta, mais trabalho de remoção — mas a peça sai inteira.

Os sinais de que faltou suporte: a peça sai com a superfície "ondulada" entre os suportes, as bordas ficam curvadas para baixo, ou uma parte da peça simplesmente não aparece (caiu no tanque). Os sinais de que sobrou suporte: marcas demais para lixar, suportes que se cruzam e grudam uns nos outros, e um tempo de remoção que passa de 20 minutos.

> **Regra de ouro:** em dúvida, coloque mais um suporte. Um suporte a mais custa uma marquinha de 0,5 mm; um suporte a menos custa a peça inteira.

## 4.10 Suportes internos: o que ninguém vê (e que decide tudo)

Peças ocas têm interior — e o interior também precisa de suporte, nas partes que começam no ar por dentro. O Lychee permite colocar suportes internos, que ficam dentro da cavidade e não aparecem no acabamento externo. Eles são indispensáveis em peças ocas grandes: sem eles, o "teto" interno da cavidade desaba durante a impressão e a peça sai deformada por dentro (e, muitas vezes, racha na cura, porque a resina presa lá dentro não saiu pelo dreno).

O cuidado: suportes internos não podem ser removidos depois — eles ficam dentro da peça para sempre. Use os mais finos possíveis e só onde a geometria exige. E lembre: peça oca precisa de dreno (Capítulo 5) — sem dreno, a resina líquida fica presa lá dentro com os suportes.

## 4.11 Remover os suportes: antes ou depois da cura

Os suportes devem ser removidos **depois da lavagem e antes da cura final**. O motivo: a resina ainda está "verde" (parcialmente curada) e os suportes saem com um puxão leve, deixando marcas mínimas. Depois da cura, a resina fica dura e quebradiça — tirar suporte de peça curada arranca lascas da superfície.

O método: depois de lavar a peça, segure-a com luvas e puxe os suportes um a um, com cuidado, na direção contrária à peça. Para os suportes mais grossos, use um alicate de corte rente. As marquinhas que sobrarem somem com uma lixa fina (400 a 800) depois da cura — ou ficam, se a peça for pintada por cima.

> **Atenção:** nunca remova os suportes com a peça ainda suja de resina líquida — você espalha resina não curada nas mãos, na bancada e na peça. Lave primeiro, sempre. E nunca cure a peça com os suportes ainda grudados "para tirar depois": depois da cura, cada suporte vira uma lasca.

## 4.12 Os erros de suporte mais comuns

- **Gerar os suportes antes de orientar.** Os suportes são calculados para a posição atual — mude a orientação e eles ficam errados.
- **Confiar no automático sem rodar o detector de ilhas.** O automático erra 10% — e os 10% derrubam a peça.
- **Ponta fina demais em ponto de carga.** O suporte rompe no meio da impressão e a peça cai.
- **Base individual em peça grande.** Um suporte descola da plataforma e a peça inteira vai junto.
- **Suporte atravessando a peça.** O automático às vezes coloca um suporte que passa por dentro do modelo — ele vira parte da peça e é impossível de tirar sem cortar.
- **Esquecer os suportes internos em peça oca.** O teto interno desaba e a peça racha na cura.

## 4.13 Suportes e orientação: a dupla que decide tudo

Suportes e orientação não são dois ajustes separados — são um só problema. A orientação decide onde os suportes vão ficar e quantos serão necessários; os suportes decidem se a orientação funciona. O fluxo certo é iterativo: oriente, gere os suportes, olhe o resultado — se os suportes ficaram no rosto ou se faltou suporte num ponto crítico, volte e mude a orientação, não os suportes. Uma orientação melhor resolve mais problemas que dez suportes manuais. Depois de algumas peças, você vai orientar já pensando nos suportes: "se eu inclinar para cá, os suportes ficam nas costas; se inclinar para lá, ficam na capa". É o olhar que o Capítulo 3 e o Capítulo 4, juntos, ensinam.

## 4.14 A remoção dos suportes grandes: alicate e paciência

Os suportes do preset pesado não saem com um puxão — precisam de alicate de corte rente. O método: lave a peça, e antes da cura, corte cada suporte rente à peça com o alicate, deixando um "toco" de menos de 1 mm. Depois da cura, lixe o toco. Cortar rente antes da cura evita arrancar lascas: a resina verde corta limpo, a resina curada quebra. E nunca corte o suporte puxando para o lado — o movimento lateral arranca a lasca junto. Corte reto, rente, com calma.

## 4.15 Suportes que viram parte da peça: quando deixar

Em alguns casos, um suporte fino num lugar escondido pode ser deixado como parte da peça — por exemplo, um suporte dentro de uma cavidade que ninguém vê, ou um suporte que virou um "pilar" estrutural dentro de uma peça oca. É uma decisão consciente: o suporte fica, a peça ganha rigidez interna e ninguém vê. Mas nunca deixe um suporte visível "porque dá trabalho tirar" — a marca de um suporte deixado é pior que a marca de um suporte tirado e lixado.

## 4.16 O tempo de remoção: quanto é normal

Para uma miniatura com suportes médios, a remoção leva 5 a 10 minutos. Para um busto com suportes pesados, 20 a 30 minutos. Se a remoção passar de 30 minutos, alguma coisa está errada: suportes demais, pontas grossas demais ou densidade alta demais. Reveja o preset da próxima vez — o tempo de remoção é um custo como qualquer outro, e um preset mais leve com suportes manuais nos pontos de carga quase sempre é mais rápido que o preset pesado.

## 4.17 Os suportes e a resina: suportes diferentes para resinas diferentes

Resinas diferentes pedem suportes diferentes: uma resina flexível precisa de suportes mais grossos (a peça mole puxa mais os suportes); uma resina translúcida precisa de pontas menores (a luz atravessa e o suporte "cura junto" com a peça, grudando mais); uma resina preta precisa de exposição maior nos suportes (o pigmento bloqueia a luz e o suporte fino não cura por inteiro). Quando trocar de resina, revise o preset de suporte junto com a exposição — os dois andam juntos.

## 4.18 A base dos suportes e a plataforma: a aderência é do conjunto

A aderência da base à plataforma não depende só da exposição da base — depende também da área do raft, da limpeza da plataforma e do nivelamento. Uma plataforma suja de resina curada (da impressão anterior) não gruda direito, mesmo com 40 segundos de exposição. Limpe a plataforma com álcool e lixe levemente (para dar aderência) sempre que a base começar a descolar — a limpeza é o ajuste de aderência mais barato que existe.

## 4.19 Os suportes e o vento: não há vento, mas há vibração

A impressora não tem vento — mas tem vibração: o motor do eixo Z, o tilt do tanque e a mesa onde a impressora está. Uma impressora numa mesa bamba vibra a cada camada, e a vibração aparece como linhas na peça (Capítulo 11, seção 11.10). Os suportes longos amplificam a vibração (uma haste longa balança mais que uma curta). A solução não está nos suportes — está na mesa: coloque a impressora numa superfície firme, nivelada, longe de máquinas que vibram (a impressora FDM ao lado, por exemplo). Suporte não corrige vibração; mesa firme, sim.

## 4.20 A ponta do suporte e a pintura: a marca que some

A marca do suporte, depois de lixada, some sob o primer e a tinta — é por isso que os pintores de miniatura não se preocupam tanto com as marcas quanto os iniciantes: a pintura cobre. O que não some sob a tinta é a marca funda (a ponta que penetrou demais) e a lasca (o suporte tirado depois da cura). Para peças que vão ser pintadas, prefira pontas um pouco maiores (que seguram melhor) e lixe bem — a tinta faz o resto. Para peças que não vão ser pintadas (transparentes, por exemplo), prefira pontas finas e remoção antes da cura.

## 4.21 Os suportes e a base de impressão: a base que não é raft

Não confunda a base dos suportes (o raft) com a base da peça (a parte de baixo do modelo). A base da peça pode ser impressa direto na plataforma (sem suportes), quando ela é plana e grande — é o caso do cubo de calibração (Capítulo 13, seção 13.2). Mas uma base plana grande gera sucção (Capítulo 3, seção 3.4) — e é por isso que até as bases planas, em resina, costumam ir inclinadas com suportes. A regra: base plana na plataforma só para peças de teste e calibração; peças de verdade vão inclinadas, com suportes.

## 4.22 Os suportes e a peça oca: apoiar por dentro

Uma peça oca tem uma "parede interna" — e os suportes externos não a seguram. Quando a peça oca é grande, o teto interno (a parte de cima da cavidade) precisa de suportes internos — o Lychee os coloca quando você gera os suportes depois de escavar (Capítulo 5, seção 5.16). Se você gerar os suportes antes de escavar, os suportes internos não existem — e o teto desaba. A ordem certa é: escavar primeiro, suportes depois. Sempre.

## 4.23 Os suportes e a paciência: remover sem pressa

A remoção dos suportes é o momento em que mais peças se quebram — e a pressa é a causa. Tire os suportes devagar, um por um, com a pinça, sem puxar vários de uma vez. Se um suporte resistir, corte-o com a pinça em vez de forçar: o suporte que resiste é o que está grudado num detalhe fino, e forçar arranca o detalhe junto. A remoção leva 5 a 10 minutos por miniatura — e é o tempo que separa a peça inteira da peça com o braço quebrado.

---

# Capítulo 5 — Escavação e drenos: economizar resina sem rachar a peça

## 5.1 Por que escavar: resina é dinheiro

Uma miniatura maciça de 50 mm de altura pode consumir 30 ml de resina; a mesma peça oca, com parede de 2 mm, consome 8 ml. A resina custa por litro — e a diferença entre maciço e oco, em dez peças, paga o frasco seguinte. Escavar (hollow) é tirar o interior da peça, deixando só uma casca com a espessura que você escolher.

Mas escavar tem um preço: a peça fica mais frágil, o interior precisa de drenos para a resina sair, e o interior precisa de suportes internos (Capítulo 4, seção 4.10). Escavar sem furar os drenos é pior que não escavar: a resina líquida fica presa dentro da peça, e na cura ela expande e racha a casca de dentro para fora — a famosa "peça que rachou sozinha na prateleira, uma semana depois".

> **Regra de ouro:** peça oca, dreno obrigatório. Sem exceção. Se não houver lugar para furar um dreno que não apareça, não escave — imprima maciça.

![O cubo escavado com o Oco 2D (parede de 2 mm, 100% de preenchimento), em vista de corte](imagens/cap-05-01.png)

![Os dois furos de drenagem na face oca da peça](imagens/cap-05-02.png)

> **Atenção — o que é grátis e o que é Plus na escavação:** na 8.0.8, a ferramenta **Oco 2D** (na aba "Oco" da ferramenta Escavação) é gratuita e aplica a escavação no momento do fatiamento — é ela que este guia usa. Já a **Escavação 3D** (aba "Escavação 3D", com espessura, qualidade e detector de ventosas) é exclusiva do Plus: ao tentar usá-la no Lite, o programa abre a tela de assinatura. Os drenos ("Buracos", na primeira aba da ferramenta) são gratuitos e funcionam com o Oco 2D.

## 5.2 A espessura da parede: 1,5 mm, 2 mm ou 3 mm

A espessura da parede (wall thickness) é o quanto de casca sobra depois de escavar:

- **1,5 mm:** o mínimo para peças pequenas e leves. Economiza o máximo de resina, mas a peça fica frágil — qualquer queda quebra, e a cura precisa ser cuidadosa para não deformar.
- **2 mm:** o padrão deste guia e o ponto de partida para quase tudo. Resistente o bastante para miniaturas de jogo (que caem no chão) e econômico o bastante para valer a pena.
- **3 mm ou mais:** para peças grandes, peças que vão ser manuseadas muito ou peças que vão receber peso (uma luminária, um suporte). A economia cai, mas a peça aguenta.

A regra: **peças até 50 mm, 2 mm; peças maiores, 3 mm; miniaturas delicadas que não vão ser tocadas, 1,5 mm**. E lembre: a espessura é uniforme — o Lychee escava por igual, e as partes finas do modelo (uma espada de 1 mm) não são escavadas, porque não há interior para tirar.

## 5.3 Como escavar no Lychee: a ferramenta Escavação

Na ferramenta **Escavação** (estágio Prepare, faixa à esquerda), o fluxo gratuito é com o **Oco 2D**: selecione o modelo, vá na aba "Oco", ligue "Tornando oco", ajuste a espessura da parede (2 mm) e o preenchimento (100%) — a escavação é aplicada no momento do fatiamento. O corte mostra a peça com a parede uniforme e o interior oco, para você conferir se nenhuma parte fina sumiu. O corte é a ferramenta de conferência — use-o sempre: uma parede que afina até desaparecer num canto é uma parede que vai furar na lavagem.

Os **drenos** ficam na primeira aba da mesma ferramenta ("Esvaziar" / "Buracos"): escolha o diâmetro (1,5 mm é o padrão) e clique na face oca da peça para furar. Depois de furar, rode a "verificação de furos de drenagem" — ela avisa se algum dreno ficou inválido.

Depois de escavar, o Lychee mostra o volume de resina economizado na barra de status. Compare com a peça maciça: se a economia for menor que 30%, talvez não valha o risco — peças pequenas economizam pouco e complicam muito.

## 5.4 Os drenos: onde furar e de que tamanho

O dreno (drain hole) é o furo por onde a resina líquida sai do interior da peça durante a impressão e na lavagem. Sem ele, a resina fica presa; com ele no lugar errado, a resina não sai.

As regras dos drenos:

- **Dois drenos, no mínimo.** Um para a resina sair, outro para o ar entrar — sem entrada de ar, a resina não escoa (é o mesmo princípio de furar dois buracos na lata). Um dreno só drena metade.
- **No ponto mais baixo da cavidade (durante a impressão).** A peça imprime inclinada e de cabeça para baixo — o ponto mais baixo da cavidade é onde a resina acumula. Lembre: "baixo" aqui é em relação à impressão, não à peça pronta.
- **Diâmetro de 3 a 5 mm.** Menor que 3 mm, a resina grossa não passa; maior que 5 mm, o furo fica difícil de esconder. Para resinas grossas (ABS-like no frio), use 5 mm.
- **Em lugar escondido.** A sola do pé, a parte de dentro de uma capa, debaixo da base — nunca no rosto, nunca no meio de um detalhe.

Depois de furar, confira no corte (Capítulo 2, seção 2.11): o dreno precisa atravessar a parede e abrir para dentro da cavidade. Um dreno que termina no meio da parede não drena nada.

> **Dica:** depois de imprimir e lavar, deixe a peça escorrendo com os drenos para baixo por alguns minutos antes de curar. A resina que fica lá dentro é a que racha a peça depois — e ela só sai por gravidade, com tempo.

## 5.5 Peças que não devem ser escavadas

Nem tudo deve ser oco:

- **Peças pequenas (menos de 20 mm):** a economia é de 1 a 2 ml e o risco não compensa. Imprima maciça.
- **Peças com paredes finas (menos de 3 mm de espessura total):** não há interior para tirar — o Lychee nem consegue escavar, ou escava e deixa a parede com 0,5 mm, que quebra na lavagem.
- **Peças que vão receber parafuso, pino ou encaixe:** a região do encaixe precisa ser maciça, ou o pino não segura. Escave o resto e deixe o encaixe maciço (o Lychee permite proteger regiões da escavação).
- **Peças funcionais que recebem carga:** um suporte, um gancho, uma engrenagem — a casca oca deforma sob carga. Imprima maciça ou use 3 mm de parede com preenchimento interno de resina curada depois.

## 5.6 Tapar os drenos depois: como esconder o furo

Depois de lavada e curada, a peça tem dois furinhos. Para escondê-los:

- **Resina líquida + luz UV:** pingue uma gota da mesma resina no furo, cure com uma lanterninha UV por 30 segundos e lixe. É o acabamento mais invisível — a cor e o material são os mesmos.
- **Massa epóxi ou massa para modelar:** para furos maiores, preencha com massa, deixe secar e lixe. Depois pinte por cima.
- **Deixar como está:** se o dreno ficou num lugar escondido (sola do pé, debaixo da base), ninguém vai ver. É o mais comum — e o mais honesto.

> **Atenção:** nunca tape o dreno antes de lavar e escorrer a peça. Tapar o dreno com resina líquida lá dentro é selar a rachadura futura — a resina presa vai expandir na cura e rachar a peça do mesmo jeito, só que agora sem saída.

## 5.7 A economia real: quanto a escavação poupa

Os números do projeto de demonstração (cubo de 20 mm, esfera de 30 mm e cilindro de 30 × 40 mm, resina a 1,1 g/ml):

- **Peça maciça:** o volume é o volume do modelo inteiro. Um cubo de 20 mm tem 8 ml; a esfera de 30 mm tem 14 ml; o cilindro tem 28 ml. Somados, 50 ml — quase um décimo de um frasco de 500 ml.
- **Peça oca, parede de 2 mm:** o volume é só a casca. O cubo cai para 4,5 ml, a esfera para 5 ml, o cilindro para 9 ml. Somados, 18,5 ml — uma economia de 63%.
- **O custo:** com a resina a R$ 150 o litro (valor de referência, varia por marca e loja), os 50 ml maciços custam R$ 7,50 e os 18,5 ml ocos custam R$ 2,78. Em dez projetos, a diferença paga um frasco.

A barra de status do Lychee mostra o volume antes e depois de escavar — use-a para decidir se vale a pena. E lembre: a economia real é menor que a do cálculo, porque os suportes e a base também consomem resina (2 a 5 ml por impressão, conforme o tamanho da base).

## 5.8 Escavação e suportes: a ordem certa

A ordem do fluxo é: **orientar, escavar, furar os drenos, colocar os suportes**. Escavar depois dos suportes invalida os suportes (a geometria interna muda e os suportes internos calculados ficam errados); furar os drenos depois dos suportes pode colocar um dreno onde já há um suporte. A ordem do painel direito do Lychee já é essa — Prepare, Supports, Hollow — mas o Lychee permite voltar: se você escavou e depois quis mudar a orientação, refaça os suportes. Não há atalho.

## 5.9 A escavação de peças com detalhes internos

Peças com detalhes internos (uma engrenagem oca, um frasco, uma peça com cavidades) precisam de cuidado extra na escavação: o Lychee escava por igual, e um detalhe interno fino pode ser "comido" pela escavação. Confira no corte (Capítulo 2, seção 2.11) se os detalhes internos sobreviveram — se sumiram, proteja a região da escavação (o Lychee permite excluir regiões) ou imprima a peça maciça. É melhor gastar 10 ml de resina a mais que perder o detalhe que faz a peça funcionar.

## 5.10 A escavação de peças com base (raft) grande

Quando a peça tem uma base grande (um terreno, uma base de cenário), a escavação precisa de cuidado: a base é a parte que mais sofre sucção, e uma base oca com parede de 2 mm pode deformar sob a sucção. Para bases grandes, use parede de 3 mm ou deixe a base maciça e escave só o resto da peça. O Lychee permite proteger regiões da escavação — proteja a base e escave o resto. É o equilíbrio entre economia e rigidez onde a peça mais precisa dela.

## 5.11 O peso da peça oca: menos resina, menos carga nos suportes

Uma peça oca pesa menos — e peso menor significa menos carga nos suportes e menos sucção nas camadas. É um benefício escondido da escavação: além de economizar resina, a peça oca é mais fácil de segurar. Uma miniatura maciça de 30 ml precisa de suportes pesados; a mesma miniatura oca, com 10 ml, segura com suportes médios. É por isso que escavar e usar suportes mais leves andam juntos — e por isso que a economia da escavação é maior que a da resina: ela economiza também nos suportes.

## 5.12 A escavação e o tempo: oca imprime mais rápido?

Uma peça oca não imprime mais rápido que a maciça — o tempo depende da altura (o número de camadas), não do volume. A peça oca economiza resina, não tempo. O que a peça oca economiza, além da resina, é o peso nos suportes (seção 5.11) e o risco de rachadura por resina presa (se drenada). Não escave para "imprimir mais rápido" — escave para economizar resina e aliviar os suportes.

## 5.13 O dreno e a lavagem: o álcool precisa entrar

O dreno não serve só para a resina sair — serve também para o álcool entrar na lavagem. Uma peça oca com drenos pequenos lava mal por dentro: o álcool não circula na cavidade e a resina presa lá dentro não sai. Na lavagem, balance a peça para o álcool entrar e sair pelos drenos — e, se a peça for grande, deixe de molho 1 minuto a mais, balançando de vez em quando. A peça que sai pegajosa por dentro é a peça que vai rachar — e a causa é o dreno, não a cura.

## 5.14 A escavação e a cura: o interior precisa de luz

O interior de uma peça oca precisa ser curado — e a luz UV não atravessa a parede de 2 mm. O interior cura por reflexo (a luz que entra pelos drenos) e por tempo (a cura continua devagar depois que a peça sai da estação). Na prática: gire a peça na estação de cura com os drenos virados para a luz, cure 1 minuto a mais que uma peça maciça do mesmo tamanho e deixe a peça descansar 1 dia antes de usar — a cura interna continua. O interior mal curado é o que racha a peça depois (Capítulo 11, seção 11.8).

## 5.15 A parede e o peso: a peça oca flutua?

Uma peça oca pesa menos — e, numa peça muito grande e oca, o peso pode ficar tão baixo que a peça "flutua" no tanque durante a impressão? Não: a peça está grudada na plataforma pelos suportes, e o peso não decide se ela flutua — a aderência decide. O que o peso baixo muda é a carga nos suportes (menor) e a sucção (menor, porque a peça é mais leve para puxar). Não há "leve demais" em resina — há "suporte fraco demais para o peso", e a peça oca está sempre do lado seguro dessa conta.

## 5.16 A escavação e o suporte interno: o teto que precisa de apoio

O "teto" interno de uma peça oca — a parte de cima da cavidade, que começa no ar por dentro — precisa de suportes internos. Sem eles, o teto desaba durante a impressão e a peça sai deformada por dentro (e, muitas vezes, racha na cura). O Lychee coloca os suportes internos automaticamente quando você gera os suportes depois de escavar — mas confira no corte (Capítulo 2, seção 2.11) se o teto tem apoio. Um teto sem apoio é o defeito interno mais comum das peças ocas — e o mais difícil de diagnosticar, porque não aparece por fora.

## 5.17 A escavação e a lavagem interna: o álcool que não chega

O interior de uma peça oca lava mal: o álcool não circula na cavidade, e a resina presa lá dentro não sai (Capítulo 5, seção 5.13). O truque é o dreno grande: um dreno de 4 mm deixa o álcool entrar e sair — um dreno de 2 mm não. Se a peça tiver drenos pequenos, use uma seringa (sem agulha) para injetar álcool na cavidade, na lavagem. É o único jeito de lavar por dentro uma peça com dreno pequeno — e é por isso que o dreno grande vale a pena, mesmo que precise de mais acabamento.

---

# Capítulo 6 — Parâmetros de exposição e movimento, um a um

## 6.1 Os quatro grupos de parâmetros

Os parâmetros de fatiamento do Lychee se dividem em quatro grupos:

1. **Camadas (Layers):** altura de camada, camadas da base e transição.
2. **Exposição (Exposure):** tempo de exposição normal e da base.
3. **Movimento (Lift/Release):** como a plataforma sobe e desce — ou, na Mars 5 Ultra, como o tanque inclina (tilt release).
4. **Descanso (Rest/Wait):** as pausas entre os movimentos, para a resina assentar.

Cada grupo tem a sua ficha no Apêndice A, com o que é, quando mexer e o valor inicial. Este capítulo explica a lógica de cada grupo — o "porquê" por trás dos números.

## 6.2 Altura de camada: 0,05 mm é o padrão, 0,03 mm é o luxo

A altura de camada é a espessura de cada fatia:

- **0,05 mm (50 µm):** o padrão da resina. É o equilíbrio entre detalhe e tempo — uma miniatura de 30 mm de altura tem 600 camadas e leva cerca de 2 horas.
- **0,03 mm (30 µm):** para miniaturas com muito detalhe (rostos, texturas finas). O detalhe em Z melhora visivelmente, mas o tempo quase dobra (1.000 camadas) e a exposição por camada cai (camada mais fina precisa de menos luz).
- **0,1 mm (100 µm):** para peças grandes e simples, onde o detalhe não importa e o tempo sim. A "escada" nas superfícies inclinadas fica visível — não use em miniaturas.
- **0,02 mm ou menos:** só para peças de precisão extrema (joalheria). O tempo triplica e o ganho é invisível a olho nu na maioria das peças.

A regra: **0,05 mm para tudo, 0,03 mm para o rosto da miniatura que vai para concurso, 0,1 mm para o terreno que vai ficar debaixo da tinta**. E lembre: ao mudar a altura de camada, a exposição muda junto — camada mais fina, menos exposição (o Capítulo 7 tem a tabela).

## 6.3 Exposição normal: o tempo que cura cada camada

A exposição normal é o tempo que a tela fica acesa para cada camada comum (todas, menos as da base). É o parâmetro mais importante do Lychee:

- **Pouca exposição (subexposição):** a camada não cura por inteiro — os detalhes somem, as paredes ficam finas, os suportes não seguram e a peça descola da plataforma.
- **Muita exposição (superexposição):** a luz "vaza" para os lados — os detalhes derretem, os furos fecham, a peça gruda no FEP e os suportes ficam grossos demais para tirar.
- **Exposição certa:** os detalhes aparecem nítidos, os furos têm o diâmetro certo e os suportes saem limpos.

Para a Elegoo Standard Resin cinza na Mars 5 Ultra, a 0,05 mm, o ponto de partida é **2,5 a 3 segundos** (tabela oficial da Elegoo). O valor exato da sua garrafa, na sua temperatura, se encontra com a matriz de calibração do Capítulo 7 — nunca confie no valor da tabela sem testar.

> **Dica:** a exposição certa muda com a temperatura. No frio (abaixo de 20 °C), a resina fica grossa e precisa de mais exposição; no calor (acima de 30 °C), precisa de menos. Se a sua impressão começou a falhar no inverno, aumente 0,2 a 0,3 segundos antes de culpar os suportes.

## 6.4 Exposição da base: o que gruda a peça na plataforma

As primeiras camadas (as camadas da base) recebem uma exposição muito maior que as normais — de 25 a 35 segundos, contra 2,5 a 3 segundos. O motivo: elas precisam grudar na plataforma com força suficiente para aguentar horas de puxões a cada camada. Se a base descolar, a impressão inteira vai para o fundo do tanque.

Os ajustes da base:

- **Tempo de exposição da base:** 32 segundos é o padrão do manual da Mars 5 Ultra para a Standard cinza. Se a peça descolar da plataforma, suba para 35 a 40 segundos. Se a base ficar difícil de tirar da plataforma (precisando de espátula com força), desça para 25 a 28 segundos.
- **Número de camadas da base:** 2 é o padrão do manual. Mais camadas de base (4 a 6) grudam mais, mas a base fica mais grossa e mais difícil de remover. Menos que 2 é pedir para descolar.
- **Transição:** as camadas de transição vão diminuindo a exposição aos poucos, da base para a normal (o padrão é transição linear, em 6 camadas). Sem transição, a mudança brusca de 32 para 2,5 segundos cria uma "linha" visível na peça e um ponto fraco onde ela pode quebrar.

## 6.5 Movimento: lift, tilt e a velocidade de subida

O movimento entre camadas tem duas fases: **subir** (afastar a plataforma para descolar a camada do filme) e **descer** (voltar para a próxima camada). Na Mars 5 Ultra, o descolamento é por **tilt release** — o tanque inclina e descola a camada com um movimento curto, sem precisar levantar a plataforma vários milímetros. O manual diz: "esta máquina usa o método tilt-release e não requer ajustes adicionais nos parâmetros de movimento do eixo Z".

Em impressoras com lift tradicional, os parâmetros são:

- **Distância de elevação (lift distance):** quanto a plataforma sobe para descolar — 5 mm é o padrão usual. Peças grandes e planas precisam de mais (6 a 8 mm); peças pequenas, de menos (3 a 4 mm).
- **Velocidade de elevação (lift speed):** a velocidade da subida. Devagar (60 mm/min) descola com menos força e é mais seguro; rápido (180 mm/min) economiza tempo, mas puxa a peça com mais força e pode romper suportes.
- **Velocidade de retração (retract speed):** a velocidade da descida. Descer rápido demais empurra resina para os lados e cria bolhas; descer devagar demais desperdiça tempo.

A regra: **nas impressoras com tilt, deixe o movimento no padrão do perfil; nas com lift, comece devagar e só acelere quando a impressão estiver estável**.

## 6.6 Tempos de descanso: a resina precisa assentar

Os tempos de descanso (rest time) são as pausas que o Lychee insere entre os movimentos, para a resina parar de se mexer antes da próxima exposição:

- **Descanso antes da exposição (rest before print):** 0 segundos no padrão da Mars 5 Ultra. A resina já assentou durante o movimento.
- **Descanso após a retração (rest after retract):** 0,5 segundos no padrão. É o tempo para a resina voltar a cobrir a área da camada depois que a plataforma desceu. Em resinas grossas ou no frio, suba para 1 segundo — sem ele, a camada nasce com falhas (a resina não chegou a tempo).
- **Descanso após o descolamento (rest after release):** 0 segundos no padrão.

Se as suas camadas saem com falhas aleatórias (buracos, linhas faltando), o culpado pode ser o descanso curto, não a exposição. Aumente o descanso após a retração em 0,5 segundo e teste de novo — é um ajuste barato e muito esquecido.

## 6.7 Anti-aliasing: suavizar a escada

O anti-aliasing (suavização de bordas) usa tons de cinza nos pixels da borda da camada para suavizar o degrau entre uma camada e outra. O resultado: superfícies inclinadas mais lisas, com menos "escada" visível. O custo: os detalhes muito finos (menores que um pixel) podem sumir, e a exposição precisa de um pequeno ajuste (a borda cinza cura menos que a borda branca).

Para miniaturas, o anti-aliasing vale a pena: a diferença é visível em superfícies curvas (ombros, capacetes, esferas). Para peças mecânicas com medidas exatas (encaixes, furos), desligue — a suavização muda as dimensões em frações de milímetro, e um furo de 3 mm pode virar 2,9 mm.

## 6.8 O perfil de fatiamento completo: o ponto de partida

O perfil de partida deste guia (Mars 5 Ultra + Elegoo Standard cinza, 0,05 mm) é:

| Parâmetro | Valor |
|---|---|
| Altura de camada | 0,05 mm |
| Exposição normal | 2,5 s (calibrar: 2,5 a 3 s) |
| Exposição da base | 32 s (faixa 25 a 35 s) |
| Camadas da base | 2 |
| Camadas de transição | 6, linear |
| Descanso após retração | 0,5 s |
| Descanso antes/depois do descolamento | 0 s |
| Anti-aliasing | Ligado (miniaturas) |
| Movimento | Tilt release (padrão do perfil) |

Esses são os valores do manual da Mars 5 Ultra e da tabela oficial da Elegoo — o ponto de partida, não o ponto de chegada. O Capítulo 7 ensina a encontrar os valores exatos da sua garrafa.

## 6.9 A altura de camada e a exposição andam juntas

Quando você muda a altura de camada, a exposição tem que mudar junto: camada mais fina precisa de menos luz (há menos resina para curar), camada mais grossa precisa de mais. A relação não é linear, mas a regra de bolso funciona: **de 0,05 mm para 0,03 mm, desça a exposição em cerca de 30%; de 0,05 mm para 0,1 mm, suba em cerca de 40%**. Ou seja: 2,5 s a 0,05 mm viram cerca de 1,7 s a 0,03 mm e cerca de 3,5 s a 0,1 mm. São valores de partida — calibre com a matriz depois de mudar a altura de camada, sempre.

> **Atenção:** mudar a altura de camada sem mudar a exposição é o erro mais comum de quem testa 0,03 mm pela primeira vez: a peça sai superexposta (a exposição de 0,05 mm é demais para 0,03 mm) e os detalhes derretem. Mude os dois juntos.

## 6.10 Exposição e temperatura: a tabela muda com a estação

A exposição certa no verão não é a exposição certa no inverno. A resina a 30 °C é fina e cura rápido; a 18 °C, é grossa e cura devagar. A diferença prática é de 0,2 a 0,5 segundos na exposição normal — o suficiente para uma impressão passar de perfeita a falhada. As regras:

- **Abaixo de 20 °C:** suba a exposição em 0,2 a 0,3 s e suba o descanso após a retração para 1 s.
- **25 a 30 °C:** use os valores da tabela (é a temperatura em que a Elegoo calibra).
- **Acima de 32 °C:** desça a exposição em 0,2 s e confira se a resina não está curando sozinha no tanque (o calor acelera a cura espontânea).

Se você imprime o ano inteiro na mesma sala, anote a exposição de verão e a de inverno na garrafa — são dois valores, não um.

## 6.11 O que a exposição não resolve

A exposição é o parâmetro mais importante do Lychee — mas não resolve tudo. Ela não resolve:

- **Falta de suporte:** nenhuma exposição segura uma ilha no ar.
- **Peça sem dreno:** nenhuma exposição tira a resina presa de dentro da peça oca.
- **FEP danificado:** nenhuma exposição compensa um filme riscado.
- **Resina vencida:** nenhuma exposição cura uma resina que perdeu a sensibilidade.
- **Nivelamento errado:** nenhuma exposição gruda a base numa plataforma torta.

Quando uma impressão falha, resista à tentação de mexer só na exposição. Passe pelo checklist do Capítulo 11: suportes, ilhas, drenos, FEP, nivelamento, temperatura — e só depois ajuste a exposição. Em 8 de cada 10 falhas, o culpado não é a exposição.

## 6.12 Os parâmetros que você nunca deve mexer (sem motivo)

- **A resolução da tela e o volume da impressora:** são dados do perfil, não ajustes. Mexer neles quebra a escala da peça.
- **O formato de exportação:** é o que a sua impressora lê. Trocar sem motivo faz a impressora não encontrar o arquivo.
- **O modo de fatiamento:** o normal é o certo para começar. Os modos de compensação só fazem sentido depois de medir a contração real da sua resina.
- **Os avisos:** desligar os avisos não desliga os problemas — só desliga o aviso de que eles existem.

## 6.13 A exposição e o anti-aliasing andam juntos

Quando você liga o anti-aliasing, as bordas das camadas ficam cinza em vez de brancas — e o cinza cura menos que o branco. Na prática, isso significa que uma peça com anti-aliasing ligado precisa de um pouco mais de exposição (0,1 a 0,2 s a mais) para os detalhes da borda curarem por inteiro. Se você ligar o anti-aliasing e os detalhes finos sumirem, suba a exposição em 0,2 s antes de desligar o anti-aliasing — o problema pode ser a exposição, não a suavização.

## 6.14 A exposição e a idade da lâmpada

A lâmpada UV da impressora enfraquece com o tempo — devagar, sem avisar. O sintoma é a exposição certa subindo aos poucos: 2,5 s no começo, 2,7 s depois de um ano, 3,0 s depois de dois. Se a sua exposição calibrada subir sem a resina ou a temperatura terem mudado, suspeite da lâmpada. A troca da lâmpada (ou do conjunto de LEDs, conforme o modelo) traz a exposição de volta — e é um item de manutenção, não um defeito. Anote a data da troca no caderno de impressão (Capítulo 13, seção 13.13).

## 6.15 Os parâmetros e o perfil: o que viaja com o .lys

Quando você salva o projeto (`.lys`), os parâmetros de exposição viajam com ele — mas o perfil de resina é uma referência, não uma cópia. Se você abrir o `.lys` noutro computador (ou depois de atualizar o perfil da resina), os valores podem ser os do perfil atual, não os do dia em que você salvou. É por isso que a anotação no projeto (Capítulo 2, seção 2.14) importa: ela guarda os valores do dia, não os do perfil. O `.lys` guarda a cena; a anotação guarda a decisão.

## 6.16 A exposição e o envelhecimento da resina no tanque

A resina no tanque, exposta ao ar e à luz ambiente (mesmo com a tampa), envelhece: ela oxida e absorve umidade, e a exposição certa sobe aos poucos. Uma resina que ficou 1 semana no tanque pode pedir 0,2 s a mais que a resina nova do frasco. O sintoma é a impressão que "sempre deu certo" começar a falhar sem motivo — e a solução é filtrar a resina de volta para o frasco, completar com resina nova e calibrar de novo. Não deixe resina no tanque por semanas: filtre de volta e guarde no frasco.

## 6.17 Os parâmetros e a pressa: o ajuste que não se faz no meio

Nunca mude os parâmetros no meio de uma série de impressões — nem "só um pouquinho". Uma série de 10 miniaturas iguais, com os mesmos parâmetros, é previsível: se a primeira deu certo, as 9 seguintes dão. Mudar a exposição na quinta peça (porque "parece que dá para melhorar") quebra a previsibilidade: se a sexta falhar, você não sabe se foi a mudança ou outra coisa. Congele os parâmetros durante a série; experimente na próxima série, com uma peça de teste.

## 6.18 A exposição e o modelo: o modelo que pede mais luz

Modelos com paredes finas e detalhes pequenos pedem mais exposição que modelos grossos: a luz precisa curar por inteiro uma parede de 1 mm, e uma parede fina subexposta não segura. Modelos grossos e maciços pedem menos — a luz tem mais material para curar, mas a camada é a mesma. Na prática: uma miniatura delicada (dedos finos, espada fina) pede 0,2 s a mais que um cubo maciço, na mesma resina. É por isso que a calibração usa a matriz (com detalhes de vários tamanhos) e não o cubo: a matriz mostra a exposição que serve para os detalhes, não só para o volume.

## 6.19 A exposição e o lote: o lote que muda tudo

Dois lotes da mesma resina, do mesmo fabricante, podem pedir exposições diferentes — o fotoiniciador varia de lote para lote. Quando abrir um lote novo, faça um teste rápido (o cubo ou a matriz, Capítulo 13, seção 13.2) antes de uma impressão grande. Se a exposição mudar mais de 0,3 s entre lotes, anote o lote na etiqueta (Capítulo 7, seção 7.15) — e não misture os lotes no mesmo tanque sem recalibrar. O lote é a variável que ninguém anota e que explica metade das falhas "sem motivo".

## 6.20 A exposição e a tela: a tela que decide a luz

A tela LCD não é só um "projetor" — ela é o que decide quanta luz chega na resina, em cada ponto. Uma tela suja (com resina curada grudada) bloqueia a luz e cria falhas localizadas; uma tela riscada espalha a luz e borra os detalhes. Limpe a tela com álcool isopropílico e papel macio (nunca com espátula de metal) sempre que houver resina nela — e confira a tela contra a luz antes de cada impressão longa. A tela limpa é a exposição uniforme; a tela suja é a falha que ninguém entende.

---

# Capítulo 7 — Resinas e calibração: encontrar a exposição certa

## 7.1 Os tipos de resina: qual usar para cada peça

- **Standard (padrão):** a resina de uso geral. Dura, com bom detalhe, barata. É a resina deste guia e a certa para começar. Quebra se cair — não é para peças que vão sofrer impacto.
- **ABS-like:** mais resistente a impacto, menos quebradiça. Para peças funcionais, miniaturas de jogo que caem no chão e protótipos que vão ser manuseados. Custa mais e a exposição é um pouco maior.
- **Lavável em água (water-washable):** lava com água em vez de álcool isopropílico. Mais prática e mais barata de lavar, mas a peça absorve água e precisa secar bem antes de curar — se curar molhada, fica com manchas brancas.
- **Flexível (flexible):** borrachosa, para juntas, pneus e peças que dobram. Não use para miniaturas — os detalhes somem e a peça deforma.
- **Calcinável (castable):** queima sem deixar resíduo, para joalheria e fundição. Cara e específica — só para quem funde metal.
- **Transparente (clear):** para lentes, janelas e efeitos de água. Amarela com o tempo e mostra cada bolha — é a resina mais difícil de imprimir bem.

A regra: **comece com a Standard cinza; troque para ABS-like quando as peças começarem a quebrar; só compre as outras quando tiver um uso específico para elas**.

## 7.2 A cor muda tudo: resina preta não é resina cinza

A cor da resina muda a exposição porque o pigmento bloqueia a luz UV:

- **Cinza:** a referência — 2,5 a 3 s na Mars 5 Ultra, a 0,05 mm.
- **Branca:** parecida com a cinza, um pouco mais de exposição (a luz espalha no pigmento branco).
- **Preta:** precisa de bem mais exposição (3 a 3,5 s ou mais) — o pigmento preto absorve a luz.
- **Translúcida e transparente:** precisa de menos exposição (a luz atravessa) — mas a luz atravessa também para os lados e "vaza" para as camadas vizinhas, derretendo detalhes finos.
- **Cores fortes (vermelho, azul):** no meio do caminho — calibre sempre, nunca copie o valor da cinza.

A regra: **trocou a cor, recalibrou**. O Capítulo 7, seção 7.4, ensina a calibração em 15 minutos — não há desculpa para copiar o valor da cor errada.

## 7.3 Guardar resina: luz, temperatura e prazo

- **Luz:** resina cura com luz UV — e a luz do sol e a luz fluorescente têm UV. Guarde os frascos fechados, longe da janela, e nunca deixe resina no tanque exposta à luz do dia por horas. O tanque da impressora tem tampa laranja que bloqueia UV — use-a sempre que não estiver imprimindo.
- **Temperatura:** o ideal é 25 a 30 °C. Abaixo de 20 °C a resina engrossa e a exposição precisa aumentar; acima de 35 °C ela afina e pode curar demais. No inverno, aqueça a sala ou a garrafa (em banho-maria morno, nunca no micro-ondas).
- **Prazo:** resina aberta dura meses, se bem guardada — mas absorve umidade e oxida. Se a resina ficou 6 meses parada, agite bem e faça um teste de calibração antes de uma impressão grande. Resina com cheiro forte de "plástico velho" ou com grumos no fundo está vencida — descarte (Capítulo 8, seção 8.6).
- **No tanque:** resina no tanque, com a tampa, dura dias. Antes de imprimir depois de uma pausa, mexa a resina no tanque com a espátula de plástico (nunca de metal, que risca o FEP) — o pigmento decanta e a primeira camada sai com a cor errada se você não mexer.

## 7.4 A matriz de calibração: 15 minutos que economizam 10 impressões

A matriz de calibração (o modelo mais conhecido é a "AmeraLabs Town" e as matrizes de exposição em forma de grade) é uma peça pequena com detalhes de vários tamanhos, impressa com diferentes exposições para descobrir o valor certo. O fluxo:

1. **Imprima a matriz** com a exposição de partida (2,5 s para a Standard cinza).
2. **Lave e cure** como uma peça normal.
3. **Leia o resultado:** se os detalhes finos sumiram e as paredes estão finas, a exposição está baixa — suba 0,2 s. Se os detalhes derreteram e os furos fecharam, a exposição está alta — desça 0,2 s.
4. **Repita** até os detalhes aparecerem nítidos e os furos terem o diâmetro certo.

O Lychee permite imprimir várias matrizes de uma vez, cada uma com uma exposição diferente? Não — a exposição é uma só por impressão. Imprima uma matriz por vez, ou use o truque: imprima a mesma matriz em 3 exposições diferentes, em 3 impressões curtas seguidas (cada uma leva 15 a 20 minutos). É o tempo mais bem gasto do seu primeiro mês em resina.

> **Na prática:** anote o resultado na garrafa com uma etiqueta ("Standard cinza — 2,7 s — 24 °C — 29/12"). Daqui a três meses, quando comprar outra garrafa, você vai saber exatamente por onde começar — e vai perceber que a garrafa nova pede um valor um pouco diferente.

## 7.5 O teste da moeda: calibração sem modelo especial

Sem matriz de calibração à mão, o teste mais simples é imprimir um cubo de calibração de 20 mm com a exposição de partida e medir com o paquímetro:

- **Cubo menor que 20 mm nas laterais:** subexposição — as paredes não curaram por inteiro.
- **Cubo maior que 20 mm:** superexposição — a luz vazou para os lados.
- **Cubo com 20,0 mm e cantos nítidos:** exposição certa.

É menos preciso que a matriz, mas resolve para o dia a dia — e o cubo serve também para conferir a escala (Capítulo 1, seção 1.10).

## 7.6 Resina de outra marca no perfil genérico

O Lychee traz perfis das resinas mais comuns, mas nem todas. Se a sua resina não estiver na lista, use o perfil genérico da mesma categoria (Standard, ABS-like, lavável em água) e a cor mais próxima, e calibre com a matriz. As resinas "genéricas" de marcas menores costumam ser mais sensíveis (precisam de menos exposição) que as de marca — comece 0,3 s abaixo do valor da resina de marca equivalente e suba se faltar detalhe.

> **Atenção:** resina muito barata, sem marca, é o falso econômico: ela pode ter pigmento irregular (uma camada sai mais escura que a outra), cheiro mais forte e prazo curto. Para aprender, use uma resina de marca conhecida — a diferença de preço por peça é de centavos, e a diferença de dor de cabeça é enorme.

## 7.7 Misturar resinas: pode, mas com regra

Misturar duas resinas do mesmo tipo (duas Standard, por exemplo) funciona — e é o jeito de aproveitar o restinho do frasco. As regras:

- **Mesmo tipo, mesma marca, cores diferentes:** pode misturar — a cor final fica no meio, e a exposição fica no meio também. Calibre de novo.
- **Tipos diferentes (Standard + flexível):** só se você souber o que está fazendo — a mistura muda a flexibilidade e a exposição de um jeito difícil de prever. Para peças que precisam de flexibilidade, compre a resina flexível pronta.
- **Nunca misture resina lavável em água com resina comum:** a lavagem fica indefinida (água ou álcool?) e a peça pode ficar pegajosa para sempre.

E anote na garrafa o que você misturou — "Standard cinza + Standard branca 50/50". Daqui a um mês, ninguém lembra.

## 7.8 Quando a resina é o problema (e não o fatiador)

Se as impressões começaram a falhar do nada, sem você mudar nada no Lychee, suspeite da resina:

- **Resina velha ou mal guardada:** os detalhes somem e os suportes rompem, mesmo com a exposição certa.
- **Resina fria:** no inverno, a resina engrossa e a exposição de verão não basta. Aqueça a sala ou aumente a exposição.
- **Resina com pigmento decantado:** a primeira impressão do dia sai com a cor errada e a exposição irregular — mexa a resina no tanque antes de imprimir.
- **Resina contaminada:** um floco de resina curada no tanque, um resto de álcool na lavagem que voltou para o tanque, poeira — tudo isso vira falha na camada. Filtre a resina de volta para o frasco com um filtro de papel quando notar impurezas.

## 7.9 A resina certa para o clima: calor e frio

No Brasil, a temperatura varia muito entre as regiões e as estações — e a resina sente. No calor (acima de 30 °C), a resina afina e a exposição cai; no frio (abaixo de 20 °C), ela engrossa e a exposição sobe. Se você mora onde o inverno é frio, tenha um aquecedor pequeno para a sala de impressão — ou imprima só nos horários mais quentes do dia. A resina guardada no frio precisa de tempo para voltar à temperatura ambiente antes de usar: tire o frasco da prateleira fria 1 hora antes de imprimir.

## 7.10 A resina e a impressora: a dupla calibrada

A calibração é sempre da dupla resina + impressora — nunca de uma só. A mesma resina em duas impressoras pede exposições diferentes (a luz é diferente); a mesma impressora com duas resinas pede exposições diferentes (a sensibilidade é diferente). Por isso, o perfil calibrado tem os dois nomes: "Mars 5 Ultra — Standard cinza — 2,7 s". Quando trocar a impressora, calibre de novo — mesmo com a mesma garrafa. Quando trocar a garrafa, calibre de novo — mesmo na mesma impressora.

## 7.11 O lote da resina: garrafas diferentes, valores diferentes

Duas garrafas da mesma resina, do mesmo fabricante, podem pedir exposições diferentes em 0,2 s — a formulação varia um pouco entre lotes, e a garrafa mais velha (que ficou meses na prateleira) cura diferente da nova. Anote o lote (se o rótulo trouxer) junto com a exposição na etiqueta da garrafa. Se uma garrafa nova começar a falhar com os valores da garrafa velha, calibre de novo antes de culpar a impressora — o lote é o suspeito mais barato.

## 7.12 Resina guardada no tanque: quanto tempo dura

A resina no tanque, com a tampa laranja fechada, dura dias — uma semana, no máximo, em ambiente fresco e escuro. Depois disso, ela absorve umidade e oxida, e a primeira impressão sai com a exposição irregular. Antes de imprimir depois de uma pausa longa, mexa a resina no tanque com a espátula de plástico, filtre de volta para o frasco se houver flocos e faça um teste rápido (o cubo de calibração) antes da peça grande. E nunca complete o tanque com resina nova por cima da velha sem mexer — as duas se misturam mal e a exposição fica irregular nas primeiras camadas.

## 7.13 A resina e o cheiro: o que o cheiro diz

A resina Standard tem cheiro — fraco, mas presente. Um cheiro muito forte (ou diferente do habitual) é um sinal: a resina pode estar vencida, contaminada ou ser de outro tipo (uma resina barata tem cheiro mais forte que uma de marca). O cheiro não é um instrumento de medição — mas é um alerta barato: se o cheiro mudou, calibre de novo e confira a validade. E lembre: cheiro forte é também um sinal de ventilação insuficiente — se o cheiro incomoda, a ventilação precisa melhorar (Capítulo 8, seção 8.2).

## 7.14 A resina e a água: o inimigo silencioso

A resina absorve umidade do ar — e a umidade muda a exposição e a cura. Resina guardada num lugar úmido (banheiro, área externa) absorve água e imprime com falhas que parecem subexposição. Guarde os frascos fechados, num lugar seco, e nunca deixe o tanque aberto num dia úmido. E nunca lave uma peça de resina comum com água (só as laváveis em água vão para a água) — a água na resina comum cria manchas brancas que não saem.

## 7.15 A resina e o lote: a etiqueta que vale ouro

A etiqueta na garrafa (Capítulo 7, seção 7.4) vale ouro quando a garrafa acaba e você compra outra: ela diz a exposição que funcionou, a temperatura e a data. Sem a etiqueta, cada garrafa nova é um recomeço — com a etiqueta, é um ajuste de 0,2 s. Escreva na etiqueta também o lote (se o rótulo trouxer) e onde você comprou: se um lote vier com problema, você sabe qual é e onde reclamar.

## 7.16 A resina e o descarte da garrafa: o frasco vazio

O frasco vazio de resina ainda tem resina nas paredes — cure antes de descartar: deixe o frasco aberto ao sol por um dia (com a tampa fora), até a resina das paredes curar, e depois descarte o frasco como reciclável (conforme as regras da sua cidade). Nunca jogue o frasco com resina líquida no lixo comum — e nunca reutilize o frasco para outra coisa (água, comida, outra resina). O frasco de resina é lixo químico até curar — e reciclável depois.

## 7.17 A resina e a prateleira: o estoque que envelhece

Resina guardada por mais de 1 ano, mesmo fechada, envelhece: o fotoiniciador (o componente que reage à luz) perde força, e a resina pede mais exposição — ou não cura mais. Compre resina conforme o uso: 1 litro por mês de impressão intensa, meio litro por mês de impressão ocasional. E anote a data da compra no frasco: se a resina tiver mais de 1 ano, faça um teste de calibração antes de uma impressão grande — ou descarte e compre outra. Resina velha é o falso econômico: o litro barato que falha em 3 impressões custa mais que o litro novo.

## 7.18 A resina e o preço: a mais barata vale a pena?

A resina mais barata do mercado pode custar o dobro na prática: se ela falhar mais (exposição instável, grumos, cheiro forte), cada falha é resina e tempo perdidos. A Standard da Elegoo e a Standard da Anycubic são baratas e estáveis — e é por isso que este guia as recomenda. Resinas de marca desconhecida, com preço muito abaixo do mercado, são uma aposta: às vezes funcionam, às vezes não — e o teste de calibração (Capítulo 7, seção 7.7) é o que decide. Não compre 5 litros de uma resina que você nunca testou.

## 7.19 A resina e a cor: a cor que engana

A cor da resina engana a exposição: a resina preta precisa de mais exposição que a cinza (o pigmento bloqueia a luz), e a translúcida precisa de menos (a luz atravessa e cura mais fundo). Trocar a cor sem recalibrar é o erro mais comum de quem compra a segunda garrafa: a cinza calibrou em 2,5 s, a preta precisa de 3,5 s — e a peça sai mole porque "a resina é a mesma". Não é a mesma: a cor muda a exposição. Cada cor é uma calibração nova — anote na etiqueta.

---

# Capítulo 8 — Segurança com resina: leitura obrigatória

## 8.1 Resina líquida não é filamento: o que muda

Filamento é plástico sólido e inerte. Resina líquida é um produto químico fotossensível, irritante para a pele e para os olhos, e sensibilizante — ou seja, a alergia se desenvolve com a exposição repetida. Muita gente imprime meses sem luvas "e nunca aconteceu nada", até o dia em que a mão incha, coça e não volta ao normal. A alergia a resina, uma vez desenvolvida, não some — e pode impedir você de imprimir para sempre.

As regras deste capítulo não são exagero. São o mínimo. Leia antes de abrir o primeiro frasco.

> **Atenção:** se você já teve reação alérgica a resina (vermelhidão, coceira, inchaço nas mãos), pare de imprimir sem luvas imediatamente e procure um médico. Não "acostume" a pele com resina — a exposição repetida piora a alergia, não cria resistência.

## 8.2 Luvas, óculos e ventilação: o kit mínimo

O kit mínimo de segurança, para toda impressão:

- **Luvas de nitrila descartáveis.** Sempre — para manusear o frasco, o tanque, a plataforma e a peça antes da cura. Luvas de látex não servem (a resina atravessa o látex mais rápido). Troque a luva se ela rasgar ou se resina entrar por dentro do punho.
- **Óculos de segurança.** Para a lavagem (o álcool espirra) e para tirar suportes (um suporte pode saltar no olho). Óculos de grau não bastam — use os de segurança por cima.
- **Ventilação.** Imprima em ambiente ventilado — janela aberta ou exaustor. A resina libera vapores (os famosos VOCs) que irritam olhos, nariz e garganta. Nunca imprima no quarto onde você dorme, e nunca deixe a impressora ligada num cômodo fechado com gente dentro por horas.
- **Avental ou roupa velha.** Resina na roupa não sai — e a roupa contaminada continua liberando resina na pele. Tenha uma camisa velha só para imprimir.

> **Dica:** deixe uma caixa de luvas de nitrila do lado da impressora, sempre. A luva que está longe é a luva que não é usada — e a impressão que começa "só rapidinho, sem luva" é a que mancha a mão.

## 8.3 Não toque na resina líquida: o que fazer se tocar

Se a resina líquida tocar a pele:

1. **Tire a luva (ou a roupa) contaminada** na hora.
2. **Lave com água e sabão** por vários minutos. Não use álcool isopropílico na pele — ele abre os poros e empurra a resina para dentro.
3. **Não esfregue com força** — a fricção irrita mais.
4. **Se houver vermelhidão, coceira ou inchaço**, procure um médico e leve o rótulo da resina (ou a ficha de segurança, a FISPQ, que o fabricante publica no site).

Se cair no olho: lave com água corrente por 15 minutos e procure um médico — não espere "ver se passa". Se engolir: não provoque vômito, beba água e procure um médico com o rótulo da resina.

## 8.4 A lavagem: álcool isopropílico e os cuidados com ele

A lavagem usa álcool isopropílico (IPA) — que é inflamável. As regras:

- **Nunca use IPA perto de chama ou faísca.** Nem isqueiro, nem fogão, nem solda na mesma bancada.
- **Guarde o IPA em frasco fechado, longe do calor.** O vapor de IPA também é inflamável.
- **Não jogue IPA sujo no ralo.** O IPA de lavagem está cheio de resina — ele é resíduo químico (seção 8.6).
- **A lavagem pode ser com água** (resinas laváveis em água) — nesse caso, a água de lavagem também é resíduo e não vai para o ralo.

O método de lavagem está no Capítulo 10, seção 10.3. O cuidado com o IPA é aqui — porque o acidente com IPA não é a peça que falha, é o incêndio.

## 8.5 A cura: luz UV e os olhos

A cura final usa luz UV de 405 nm — a mesma da impressora. A luz UV danifica os olhos e a pele:

- **Nunca olhe direto para a lâmpada UV** da estação de cura ou da impressora com a tampa aberta.
- **A tampa laranja da impressora bloqueia UV** — não imprima com a tampa aberta ou removida.
- **Use óculos com proteção UV** ao manusear a estação de cura aberta.
- **A cura ao sol funciona**, mas é descontrolada (o sol varia) e expõe você ao UV — prefira a estação de cura.

## 8.6 Descarte: resina não vai para o ralo nem para o lixo comum

Resina líquida não curada é resíduo químico. As regras:

- **Nunca jogue resina líquida no ralo, na pia ou no vaso.** Ela cura nos canos e contamina a água.
- **Nunca jogue resina líquida no lixo comum.** Ela vaza, contamina e cura no caminhão.
- **Cure antes de descartar.** Deixe o resto de resina, as luvas sujas, os papéis e os filtros ao sol (ou sob a lâmpada UV) até curar completamente — resina curada é plástico sólido e pode ir para o lixo comum (conforme as regras da sua cidade).
- **O IPA sujo:** deixe o frasco aberto ao sol até o álcool evaporar e a resina no fundo curar; depois descarte o sólido como lixo comum e o frasco como reciclável. Ou leve a um ponto de coleta de resíduos químicos, se a sua cidade tiver.
- **O FEP e a tela LCD usados:** vão para o lixo comum (são plástico e vidro), depois de limpos e curados os restos de resina.

> **Na prática:** tenha um "balde de cura" — um pote onde você joga tudo que tocou resina (luvas, papéis, filtros) e deixa ao sol por um dia. No dia seguinte, está tudo curado e pode ir para o lixo comum. É o hábito que separa quem imprime há anos de quem contamina a casa.

## 8.7 A bancada e a casa: manter a resina no lugar dela

- **Imprima numa bancada dedicada**, forrada com papel manteiga, papel alumínio ou uma bandeja — a resina pinga, e o pingo na mesa de madeira não sai.
- **Não coma, beba ou fume na bancada de impressão.** A resina na mão vai para a boca.
- **Lave as mãos depois de imprimir**, mesmo de luva — a luva pode ter um microfuro.
- **Mantenha longe de crianças e animais.** A resina tem cheiro doce para alguns animais e é tóxica se ingerida. A impressora ligada, com o tanque cheio, não é brinquedo.

## 8.8 A ficha de segurança (FISPQ): onde ler

Cada resina tem uma Ficha de Informações de Segurança de Produtos Químicos (FISPQ), publicada pelo fabricante no site dele. Ela lista os riscos, os primeiros socorros e o descarte correto daquela resina específica. Baixe a FISPQ da sua resina e guarde junto com o frasco — se um dia você precisar ir ao médico por causa da resina, é a FISPQ que o médico vai querer ver.

## 8.9 O que fazer numa emergência com resina

- **Resina nos olhos:** lave com água corrente por 15 minutos e procure um médico. Não espere passar.
- **Resina engolida:** não provoque vômito, beba água e procure um médico com o rótulo da resina.
- **Derramamento grande:** ventile o ambiente, coloque luvas e óculos, absorva com papel toalha, coloque o papel num saco e cure ao sol antes de descartar. Limpe o resto com álcool isopropílico e papel.
- **Incêndio com IPA:** não jogue água — use um extintor de CO2 ou de pó químico, ou abafe com um pano grosso. Se o fogo for grande, saia e chame os bombeiros.
- **Reação alérgica grave (falta de ar, inchaço no rosto):** procure um pronto-socorro imediatamente — é emergência médica, não "alergiazinha".

## 8.10 A saúde a longo prazo: o que os veteranos fazem

Quem imprime em resina há anos faz três coisas que o iniciante não faz: usa luvas sempre (sem exceção, nem "rapidinho"), ventila sempre (a impressora nunca fica num cômodo fechado com gente) e lava as mãos depois de imprimir (mesmo de luva). E faz uma quarta: vai ao médico se a pele reagir — sem vergonha e sem adiar. A alergia a resina é o acidente de trabalho mais comum da impressão 3D, e é evitável com os hábitos deste capítulo. Imprimir por anos, com saúde, vale mais que qualquer peça.

## 8.11 A ventilação na prática: como ventilar de verdade

Ventilar não é "abrir a janela um pouco" — é garantir que o ar do cômodo seja trocado. O mínimo: uma janela aberta e a porta aberta (para o ar circular), ou um exaustor ligado durante a impressão. O ideal: a impressora num cômodo ventilado, com exaustão para fora, e você fora do cômodo durante a impressão (a Mars 5 Ultra tem câmera e Wi-Fi — acompanhe de longe). Se os olhos arderem ou a garganta coçar durante a impressão, a ventilação é insuficiente — pare, ventile e só volte quando o ar estiver limpo.

## 8.12 As crianças e os animais: a resina não é brinquedo

A impressora ligada, com o tanque cheio, é atraente para crianças (a luz, o movimento) e para animais (o cheiro). Mantenha a impressora num lugar alto ou trancado, fora do alcance de crianças, e nunca deixe a impressora ligada sem supervisão num cômodo com animais soltos. Uma patinha no tanque é uma emergência veterinária — e uma mãozinha na resina é uma emergência médica. A tampa laranja protege da luz, não de quem abre a tampa.

## 8.13 A roupa de impressão: o uniforme que protege

Tenha uma roupa só para imprimir: uma camisa velha de manga longa, uma calça velha e um sapato fechado velho. A manga longa protege os braços dos respingos; o sapato fechado protege os pés de uma gota que cai no chão. A roupa de impressão fica na bancada — não vai para o sofá, não vai para a cama. Resina na roupa não sai na lavagem comum — e a roupa contaminada continua liberando resina na pele. O "uniforme" é o hábito mais simples deste capítulo e o mais ignorado.

## 8.14 O kit de primeiros socorros da bancada

Deixe na bancada, sempre: água corrente por perto (a pia), sabão, papel toalha, um frasco de soro fisiológico (para lavar os olhos) e o telefone do pronto-socorro anotado. Não é exagero — é o kit que você quer ter no dia em que precisar, e não o kit que você vai montar no dia em que precisar. E guarde a FISPQ da sua resina (Capítulo 8, seção 8.8) junto com o kit: se você precisar ir ao médico, é a FISPQ que ele vai querer ver.

## 8.15 A segurança e o cansaço: o acidente que acontece no fim do dia

A maioria dos acidentes com resina acontece no fim do dia, com cansaço: a luva que não foi trocada, o frasco que escorregou, a peça que foi tirada sem óculos. O cansaço corta os hábitos de segurança — e é por isso que o ritual importa (Capítulo 10, seção 10.9): os mesmos passos, na mesma ordem, todos os dias, sem pular nenhum. Quando estiver cansado, faça menos impressões — não faça as mesmas impressões com menos cuidado.

## 8.16 A segurança e a pressa: o hábito que não se pula

Os hábitos de segurança deste capítulo não se pulam "só dessa vez": a luva, os óculos, a ventilação e a limpeza são o preço de imprimir em resina — e o preço é baixo. Pular um hábito uma vez não faz mal; pular sempre faz. A alergia à resina (Capítulo 8, seção 8.5) não avisa: ela chega depois de meses de exposição repetida, sem um único acidente. O hábito é a proteção — e a proteção é o que permite imprimir por anos.

## 8.17 A segurança e o descarte: o lixo que não é lixo comum

O lixo da impressão em resina (papel com resina, luvas, suportes, peças falhadas) não é lixo comum enquanto tiver resina líquida — cure tudo antes de descartar (Capítulo 8, seção 8.6). O IPA sujo não vai no ralo nem no lixo: evapore ou leve a um ponto de coleta de resíduos químicos (a sua cidade tem um — procure no site da prefeitura). O descarte certo é o último hábito de segurança deste capítulo — e é o que separa o hobby responsável do hobby que contamina.

---

# Capítulo 9 — Fatiar, revisar e exportar: o Final Check

## 9.1 O botão Fatiar: o que acontece quando você clica

Ao clicar em **Fatiar** (no estágio Exportar), o Lychee calcula cada camada da peça: para cada altura (de 0,05 em 0,05 mm), ele gera a imagem que a tela LCD vai projetar — os pixels brancos são onde a resina cura, os pretos onde não cura. O processo usa a GPU (por isso o Lychee pede Vulkan) e leva de segundos (peças pequenas) a minutos (peças grandes ou com muitos detalhes).

Durante o fatiamento, o Lychee mostra o progresso e o número de camadas. Uma miniatura de 30 mm de altura, a 0,05 mm, tem 600 camadas; um busto de 150 mm tem 3.000. O tempo de fatiamento cresce com o número de camadas e com a complexidade da imagem — não com o tamanho do arquivo `.stl`.

> **Dica:** se o fatiamento travar ou demorar demais, o culpado geralmente é o modelo: um `.stl` com milhões de triângulos (um scan 3D sem simplificar, por exemplo) fatia devagar. Simplifique o modelo (o Lychee tem uma ferramenta de simplificação, ou use o Meshmixer) antes de fatiar — um modelo de 100 MB para uma miniatura de 28 mm é desperdício de memória e de tempo.

> **Nota:** em peças pequenas, o fatiamento é quase instantâneo — o Lychee não mostra uma barra de progresso longa: ele calcula as camadas e já abre a pré-visualização. A barra de progresso só aparece de fato em peças grandes ou muito detalhadas. O que confirma que o fatiamento aconteceu é a pré-visualização camada por camada e a estimativa de tempo atualizada no painel de exportação.

## 9.2 A pré-visualização camada por camada: a revisão que salva impressões

Depois de fatiar, a pré-visualização (Capítulo 2, seção 2.10) permite percorrer as camadas uma a uma com o controle deslizante. O que procurar, camada por camada:

- **As primeiras camadas (a base):** devem ser um retângulo sólido (a base dos suportes) grudado na plataforma. Se a base aparecer quebrada ou com falhas, a impressão vai descolar.
- **As camadas do meio:** procure ilhas (manchas isoladas) e camadas gigantes (uma camada que cobre a mesa inteira de uma vez — sinal de que a peça precisa de mais inclinação).
- **As últimas camadas:** o topo da peça deve terminar limpo, sem "fiapos" — um fiapo no topo é um detalhe que o fatiador não conseguiu resolver e que vai virar um fio de resina na peça.

O Lychee mostra também a **estimativa de tempo e de resina** depois do fatiamento: o tempo (em horas e minutos), o volume (em ml) e o custo (se você informou o preço da resina no perfil). Confira os três antes de exportar — uma estimativa de 8 horas para uma miniatura de 30 mm é sinal de que alguma coisa está errada (provavelmente a altura de camada em 0,02 mm sem você perceber).

## 9.3 O Final Check: a novidade da 8.0.8 — exclusiva do Plus

O **Final Check** é a novidade da versão 8.0.8: antes de exportar, o Lychee abre uma revisão final da cena — um checklist com os problemas que ele detectou: ilhas sem suporte, modelos fora da área, suportes que atravessam a peça, drenos fechados em peças ocas e parâmetros fora do usual (exposição muito baixa, por exemplo).

> **Atenção — o Final Check é exclusivo do Plus na 8.0.8.** No Lychee Lite, clicar em "Final Check" abre a tela de assinatura do Plus, não o checklist. Este guia cobre só o Lite, então o Final Check não aparece nas capturas — e a revisão final no Lite é a pré-visualização camada por camada (seção 9.2) mais o detector de ilhas (Capítulo 4). Se você assinar o Plus, o Final Check funciona como descrito abaixo.

O Final Check não impede a exportação — ele avisa. Cada item tem três estados: **ok** (verde), **atenção** (amarelo, revise antes de exportar) e **erro** (vermelho, quase certeza de falha). A regra deste guia: **nunca exporte com um item vermelho sem entender o que ele significa**. O amarelo pode ser ignorado com motivo (uma ilha minúscula que você decidiu deixar, por exemplo); o vermelho, não.

> **Na prática:** o Final Check formaliza o que os Capítulos 2 e 4 já ensinam — revisar antes de exportar. Se você já percorreu a pré-visualização e rodou o detector de ilhas, o Final Check vai estar verde. Se ele estiver vermelho, volte dois passos: quase sempre é uma ilha esquecida ou um dreno fechado.

![O botão Final Check no Lite: clicar nele abre a tela de assinatura do Plus](imagens/cap-06-03.png)

## 9.4 Exportar: o arquivo da impressora

No estágio Exportar, o Lychee mostra o formato do arquivo (`.ctb` para a Mars 5 Ultra), o tamanho estimado e o local de salvamento. Ao clicar em **Exportar**, o Lychee gera o arquivo e, no Lite, mostra um anúncio antes de liberar o download — é o preço da versão gratuita. O anúncio dura alguns segundos e não pode ser pulado no Lite (no Plus, não há anúncio).

O arquivo exportado vai para o pendrive (formatado em FAT32, que é o que as impressoras leem) ou por Wi-Fi, nas impressoras que suportam transferência sem fio (a Mars 5 Ultra tem Wi-Fi). O nome do arquivo deve ser curto e sem caracteres especiais — algumas impressoras não leem nomes longos ou com acento no visor.

> **Dica:** exporte sempre para uma pasta de projetos, com o nome da peça e a data ("guerreiro-28mm_2026-12-29.ctb"), e copie para o pendrive depois. Se o pendrive corromper (e ele vai, um dia), o arquivo original continua no computador.

## 9.5 Os formatos de arquivo: .ctb, .goo, .lys e os outros

- **`.ctb`:** o formato que a Mars 5 Ultra lê (e a maioria das Elegoo e Anycubic). É o arquivo de impressão — as imagens das camadas e os tempos.
- **`.goo`:** o formato mais novo da Elegoo, também lido pela Mars 5 Ultra. Na dúvida, use `.ctb` — é o mais compatível.
- **`.lys`:** o projeto do Lychee (a cena, os suportes, os parâmetros). Não é arquivo de impressão — a impressora não lê `.lys`. Guarde-o para reimprimir depois.
- **`.stl`, `.obj`, `.3mf`:** os formatos de modelo, de entrada. O Lychee importa, mas não exporta impressão neles.

Se a sua impressora não ler o arquivo exportado, o problema é quase sempre o formato: confira no perfil da impressora qual formato ela lê e exporte nesse formato. O Lychee escolhe o formato pelo perfil — se o perfil estiver certo, o formato sai certo.

## 9.6 Exportar vários modelos de uma vez

A 8.0.7 trouxe a exportação de vários modelos em um clique, mantida na 8.0.8: se a cena tem vários modelos, o Lychee pode exportar cada um em um arquivo separado, sem precisar fatiar um por um. É útil quando você vai imprimir as peças em dias diferentes, ou quando uma peça precisa de uma exposição diferente das outras (cada arquivo leva os seus próprios parâmetros).

Para exportar tudo junto num único arquivo (o mais comum), basta exportar normalmente — a cena inteira vira um único `.ctb` com todas as peças na mesma impressão.

## 9.7 O que fazer quando a exportação falha

- **"Arquivo muito grande":** o `.ctb` de uma peça muito alta ou muito detalhada pode passar do limite do pendrive (ou da memória da impressora). Reduza a altura de camada para 0,05 mm (se estiver em 0,02) ou divida a peça em partes.
- **"Falha no fatiamento":** a 8.0.5 trouxe mensagens de erro com código de referência quando o fatiamento falha — anote o código e procure no suporte da Lychee. Na maioria das vezes, o culpado é o modelo (um `.stl` com buracos ou normais invertidas). Repare o modelo e fatie de novo.
- **"Sem espaço no pendrive":** o `.ctb` de uma impressão grande tem centenas de megabytes. Use um pendrive com espaço e formatado em FAT32.
- **A impressora não encontra o arquivo:** o nome tem acento ou é muito longo, ou o pendrive está em NTFS/exFAT em vez de FAT32. Renomeie e reformate.

## 9.8 O checklist de exportação: antes de tirar o pendrive

1. O Final Check está verde (ou os amarelos têm motivo).
2. A pré-visualização foi percorrida do começo ao fim.
3. O tempo estimado faz sentido (uma miniatura de 30 mm, 1 a 3 horas).
4. O volume de resina cabe no tanque (o tanque da Mars 5 Ultra leva cerca de 200 ml — uma impressão de 150 ml precisa do tanque quase cheio).
5. O nome do arquivo é curto e sem acento.
6. O `.lys` do projeto foi salvo.

Só depois disso, copie para o pendrive e leve para a impressora. O Capítulo 10 continua a partir daqui.

## 9.9 Revisar a estimativa: tempo, resina e custo

Depois de fatiar, o Lychee mostra a estimativa: o tempo (horas e minutos), o volume de resina (ml) e o custo (se o preço da resina estiver no perfil). Use a estimativa para decidir:

- **O tempo:** cabe na sua agenda? Uma impressão de 6 horas que começa às 22h termina às 4h da manhã — e a peça fica na impressora até você acordar (o que não prejudica nada, mas a resina no tanque fica exposta ao ar a noite inteira).
- **O volume:** cabe no tanque? O tanque da Mars 5 Ultra leva cerca de 200 ml. Uma impressão de 180 ml precisa do tanque quase cheio — complete antes de começar.
- **O custo:** vale a pena? Uma peça de 100 ml custa R$ 15 de resina. Se for um teste, imprima menor primeiro.

> **Dica:** anote o tempo real de cada impressão e compare com o estimado. A diferença é constante para a sua impressora (geralmente 10 a 20% a mais, por causa dos movimentos reais) — e depois de cinco impressões você corrige a estimativa de cabeça.

## 9.10 Fatiar de novo: quando refazer o fatiamento

O fatiamento precisa ser refeito quando você muda qualquer coisa que afeta as camadas: a orientação, os suportes, a escavação, os drenos, a altura de camada ou a exposição. Não precisa refazer quando você muda só o nome do arquivo ou a pasta de exportação. O Lychee avisa quando a cena mudou depois do fatiamento — o botão de exportar fica desabilitado até fatiar de novo. É proposital: exportar um arquivo fatiado de uma cena que mudou é exportar a peça errada.

## 9.11 O arquivo fatiado e a impressora: o que a impressora faz com o .ctb

O arquivo `.ctb` guarda, para cada camada, a imagem que a tela vai projetar e o tempo de exposição. A impressora lê o arquivo camada por camada: mostra a imagem na tela, espera o tempo de exposição, sobe a plataforma (ou inclina o tanque), desce e mostra a próxima imagem. A impressora não sabe o que é a peça — ela só executa as imagens. Por isso, um arquivo fatiado com a exposição errada imprime errado do começo ao fim, sem que a impressora perceba: a revisão é sua, no Lychee, antes de exportar.

## 9.12 O que o Final Check não verifica

O Final Check verifica a cena — ilhas, drenos, modelos fora da área, parâmetros fora do usual. Ele **não** verifica: o estado do FEP, o nivelamento da plataforma, a temperatura da sala, a idade da resina nem o nível do tanque. Ou seja: o Final Check verde não garante a impressão — garante que a cena está certa. A impressora, a resina e o ambiente são a sua responsabilidade, no Capítulo 10. O Final Check é o último passo do Lychee, não o último passo da impressão.

## 9.13 Exportar para o pendrive: o ritual do arquivo

O ritual da exportação: exporte para a pasta de projetos (com o nome e a data), confira o tamanho do arquivo, copie para o pendrive (formatado em FAT32), ejete o pendrive com segurança (não tire direto — o arquivo pode copiar pela metade) e leve para a impressora. Na impressora, confira se o arquivo aparece na lista antes de começar — se não aparecer, o problema é o nome, o formato ou o pendrive (Capítulo 11, seção 11.17). O ritual leva 1 minuto e evita a falha mais boba: a impressão que não começa porque o arquivo não está lá.

## 9.14 O Final Check e o hábito: a revisão que vira reflexo

Depois de um mês usando o Final Check, a revisão vira reflexo: você olha a cena e já sabe onde está a ilha, onde falta o dreno, onde o suporte está errado — antes mesmo do Lychee avisar. É o objetivo do guia: o Final Check é o treinador, não a muleta. Use-o sempre, mas aprenda a ver o que ele vê — e, um dia, você vai exportar com o Final Check verde sem precisar ler os itens, porque já conferiu tudo antes dele.

## 9.15 O arquivo exportado e o backup: o .ctb também se guarda

O arquivo `.ctb` exportado também merece backup: guarde-o na pasta do projeto, junto com o `.lys`. Se o pendrive corromper (e ele vai, um dia), o `.ctb` original continua no computador — e você copia de novo em 1 minuto, sem refatiar. O `.lys` é o projeto; o `.ctb` é o produto. Guarde os dois, na mesma pasta, com o mesmo nome base e a data.

## 9.16 A exportação e a pressa: o anúncio do Lite

No Lite, a exportação mostra um anúncio antes de liberar o arquivo — alguns segundos de espera. Não tente "pular" o anúncio com truques (fechar a janela, clicar fora): o anúncio faz parte do acordo do Lite gratuito — é ele que paga o programa que você usa de graça. Se o anúncio incomodar, o Plus (€ 9,99/mês) tira os anúncios — e é uma decisão sua, não uma necessidade do guia. Tudo neste guia funciona no Lite, anúncio incluído.

## 9.17 O fatiamento e a paciência: esperar o progresso

O fatiamento de uma peça grande pode levar minutos — e a barra de progresso pode parecer parada. Não cancele e não clique de novo: o fatiamento está trabalhando (a GPU está gerando as imagens das camadas). Cancelar no meio e fatiar de novo só recomeça do zero. Se o fatiamento passar de 10 minutos numa peça normal, aí sim cancele e confira o modelo (provavelmente um `.stl` com triângulos demais — simplifique, Apêndice A). A paciência no fatiamento é o mesmo hábito da paciência na impressão: o programa trabalha, você espera.

## 9.18 O arquivo e a impressora: o nome que a impressora lê

O nome do arquivo exportado precisa ser curto, sem acentos e sem espaços: `miniatura-dragao.ctb`, não `Miniatura Dragão — versão final (2).ctb`. A impressora lê o nome do arquivo na tela — e nomes longos ou com acentos podem não aparecer, ou aparecer cortados. O nome completo (com a data, a resina e a exposição) vai no `.lys` e na anotação (Capítulo 2, seção 2.14) — no `.ctb`, vai só o essencial. É o mesmo princípio do Capítulo 9, seção 9.10: o arquivo é para a impressora ler, não para você lembrar.

---

# Capítulo 10 — Imprimir, lavar e curar: fora do programa

## 10.1 Preparar a impressora: nivelamento, FEP e tanque

Antes de imprimir:

1. **Nivelamento:** a Mars 5 Ultra tem nivelamento automático — rode-o quando trocar o FEP, quando trocar a plataforma ou quando a primeira camada começar a falhar. O nivelamento manual (nas impressoras que têm) é feito com uma folha de papel entre a plataforma e a tela.
2. **O FEP:** o filme transparente no fundo do tanque. Confira se está limpo, sem riscos e sem resina curada grudada. Um FEP riscado marca a peça; um FEP com resina curada grudada fura na próxima impressão. Troque o FEP quando ele ficar opaco ou esticado (a "folga" do FEP é o que permite o descolamento — um FEP esticado demais não descola).
3. **O tanque:** coloque a resina (agite o frasco antes), até a marca de nível — nunca acima. Mexa a resina no tanque com a espátula de plástico para misturar o pigmento.
4. **A tampa:** feche a tampa laranja antes de imprimir — ela bloqueia o UV do ambiente e protege os seus olhos.

> **Atenção:** nunca toque na tela LCD com a espátula de metal. Um risco na tela é uma falha permanente em todas as impressões — e a tela é a peça mais cara da impressora.

## 10.2 Durante a impressão: o que observar

Nas primeiras camadas, observe pelo visor (ou pela câmera, na Mars 5 Ultra) se a base está grudando na plataforma. Os sinais de problema nas primeiras 10 camadas:

- **A base não aparece na plataforma (a plataforma sobe limpa):** a exposição da base está baixa, o nivelamento está errado ou a plataforma está suja de resina curada. Pare, limpe e ajuste.
- **Um barulho de "sucção" muito alto a cada camada:** normal em camadas grandes; anormal se for acompanhado de vibração — pode ser o FEP esticado ou a peça descolando.
- **A impressão para no meio com erro:** anote a camada e o erro no visor. A maioria dos erros de meio de impressão é falta de resina no tanque ou FEP danificado.

Depois das primeiras camadas, não há muito o que fazer — a impressão é automática. Não abra a tampa no meio (a luz do ambiente cura a resina no tanque) e não pause sem motivo (a pausa cria uma linha visível na peça).

## 10.3 A lavagem: tirar a resina líquida da peça

Depois de imprimir, a peça sai coberta de resina líquida. A lavagem tira essa resina:

1. **Tire a peça da plataforma** com a espátula, com luvas, sobre a bandeja.
2. **Lave na estação de lavagem** (ou num pote com álcool isopropílico) por 2 a 4 minutos, agitando. Para peças ocas, deixe o álcool entrar pelos drenos — balance a peça para o álcool circular lá dentro.
3. **Troque o álcool** se ele estiver muito sujo (amarelado e grosso) — álcool sujo deixa a peça pegajosa.
4. **Seque a peça** com ar comprimido ou deixando escorrer por alguns minutos. Não cure a peça molhada — o álcool residual cria manchas brancas.

Para resinas laváveis em água, o processo é o mesmo, com água em vez de IPA — e a água de lavagem é resíduo (Capítulo 8, seção 8.6).

> **Dica:** lave em dois estágios — um banho "sujo" (o álcool já usado) para tirar o grosso, e um banho "limpo" (álcool novo) para o acabamento. O álcool limpo dura muito mais assim, e a peça sai sem manchas.

## 10.4 A cura: a peça só está pronta depois da luz UV

A peça lavada ainda está "verde" — parcialmente curada, mole e tóxica ao toque. A cura final (2 a 5 minutos sob luz UV de 405 nm, girando a peça para curar todos os lados) endurece a resina por completo:

- **Pouca cura:** a peça fica mole, pegajosa e fraca — e continua tóxica ao toque.
- **Muita cura:** a peça fica quebradiça e amarela (principalmente as transparentes e as brancas).
- **Cura certa:** a peça fica dura, seca ao toque e com a cor certa.

Para peças ocas, a cura precisa alcançar o interior — gire a peça e, se a estação permitir, cure com os drenos virados para a luz. O interior mal curado é o que racha a peça depois (Capítulo 5).

> **Regra de ouro:** a impressão só termina depois da cura. Uma peça "impressa" que não foi curada não é uma peça — é um pedaço de resina tóxica com formato de peça. Nunca entregue, venda ou dê de presente uma peça sem curar.

## 10.5 Pós-processamento: lixar, tapar e pintar

Depois de curada:

1. **Tire os suportes** (se ainda não tirou — o ideal é tirar antes da cura, Capítulo 4, seção 4.11; se sobrou algum, tire agora com alicate).
2. **Lixe as marcas** com lixa d'água 400 a 800, molhando a peça — a lixa a seco espalha pó de resina, que irrita os pulmões. Use máscara.
3. **Tape os drenos** (Capítulo 5, seção 5.6).
4. **Lave de novo** rapidamente, para tirar o pó da lixa, e seque.
5. **Pinte:** primer primeiro (a tinta não gruda direto na resina lisa), depois a tinta acrílica. A resina curada aceita tinta acrílica comum — é o mesmo processo de pintar uma miniatura de plástico.

## 10.6 O ciclo completo, com tempos

Para uma miniatura de 30 mm (Mars 5 Ultra, Standard cinza, 0,05 mm):

| Etapa | Tempo |
|---|---|
| Preparar no Lychee (orientar, suportes, fatiar) | 10 a 20 min |
| Impressão | 1,5 a 2,5 h |
| Lavagem | 5 min |
| Secagem | 5 a 10 min |
| Remoção de suportes | 5 a 10 min |
| Cura | 3 a 5 min |
| Lixa e acabamento | 10 a 20 min |
| **Total** | **2 a 3,5 h** |

A impressão é a etapa mais longa — e a única automática. O trabalho manual é de 30 a 45 minutos por peça. É por isso que imprimir dez miniaturas juntas vale a pena: o tempo de impressão é quase o mesmo, e o trabalho manual por peça cai para minutos.

## 10.7 O que fazer com a peça que falhou

Uma peça falhada não é lixo — é informação. Antes de jogar fora:

1. **Fotografe a falha** (a peça, o tanque, a plataforma) — a foto ajuda a diagnosticar no Capítulo 11.
2. **Anote o que foi usado** (resina, exposição, temperatura, camada) — sem a anotação, a falha se repete.
3. **Limpe o tanque** (filtre a resina, tire os flocos) antes da próxima impressão — os flocos da falha furam o FEP.
4. **Cure a peça falhada antes de descartar** (Capítulo 8, seção 8.6) — resina líquida na peça falhada é resíduo químico.

E não desanime: todo mundo que imprime em resina já perdeu uma impressão — e quem diz que nunca perdeu, perdeu e não contou. A diferença entre o iniciante e o experiente não é não falhar; é diagnosticar a falha em 5 minutos em vez de 5 impressões.

## 10.8 Imprimir à noite: deixar a impressora trabalhando sozinha

A impressão em resina é automática depois que começa — e imprimir à noite é o jeito de acordar com a peça pronta. Os cuidados:

- **Confira o nível de resina** antes de dormir: o tanque precisa ter o volume estimado mais 20%.
- **Confira o FEP e a plataforma** antes de começar: uma falha às 3h da manhã só é descoberta às 7h.
- **Ventilação:** a impressora ligada a noite inteira num quarto fechado acumula vapor de resina — deixe a janela aberta ou o exaustor ligado, e não durma no mesmo cômodo.
- **Não deixe a impressora sem tampa:** a tampa laranja bloqueia o UV e protege os olhos de quem passar por perto.

## 10.9 A primeira impressão do dia: o ritual

Antes da primeira impressão do dia: mexa a resina no tanque com a espátula de plástico (o pigmento decanta durante a noite), confira o nível (complete se precisar), confira o FEP (limpo, sem flocos) e rode o nivelamento automático se trocou alguma coisa desde ontem. São 2 minutos que evitam a falha mais boba do dia — a primeira camada com a resina decantada, que sai com a cor e a exposição erradas.

## 10.10 Guardar a impressora: quando ficar parada

Se a impressora ficar parada por mais de uma semana: filtre a resina de volta para o frasco (não deixe no tanque), limpe o tanque e o FEP com álcool, cubra a impressora com a tampa e guarde num lugar fresco e escuro. Resina parada no tanque por semanas absorve umidade, oxida e pode curar parcialmente com a luz ambiente — e a primeira impressão depois da pausa falha sem motivo aparente. O ritual de volta é o mesmo da seção 10.9, mais um teste rápido (o cubo) antes da peça grande.

## 10.11 A bancada depois da impressão: limpar sempre

Depois de cada impressão, limpe a bancada: o papel da bandeja vai para o balde de cura (Capítulo 8, seção 8.6), a espátula é limpa com álcool, as luvas vão para o lixo (depois de curadas ao sol) e a resina que pingou é limpa com papel e álcool. Uma bancada limpa é uma bancada segura — e é a bancada que você vai usar amanhã sem medo de tocar numa gota de resina de ontem. A limpeza leva 5 minutos; a contaminação acumulada leva uma alergia.

## 10.12 O descarte da peça que deu errado: curar antes de jogar

A peça falhada, os suportes removidos e os flocos do tanque são resina parcialmente curada — cure tudo ao sol (ou sob a lâmpada UV) antes de descartar. O "balde de cura" (Capítulo 8, seção 8.6) é o lugar: tudo que tocou resina vai para lá, cura por um dia e vai para o lixo comum. É o hábito que mantém a sua casa e o seu lixo sem resina líquida — e é o hábito que os veteranos recomendam primeiro para quem está começando.

## 10.13 A lavagem e o cheiro: quando o álcool avisa

O álcool isopropílico de lavagem tem cheiro — e o cheiro muda quando ele está sujo: fica mais forte, mais "plástico", menos "álcool". É o aviso de que o banho sujo precisa ser trocado (ou evaporado, Capítulo 8, seção 8.6). Não espere o álcool ficar grosso e amarelado para trocar: quando o cheiro mudar, troque o banho sujo e passe o banho limpo para sujo, com álcool novo no limpo. É o rodízio que mantém a lavagem funcionando sem gastar álcool à toa.

## 10.14 A cura e o sol: o plano B que funciona (com cuidado)

Sem estação de cura, o sol funciona: deixe a peça ao sol direto por 10 a 20 minutos, girando de vez em quando. O sol tem UV de sobra — e é de graça. Os cuidados: o sol varia (nublado cura menos, meio-dia cura mais), a peça pode aquecer e deformar se ficar muito tempo, e você se expõe ao UV junto (não fique olhando para a peça ao sol). A estação de cura é o plano A por ser controlada; o sol é o plano B que salva o dia em que a estação quebra.

## 10.15 A peça pronta e a foto: registrar o resultado

Fotografe cada peça pronta, com a anotação do projeto (Capítulo 13, seção 13.13): a foto mostra o resultado, a anotação mostra os valores. Daqui a meses, a foto e a anotação juntas dizem exatamente como repetir aquela peça — ou o que mudar para melhorar. E as fotos são o seu portfólio: para mostrar o trabalho, para pedir ajuda (Capítulo 11, seção 11.21) e para lembrar o quanto você evoluiu desde o cubo de calibração.

## 10.16 A peça e o uso: testar antes de entregar

Antes de entregar (ou usar) uma peça impressa, teste-a: encaixe, rosqueie, carregue, deixe 1 dia em uso. A peça que parece perfeita pode rachar no primeiro uso (cura interna incompleta, Capítulo 5, seção 5.14) ou deformar com o calor (a Standard amolece acima de 60 °C). O teste de 1 dia é o que separa a peça pronta da peça que volta para a bancada — e é o que o comprador (ou o usuário) nunca vai precisar fazer, porque você já fez.

## 10.17 A peça e o tempo: a cura que continua

A cura não termina quando a peça sai da estação: a resina continua curando devagar por 24 a 48 horas, à luz ambiente. É por isso que a peça que sai da estação "meio mole" endurece no dia seguinte — e é por isso que você não deve usar a peça (nem lixar com força) logo depois da cura. Deixe a peça descansar 1 dia antes do uso final, num lugar com luz indireta. A cura é um processo, não um instante — e a paciência de 1 dia é o último passo do Capítulo 10.

---

# Capítulo 11 — 20 problemas comuns, com causa e solução

## 11.1 A peça descolou da plataforma no meio da impressão

**Você vê:** a plataforma sobe limpa, ou com só a base grudada, e no fundo do tanque há uma "panqueca" de resina curada.

**Causa provável:** exposição da base baixa, nivelamento errado, plataforma suja ou temperatura baixa.

**Faça:** limpe a plataforma com álcool e lixe levemente (para dar aderência); suba a exposição da base em 5 segundos; confira o nivelamento; aqueça a sala para 25 °C. Se o problema persistir, aumente o número de camadas da base para 4.

## 11.2 A peça grudou no FEP e não na plataforma

**Você vê:** a cada camada, a peça (ou parte dela) fica grudada no filme do tanque, e a plataforma sobe vazia.

**Causa provável:** FEP esticado ou danificado, exposição da base baixa, ou a primeira camada com área muito grande (sucção).

**Faça:** troque o FEP se ele estiver opaco ou com a "folga" sumida; suba a exposição da base; incline mais a peça para reduzir a área da primeira camada. Nunca force a peça grudada com a espátula de metal — você risca o FEP e a tela.

## 11.3 Suportes romperam no meio da impressão

**Você vê:** a peça está na plataforma, mas uma parte dela (um braço, uma espada) não está lá — ou está deformada, caída para o lado.

**Causa provável:** pontas de suporte finas demais no ponto de carga, ou densidade baixa, ou exposição normal baixa (os suportes não curaram por inteiro).

**Faça:** engrosse as pontas dos suportes que seguram a parte que caiu (0,6 a 0,8 mm); adicione mais suportes manuais na região; suba a exposição normal em 0,2 s. Se o suporte rompeu no tronco (e não na ponta), use o preset pesado.

## 11.4 Ilhas: pedaços de resina curada flutuando no tanque

**Você vê:** depois da impressão, há flocos de resina curada no tanque, e a peça tem buracos onde os flocos deveriam estar.

**Causa provável:** ilhas sem suporte — partes da peça que começam no ar.

**Faça:** rode o detector de ilhas antes de fatiar (sempre); adicione suportes manuais em cada ilha; filtre a resina do tanque antes da próxima impressão (os flocos furam o FEP). Nunca imprima com flocos no tanque.

## 11.5 A peça saiu com as camadas separadas (delaminação)

**Você vê:** a peça se abre em camadas, como um folhado, ou quebra limpo numa camada específica.

**Causa provável:** subexposição (as camadas não grudaram umas nas outras), resina fria ou contaminação entre camadas (álcool ou água no tanque).

**Faça:** suba a exposição normal em 0,2 a 0,3 s; aqueça a resina para 25 °C; confira se não há IPA ou água no tanque. Se a delaminação for sempre na mesma altura, suspeite de uma pausa na impressão (a pausa cria uma linha fraca).

## 11.6 Detalhes finos sumiram

**Você vê:** os dedos da miniatura, as letras, as texturas finas não apareceram — a peça está "lisa" onde deveria ter detalhe.

**Causa provável:** subexposição, ou anti-aliasing forte demais, ou modelo com detalhes menores que o pixel (18 µm na Mars 5 Ultra).

**Faça:** suba a exposição em 0,2 s e teste com a matriz de calibração; desligue o anti-aliasing e compare; confira se o detalhe existe no modelo (dê zoom no `.stl` — se o detalhe não está no arquivo, a impressora não vai inventá-lo).

## 11.7 Detalhes derretidos, furos fechados

**Você vê:** os furos saíram menores que o modelo, as letras viraram uma mancha, as bordas estão arredondadas.

**Causa provável:** superexposição — a luz vazou para os lados e curou resina além do desenho.

**Faça:** desça a exposição em 0,2 s e teste com a matriz; confira se a cor da resina mudou (resina mais clara precisa de menos exposição); desligue o anti-aliasing se ele estiver borrando as bordas.

## 11.8 A peça rachou dias depois de pronta

**Você vê:** a peça estava perfeita e, uma semana depois, apareceu uma rachadura — geralmente perto de uma parede fina ou de um dreno.

**Causa provável:** resina líquida presa dentro da peça oca (sem dreno ou com dreno entupido), que expandiu na cura tardia; ou cura insuficiente no interior.

**Faça:** não há conserto para a peça rachada — descarte. Para as próximas: dois drenos de 3 a 5 mm, deixe escorrer antes de curar, cure o interior girando a peça. Se a peça for maciça e rachou, a causa é a cura excessiva (a resina ficou quebradiça) — reduza o tempo de cura.

## 11.9 A peça saiu pegajosa depois de curada

**Você vê:** a peça está curada, mas a superfície continua grudenta ao toque.

**Causa provável:** lavagem insuficiente (resina líquida na superfície), cura insuficiente, ou álcool sujo na lavagem.

**Faça:** lave de novo com álcool limpo, seque bem e cure mais 2 minutos. Se continuar pegajosa, a resina pode estar vencida ou contaminada — troque a garrafa. Nunca pinte por cima de peça pegajosa — a tinta não gruda.

## 11.10 Linhas horizontais na peça (layer lines)

**Você vê:** linhas horizontais regulares na superfície, como os anéis de uma árvore.

**Causa provável:** variação de temperatura durante a impressão, pausa na impressão, ou o FEP "pulando" (a sucção varia a cada camada).

**Faça:** mantenha a temperatura estável (sem abrir a janela no meio da impressão); não pause; se as linhas forem regulares e espaçadas, suspeite do eixo Z (limpe e lubrifique a rosca, conforme o manual da impressora). Linhas suaves somem com primer e tinta — nem toda linha é um defeito que precisa de conserto.

## 11.11 A base (raft) não sai da plataforma

**Você vê:** a peça imprimiu, mas a base está grudada na plataforma com tanta força que a espátula não tira.

**Causa provável:** exposição da base alta demais.

**Faça:** desça a exposição da base em 5 segundos; use a espátula de plástico com calma, pelas bordas; para a próxima impressão, reduza o número de camadas da base para 2. Nunca bata na plataforma — você desnivela a impressora.

## 11.12 A impressão parou no meio com erro no visor

**Você vê:** a impressora parou e mostra um erro (falta de resina, erro de arquivo, erro de motor).

**Causa provável:** resina abaixo do nível mínimo, arquivo corrompido no pendrive, ou problema mecânico.

**Faça:** anote o erro e a camada; confira o nível de resina; copie o arquivo de novo para o pendrive (formatado em FAT32); se o erro se repetir na mesma camada, refatie o modelo (o arquivo pode estar corrompido). Não tente "continuar" uma impressão parada no meio — a linha da pausa fica visível e fraca.

## 11.13 O FEP furou ou rasgou

**Você vê:** resina vazando para a tela LCD, ou um rasgo visível no filme.

**Causa provável:** floco de resina curada no tanque, espátula de metal, ou FEP velho e esticado.

**Faça:** pare imediatamente, limpe a resina da tela com álcool e papel macio (sem esfregar), troque o FEP. Para evitar: filtre a resina sempre que houver flocos, nunca use espátula de metal no tanque, troque o FEP a cada 20 a 30 impressões (ou quando ficar opaco).

## 11.14 A peça saiu torta ou deformada

**Você vê:** a peça está inclinada, torcida ou com uma parte "puxada" para um lado.

**Causa provável:** poucos suportes de um lado (a sucção puxou a peça), ou a peça descolou parcialmente da base durante a impressão.

**Faça:** adicione suportes do lado que deformou (a sucção puxa para o lado com menos suporte); confira se a base está inteira na plataforma; incline a peça de outro jeito, para distribuir a sucção. Deformação em peça oca pode ser parede fina demais — suba para 3 mm.

## 11.15 Bolhas na peça

**Você vê:** bolhinhas presas na superfície ou dentro da peça, que aparecem como crateras depois da cura.

**Causa provável:** ar preso na resina (frasco agitado e usado na hora), ou retração rápida demais (a descida da plataforma empurra ar para dentro da camada).

**Faça:** depois de agitar o frasco, espere 5 minutos antes de despejar; deixe a resina no tanque descansar 10 minutos antes de imprimir; suba o tempo de descanso após a retração para 1 segundo. Bolhas em peças ocas são resina presa — confira os drenos.

## 11.16 A tela LCD mostra manchas ou linhas

**Você vê:** na pré-visualização da impressora (ou na peça), há manchas, linhas ou áreas que não curam.

**Causa provável:** resina curada grudada na tela, tela danificada, ou o protetor de tela (o vidro temperado da Mars 5 Ultra) sujo.

**Faça:** limpe o protetor de tela com álcool e papel macio; se a mancha for na tela (embaixo do protetor), limpe com cuidado; se a linha persistir com a tela limpa, a tela está danificada e precisa ser trocada. Nunca imprima com resina na tela — ela cura com o UV da próxima camada e gruda para sempre.

## 11.17 O arquivo .ctb não aparece na impressora

**Você vê:** o pendrive está na impressora, mas o arquivo não aparece na lista.

**Causa provável:** nome de arquivo longo ou com acento, pendrive em NTFS/exFAT, ou formato errado (`.lys` em vez de `.ctb`).

**Faça:** renomeie para um nome curto, sem acento nem espaço ("guerreiro.ctb"); formate o pendrive em FAT32; confira se o arquivo exportado é `.ctb` (ou `.goo`) e não `.lys`.

## 11.18 A impressão demora muito mais que o estimado

**Você vê:** o Lychee estimou 2 horas e a impressora está em 4 horas, ainda na metade.

**Causa provável:** a estimativa do Lychee não conta os tempos de movimento e descanso da sua impressora (cada impressora tem os seus), ou a altura de camada está menor que a do perfil estimado.

**Faça:** anote o tempo real e compare com o estimado nas próximas impressões — a diferença é constante para a sua impressora, e você aprende a corrigir de cabeça. Se a diferença for muito grande (o dobro), confira a altura de camada e os tempos de descanso.

## 11.19 A resina acabou no meio da impressão

**Você vê:** a impressão parou (ou a peça saiu incompleta) porque o tanque secou.

**Causa provável:** o volume estimado era maior que a resina no tanque.

**Faça:** antes de imprimir, confira o volume estimado na barra de status e o nível do tanque — o tanque precisa ter pelo menos o volume estimado mais uma margem de 20%. Para impressões longas, complete o tanque no meio (pausando, com cuidado) ou divida a impressão. Nunca deixe o tanque secar no meio — a camada sem resina não cura e a impressão falha.

## 11.20 A peça ficou amarelada depois de curada

**Você vê:** a peça branca ou transparente saiu amarelada depois da cura.

**Causa provável:** cura excessiva (tempo demais sob UV), ou resina branca/transparente que amarela naturalmente com UV.

**Faça:** reduza o tempo de cura para o mínimo que endurece a peça (2 a 3 minutos); cure longe do sol direto; para peças brancas que vão ficar expostas, use verniz com proteção UV depois de pintar. O amarelado da cura excessiva não sai — previna, não conserte.

## 11.21 Depois das 20 fichas: quando nenhuma ficha resolve

Se nenhuma das 20 fichas resolver o seu problema, o diagnóstico muda de nível: anote tudo (resina, exposição, temperatura, camada da falha, fotos da peça e do tanque) e procure ajuda com os dados na mão — na central de ajuda da Lychee (support.mango3d.io), no grupo oficial do Lychee Slicer ou abrindo uma issue no repositório deste guia (github.com/ils15/tutoriais-impressao-3d/issues) com as fotos e os valores. Um problema descrito com dados se resolve em horas; um problema descrito como "não imprime" não se resolve nunca. E lembre: a falha que você documentar hoje é a ficha 21 da próxima versão deste guia.

## 11.22 O diagnóstico em 5 minutos: o fluxo de emergência

Quando uma impressão falhar e você não souber por onde começar, siga o fluxo: 1) Olhe a plataforma — a base grudou? Se não, é exposição da base, nivelamento ou plataforma suja (fichas 11.1 e 11.2). 2) Olhe a peça — falta uma parte? É suporte ou ilha (fichas 11.3 e 11.4). 3) Olhe a superfície — detalhes sumiram ou derreteram? É exposição (fichas 11.6 e 11.7). 4) Olhe o tanque — há flocos? É ilha (ficha 11.4). 5) Olhe a temperatura — está frio? É a resina (Capítulo 7). Cinco minutos, cinco olhares — e o culpado aparece em 9 de cada 10 falhas.

## 11.23 A falha que não está neste capítulo: o que fazer

Se a sua falha não está em nenhuma das 20 fichas deste capítulo, faça o seguinte: fotografe a peça (a falha, de perto), anote os valores (resina, exposição, temperatura, altura de camada) e leve os dois para a comunidade (Capítulo 1, seção 1.17) — ou abra uma issue no repositório do guia, com a foto e os valores. A falha que não está no capítulo é a falha que o próximo leitor vai encontrar — e a sua pergunta, com foto e valores, é o que faz o guia crescer. Nenhuma falha é "boba demais" para perguntar: a pergunta que você faz hoje é a resposta que alguém procura amanhã.

---

# Capítulo 12 — Economia de resina: onde cortar sem enfraquecer a peça

## 12.1 O custo real de uma impressão

O custo de uma impressão em resina tem três partes: a resina (o volume da peça + suportes + base), o consumível (o FEP, que dura 20 a 30 impressões, e o álcool de lavagem) e a energia (a impressora e a estação de cura). A resina é a maior parte: uma miniatura de 30 mm, oca, consome 8 a 12 ml — a R$ 150 o litro, R$ 1,20 a R$ 1,80 por peça. Maciça, a mesma peça consome 25 a 30 ml — R$ 3,75 a R$ 4,50. A diferença parece pequena por peça, mas em 100 miniaturas são R$ 250 de resina.

A barra de status do Lychee mostra o volume e o custo estimado (se você informou o preço da resina no perfil) — use-a para decidir se vale escavar, se vale encher a plataforma e se vale imprimir aquela peça grande.

## 12.2 Encher a plataforma: o tempo é de graça

O tempo de impressão depende da altura, não da quantidade de peças. Dez miniaturas de 30 mm na mesma impressão levam o mesmo tempo que uma — e a resina por peça cai (a base é uma só, os suportes se compartilham). O fluxo: importe todas as peças, organize, oriente cada uma, gere os suportes para a cena inteira e fatie uma vez.

O limite: a plataforma tem 153 × 77 mm — cabem 6 a 8 miniaturas de 32 mm com base, ou 15 a 20 miniaturas pequenas sem base. E o peso total importa: dez peças pesadas precisam de suportes pesados, e a sucção total é maior. Comece com 4 a 6 peças por impressão e suba conforme a confiança.

## 12.3 Escavar sempre que der (Capítulo 5)

A escavação é a maior economia de resina do guia: 50 a 65% de economia em peças médias e grandes. As regras estão no Capítulo 5 — parede de 2 mm, dois drenos de 3 a 5 mm, suportes internos onde precisa. A economia que não vale o risco: peças pequenas (menos de 20 mm), peças com encaixe e peças funcionais.

## 12.4 Suportes: menos resina, mesma segurança

Os suportes consomem resina — uma base única grande pode consumir 5 ml sozinha. Para economizar sem arriscar:

- **Use a base única só quando precisa** (peças grandes ou com muita sucção). Para miniaturas pequenas, as bases individuais economizam resina.
- **Use suportes em árvore** para miniaturas: um tronco segura vários pontos com menos resina que vários pilares.
- **Não exagere na densidade:** o automático no médio já é suficiente para a maioria das peças. Dobrar a densidade dobra a resina dos suportes e o tempo de remoção — e raramente salva uma peça que o médio perderia.

## 12.5 Reaproveitar a resina do tanque

A resina que sobra no tanque depois da impressão pode ser reutilizada — com cuidado:

1. **Filtre de volta para o frasco** com um filtro de papel (os de café funcionam) para tirar os flocos de resina curada.
2. **Misture com resina nova** do mesmo tipo e cor — nunca devolva resina filtrada para um frasco de outra cor ou tipo.
3. **Anote na garrafa** que ela tem resina reaproveitada e a data — resina reaproveitada várias vezes acumula impurezas e pede uma calibração nova.

A resina que ficou no tanque por mais de uma semana, exposta ao ar (mesmo com a tampa), absorve umidade — filtre e faça um teste de calibração antes de uma impressão grande.

## 12.6 O álcool de lavagem: reutilizar sem sujar a peça

O álcool isopropílico de lavagem dura muitas peças se você lavar em dois estágios (Capítulo 10, seção 10.3): o banho "sujo" tira o grosso e pode ser reutilizado dezenas de vezes; o banho "limpo" é o álcool novo, que dura porque só recebe a peça quase limpa. Quando o banho sujo ficar grosso e amarelado, deixe evaporar ao sol (Capítulo 8, seção 8.6) e descarte o sólido curado.

## 12.7 Quando a economia sai cara

- **Escavar uma peça que precisava ser maciça:** ela quebra na mão do cliente — e a reposição custa mais que a resina economizada.
- **Tirar suportes demais:** a peça cai no tanque e a impressão inteira vai para o lixo — resina, tempo e FEP.
- **Resina barata sem marca:** a economia por litro some na primeira impressão falhada.
- **Imprimir de noite sem conferir:** uma impressão falhada que roda 6 horas de madrugada desperdiça resina, tempo e a noite de sono.

A economia certa é a do Capítulo 5 (escavar), do 12.2 (encher a plataforma) e do 12.5 (reaproveitar) — as três juntas cortam o custo por peça pela metade, sem tocar na qualidade.

## 12.8 O custo do FEP: quanto dura e quando trocar

O FEP dura 20 a 30 impressões, em uso normal — e custa uma fração da resina economizada. Troque quando ficar opaco, esticado (a "folga" sumiu) ou riscado. Um FEP velho marca as peças e, pior, pode furar no meio de uma impressão — e a resina vazando para a tela LCD custa uma tela nova. O FEP é o consumível mais barato da impressora e o mais caro de ignorar: troque antes de furar, não depois.

## 12.9 O custo da energia: quanto a impressora gasta

A impressora MSLA consome pouco: a Mars 5 Ultra consome na faixa de 100 W durante a impressão (a tela e os LEDs UV) — uma impressão de 2 horas gasta 0,2 kWh, menos de R$ 0,20 de energia. A estação de cura consome parecido. A energia é o menor custo da impressão em resina — e não vale a pena economizar nela (desligar a impressora no meio, por exemplo, custa a peça). O custo que importa é a resina — e é nela que este capítulo foca.

## 12.10 A resina e o frete: o custo escondido

O preço da resina no site raramente é o preço final: o frete (a resina é pesada e, em alguns casos, considerada carga perigosa) pode somar 20 a 30% ao litro. Na hora de calcular o custo por peça (Capítulo 12, seção 12.1), use o preço com frete — é o preço que você pagou. E comprar 2 litros de uma vez geralmente sai mais barato por litro que 1 litro — se você imprime muito, o estoque vale a pena (guardado direito, a resina dura meses).

## 12.11 O estoque de resina: quanto ter em casa

Tenha em casa: 1 litro da resina que você usa (a Standard cinza), meio litro da próxima (para não parar quando acabar) e 1 litro de álcool isopropílico. Mais que isso é estoque parado — a resina vence, o álcool evapora e o dinheiro fica parado na prateleira. Menos que isso é parar no meio de uma série de impressões por falta de resina. O estoque certo é o que dura 1 mês do seu ritmo — nem mais, nem menos.

## 12.12 O custo do tempo: a hora que vale mais que a resina

O custo de uma impressão não é só a resina — é o seu tempo: 30 a 45 minutos de trabalho manual por peça (Capítulo 10, seção 10.6). A R$ 50 a hora, o trabalho manual de uma miniatura custa R$ 25 a R$ 37 — muito mais que os R$ 1,50 de resina. É por isso que a produção em lote (Capítulo 12, seção 12.2) é a maior economia do guia: ela dilui o trabalho manual, não a resina. Dez miniaturas juntas custam 1 hora de trabalho manual, não 10 — e é essa conta que decide se imprimir para vender vale a pena.

## 12.13 Vender peças impressas: o básico legal

Se você vender peças impressas em resina, lembre: a peça precisa ser curada por completo (nunca venda peça verde — é tóxica ao toque), o modelo precisa ter licença para uso comercial (modelos gratuitos de repositórios geralmente são só para uso pessoal — leia a licença) e a resina precisa ser adequada ao uso (peças que tocam comida ou a pele por muito tempo precisam de resina certificada — a Standard comum não é). Este guia é gratuito (CC BY-NC-SA 4.0) e não pode ser vendido — mas as peças que você imprimir com ele são suas, dentro da licença do modelo.

## 12.14 O custo do aprendizado: as primeiras impressões falham

As primeiras 10 impressões em resina quase sempre têm falhas — e o custo delas faz parte do aprendizado: resina, tempo e FEP. Não tente economizar no aprendizado imprimindo só peças perfeitas: imprima os testes (o cubo, a matriz, os projetos do Capítulo 13), falhe, diagnostique e aprenda. O custo das 10 primeiras impressões (R$ 30 a R$ 50 de resina) é o curso mais barato de impressão em resina que existe — e é o que separa quem desiste na terceira falha de quem imprime por anos.

## 12.15 O custo do fracasso: quanto custa uma falha

Uma impressão falhada custa: a resina (o volume da peça, R$ 1 a R$ 5), o tempo (a impressão inteira, que pode ser 5 horas) e o FEP (se a falha deixar resina curada no tanque, que precisa ser limpa). O custo total de uma falha típica é R$ 5 a R$ 15 — barato, em dinheiro. O custo caro é o tempo: 5 horas de impressão perdidas não voltam. É por isso que o Final Check (Capítulo 9) vale tanto: 1 minuto de revisão evita 5 horas de impressão falhada. A revisão é o investimento com o melhor retorno deste guia.

## 12.16 O custo do hobby: quanto custa imprimir em resina

O custo total do hobby no primeiro ano: a impressora (R$ 2.000 a R$ 4.000), a resina (R$ 150 a R$ 300 por litro, 1 a 2 litros por mês), o álcool (R$ 30 por litro, 1 litro por mês), os consumíveis (FEP, luvas, papel, R$ 50 por mês) e a estação de lavagem e cura (R$ 500 a R$ 1.500, opcional). O total do primeiro ano fica entre R$ 4.000 e R$ 8.000 — e o custo por peça, depois do investimento inicial, é de R$ 1 a R$ 5 de resina mais o trabalho manual. É um hobby barato por peça e caro para começar — e é por isso que o planejamento (Capítulo 12) importa tanto quanto a calibração.

## 12.17 O custo da estação: lavar e curar sem gastar demais

A estação de lavagem e cura (ou o conjunto de banhos manuais + lâmpada UV) custa R$ 500 a R$ 1.500 — e vale a pena se você imprime toda semana. Se imprime uma vez por mês, os banhos manuais (dois potes de álcool, uma lâmpada UV de unha) custam menos de R$ 200 e dão o mesmo resultado, com mais trabalho manual. A conta é simples: se o seu tempo vale mais que o preço da estação, compre a estação; se o seu tempo é folgado e o bolso apertado, faça manual. Nos dois casos, o resultado é o mesmo — peça lavada e curada por completo.

---

# Capítulo 13 — Projetos: 11 peças para imprimir e aprender

## 13.1 Como usar este capítulo

Cada projeto ensina um conceito do guia. Faça-os em ordem: cada um usa o que o anterior ensinou. Os arquivos dos modelos são os mais básicos que existem — cubo de calibração, esfera, cilindro e miniaturas gratuitas de repositórios como Printables e Thingiverse (busque "calibration" e "miniature 28mm" nos termos de uso gratuito). Os tempos são estimativas para a Mars 5 Ultra, Standard cinza, 0,05 mm.

## 13.2 Projeto 1 — O cubo de calibração (20 mm)

**O que ensina:** escala, exposição e medição.

Importe um cubo de 20 mm, centralize, sem suportes (o cubo imprime direto na plataforma, com a base grudada). Fatie com o perfil de partida (2,5 s, base 32 s) e imprima. Meça com o paquímetro: 20,0 mm nas três dimensões é a exposição certa; menor é subexposição, maior é superexposição. Ajuste 0,2 s e repita até acertar. É o projeto mais importante do guia — ele calibra a sua impressora.

## 13.3 Projeto 2 — A esfera de 30 mm

**O que ensina:** orientação e suportes em superfícies curvas.

A esfera não tem base plana — ela precisa ser inclinada e apoiada em suportes. Oriente a 30 graus, gere os suportes médios e confira as ilhas (o polo inferior da esfera é uma ilha clássica). Imprima e observe: a esfera deve sair lisa, sem "achatamento" no polo. Se o polo sair achatado, faltou suporte ali — adicione dois suportes manuais no polo e repita.

## 13.4 Projeto 3 — O cilindro de 30 × 40 mm

**O que ensina:** escavação e drenos.

Escave o cilindro com parede de 2 mm, fure dois drenos de 4 mm na base (o lado que fica para baixo na impressão) e imprima. Depois de lavar, pese a peça e compare com o cilindro maciço do projeto de demonstração: a economia deve ser de 50% ou mais. Corte um cilindro velho ao meio (depois de curado) e confira a parede: 2 mm uniformes, sem falhas.

## 13.5 Projeto 4 — A miniatura de 28 mm (guerreiro)

**O que ensina:** o fluxo completo — orientar, suportes, fatiar, imprimir, lavar, curar.

Escolha uma miniatura gratuita de 28 mm (um guerreiro com espada é o clássico). Oriente a 35 graus, com o rosto para cima; gere os suportes médios; confira as ilhas (a ponta da espada e os dedos são as ilhas típicas); fatie e imprima. Depois de curada, lixe as marcas dos suportes e pinte. É a primeira peça "de verdade" do guia — guarde-a: daqui a seis meses, compare com as suas miniaturas novas e veja o quanto você evoluiu.

## 13.6 Projeto 5 — A miniatura com capa (suportes internos)

**O que ensina:** suportes em áreas escondidas e orientação de tecidos.

Escolha uma miniatura com capa ou manto. A capa cria uma cavidade por baixo — e a cavidade precisa de suportes internos. Oriente a peça de modo que a capa fique para baixo (os suportes ficam escondidos debaixo dela) e adicione suportes manuais na borda da capa. Imprima e confira: a capa deve sair lisa por fora, sem deformação.

## 13.7 Projeto 6 — O busto de 80 mm (peça grande)

**O que ensina:** suportes pesados, tempo longo e paciência.

Um busto de 80 mm leva 4 a 6 horas e consome 40 a 60 ml de resina oco. Use o preset pesado, escave com parede de 3 mm, dois drenos de 5 mm e confira o Final Check com calma. É o projeto que ensina que peça grande não se apressa: a impressão longa é normal, e a pressa (acelerar o lift, pular a revisão) é o que estraga.

## 13.8 Projeto 7 — O terreno de 100 mm (peça plana)

**O que ensina:** lidar com superfícies grandes e planas.

Um terreno (uma base de cenário) é quase todo plano — o pior caso para a sucção. Incline a 45 graus (mais que o usual), use o preset pesado e confira a maior camada na pré-visualização: ela deve ser uma fração da área total. Se a peça descolar, suba a exposição da base para 35 s e incline mais.

## 13.9 Projeto 8 — As dez miniaturas juntas (encher a plataforma)

**O que ensina:** produção em lote.

Importe dez miniaturas de 28 mm, organize na plataforma, oriente cada uma (ou use a orientação automática em todas) e gere os suportes para a cena inteira. Fatie uma vez e imprima. O tempo deve ser quase o mesmo de uma miniatura só. É o projeto que muda a sua relação com a impressora: de "uma peça por vez" para "um exército por noite".

## 13.10 Projeto 9 — A peça funcional (um suporte de celular)

**O que ensina:** resina ABS-like e medidas exatas.

Imprima um suporte de celular (ou um gancho, ou um encaixe) em resina ABS-like, maciço, sem anti-aliasing (as medidas precisam ser exatas). Meça o encaixe com o paquímetro: se o encaixe saiu 0,2 mm menor, ajuste a exposição (superexposição fecha furos) ou escale o modelo em 1%. É o projeto que ensina que resina também serve para peças úteis — não só para miniaturas.

## 13.11 Projeto 10 — A peça transparente (um frasco ou uma lente)

**O que ensina:** resina clear e os cuidados com a transparência.

Imprima uma peça pequena em resina transparente, com exposição reduzida (a luz atravessa — comece 0,5 s abaixo da cinza) e cure com cuidado (a transparência amarela com cura excessiva). O resultado deve ser translúcido, sem bolhas — se houver bolhas, deixe a resina descansar antes de imprimir (Capítulo 11, seção 11.15).

## 13.12 Projeto 11 — A sua peça: do zero ao pronto

**O que ensina:** tudo, junto.

Modele (ou baixe) uma peça sua, passe pelo fluxo completo — importar, orientar, suportes, escavar, drenos, fatiar, Final Check, exportar, imprimir, lavar, curar, lixar, pintar — e anote cada decisão: o ângulo, o preset, a exposição, o tempo real, o que deu certo e o que falhou. Essa anotação é o seu primeiro perfil calibrado de verdade — e o começo do seu caderno de impressão, que vale mais que qualquer tabela da internet.
## 13.13 O caderno de impressão: o hábito que separa o iniciante do experiente

Depois dos 11 projetos, comece o seu caderno de impressão — um documento (ou um caderno de papel) com uma página por peça: o modelo, a resina (marca, tipo, cor, lote), a exposição, a temperatura, o tempo real, o que deu certo e o que falhou. Em seis meses, o caderno vale mais que qualquer tabela da internet: ele tem os valores da sua impressora, da sua resina, do seu clima. E quando uma peça falhar, o caderno diz o que mudou desde a última vez que ela deu certo — que é quase sempre a resposta.

## 13.14 O que imprimir depois dos 11 projetos

- **Um exército inteiro:** dez miniaturas iguais, depois vinte, depois uma unidade completa — o Capítulo 12, seção 12.2, é o seu guia de produção.
- **Uma peça grande dividida:** um busto de 150 mm em duas partes, coladas com resina e UV — o Capítulo 3, seção 3.12, explica a divisão.
- **Uma peça funcional:** um suporte, um gancho, um encaixe — o projeto 9 foi o começo; agora faça uma peça que você realmente usa.
- **Um presente:** uma miniatura pintada para alguém — é a peça que mostra o quanto você aprendeu, e a que mais vale a pena.
- **O próximo fatiador:** quando o Lychee estiver dominado, o próximo guia desta série (CHITUBOX) mostra o mesmo fluxo noutro programa — e você vai perceber que já sabe 80% dele.

## 13.15 O guia não termina aqui

Este guia é a versão 8.0.8 — e o Lychee vai mudar. Quando sair a 8.1 ou a 9, os conceitos continuam os mesmos (orientar, suportes, escavar, expor, fatiar, exportar) e só os nomes e os lugares mudam. Baixe sempre a versão atualizada no link oficial (github.com/ils15/tutoriais-impressao-3d) — e, se encontrar um erro neste guia, abra uma issue no repositório. O guia melhora com quem usa.

## 13.16 O próximo guia: CHITUBOX

O próximo guia desta série é o CHITUBOX — o segundo fatiador de resina da fila (depois do Lychee Slicer, antes do Photon Workshop, do VoxelDance Tango e do PreForm). Quem dominou o Lychee vai reconhecer o fluxo inteiro no CHITUBOX: importar, orientar, suportes, escavar, fatiar, exportar. O que muda são os nomes, os lugares e os detalhes — e o guia do CHITUBOX mostra cada um deles, no mesmo padrão deste. Até lá, imprima com o Lychee: a prática é o que fixa o guia.

## 13.17 O caderno de impressão: o seu guia pessoal

Depois dos 11 projetos, o seu caderno de impressão (Capítulo 13, seção 13.13) vale mais que este guia: ele tem os seus valores, as suas resinas, as suas falhas e as suas soluções — tudo calibrado para a sua impressora, no seu clima, com as suas resinas. Continue anotando: cada impressão nova é uma linha no caderno, cada falha é uma ficha, cada acerto é um valor confirmado. Daqui a um ano, o caderno é o seu guia pessoal — e este guia, o lugar para onde você volta quando precisa lembrar o porquê.

# Apêndice A — Os parâmetros do Lychee Slicer explicados um a um

Cada parâmetro aparece no mesmo formato: *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. Os valores iniciais são os do perfil de referência deste guia — Elegoo Mars 5 Ultra com Elegoo Standard Resin cinza, a 0,05 mm — segundo o manual da Mars 5 Ultra e a tabela oficial da Elegoo. Se a sua impressora ou a sua resina for outra, use-os como ponto de partida e calibre com a matriz do Capítulo 7.

> **Atenção:** os valores deste apêndice foram confirmados no manual da Mars 5 Ultra e na tabela oficial da Elegoo (wiki.elegoo.com), e conferidos na tela do Lychee 8.0.8: o perfil oficial do programa traz valores diferentes (exposição normal 2 s, base 25 s, 4 camadas de base, 6 de transição) — os valores deste apêndice são os da tabela da Elegoo, aplicados no perfil próprio "Standard cinza" (Capítulo 3, seção 3.7). Se o perfil do Lychee trouxer um valor diferente, vale o valor do Lychee — atualize a sua anotação.

### Altura de camada (Layer Height)

**Grupo:** Camadas

**O que é:** A espessura de cada fatia que a impressora cura, em milímetros. É o ajuste que mais afeta o detalhe em Z e o tempo de impressão: cada camada é uma exposição, e o número de camadas é a altura da peça dividida pela altura de camada. Uma miniatura de 30 mm a 0,05 mm tem 600 camadas; a 0,03 mm tem 1.000; a 0,1 mm tem 300. A altura de camada também define a visibilidade da 'escada' nas superfícies inclinadas: quanto menor a camada, mais lisa a superfície.

**Quando mexer:** Quando quiser mais detalhe (rostos, texturas finas) ou menos tempo (peças grandes e simples). Não mexa por hábito: 0,05 mm resolve 90% das peças.

**Valor inicial:** 0,05 mm (faixa da Mars 5 Ultra: 0,01 a 0,20 mm).

**Exemplo:** Uma miniatura de 28 mm a 0,05 mm leva cerca de 2 horas e sai com detalhe bom. A mesma miniatura a 0,03 mm leva 3 horas e meia e o rosto fica visivelmente mais liso — vale para a peça que vai para concurso, não para o exército inteiro.

### Exposição normal (Exposure Time)

**Grupo:** Exposição

**O que é:** O tempo, em segundos, que a tela LCD fica acesa para curar cada camada comum (todas, menos as da base). É o parâmetro mais importante do Lychee: ele decide se a camada cura por inteiro, se os detalhes aparecem e se os suportes seguram. A exposição certa depende da impressora (a potência da luz UV), da resina (o tipo e a cor) e da temperatura ambiente. Não existe um valor universal — existe o valor da sua garrafa, na sua impressora, no seu clima.

**Quando mexer:** Sempre que trocar de resina, de cor ou de estação do ano. E sempre depois de uma calibração (Capítulo 7, seção 7.4).

**Valor inicial:** 2,5 s para a Elegoo Standard cinza na Mars 5 Ultra, a 0,05 mm (faixa oficial Elegoo: 2,5 a 3 s). Calibrar com a matriz.

**Exemplo:** Com 2,5 s, o cubo de calibração mede 20,0 mm e os detalhes aparecem. Com 2,0 s, o cubo mede 19,7 mm e os dedos da miniatura somem. Com 3,5 s, o cubo mede 20,3 mm e os furos de 2 mm saem com 1,7 mm.

### Exposição da base (Bottom Exposure Time)

**Grupo:** Exposição

**O que é:** O tempo, em segundos, que as primeiras camadas (as camadas da base) ficam expostas. É muito maior que a exposição normal — de 25 a 35 segundos, contra 2,5 a 3 — porque essas camadas precisam grudar na plataforma com força suficiente para aguentar horas de puxões, um a cada camada. Se a base descolar, a impressão inteira vai para o fundo do tanque. Se a base grudar demais, a peça não sai da plataforma.

**Quando mexer:** Quando a peça descolar da plataforma (suba 5 s) ou quando a base ficar impossível de tirar (desça 5 s).

**Valor inicial:** 32 s (padrão do manual da Mars 5 Ultra; faixa Elegoo: 25 a 35 s).

**Exemplo:** Com 32 s, a base sai da plataforma com a espátula e um pouco de força. Com 25 s, uma peça grande descolou no meio da impressão. Com 40 s, a base só saiu com martelo — e a plataforma ficou marcada.

### Camadas da base (Bottom Layer Count)

**Grupo:** Camadas

**O que é:** O número de camadas iniciais que recebem a exposição da base (a exposição longa). São as camadas que grudam a peça na plataforma. O padrão do manual da Mars 5 Ultra é 2 camadas — o suficiente para a maioria das peças, porque a base dos suportes (o raft) já distribui a força por uma área grande.

**Quando mexer:** Quando a peça descolar mesmo com a exposição da base alta, suba para 4 a 6 camadas. Quando a base ficar grossa demais e difícil de remover, desça para 2.

**Valor inicial:** 2 camadas (padrão do manual da Mars 5 Ultra).

**Exemplo:** Uma miniatura com 2 camadas de base grudou bem e saiu fácil. Um busto de 80 mm com 2 camadas descolou na camada 50 — com 5 camadas de base, o mesmo busto imprimiu inteiro.

### Camadas de transição (Transition Layer Count)

**Grupo:** Camadas

**O que é:** O número de camadas entre a base e as camadas normais, nas quais a exposição vai diminuindo aos poucos — de 32 segundos para 2,5 segundos, em degraus. Sem transição, a mudança brusca cria uma linha visível na peça e um ponto fraco onde ela pode quebrar: a camada 3, exposta a 32 s, é muito mais dura que a camada 4, exposta a 2,5 s, e a junção entre elas é o ponto de ruptura.

**Quando mexer:** Quando a peça quebrar sempre na mesma altura, perto da base, aumente as camadas de transição. Quando a base ficar com uma 'borda' visível, confira a transição.

**Valor inicial:** 6 camadas, transição linear (valor usual para a Standard 2.0).

**Exemplo:** Com 6 camadas de transição, a junção entre a base e a peça é invisível. Sem transição (0 camadas), a mesma peça quebrou na junção ao tirar da plataforma.

### Tipo de transição (Transition Type)

**Grupo:** Camadas

**O que é:** O formato da diminuição da exposição nas camadas de transição: linear (a exposição cai em degraus iguais a cada camada) ou outro perfil (o Lychee oferece variações). O linear é o padrão do manual da Mars 5 Ultra e o mais previsível: cada camada de transição recebe um pouco menos de luz que a anterior, até chegar à exposição normal.

**Quando mexer:** Quase nunca — deixe no linear. Só mude se o manual da sua resina recomendar outro perfil.

**Valor inicial:** Linear (padrão do manual da Mars 5 Ultra).

**Exemplo:** Com transição linear em 6 camadas, a exposição vai de 32 s para 2,5 s em passos de cerca de 5 s por camada — e a peça não mostra onde a base termina e o modelo começa.

### Tempo de descanso após retração (Rest Time After Retract)

**Grupo:** Descanso

**O que é:** A pausa, em segundos, depois que a plataforma desce para a próxima camada e antes da exposição começar. É o tempo para a resina parar de se mexer e voltar a cobrir a área da camada. Em resinas grossas ou no frio, a resina demora a voltar — sem o descanso, a camada nasce com falhas (a resina não chegou a tempo de ser curada).

**Quando mexer:** Quando as camadas saírem com falhas aleatórias (buracos, linhas faltando) mesmo com a exposição certa, suba para 1 s. É um ajuste barato e muito esquecido.

**Valor inicial:** 0,5 s (padrão do manual da Mars 5 Ultra).

**Exemplo:** Com 0,5 s no verão, as camadas saíram perfeitas. No inverno, com a resina grossa, as mesmas 0,5 s deixaram falhas — com 1 s, as falhas sumiram.

### Tempo de descanso antes da exposição (Rest Time Before Print)

**Grupo:** Descanso

**O que é:** A pausa, em segundos, imediatamente antes da exposição de cada camada começar. No padrão da Mars 5 Ultra é 0 segundos — a resina já assentou durante o movimento da plataforma e o descanso após a retração. É um ajuste fino, que só faz diferença em impressoras com movimento muito rápido.

**Quando mexer:** Quase nunca. Só mexa se o fabricante da sua resina recomendar um valor específico.

**Valor inicial:** 0 s (padrão do manual da Mars 5 Ultra).

**Exemplo:** Com 0 s, a impressão de uma miniatura saiu perfeita. Subir para 1 s só aumentou o tempo total em 10 minutos, sem melhorar nada — e o valor voltou para 0.

### Tempo de descanso após o descolamento (Rest Time After Release)

**Grupo:** Descanso

**O que é:** A pausa, em segundos, depois que a camada descola do filme (o release) e antes da plataforma descer. No padrão da Mars 5 Ultra é 0 segundos. Em impressoras com lift tradicional, um descanso aqui ajuda a resina a voltar para debaixo da plataforma antes da descida.

**Quando mexer:** Quase nunca na Mars 5 Ultra (tilt release). Em impressoras com lift, suba para 0,5 s se as camadas saírem com bolhas.

**Valor inicial:** 0 s (padrão do manual da Mars 5 Ultra).

**Exemplo:** Na Mars 5 Ultra, 0 s funciona porque o tilt descola a camada com um movimento curto e a resina volta rápido. O valor só aparece como ajuste em impressoras sem tilt.

### Distância de elevação (Lift Distance)

**Grupo:** Movimento

**O que é:** A distância, em milímetros, que a plataforma sobe para descolar a camada do filme, nas impressoras com lift tradicional. Peças grandes e planas precisam de mais elevação (6 a 8 mm) para descolar por inteiro; peças pequenas precisam de menos (3 a 4 mm). Na Mars 5 Ultra, que usa tilt release, este parâmetro não se aplica — o tanque inclina e descola a camada sem levantar a plataforma.

**Quando mexer:** Só em impressoras com lift. Na Mars 5 Ultra, deixe o padrão do perfil (o Lychee nem mostra o ajuste).

**Valor inicial:** Não se aplica à Mars 5 Ultra (tilt release). Em impressoras com lift: 5 mm é o ponto de partida usual.

**Exemplo:** Numa impressora com lift, uma base de 40 mm de diâmetro com 3 mm de elevação não descolou por inteiro e puxou a peça. Com 6 mm, a mesma base descolou limpa a cada camada.

### Velocidade de elevação (Lift Speed)

**Grupo:** Movimento

**O que é:** A velocidade, em milímetros por minuto, com que a plataforma sobe para descolar a camada, nas impressoras com lift. Devagar (60 mm/min) descola com menos força e é mais seguro para suportes finos; rápido (180 mm/min) economiza tempo, mas puxa a peça com mais força e pode romper os suportes. Na Mars 5 Ultra (tilt release), a velocidade de elevação não se aplica do mesmo jeito — o movimento é o da inclinação do tanque.

**Quando mexer:** Só em impressoras com lift. Comece devagar e só acelere quando a impressão estiver estável.

**Valor inicial:** Não se aplica à Mars 5 Ultra (tilt release). Em impressoras com lift: 60 mm/min é o ponto de partida seguro.

**Exemplo:** Numa impressora com lift, subir a 180 mm/min rompeu os suportes de uma miniatura no meio da impressão. A 60 mm/min, a mesma miniatura imprimiu inteira — 15 minutos mais devagar, mas inteira.

### Velocidade de retração (Retract Speed)

**Grupo:** Movimento

**O que é:** A velocidade, em milímetros por minuto, com que a plataforma desce de volta para a próxima camada, nas impressoras com lift. Descer rápido demais empurra a resina para os lados e cria bolhas na camada; descer devagar demais desperdiça tempo. Na Mars 5 Ultra, o movimento de descida é gerenciado pelo perfil de tilt release.

**Quando mexer:** Só em impressoras com lift. Se as camadas saírem com bolhas, desça mais devagar.

**Valor inicial:** Não se aplica à Mars 5 Ultra (tilt release). Em impressoras com lift: o padrão do perfil da impressora é o ponto de partida.

**Exemplo:** Numa impressora com lift, a retração rápida criou bolhas numa peça transparente. Reduzir a velocidade de retração pela metade eliminou as bolhas.

### Anti-aliasing

**Grupo:** Qualidade

**O que é:** A suavização das bordas das camadas, usando tons de cinza nos pixels da borda para que o degrau entre uma camada e outra fique menos visível. O resultado é uma superfície inclinada mais lisa, com menos 'escada'. O custo é que os detalhes muito finos (menores que um pixel) podem sumir, e a exposição da borda precisa de um pequeno ajuste — a borda cinza cura menos que a borda branca.

**Quando mexer:** Ligue para miniaturas (a diferença é visível em superfícies curvas). Desligue para peças mecânicas com medidas exatas (a suavização muda as dimensões em frações de milímetro).

**Valor inicial:** Ligado para miniaturas; desligado para peças mecânicas.

**Exemplo:** Com anti-aliasing, o ombro de uma miniatura saiu liso. Sem ele, o mesmo ombro mostrou a escada de camadas. Num encaixe de 3 mm, o anti-aliasing fez o furo sair com 2,9 mm — por isso, para peças mecânicas, ele fica desligado.

### Tipo de suporte (Support Type)

**Grupo:** Suportes

**O que é:** O formato dos suportes: retos (pilares que vão direto da base até a peça) ou em árvore (um tronco grosso que se ramifica em vários galhos finos perto da peça). Os retos são fortes e simples; os em árvore seguram vários pontos com uma única base, economizam resina e deixam menos marcas — mas se o tronco romper, todos os galhos caem juntos.

**Quando mexer:** Use retos para peças pesadas e em árvore para miniaturas. O preset médio do Lychee já escolhe um bom padrão para cada caso.

**Valor inicial:** Reto (padrão do preset médio); em árvore para miniaturas.

**Exemplo:** Uma miniatura com suportes em árvore saiu com 12 pontos de apoio e só 3 bases na plataforma. A mesma miniatura com suportes retos precisou de 12 bases — e a remoção levou o dobro do tempo.

### Densidade de suportes (Support Density)

**Grupo:** Suportes

**O que é:** Quantos suportes por área o gerador automático coloca. Poucos suportes: a peça deforma entre eles (a camada 'afunda' no vão) e pode romper. Muitos suportes: mais marcas, mais resina gasta, mais trabalho de remoção — mas a peça sai inteira. A densidade é um dos ajustes do preset (leve, médio, pesado).

**Quando mexer:** Quando a peça sair ondulada entre os suportes (suba a densidade) ou quando a remoção passar de 20 minutos (desça, com cuidado).

**Valor inicial:** Média (preset médio).

**Exemplo:** Com densidade média, uma miniatura saiu lisa e os suportes saíram em 5 minutos. Com densidade baixa, a mesma miniatura saiu com a capa ondulada entre os suportes.

### Diâmetro da ponta (Tip Diameter)

**Grupo:** Suportes

**O que é:** O diâmetro, em milímetros, da ponta do suporte — o ponto que toca a peça. É o ajuste que mais afeta o acabamento: ponta fina (0,3 a 0,4 mm) deixa marca quase invisível, mas é fraca; ponta grossa (0,8 mm ou mais) segura peso, mas deixa marca grande que precisa de lixa. O Lychee permite mudar a ponta suporte por suporte.

**Quando mexer:** Use pontas finas nos detalhes (rosto, dedos) e grossas nos pontos de carga (onde a peça é pesada ou a sucção é grande).

**Valor inicial:** 0,5 a 0,6 mm (preset médio).

**Exemplo:** Com ponta de 0,4 mm no rosto, a marca sumiu com uma passada de lixa. Com ponta de 0,8 mm no mesmo lugar, a marca precisou de massa para sumir. Com ponta de 0,4 mm segurando o corpo inteiro, o suporte rompeu — o ponto de carga pede 0,8 mm.

### Diâmetro do pilar (Pillar Diameter)

**Grupo:** Suportes

**O que é:** O diâmetro, em milímetros, da haste do suporte — o corpo que liga a base à ponta. Haste grossa é forte e gasta resina; haste fina economiza resina, mas pode romper no meio da impressão, principalmente em peças altas (a haste longa balança mais). O preset pesado usa hastes grossas; o leve, finas.

**Quando mexer:** Quando os suportes romperem no meio (engrosse a haste) ou quando a peça for alta e os suportes longos (use hastes mais grossas para os suportes mais longos).

**Valor inicial:** O padrão do preset (médio: haste média; pesado: haste grossa).

**Exemplo:** Num busto de 80 mm, os suportes longos com haste fina balançaram e a peça saiu deformada. Com haste grossa nos suportes mais longos, o mesmo busto saiu reto.

### Tipo de base (Base Type)

**Grupo:** Suportes

**O que é:** O formato da base dos suportes na plataforma: base única (raft), uma placa fina ligando todos os suportes, ou bases individuais, uma por suporte. A base única distribui a força de sucção por toda a placa e impede que um suporte isolado descole; as bases individuais economizam resina, mas cada suporte se segura sozinho.

**Quando mexer:** Use base única para peças grandes ou com muita sucção. Use bases individuais para miniaturas pequenas, onde a economia de resina compensa.

**Valor inicial:** Base única (raft) para começar; bases individuais para miniaturas pequenas.

**Exemplo:** Um busto com bases individuais perdeu um suporte no meio da impressão e a peça deformou. Com base única, o mesmo busto imprimiu inteiro — a placa distribuiu a força.

### Espessura do raft (Raft Thickness)

**Grupo:** Suportes

**O que é:** A espessura, em milímetros, da placa da base única (raft). Uma placa grossa é mais rígida e distribui melhor a força, mas consome mais resina e demora mais para imprimir (são camadas a mais antes da peça começar). Uma placa fina economiza resina, mas pode flexionar sob sucção.

**Quando mexer:** Quase nunca — o padrão do preset funciona. Só engrosse se a base única estiver flexionando (a peça sai torta na base).

**Valor inicial:** O padrão do preset.

**Exemplo:** Com o raft fino, uma peça grande saiu com a base curvada para cima nas bordas. Engrossar o raft em 0,5 mm resolveu — a placa ficou rígida e a peça saiu reta.

### Espessura da parede (Wall Thickness)

**Grupo:** Escavação

**O que é:** A espessura, em milímetros, da casca que sobra depois de escavar a peça (aba Hollow). É o quanto de material fica entre o exterior da peça e a cavidade interna. Parede de 1,5 mm economiza o máximo de resina, mas a peça fica frágil; 2 mm é o padrão para miniaturas; 3 mm é para peças grandes ou que vão ser manuseadas.

**Quando mexer:** Quando a peça quebrar na mão (suba para 3 mm) ou quando a economia de resina for o objetivo e a peça não for tocada (desça para 1,5 mm).

**Valor inicial:** 2 mm (padrão deste guia).

**Exemplo:** Uma miniatura com parede de 2 mm caiu no chão e sobreviveu. A mesma miniatura com parede de 1,5 mm quebrou na queda. Um busto de 80 mm com parede de 2 mm rachou na cura — com 3 mm, não rachou.

### Diâmetro do dreno (Drain Hole Diameter)

**Grupo:** Escavação

**O que é:** O diâmetro, em milímetros, dos furos de drenagem furados na peça oca (aba Hollow). O dreno deixa a resina líquida sair do interior durante a impressão e na lavagem. Menor que 3 mm, a resina grossa não passa; maior que 5 mm, o furo fica difícil de esconder. Sempre dois drenos, no mínimo — um para a resina sair, outro para o ar entrar.

**Quando mexer:** Use 3 mm para resinas finas e peças pequenas, 5 mm para resinas grossas ou no frio. Nunca menos que 3 mm.

**Valor inicial:** 3 a 5 mm (4 mm é o ponto de partida).

**Exemplo:** Uma peça oca com drenos de 2 mm não drenou — a resina ficou presa e a peça rachou uma semana depois. A mesma peça com drenos de 4 mm drenou em minutos e está inteira até hoje.

### Ângulo de orientação (Orientation Angle)

**Grupo:** Preparar

**O que é:** O ângulo, em graus, que a peça é inclinada na plataforma. Inclinar reduz a área de cada camada (menos sucção no FEP) e esconde as marcas dos suportes no lado menos visível. A faixa usual é 30 a 45 graus. Menos que 20 graus, a sucção continua alta; mais que 60 graus, a peça fica muito alta (mais camadas, mais tempo) e a escada piora num lado.

**Quando mexer:** Quando a peça descolar (incline mais) ou quando a escada ficar muito visível num lado (incline menos, ou gire a peça em Z para trocar o lado da escada).

**Valor inicial:** 30 a 45 graus (35 graus é o ponto de partida deste guia).

**Exemplo:** Uma miniatura reta (0 grau) descolou da plataforma na camada 20 — a base de 40 mm grudou no FEP de uma vez. A 35 graus, a mesma miniatura imprimiu inteira, e os suportes ficaram nas costas, onde não aparecem.

### Escala (Scale)

**Grupo:** Preparar

**O que é:** O fator de multiplicação do tamanho do modelo, em porcentagem ou em milímetros. O Lychee mostra as dimensões em tempo real — confira sempre: um modelo feito em polegadas chega 25,4 vezes maior que o esperado, e um modelo em metros chega 1.000 vezes maior. A escala também é o jeito de ajustar um encaixe: se o furo saiu 0,2 mm menor, escale o modelo em 101%.

**Quando mexer:** Quando o modelo chegar no tamanho errado, ou quando um encaixe precisar de ajuste fino. Nunca escale 'no olho' — digite o número.

**Valor inicial:** 100% (o tamanho do arquivo).

**Exemplo:** Um cubo de calibração que chegou com 508 mm (20 polegadas interpretadas como milímetros) foi escalado para 3,94% e voltou para 20 mm. Um encaixe que saiu apertado foi reimpresso com 101% de escala e encaixou perfeito.

### Preço da resina (Resin Price)

**Grupo:** Resina

**O que é:** O preço por litro da resina, informado no perfil da resina. O Lychee usa esse valor para calcular o custo estimado de cada impressão na barra de status. Não afeta o fatiamento — só o cálculo de custo. Informe o preço real que você pagou, com o frete, para o custo estimado ser útil.

**Quando mexer:** Quando comprar uma resina nova, atualize o preço. Sem o preço, a estimativa de custo fica em branco.

**Valor inicial:** O preço pago por litro (exemplo: R$ 150,00/litro).

**Exemplo:** Com a resina a R$ 150 o litro, uma miniatura oca de 10 ml custa R$ 1,50. A mesma miniatura maciça, com 28 ml, custa R$ 4,20 — e a diferença aparece na barra de status antes mesmo de imprimir.

### Densidade da resina (Resin Density)

**Grupo:** Resina

**O que é:** A densidade da resina, em gramas por mililitro, informada no perfil da resina. O Lychee usa a densidade para calcular o peso da peça (o volume vezes a densidade) e, junto com o preço, o custo. A Standard da Elegoo tem densidade de 1,1 g/ml — um mililitro pesa 1,1 gramas.

**Quando mexer:** Quase nunca — o valor vem no perfil da resina. Só ajuste se o fabricante informar outra densidade.

**Valor inicial:** 1,1 g/ml (Elegoo Standard Resin).

**Exemplo:** Uma peça de 10 ml de Standard pesa 11 g. O mesmo volume de uma resina com densidade 1,2 g/ml pesaria 12 g — e o custo por grama muda junto.

### Tempo de exposição por camada de transição (Transition Exposure)

**Grupo:** Camadas

**O que é:** A exposição de cada camada de transição, calculada pelo Lychee a partir da exposição da base e da normal, conforme o tipo de transição (linear ou outro). Não é um valor digitado — é o resultado da transição. Se a transição for linear em 6 camadas, de 32 s para 2,5 s, as camadas recebem cerca de 27 s, 22 s, 17 s, 12 s, 7 s e 2,5 s.

**Quando mexer:** Não se ajusta diretamente — ajuste o número de camadas de transição e o tipo de transição.

**Valor inicial:** Calculado pelo Lychee (transição linear, 6 camadas).

**Exemplo:** Com 6 camadas de transição, a peça não mostra onde a base termina. Com 2 camadas, a junção ficou visível como uma linha — e a peça quebrou ali ao tirar da plataforma.

### Altura de elevação da base (Base Lift Height)

**Grupo:** Movimento

**O que é:** A altura extra que a plataforma sobe nas primeiras camadas, em impressoras com lift, para garantir que a base descole do filme. Na Mars 5 Ultra (tilt release), este ajuste não se aplica — o tanque inclina e a base descola com o movimento curto do tilt.

**Quando mexer:** Só em impressoras com lift, quando a base não descolar nas primeiras camadas.

**Valor inicial:** Não se aplica à Mars 5 Ultra (tilt release).

**Exemplo:** Numa impressora com lift, a base de uma peça grande não descolou com a elevação padrão. Aumentar a elevação da base em 2 mm resolveu — a base descolou limpa desde a primeira camada.

### Velocidade da primeira camada (First Layer Speed)

**Grupo:** Movimento

**O que é:** A velocidade do movimento nas primeiras camadas, em impressoras que permitem ajustar. As primeiras camadas são as mais críticas — descolar a base com calma evita que ela rasgue. Na Mars 5 Ultra, o movimento é gerenciado pelo perfil de tilt release e não há ajuste separado.

**Quando mexer:** Só em impressoras que expõem o ajuste, quando a base rasgar nas primeiras camadas.

**Valor inicial:** O padrão do perfil da impressora.

**Exemplo:** Numa impressora com lift, a base rasgou na camada 3 com a velocidade padrão. Reduzir a velocidade das primeiras camadas pela metade resolveu — a base saiu inteira.

### Número de camadas de transição da base (Bottom Transition Count)

**Grupo:** Camadas

**O que é:** O número de camadas de transição entre a base e as camadas normais — o mesmo que 'Camadas de transição', contado a partir da base. Alguns perfis mostram os dois nomes para o mesmo ajuste. O valor usual é 6 camadas, com transição linear.

**Quando mexer:** Quando a peça quebrar na junção entre a base e o modelo, aumente para 8 a 10 camadas.

**Valor inicial:** 6 camadas.

**Exemplo:** Ver 'Camadas de transição (Transition Layer Count)': com 6 camadas, a junção é invisível; com 0, a peça quebra na junção.

### Suportes leves/médios/pesados (Support Preset)

**Grupo:** Suportes

**O que é:** Os presets de suporte do Lychee — conjuntos prontos de espessura de haste, tamanho de ponta e densidade. Leve: hastes finas, pontas pequenas, poucos suportes (miniaturas pequenas, marca mínima). Médio: o ponto de partida para quase tudo. Pesado: hastes grossas, pontas grandes, muitos suportes (peças grandes, pesadas ou com muita sucção).

**Quando mexer:** Comece no médio; se a peça cair, vá para o pesado; se as marcas incomodarem, vá para o leve e compense com suportes manuais nos pontos de carga.

**Valor inicial:** Médio (Medium).

**Exemplo:** Uma miniatura no preset médio imprimiu inteira e as marcas sumiram com lixa. A mesma miniatura no leve perdeu um braço no meio da impressão — o suporte fino rompeu. No pesado, a miniatura imprimiu, mas as marcas precisaram de massa.

### Detecção de ilhas (Island Detection)

**Grupo:** Suportes

**O que é:** A ferramenta que analisa a cena fatiada e marca cada ilha — cada região que começa uma camada sem estar conectada a nada. As ilhas aparecem como pontos coloridos na área 3D. O objetivo é zero ilhas: cada ilha precisa de um suporte manual, ou a resina cura solta e vira um floco no tanque.

**Quando mexer:** Sempre: rode o detector depois dos suportes automáticos e antes de fatiar. Se sobrar alguma ilha, adicione um suporte manual nela e rode de novo.

**Valor inicial:** Zero ilhas é o objetivo.

**Exemplo:** Depois do automático, o detector marcou 3 ilhas numa miniatura: a ponta da espada e dois dedos. Com 3 suportes manuais, o detector zerou — e a miniatura saiu inteira.

### Espessura mínima da parede (Minimum Wall Thickness)

**Grupo:** Escavação

**O que é:** A espessura mínima que o Lychee mantém ao escavar — se alguma parte da peça ficar com parede menor que esse valor, o Lychee não escava ali (deixa maciço) ou avisa. É a proteção contra paredes de 0,5 mm que quebram na lavagem.

**Quando mexer:** Quando o Lychee escavar uma parte fina e ela quebrar, suba a espessura mínima para 1,5 mm.

**Valor inicial:** 1,5 mm é o mínimo seguro para peças pequenas.

**Exemplo:** Uma espada de 2 mm de espessura foi escavada e ficou com parede de 0,5 mm — quebrou na lavagem. Com a espessura mínima em 1,5 mm, o Lychee deixou a espada maciça e ela sobreviveu.

### Volume de resina estimado (Estimated Resin Volume)

**Grupo:** Exportar

**O que é:** O volume de resina, em mililitros, que a impressão vai consumir — modelo, suportes e base somados. O Lychee mostra na barra de status depois do fatiamento. É o número que decide se o tanque tem resina suficiente: o tanque precisa ter pelo menos o volume estimado mais 20% de margem.

**Quando mexer:** Confira antes de cada impressão. Se o volume estimado for maior que a resina no tanque, complete o tanque antes de começar.

**Valor inicial:** Calculado pelo Lychee após o fatiamento.

**Exemplo:** Uma impressão estimou 180 ml e o tanque tinha 150 ml — a impressão parou no meio. Completar o tanque para 220 ml antes de começar resolveu.

### Tempo estimado de impressão (Estimated Print Time)

**Grupo:** Exportar

**O que é:** O tempo, em horas e minutos, que a impressão vai levar, segundo o Lychee. A estimativa conta as camadas e os tempos de exposição e de movimento do perfil — mas cada impressora tem os seus tempos de movimento reais, e a estimativa pode errar em 10 a 20%. Anote o tempo real nas primeiras impressões e aprenda a correção da sua impressora.

**Quando mexer:** Confira antes de exportar: uma miniatura de 30 mm que estima 8 horas tem alguma coisa errada (provavelmente a altura de camada em 0,02 mm).

**Valor inicial:** Calculado pelo Lychee após o fatiamento.

**Exemplo:** Uma miniatura de 30 mm estimou 2 horas e levou 2 horas e 20 minutos — a diferença de 20 minutos é o movimento real da impressora, que o Lychee não conta por inteiro.

### Formato de exportação (Export Format)

**Grupo:** Exportar

**O que é:** O formato do arquivo de impressão gerado na exportação — `.ctb` ou `.goo` para a Mars 5 Ultra. O Lychee escolhe o formato pelo perfil da impressora. Se a impressora não ler o arquivo, o formato é o primeiro suspeito: confira no perfil qual formato ela lê.

**Quando mexer:** Quando a impressora não encontrar o arquivo no pendrive, confira o formato no perfil e exporte de novo.

**Valor inicial:** `.ctb` (Mars 5 Ultra).

**Exemplo:** Um arquivo `.lys` copiado para o pendrive não apareceu na impressora — o `.lys` é o projeto, não a impressão. Exportar de novo como `.ctb` resolveu.

### Resolução da tela (Screen Resolution)

**Grupo:** Impressora

**O que é:** A resolução da tela LCD da impressora, em pixels — 8520 × 4320 na Mars 5 Ultra. O Lychee usa a resolução para gerar a imagem de cada camada no tamanho certo. É um dado do perfil da impressora, não um ajuste: se a resolução estiver errada no perfil, a peça sai com a escala errada em X e Y.

**Quando mexer:** Nunca mexa — o valor vem no perfil oficial. Só confira se a peça sair com a escala errada em X ou Y.

**Valor inicial:** 8520 × 4320 (Mars 5 Ultra, 9K).

**Exemplo:** Uma peça que saiu com 10% a mais em X tinha o perfil com a resolução errada. Corrigir o perfil para 8520 × 4320 resolveu a escala.

### Tamanho do pixel XY (Pixel Size)

**Grupo:** Impressora

**O que é:** O tamanho de cada pixel da tela, em micrômetros — 18 × 18 µm na Mars 5 Ultra. É o menor detalhe que a impressora consegue reproduzir em X e Y: um detalhe menor que 18 µm não existe para ela. O pixel é calculado a partir do volume e da resolução (153,36 mm / 8520 pixels = 18 µm).

**Quando mexer:** Não se ajusta — é uma característica da impressora. Use-o para saber o limite de detalhe: detalhes menores que o pixel não imprimem.

**Valor inicial:** 18 × 18 µm (Mars 5 Ultra).

**Exemplo:** Uma textura com linhas de 10 µm não apareceu na peça — menor que o pixel de 18 µm, a impressora não resolve. Engrossar as linhas para 25 µm fez a textura aparecer.

### Volume de impressão (Build Volume)

**Grupo:** Impressora

**O que é:** O volume útil da impressora, em milímetros — 153,36 × 77,76 × 165 mm na Mars 5 Ultra. O Lychee não deixa colocar modelo fora desse volume. É o limite real do seu trabalho: peças maiores que o volume precisam ser divididas (o Lychee não divide — use o programa de modelagem) ou impressas em outra impressora.

**Quando mexer:** Não se ajusta — é o dado do perfil. Confira antes de importar um modelo grande.

**Valor inicial:** 153,36 × 77,76 × 165 mm (Mars 5 Ultra).

**Exemplo:** Um busto de 170 mm de altura não coube no volume de 165 mm — foi dividido em duas partes no programa de modelagem e impresso em duas vezes.

### Altura de camada da base (Bottom Layer Height)

**Grupo:** Camadas

**O que é:** A altura das camadas da base — geralmente igual à altura de camada normal (0,05 mm). Alguns perfis permitem camadas de base mais grossas, para a base ficar pronta mais rápido. Na Mars 5 Ultra, o padrão é a mesma altura das camadas normais.

**Quando mexer:** Quase nunca — deixe igual à altura de camada normal.

**Valor inicial:** 0,05 mm (igual à altura de camada).

**Exemplo:** Com a base em 0,05 mm, a base de uma miniatura ficou com 2 camadas de 0,05 mm — fina e fácil de tirar. Camadas de base mais grossas deixariam a base rígida demais.

### Tempo de espera antes da exposição (Wait Before Exposure)

**Grupo:** Descanso

**O que é:** A pausa, em segundos, antes de cada exposição começar, contando todos os descansos juntos. É o ajuste que o Lychee mostra em alguns perfis como um único valor, em vez dos descansos separados (antes da exposição, após o descolamento, após a retração). O valor é a soma dos tempos de assentamento da resina.

**Quando mexer:** Quando as camadas saírem com falhas, aumente o descanso total em 0,5 s. Quando a impressão demorar demais sem motivo, confira se o descanso não está alto demais.

**Valor inicial:** 0,5 s (o descanso após a retração, no padrão da Mars 5 Ultra).

**Exemplo:** Ver 'Tempo de descanso após retração': com 0,5 s no verão e 1 s no inverno, as camadas saíram sem falhas o ano inteiro.

### Modo de descolamento (Release Mode)

**Grupo:** Movimento

**O que é:** O jeito que a impressora descola cada camada do filme: tilt (o tanque inclina, como na Mars 5 Ultra), lift (a plataforma sobe) ou os dois. É um dado do perfil da impressora — o Lychee mostra os parâmetros de movimento correspondentes ao modo. Na Mars 5 Ultra, o modo é tilt e os parâmetros de lift não aparecem.

**Quando mexer:** Não se ajusta — vem no perfil da impressora. Se os parâmetros de movimento parecerem errados, confira se o perfil da impressora é o certo.

**Valor inicial:** Tilt (Mars 5 Ultra).

**Exemplo:** Numa Mars 5 Ultra, os parâmetros de lift não aparecem — e está certo: o tilt descola a camada sem levantar a plataforma. Procurar o lift no perfil da Mars 5 Ultra é procurar o ajuste errado.

### Velocidade de inclinação (Tilt Speed)

**Grupo:** Movimento

**O que é:** A velocidade com que o tanque inclina para descolar a camada, nas impressoras com tilt release. É gerenciada pelo perfil da impressora e não costuma ser ajustada pelo usuário — o fabricante calibra a velocidade para o filme e o tamanho do tanque.

**Quando mexer:** Quase nunca — deixe no padrão do perfil.

**Valor inicial:** O padrão do perfil da Mars 5 Ultra.

**Exemplo:** O tilt da Mars 5 Ultra descola a camada com um movimento curto e suave — é por isso que a impressão é mais rápida que nas impressoras com lift. Não há ajuste de tilt no Lychee para o usuário comum.

### Espessura da primeira camada de suporte (Support Base Thickness)

**Grupo:** Suportes

**O que é:** A espessura da base dos suportes onde eles tocam a plataforma, em milímetros. É a 'fundação' de cada suporte individual (quando não há raft único). Uma base grossa gruda mais; uma fina economiza resina. O padrão do preset funciona para a maioria dos casos.

**Quando mexer:** Quando um suporte individual descolar da plataforma, engrosse a base dele. Quando a remoção da base estiver difícil, afine.

**Valor inicial:** O padrão do preset.

**Exemplo:** Um suporte individual com base fina descolou da plataforma no meio de uma impressão longa. Engrossar a base dos suportes mais longos resolveu.

### Ângulo da ponta do suporte (Tip Angle)

**Grupo:** Suportes

**O que é:** O ângulo da ponta do suporte em relação à superfície da peça. A ponta ideal toca a peça de frente (perpendicular à superfície) — se a ponta chegar de lado, ela escorrega e não segura, ou deixa uma marca alongada. O Lychee calcula o ângulo automaticamente ao gerar os suportes.

**Quando mexer:** Quase nunca — o automático calcula. Só ajuste manualmente se um suporte específico estiver escorregando.

**Valor inicial:** Calculado pelo Lychee.

**Exemplo:** Um suporte que chegava de lado numa superfície inclinada escorregou e não segurou a borda. Recolocar o suporte de frente para a superfície resolveu.

### Comprimento do suporte (Support Length)

**Grupo:** Suportes

**O que é:** A distância entre a base (ou o raft) e a peça, em milímetros. Suportes longos (peças altas) balançam mais e precisam de haste mais grossa; suportes curtos são rígidos. O Lychee mostra o comprimento de cada suporte ao selecioná-lo — os mais longos são os primeiros suspeitos quando a peça deforma.

**Quando mexer:** Não se ajusta diretamente — é consequência da posição da peça. Se os suportes ficarem muito longos, baixe a peça (diminua a inclinação) ou engrosse as hastes.

**Valor inicial:** Calculado pelo Lychee a partir da posição da peça.

**Exemplo:** Num busto de 80 mm, os suportes mais longos tinham 60 mm e balançaram. Baixar a inclinação de 45 para 30 graus encurtou os suportes para 40 mm e a peça saiu reta.

### Sobreposição da ponta (Tip Penetration)

**Grupo:** Suportes

**O que é:** O quanto a ponta do suporte 'entra' na superfície da peça, em milímetros. Uma penetração maior gruda mais (a ponta funde com a peça) e deixa marca maior; uma penetração menor sai mais limpo, mas pode soltar durante a impressão. O padrão do Lychee equilibra os dois.

**Quando mexer:** Quando os suportes soltarem da peça durante a impressão (aumente a penetração) ou quando as marcas estiverem fundas demais (diminua).

**Valor inicial:** O padrão do preset.

**Exemplo:** Com penetração alta, os suportes não soltaram — mas as marcas ficaram fundas e precisaram de massa. Com penetração padrão, os suportes seguraram e as marcas sumiram com lixa.

### Distância entre suportes (Support Spacing)

**Grupo:** Suportes

**O que é:** A distância mínima entre dois suportes, em milímetros. Suportes muito juntos se fundem e viram uma placa (que marca a peça e gasta resina); suportes muito afastados deixam vãos sem apoio (a camada afunda no vão). O automático do Lychee respeita um espaçamento mínimo conforme o preset.

**Quando mexer:** Quase nunca — o automático gerencia. Só ajuste se os suportes estiverem se fundindo uns nos outros.

**Valor inicial:** O padrão do preset.

**Exemplo:** Com densidade alta, os suportes de uma miniatura se fundiram numa placa que marcou a capa. Reduzir a densidade (e aumentar o espaçamento) resolveu — os suportes ficaram separados e as marcas sumiram.

### Altura mínima de suporte (Minimum Support Height)

**Grupo:** Suportes

**O que é:** A altura mínima que um suporte precisa ter para ser gerado — suportes muito curtos (a peça quase encosta na plataforma) são ignorados pelo automático, porque a peça já está quase apoiada. Se um ponto baixo da peça precisar de suporte e o automático ignorar, adicione um manual.

**Quando mexer:** Quando um ponto baixo da peça ficar sem suporte, adicione um suporte manual ali.

**Valor inicial:** O padrão do preset.

**Exemplo:** A borda inferior de uma miniatura, a 1 mm da plataforma, ficou sem suporte automático — o Lychee considerou que ela já estava apoiada. Um suporte manual ali evitou que a borda deformasse.

### Fator de escala da exposição (Exposure Compensation)

**Grupo:** Exposição

**O que é:** Um ajuste fino que multiplica a exposição calculada pelo perfil — usado para compensar uma resina que cura um pouco mais rápido ou mais devagar que o perfil. Na prática, é mais simples ajustar a exposição diretamente em segundos; a compensação é útil quando você quer manter o perfil original intacto e só aplicar um fator.

**Quando mexer:** Quando a calibração mostrar que a exposição certa é 10% maior que a do perfil, aplique 1,1 de compensação — ou ajuste a exposição em segundos, o que for mais claro para você.

**Valor inicial:** 1,0 (sem compensação).

**Exemplo:** Uma garrafa de Standard cinza pediu 2,7 s em vez dos 2,5 s do perfil — uma compensação de 1,08. Ajustar a exposição para 2,7 s deu o mesmo resultado, e ficou mais claro na anotação.

### Tempo de cura da base (Base Cure Time)

**Grupo:** Exposição

**O que é:** Outro nome para a exposição da base (Bottom Exposure Time) em alguns perfis — o tempo que as camadas da base ficam expostas. Ver 'Exposição da base (Bottom Exposure Time)'.

**Quando mexer:** Ver 'Exposição da base'.

**Valor inicial:** 32 s (Mars 5 Ultra, Standard cinza).

**Exemplo:** Ver 'Exposição da base (Bottom Exposure Time)'.

### Número de camadas de base (Base Layer Count)

**Grupo:** Camadas

**O que é:** Outro nome para 'Camadas da base (Bottom Layer Count)' em alguns perfis. Ver essa ficha.

**Quando mexer:** Ver 'Camadas da base'.

**Valor inicial:** 2 camadas.

**Exemplo:** Ver 'Camadas da base (Bottom Layer Count)'.

### Espessura da camada de transição (Transition Layer Thickness)

**Grupo:** Camadas

**O que é:** A espessura das camadas de transição — igual à altura de camada normal (0,05 mm). As camadas de transição não são mais grossas nem mais finas; o que muda nelas é a exposição, não a espessura.

**Quando mexer:** Não se ajusta.

**Valor inicial:** 0,05 mm (igual à altura de camada).

**Exemplo:** As 6 camadas de transição têm 0,05 mm cada, como as normais — a diferença entre elas é só a exposição, que cai de 32 s para 2,5 s.

### Modo de fatiamento (Slicing Mode)

**Grupo:** Fatiar

**O que é:** O modo como o Lychee gera as imagens das camadas: normal (cada camada é a fatia exata do modelo) ou com compensações (o Lychee pode ajustar as bordas para compensar a contração da resina). O modo normal é o padrão e o certo para começar.

**Quando mexer:** Quase nunca — deixe no normal.

**Valor inicial:** Normal.

**Exemplo:** Com o modo normal, um cubo de 20 mm saiu com 20,0 mm. Os modos de compensação só fazem sentido quando você já mediu a contração da sua resina e quer corrigi-la no fatiamento.

### Compensação de contração (Shrinkage Compensation)

**Grupo:** Fatiar

**O que é:** A correção da contração da resina ao curar: a resina encolhe uma fração ao curar, e a peça sai um pouco menor que o modelo. A compensação escala o modelo para cima na exportação, para a peça curada ficar no tamanho certo. A contração da Standard é pequena (menos de 1%), e a maioria das peças não precisa de compensação.

**Quando mexer:** Só para peças mecânicas com medidas exatas, depois de medir a contração real (imprima um cubo, meça, calcule a diferença).

**Valor inicial:** 0% (sem compensação).

**Exemplo:** Um cubo de 20 mm saiu com 19,8 mm — uma contração de 1%. Com compensação de 1%, o próximo cubo saiu com 20,0 mm. Para miniaturas, a diferença é invisível e a compensação não vale a pena.

### Velocidade de impressão (Print Speed)

**Grupo:** Movimento

**O que é:** A velocidade máxima de impressão que a impressora anuncia — 150 mm/h na Mars 5 Ultra. Não é um ajuste do Lychee: é o resultado da altura de camada, da exposição e dos movimentos. O Lychee estima o tempo total; a 'velocidade' é uma consequência, não um parâmetro.

**Quando mexer:** Não se ajusta no Lychee. Para imprimir mais rápido, suba a altura de camada (0,1 mm) ou use uma resina rápida — não force os movimentos.

**Valor inicial:** Calculado (até 150 mm/h na Mars 5 Ultra).

**Exemplo:** Uma miniatura a 0,05 mm imprimiu a cerca de 20 mm/h de altura — longe dos 150 mm/h anunciados, que são o máximo teórico com camadas grossas e resina rápida.

### Tempo de exposição da primeira camada (First Layer Exposure)

**Grupo:** Exposição

**O que é:** A exposição da primeiríssima camada — geralmente igual à exposição da base (32 s). É a camada que gruda tudo na plataforma. Em alguns perfis, a primeira camada tem um valor próprio, maior que as demais da base.

**Quando mexer:** Quando a base descolar na primeira camada, suba a exposição da base (que inclui a primeira).

**Valor inicial:** 32 s (igual à exposição da base).

**Exemplo:** Ver 'Exposição da base (Bottom Exposure Time)'.

### Espessura do filme (Film Thickness)

**Grupo:** Impressora

**O que é:** A espessura do FEP (o filme do tanque) — um dado da impressora, não um ajuste do Lychee. O FEP da Mars 5 Ultra é o filme PFA transparente. A espessura do filme afeta a força de descolamento: filme mais grosso descola com mais força.

**Quando mexer:** Não se ajusta no Lychee. Troque o FEP quando ele ficar opaco ou esticado.

**Valor inicial:** O filme PFA original da Mars 5 Ultra.

**Exemplo:** Um FEP opaco depois de 30 impressões deixou as peças com a base marcada. Trocar o FEP resolveu — as peças voltaram a sair lisas.

### Potência da luz UV (UV Power)

**Grupo:** Impressora

**O que é:** A potência da fonte de luz UV da impressora — um dado do hardware, não um ajuste do Lychee. A Mars 5 Ultra usa uma matriz de LEDs UV de 405 nm com lente Fresnel. A potência é o motivo de a exposição da Mars 5 Ultra (2,5 s) ser tão menor que a das impressoras antigas (8 s): a luz é mais forte e mais uniforme.

**Quando mexer:** Não se ajusta no Lychee. Se a exposição certa da sua impressora for muito diferente da tabela, suspeite da lâmpada (ela enfraquece com o tempo).

**Valor inicial:** O padrão da Mars 5 Ultra (405 nm, COB + Fresnel).

**Exemplo:** Uma impressora com 2 anos de uso pediu 3,5 s onde antes pedia 2,5 s — a lâmpada UV enfraqueceu. A troca da lâmpada (ou do conjunto) trouxe a exposição de volta para 2,5 s.

### Temperatura da resina (Resin Temperature)

**Grupo:** Resina

**O que é:** A temperatura da resina no tanque, em graus Celsius. O ideal é 25 a 30 °C (recomendação da Elegoo). Abaixo de 20 °C, a resina engrossa e a exposição precisa aumentar; acima de 35 °C, ela afina e pode curar demais. O Lychee não mede a temperatura — é você quem mede (com um termômetro na sala) e ajusta a exposição.

**Quando mexer:** Quando a estação mudar, ajuste a exposição: no frio, suba 0,2 a 0,3 s; no calor, desça 0,2 s. Ou aqueça a sala.

**Valor inicial:** 25 a 30 °C (ideal, segundo a Elegoo).

**Exemplo:** No inverno, com a sala a 18 °C, as impressões começaram a falhar. Aquecer a sala para 25 °C resolveu sem mudar nenhum parâmetro — a resina voltou a fluir.

### Viscosidade da resina (Resin Viscosity)

**Grupo:** Resina

**O que é:** A grossura da resina — quanto mais viscosa, mais devagar ela escoa de volta para debaixo da plataforma depois de cada camada. Resinas grossas (ABS-like no frio) precisam de mais tempo de descanso após a retração; resinas finas (Standard no calor) precisam de menos. A viscosidade muda com a temperatura: a mesma resina é grossa no frio e fina no calor.

**Quando mexer:** Não se ajusta diretamente — ajuste o tempo de descanso após a retração conforme a viscosidade (resina grossa: 1 s; resina fina: 0,5 s).

**Valor inicial:** A viscosidade da Standard a 25 °C é o ponto de referência.

**Exemplo:** Uma ABS-like no inverno (18 °C) deixou falhas nas camadas com 0,5 s de descanso. Com 1 s, as falhas sumiram — a resina grossa precisava de mais tempo para voltar.

### Cor da resina (Resin Color)

**Grupo:** Resina

**O que é:** A cor da resina — cinza, branca, preta, translúcida, vermelha, azul e outras. A cor muda a exposição porque o pigmento bloqueia a luz UV: preta precisa de mais exposição, translúcida precisa de menos, cinza é a referência. A cor é um dado do perfil da resina.

**Quando mexer:** Trocou a cor, recalibrou. Nunca copie a exposição da cinza para a preta.

**Valor inicial:** Cinza (a referência deste guia).

**Exemplo:** A Standard preta pediu 3,2 s onde a cinza pedia 2,5 s — o pigmento preto absorve a luz. A translúcida pediu 2,0 s — a luz atravessa.

### Tipo de resina (Resin Type)

**Grupo:** Resina

**O que é:** A categoria da resina — Standard, ABS-like, lavável em água, flexível, calcinável, transparente. Cada tipo tem uma sensibilidade diferente à luz e um comportamento diferente na lavagem e na cura. O tipo é um dado do perfil da resina e define os valores de partida da exposição.

**Quando mexer:** Quando trocar de tipo, troque o perfil junto e calibre com a matriz. Nunca use o perfil da Standard para uma ABS-like.

**Valor inicial:** Standard (a resina deste guia).

**Exemplo:** Uma ABS-like no perfil da Standard saiu subexposta e quebrou na mão. Com o perfil da ABS-like (3,0 s) e uma calibração, a mesma peça saiu resistente.

### Marca da resina (Resin Brand)

**Grupo:** Resina

**O que é:** O fabricante da resina — Elegoo, Anycubic, Siraya Tech, Phrozen e outras. A marca importa porque cada fabricante formula a resina de um jeito: duas resinas 'Standard cinza' de marcas diferentes podem pedir exposições diferentes em 0,5 s. O perfil do Lychee traz a marca junto com o nome.

**Quando mexer:** Quando trocar de marca, calibre de novo — mesmo que o tipo e a cor sejam iguais.

**Valor inicial:** Elegoo (a resina deste guia).

**Exemplo:** Uma Standard cinza de outra marca pediu 2,2 s onde a Elegoo pedia 2,5 s. A diferença é pequena, mas numa miniatura com detalhes finos ela decide se o detalhe aparece ou some.

### Tamanho do arquivo (File Size)

**Grupo:** Exportar

**O que é:** O tamanho do arquivo `.ctb` exportado, em megabytes. Ele cresce com o número de camadas e com a complexidade das imagens. Um `.ctb` de uma miniatura tem poucos megabytes; o de um busto alto pode ter centenas. Se o arquivo for grande demais para o pendrive ou para a memória da impressora, reduza a altura de camada para 0,05 mm ou divida a peça.

**Quando mexer:** Confira antes de copiar para o pendrive. Se o pendrive estiver cheio, o arquivo copia pela metade e a impressora lê um arquivo corrompido.

**Valor inicial:** Calculado pelo Lychee na exportação.

**Exemplo:** Um busto de 150 mm gerou um `.ctb` de 400 MB — grande demais para o pendrive velho de 256 MB. Trocar o pendrive resolveu.

### Nome do arquivo (File Name)

**Grupo:** Exportar

**O que é:** O nome do arquivo `.ctb` exportado. Use nomes curtos, sem acento, sem espaço e sem caracteres especiais — algumas impressoras não leem nomes longos ou com acento no visor. O padrão deste guia é 'peça_data.ctb' (exemplo: 'guerreiro-28mm_2026-12-29.ctb').

**Quando mexer:** Sempre: renomeie antes de copiar para o pendrive, se o nome automático tiver acento ou for muito longo.

**Valor inicial:** Nome curto, sem acento (exemplo: 'guerreiro-28mm.ctb').

**Exemplo:** Um arquivo chamado 'Miniatura do Guerreiro — versão final (2).ctb' não apareceu na impressora. Renomear para 'guerreiro.ctb' resolveu.

### Pasta de projetos (Project Folder)

**Grupo:** Preferências

**O que é:** A pasta onde o Lychee salva os projetos (`.lys`) por padrão. Escolha uma pasta com backup — o `.lys` é o seu trabalho, e refazer suportes do zero dói. O ideal é uma pasta por projeto, com o `.lys`, o `.ctb` e uma anotação (resina, exposição, resultado).

**Quando mexer:** Configure no primeiro dia (Preferências) e não mude depois — a consistência é o que permite achar os projetos.

**Valor inicial:** Uma pasta com backup (exemplo: Documentos/Impressao3D/Projetos).

**Exemplo:** Um projeto salvo na pasta padrão foi perdido numa reinstalação. Depois disso, todos os projetos vão para uma pasta com backup automático — e nunca mais se perdeu um `.lys`.

### Idioma (Language)

**Grupo:** Preferências

**O que é:** O idioma da interface do Lychee. A versão 8.0.8 tem interface em português (Brasil) — escolha 'Português' nas preferências se ainda estiver em inglês. Os nomes dos parâmetros neste guia são os nomes em português do Lychee, com o nome original em inglês entre parênteses.

**Quando mexer:** Configure no primeiro dia.

**Valor inicial:** Português (Brasil).

**Exemplo:** Com a interface em português, os nomes dos menus deste guia batem com a tela. Em inglês, os nomes são os que aparecem entre parênteses nas fichas do Apêndice A.

### Unidades (Units)

**Grupo:** Preferências

**O que é:** As unidades de medida do Lychee — milímetros para as dimensões e segundos para os tempos. É o padrão da impressão 3D e o único que este guia usa. Se as suas medidas aparecerem em polegadas, troque nas preferências.

**Quando mexer:** Configure no primeiro dia: milímetros, sempre.

**Valor inicial:** Milímetros (mm) e segundos (s).

**Exemplo:** Um modelo que chegou com 508 mm estava em polegadas (20 polegadas = 508 mm). Com as unidades em milímetros e a escala corrigida, o cubo voltou para 20 mm.

### Qualidade da pré-visualização (Preview Quality)

**Grupo:** Preferências

**O que é:** A qualidade da vista 3D e da pré-visualização de camadas. Em computadores fracos, baixe a qualidade — o fatiamento continua igual, só a tela fica mais leve. Em computadores bons, deixe alta para ver os detalhes.

**Quando mexer:** Quando o Lychee ficar lento ao girar a peça, baixe a qualidade da pré-visualização.

**Valor inicial:** Alta (computadores bons); média ou baixa (computadores fracos).

**Exemplo:** Num computador sem GPU dedicada, a vista 3D travava ao girar uma miniatura detalhada. Baixar a qualidade da pré-visualização resolveu — e o fatiamento não mudou.

### Avisos (Warnings)

**Grupo:** Preferências

**O que é:** Os avisos que o Lychee mostra — ilha sem suporte, modelo fora da área, exposição fora do usual. Deixe ligados: eles são chatos e salvam impressões. Desligar os avisos para 'não ser incomodado' é o jeito mais rápido de imprimir uma peça com uma ilha esquecida.

**Quando mexer:** Deixe ligados, sempre.

**Valor inicial:** Ligados.

**Exemplo:** Um aviso de 'modelo fora da área' ignorado virou uma miniatura cortada ao meio na impressão — a metade fora da mesa simplesmente não existiu no arquivo.

### Salvamento automático (Autosave)

**Grupo:** Preferências

**O que é:** O salvamento automático da cena, que a 8.0.7 trouxe para o caso de desligamento forçado. O Lychee salva a cena antes de um desligamento forçado, para você não perder o trabalho. Mas não confie nisso como backup: salve com Ctrl+S sempre que terminar uma etapa.

**Quando mexer:** Deixe ligado. E salve manualmente mesmo assim.

**Valor inicial:** Ligado.

**Exemplo:** Uma queda de energia no meio dos suportes não perdeu o trabalho — o salvamento automático recuperou a cena. Mas o `.lys` só existia porque o projeto tinha sido salvo manualmente antes.

### Atraso de luz (Light-off Delay)

**Grupo:** Descanso

**O que é:** O tempo, em segundos, que a luz fica apagada entre o fim de uma camada e o começo da próxima — o tempo que a impressora espera com a tela escura enquanto a plataforma se move. É outro nome para os tempos de descanso, usado por algumas impressoras e perfis. O valor total do atraso é a soma dos descansos (antes da exposição, após o descolamento, após a retração).

**Quando mexer:** Quando as camadas saírem com falhas, aumente o atraso total em 0,5 s. Quando a impressão demorar demais, confira se o atraso não está alto demais.

**Valor inicial:** 0,5 s no total (o descanso após a retração, no padrão da Mars 5 Ultra).

**Exemplo:** Ver 'Tempo de descanso após retração (Rest Time After Retract)'.

### Atraso de luz da base (Bottom Light-off Delay)

**Grupo:** Descanso

**O que é:** O tempo que a luz fica apagada entre as camadas da base — geralmente maior que o das camadas normais, porque a base é mais grossa e a resina precisa de mais tempo para assentar. Na Mars 5 Ultra, o padrão é o mesmo dos descansos normais.

**Quando mexer:** Quase nunca — deixe no padrão do perfil.

**Valor inicial:** O padrão do perfil da Mars 5 Ultra.

**Exemplo:** Ver 'Tempo de descanso após retração (Rest Time After Retract)'.

### Altura de retração (Retract Height)

**Grupo:** Movimento

**O que é:** A altura até onde a plataforma desce de volta depois de subir para descolar — geralmente a altura da próxima camada (a plataforma volta para a posição de impressão). Em impressoras com lift, a retração é o movimento de descida; a altura é a posição da camada seguinte.

**Quando mexer:** Não se ajusta diretamente — é consequência da altura de camada.

**Valor inicial:** A posição da próxima camada (calculada pelo Lychee).

**Exemplo:** Numa impressão a 0,05 mm, a plataforma desce 0,05 mm a menos a cada camada — a retração é o retorno à posição de impressão, não um ajuste.

### Segunda elevação (Second Lift Height)

**Grupo:** Movimento

**O que é:** Em impressoras com lift em dois estágios, a segunda elevação é um movimento extra, mais curto, depois da primeira elevação — para terminar de descolar a camada com menos força. Na Mars 5 Ultra (tilt release), não se aplica.

**Quando mexer:** Só em impressoras com lift em dois estágios, quando a camada não descolar por inteiro na primeira elevação.

**Valor inicial:** Não se aplica à Mars 5 Ultra (tilt release).

**Exemplo:** Numa impressora com lift em dois estágios, a primeira elevação descola 90% da camada e a segunda termina o trabalho com um movimento curto — sem a segunda, a borda da camada ficava grudada.

### Velocidade do motor (Motor Speed)

**Grupo:** Movimento

**O que é:** A velocidade do motor do eixo Z, em milímetros por minuto, nas impressoras que permitem ajustar. É o limite físico do movimento da plataforma — subir ou descer mais rápido que o motor permite faz o motor 'pular passos' e a camada sair na altura errada. O Lychee usa os limites do perfil da impressora.

**Quando mexer:** Nunca mexa sem o manual da impressora — o valor certo é o do fabricante.

**Valor inicial:** O padrão do perfil da Mars 5 Ultra.

**Exemplo:** Uma impressora com a velocidade do motor dobrada começou a 'pular passos' e as camadas saíram com alturas irregulares. Voltar ao padrão do perfil resolveu.

### Conexão dos suportes (Support Connection)

**Grupo:** Suportes

**O que é:** O jeito que os suportes se ligam uns aos outros — isolados (cada suporte sozinho) ou conectados (os suportes se ligam por travessas, formando uma estrutura). Suportes conectados são mais rígidos (não balançam) e seguram melhor peças altas, mas gastam mais resina e são mais difíceis de remover.

**Quando mexer:** Para peças altas (mais de 80 mm), conecte os suportes. Para miniaturas, deixe isolados.

**Valor inicial:** Isolados (miniaturas); conectados (peças altas).

**Exemplo:** Num busto de 80 mm com suportes isolados, os suportes longos balançaram e a peça deformou. Conectar os suportes com travessas resolveu — a estrutura ficou rígida.

### Ramificação (Branching)

**Grupo:** Suportes

**O que é:** A divisão de um suporte grosso em vários galhos finos perto da peça — o formato de árvore. A ramificação permite segurar vários pontos com um único tronco. O Lychee controla quantas vezes cada suporte se ramifica e o ângulo dos galhos.

**Quando mexer:** Para miniaturas, deixe a ramificação ligada (é o padrão dos suportes em árvore). Para peças pesadas, use menos ramificação e mais pilares retos.

**Valor inicial:** Ligada (suportes em árvore).

**Exemplo:** Uma miniatura com ramificação teve 12 pontos de apoio com 3 troncos. Sem ramificação, os mesmos 12 pontos precisariam de 12 pilares — e a remoção levaria o triplo do tempo.

### Formato do contato (Contact Shape)

**Grupo:** Suportes

**O que é:** O formato da ponta do suporte onde ela toca a peça: esfera (o padrão, que distribui a força) ou cone (que penetra menos e sai mais limpo). A esfera segura melhor; o cone marca menos. O Lychee permite escolher por preset.

**Quando mexer:** Use esfera para pontos de carga e cone para detalhes finos onde a marca precisa ser mínima.

**Valor inicial:** Esfera (padrão).

**Exemplo:** Com ponta em cone no rosto, a marca ficou menor que com a esfera — mas o suporte soltou numa miniatura pesada. Esfera no corpo, cone no rosto: o equilíbrio certo.

### Aderência da base à plataforma (Base Plate Adhesion)

**Grupo:** Suportes

**O que é:** O conjunto de ajustes que fazem a base grudar na plataforma: a exposição da base, o número de camadas da base e a área da base (raft). Se a aderência falhar, a peça descola; se for forte demais, a base não sai. É o equilíbrio entre a exposição da base (32 s) e a área do raft.

**Quando mexer:** Quando a peça descolar, suba a exposição da base ou aumente a área do raft. Quando a base não sair, desça a exposição.

**Valor inicial:** Exposição da base 32 s, 2 camadas, raft padrão.

**Exemplo:** Ver 'Exposição da base (Bottom Exposure Time)' e 'Tipo de base (Base Type)'.

### Deslocamento do raft (Raft Offset)

**Grupo:** Suportes

**O que é:** A distância, em milímetros, entre a borda da peça (projetada na plataforma) e a borda do raft. Um offset maior faz um raft maior, que distribui melhor a força; um offset menor economiza resina. O padrão do Lychee deixa uma margem de alguns milímetros ao redor da projeção da peça.

**Quando mexer:** Quando a peça descolar nas bordas, aumente o offset. Quando a resina do raft estiver pesando no custo, diminua.

**Valor inicial:** O padrão do preset (alguns milímetros de margem).

**Exemplo:** Um busto com raft sem margem descolou nas bordas — a força concentrou na borda da peça. Aumentar o offset em 3 mm resolveu.

### Deslocamento da escavação (Hollowing Offset)

**Grupo:** Escavação

**O que é:** A distância, em milímetros, entre a superfície externa da peça e o início da cavidade — é o mesmo que a espessura da parede, visto pelo outro lado. O Lychee usa o offset para calcular a cavidade: a parede é o offset. Ver 'Espessura da parede (Wall Thickness)'.

**Quando mexer:** Ver 'Espessura da parede'.

**Valor inicial:** 2 mm.

**Exemplo:** Ver 'Espessura da parede (Wall Thickness)'.

### Posição do dreno (Drain Hole Position)

**Grupo:** Escavação

**O que é:** O lugar onde o dreno é furado — escolhido por você, clicando na superfície da peça. O Lychee mostra a cavidade em corte para você escolher o ponto mais baixo da cavidade (durante a impressão). Um dreno no lugar errado não drena: ele precisa estar no ponto mais baixo e abrir para dentro da cavidade.

**Quando mexer:** Sempre: escolha o ponto mais baixo da cavidade, num lugar escondido (sola do pé, debaixo da base).

**Valor inicial:** Ponto mais baixo da cavidade, lugar escondido.

**Exemplo:** Ver Capítulo 5, seção 5.4: um dreno furado no ponto alto da cavidade não drenou nada — a resina ficou presa embaixo. Furar no ponto baixo resolveu.

### Imagem da camada (Layer Image)

**Grupo:** Fatiar

**O que é:** A imagem em preto e branco que a tela LCD projeta para cada camada: branco onde a resina cura, preto onde não cura, cinza nas bordas (se o anti-aliasing estiver ligado). É o que a pré-visualização mostra, camada por camada. A imagem da camada é o produto final do fatiamento — tudo o mais (suportes, exposição, orientação) existe para gerar essas imagens.

**Quando mexer:** Confira na pré-visualização antes de exportar: ilhas, camadas gigantes e suportes finos demais aparecem na imagem da camada.

**Valor inicial:** Gerada pelo Lychee no fatiamento.

**Exemplo:** Uma ilha que não aparecia na vista 3D apareceu na imagem da camada 120 como uma mancha branca isolada — e foi o aviso que salvou a impressão.

### Pré-visualização do fatiamento (Slicing Preview)

**Grupo:** Fatiar

**O que é:** A vista camada por camada depois do fatiamento, com o controle deslizante e os modos de vista (imagem da camada, vista 3D progressiva, corte). Ver Capítulo 2, seções 2.10 e 2.11, e Capítulo 9, seção 9.2.

**Quando mexer:** Sempre: percorra a pré-visualização do começo ao fim antes de exportar.

**Valor inicial:** Disponível após o fatiamento (aba Slice).

**Exemplo:** Ver Capítulo 9, seção 9.2.

### Tolerância de ilha (Island Tolerance)

**Grupo:** Suportes

**O que é:** O tamanho mínimo, em milímetros, que uma região precisa ter para o detector de ilhas marcá-la. Ilhas menores que a tolerância são ignoradas (o detector considera que são pequenas demais para importar). Uma tolerância alta deixa passar ilhas pequenas que viram flocos; uma tolerância baixa marca até poeira do modelo.

**Quando mexer:** Deixe no padrão. Se o detector marcar ilhas demais (falsos positivos), suba a tolerância um pouco.

**Valor inicial:** O padrão do Lychee.

**Exemplo:** Com a tolerância no padrão, o detector marcou 3 ilhas reais numa miniatura. Com a tolerância baixa, ele marcou 15 — a maioria poeira do modelo, que não precisava de suporte.

### Altura de camada adaptativa (Adaptive Layer Height)

**Grupo:** Camadas

**O que é:** Um recurso de alguns fatiadores que varia a altura de camada conforme a geometria (camadas finas onde há detalhe, grossas onde não há). O Lychee 8.0.8 não expõe altura de camada adaptativa no fluxo padrão — a altura é única para a impressão inteira. Se precisar de detalhe variável, fatie a peça em duas impressões (o detalhe fino separado).

**Quando mexer:** Não se aplica ao fluxo padrão do Lychee 8.0.8.

**Valor inicial:** Altura única (0,05 mm).

**Exemplo:** Uma peça com detalhe fino só no rosto e o resto liso foi impressa a 0,05 mm inteira — o rosto ficou bom e o resto levou o tempo de 0,05 mm. A alternativa (duas impressões) economizaria tempo, mas complicaria a montagem.

### Tempo de impressão por camada (Time Per Layer)

**Grupo:** Exposição

**O que é:** O tempo total de cada camada: a exposição mais os movimentos e os descansos. Na Mars 5 Ultra, a 0,05 mm, com 2,5 s de exposição e 0,5 s de descanso, cada camada leva cerca de 4 a 5 segundos — e uma miniatura de 600 camadas leva 40 a 50 minutos só de camadas, mais os movimentos. É o tempo por camada que define o tempo total da impressão.

**Quando mexer:** Não se ajusta diretamente — é a soma da exposição, dos movimentos e dos descansos.

**Valor inicial:** Cerca de 4 a 5 s por camada (Mars 5 Ultra, 0,05 mm, Standard cinza).

**Exemplo:** Uma miniatura de 600 camadas a 4,5 s por camada leva 45 minutos de camadas. Com 3 s de exposição (em vez de 2,5 s), o tempo por camada vai para 5 s e a impressão para 50 minutos.

### Contagem de camadas (Layer Count)

**Grupo:** Fatiar

**O que é:** O número total de camadas da impressão — a altura da peça dividida pela altura de camada. O Lychee mostra na barra de status depois do fatiamento. É o número que define o tempo e o risco: mais camadas, mais tempo e mais chances de uma camada falhar.

**Quando mexer:** Confira depois do fatiamento: uma miniatura de 30 mm a 0,05 mm tem 600 camadas. Se o número for muito diferente, confira a altura de camada e a orientação.

**Valor inicial:** Calculado pelo Lychee (altura / altura de camada).

**Exemplo:** Uma miniatura de 30 mm a 0,05 mm tem 600 camadas. A mesma miniatura a 0,03 mm tem 1.000 — e o tempo quase dobra.

### Espessura da camada de base (Base Layer Thickness)

**Grupo:** Camadas

**O que é:** Ver 'Altura de camada da base (Bottom Layer Height)'.

**Quando mexer:** Ver 'Altura de camada da base'.

**Valor inicial:** 0,05 mm.

**Exemplo:** Ver 'Altura de camada da base (Bottom Layer Height)'.

### Força de sucção (Suction Force)

**Grupo:** Movimento

**O que é:** A força que gruda a camada curada no filme a cada camada — proporcional à área da camada. Camadas grandes geram muita sucção; camadas pequenas, pouca. A sucção é o motivo de inclinar a peça (para reduzir a área de cada camada) e de usar o tilt release (para descolar com menos força). Não é um parâmetro ajustável — é uma consequência da geometria e do movimento.

**Quando mexer:** Reduza inclinando a peça (30 a 45 graus) e usando o preset de suporte adequado. Se a peça descolar, a sucção venceu a aderência — incline mais ou suba a exposição da base.

**Valor inicial:** Consequência da geometria (não ajustável diretamente).

**Exemplo:** Uma base de 40 mm reta gerou sucção suficiente para descolar a peça. A 35 graus, a maior camada caiu para um terço da área — e a peça imprimiu.

### Área da camada (Layer Area)

**Grupo:** Fatiar

**O que é:** A área, em milímetros quadrados, de cada camada — o quanto da tela acende naquela camada. O Lychee mostra a área da camada atual na pré-visualização. A maior camada da peça é o número que importa: se ela for maior que metade da mesa, a sucção é alta e a peça precisa de mais inclinação.

**Quando mexer:** Confira na pré-visualização: a maior camada deve ser uma fração da área da mesa. Se for maior que metade, incline mais a peça.

**Valor inicial:** Calculado pelo Lychee (pré-visualização).

**Exemplo:** Uma miniatura reta tinha a maior camada com 1.200 mm² (quase toda a mesa de 11.900 mm²). Inclinada a 35 graus, a maior camada caiu para 300 mm² — e a sucção caiu junto.

### Tempo de exposição da resina (Resin Exposure Time)

**Grupo:** Exposição

**O que é:** Ver 'Exposição normal (Exposure Time)'.

**Quando mexer:** Ver 'Exposição normal'.

**Valor inicial:** 2,5 s (Standard cinza, Mars 5 Ultra, 0,05 mm).

**Exemplo:** Ver 'Exposição normal (Exposure Time)'.

### Número de transições (Transition Count)

**Grupo:** Camadas

**O que é:** Ver 'Camadas de transição (Transition Layer Count)'.

**Quando mexer:** Ver 'Camadas de transição'.

**Valor inicial:** 6 camadas.

**Exemplo:** Ver 'Camadas de transição (Transition Layer Count)'.

### Altura do modelo (Model Height)

**Grupo:** Preparar

**O que é:** A altura do modelo na mesa, em milímetros — a dimensão em Z depois da orientação. É a altura que define o número de camadas e o tempo de impressão. O Lychee mostra as dimensões do modelo selecionado na barra de status e no painel Prepare.

**Quando mexer:** Confira antes de fatiar: a altura é o que define o tempo. Uma peça de 150 mm leva 5 vezes mais que uma de 30 mm, na mesma altura de camada.

**Valor inicial:** A altura do modelo após a orientação.

**Exemplo:** Uma miniatura de 28 mm em pé tem 28 mm de altura e 560 camadas. Deitada, tem 12 mm de altura e 240 camadas — mas os suportes ficam no rosto. A orientação decide a altura, e a altura decide o tempo.

### Largura do modelo (Model Width)

**Grupo:** Preparar

**O que é:** A largura do modelo na mesa, em milímetros — a dimensão em X depois da orientação. O Lychee mostra no painel Prepare. A largura e a profundidade definem se o modelo cabe na mesa e quantos modelos cabem juntos.

**Quando mexer:** Confira antes de fatiar: se a largura passar de 153 mm (Mars 5 Ultra), o modelo não cabe.

**Valor inicial:** A largura do modelo após a orientação.

**Exemplo:** Dez miniaturas de 30 mm de largura não cabem lado a lado numa mesa de 153 mm — cabem 5 por fileira, em 2 fileiras.

### Profundidade do modelo (Model Depth)

**Grupo:** Preparar

**O que é:** A profundidade do modelo na mesa, em milímetros — a dimensão em Y depois da orientação. Ver 'Largura do modelo (Model Width)'.

**Quando mexer:** Confira antes de fatiar: se a profundidade passar de 77 mm (Mars 5 Ultra), o modelo não cabe.

**Valor inicial:** A profundidade do modelo após a orientação.

**Exemplo:** Ver 'Largura do modelo (Model Width)'.

### Rotação em X (Rotate X)

**Grupo:** Preparar

**O que é:** A rotação do modelo no eixo X, em graus — é a inclinação 'para frente e para trás'. É o primeiro giro da orientação: 30 graus em X inclina a peça e reduz a área das camadas. Ver Capítulo 3, seção 3.5.

**Quando mexer:** Digite o valor em vez de arrastar: 30 graus em X é o ponto de partida.

**Valor inicial:** 30 graus (ponto de partida).

**Exemplo:** Ver Capítulo 3, seção 3.5.

### Rotação em Y (Rotate Y)

**Grupo:** Preparar

**O que é:** A rotação do modelo no eixo Y, em graus — a inclinação 'para os lados'. É o segundo giro da orientação, depois do X: se ainda houver uma área grande e plana virada para baixo, some 10 a 15 graus em Y. Ver Capítulo 3, seção 3.5.

**Quando mexer:** Digite o valor: 0 a 15 graus em Y, depois dos 30 graus em X.

**Valor inicial:** 0 a 15 graus.

**Exemplo:** Ver Capítulo 3, seção 3.5.

### Rotação em Z (Rotate Z)

**Grupo:** Preparar

**O que é:** A rotação do modelo no eixo Z, em graus — o giro sobre ele mesmo, sem inclinar. Serve para colocar o detalhe importante para o lado certo e para distribuir os suportes. Ver Capítulo 3, seção 3.5.

**Quando mexer:** Gire em Z até o rosto (ou o detalhe) ficar para cima e para o lado sem suportes.

**Valor inicial:** O valor que deixa o detalhe para cima.

**Exemplo:** Ver Capítulo 3, seção 3.5.

### Posição em X (Position X)

**Grupo:** Preparar

**O que é:** A posição do modelo na mesa, no eixo X, em milímetros. O centro da mesa é 0. O Lychee mostra no painel Prepare. Use para distribuir os modelos na mesa sem sobreposição — ou use o botão Organizar, que faz isso automaticamente.

**Quando mexer:** Digite o valor para posicionar com precisão, ou arraste na tela para ajuste rápido.

**Valor inicial:** 0 (centro da mesa).

**Exemplo:** Dois modelos no mesmo X e Y se sobrepõem — e o fatiador funde os dois num só. Organizar distribui sem sobreposição.

### Posição em Y (Position Y)

**Grupo:** Preparar

**O que é:** A posição do modelo na mesa, no eixo Y, em milímetros. Ver 'Posição em X (Position X)'.

**Quando mexer:** Ver 'Posição em X'.

**Valor inicial:** 0 (centro da mesa).

**Exemplo:** Ver 'Posição em X (Position X)'.

### Posição em Z (Position Z)

**Grupo:** Preparar

**O que é:** A altura do modelo em relação à plataforma, em milímetros. Em resina, o modelo deve encostar na plataforma (Z = 0) ou estar apoiado nos suportes — um modelo flutuando sem suporte é um modelo no fundo do tanque. O Lychee coloca o modelo na plataforma por padrão.

**Quando mexer:** Deixe em 0 (na plataforma), salvo se o modelo for suspenso por suportes altos — e, nesse caso, confira os suportes.

**Valor inicial:** 0 (na plataforma).

**Exemplo:** Um modelo com Z = 5 mm e sem suportes embaixo imprimiu 5 mm de nada — as primeiras camadas curaram soltas e viraram flocos no tanque.

### Espelhamento (Mirror)

**Grupo:** Preparar

**O que é:** A inversão do modelo num eixo — o espelho. Serve para pares (mão esquerda e direita, sapato esquerdo e direito) e para corrigir um modelo que veio espelhado do programa de modelagem. O Lychee espelha no eixo escolhido, sem mudar a escala.

**Quando mexer:** Quando precisar do par simétrico de uma peça, espelhe em vez de modelar de novo.

**Valor inicial:** Sem espelhamento (padrão).

**Exemplo:** Uma mão direita espelhada virou a mão esquerda — e o par imprimiu junto, na mesma impressão, sem modelar nada.

### Organizar (Arrange)

**Grupo:** Preparar

**O que é:** A distribuição automática dos modelos na mesa, sem sobreposição. O Lychee organiza por área ocupada, não por altura de suporte — depois de organizar, confira se nenhum modelo ficou colado na borda da mesa e se os suportes não se cruzam.

**Quando mexer:** Sempre que houver mais de um modelo na cena, organize antes de gerar os suportes.

**Valor inicial:** Organizado sem sobreposição.

**Exemplo:** Dez miniaturas organizadas automaticamente ficaram sem sobreposição — mas duas ficaram coladas na borda e os suportes saíram da área. Afastar 5 mm da borda resolveu.

### Centralizar (Center)

**Grupo:** Preparar

**O que é:** Levar o modelo selecionado para o centro da plataforma (X = 0, Y = 0). É o ponto de partida para posicionar: centralize primeiro, depois distribua os outros modelos ao redor.

**Quando mexer:** Sempre que importar um modelo novo, centralize antes de orientar.

**Valor inicial:** Centro da mesa (0, 0).

**Exemplo:** Um modelo importado fora do centro fatiou com metade fora da mesa — e a impressão saiu cortada. Centralizar antes de fatiar resolveu.

### Duplicar (Duplicate)

**Grupo:** Preparar

**O que é:** Copiar o modelo selecionado, com a mesma orientação e os mesmos suportes (conforme o contexto). É o jeito de encher a plataforma com peças iguais: duplique 9 vezes e organize — dez miniaturas no mesmo tempo que uma.

**Quando mexer:** Quando for imprimir várias cópias da mesma peça, duplique em vez de importar o arquivo 10 vezes.

**Valor inicial:** Uma cópia por vez (Ctrl+D).

**Exemplo:** Uma miniatura duplicada 9 vezes e organizada imprimiu 10 cópias em 2 horas — o mesmo tempo de uma cópia sozinha.

### Deletar (Delete)

**Grupo:** Preparar

**O que é:** Remover o modelo selecionado da cena (tecla Delete). Não confundir com apagar suportes: deletar o modelo tira a peça inteira, com os suportes dela.

**Quando mexer:** Quando um modelo não for mais imprimir, delete da cena antes de fatiar — um modelo esquecido na cena vai para o arquivo exportado.

**Valor inicial:** Modelo removido da cena.

**Exemplo:** Uma miniatura esquecida num canto da cena foi junto no arquivo exportado — e imprimiu uma peça que ninguém queria, gastando resina.

### Visibilidade (Visibility)

**Grupo:** Preparar

**O que é:** O ícone de olho na lista de objetos: mostra ou esconde o modelo na área 3D, sem tirá-lo da cena. Um modelo escondido não é fatiado nem exportado — é o jeito de testar uma peça sem tirá-la do projeto.

**Quando mexer:** Quando quiser fatiar só parte da cena, esconda os outros modelos em vez de deletá-los.

**Valor inicial:** Visível (padrão).

**Exemplo:** Esconder 9 das 10 miniaturas permitiu fatiar só uma para testar a exposição — sem deletar as outras 9 do projeto.

### Nome do objeto (Object Name)

**Grupo:** Preparar

**O que é:** O nome do modelo na lista de objetos — por padrão, o nome do arquivo. Renomeie quando a cena tiver vários modelos iguais: 'guerreiro-01', 'guerreiro-02'. Quando uma peça falhar, você sabe qual foi.

**Quando mexer:** Renomeie sempre que houver mais de um modelo igual na cena.

**Valor inicial:** O nome do arquivo.

**Exemplo:** Ver Capítulo 2, seção 2.6.

### Cor do modelo (Object Color)

**Grupo:** Preparar

**O que é:** A cor com que o modelo aparece na área 3D — só visual, não afeta a impressão. Serve para distinguir os modelos na cena (cada um com uma cor) e para simular a cor da resina.

**Quando mexer:** Use cores diferentes para modelos diferentes na mesma cena — fica mais fácil selecionar o certo na lista.

**Valor inicial:** A cor padrão do Lychee.

**Exemplo:** Dez miniaturas com a mesma cor são difíceis de distinguir na tela. Com uma cor por fileira, a seleção ficou imediata.

### Opacidade (Opacity)

**Grupo:** Preparar

**O que é:** A transparência do modelo na área 3D — útil para ver os suportes internos e a cavidade através da parede. O Lychee permite deixar o modelo semitransparente para conferir o interior sem usar o corte.

**Quando mexer:** Quando quiser ver os suportes internos ou a escavação sem cortar a peça, baixe a opacidade.

**Valor inicial:** Opaco (100%).

**Exemplo:** Com opacidade em 50%, os suportes internos de uma peça oca apareceram através da parede — e um suporte que atravessava a cavidade foi visto e removido.

### Modo de exibição (Display Mode)

**Grupo:** Vista

**O que é:** O modo como a área 3D desenha a cena: sólido (o padrão, com luz e sombra), aramado (só as arestas, para ver a malha) ou raio-X (transparente, para ver o interior). O modo aramado mostra se o modelo tem triângulos demais; o raio-X mostra os suportes internos.

**Quando mexer:** Use o sólido para trabalhar, o aramado para conferir a malha e o raio-X para conferir o interior.

**Valor inicial:** Sólido.

**Exemplo:** No modo aramado, um modelo com 2 milhões de triângulos mostrou a malha densa demais — simplificar para 200 mil triângulos deixou o fatiamento 5 vezes mais rápido, sem perder detalhe visível.

### Grade (Grid)

**Grupo:** Vista

**O que é:** A grade de referência da mesa, em milímetros. Serve para estimar tamanhos na tela: cada quadrado da grade tem um tamanho conhecido. A grade não afeta a impressão — é só referência visual.

**Quando mexer:** Deixe ligada. Desligue só para capturas limpas.

**Valor inicial:** Ligada.

**Exemplo:** Com a grade ligada, um cubo de 20 mm ocupa 2 quadrados de 10 mm — a conferência visual é imediata, sem medir.

### Eixo (Axis)

**Grupo:** Vista

**O que é:** Os eixos X (vermelho), Y (verde) e Z (azul) mostrados na área 3D. Servem para orientar os giros: girar em X inclina para frente, em Y para o lado, em Z sobre si mesmo.

**Quando mexer:** Deixe ligados até decorar os eixos.

**Valor inicial:** Ligados.

**Exemplo:** Confundir X com Y na rotação é o erro mais comum de quem começa — com os eixos visíveis, o giro certo fica óbvio.

### Zoom (Zoom)

**Grupo:** Vista

**O que é:** A aproximação da câmera, controlada pela roda do mouse. O zoom foca no cursor — aponte para o detalhe antes de girar a roda. O zoom não muda o modelo, só a vista.

**Quando mexer:** Aponte para o detalhe antes de dar zoom: o Lychee foca onde o cursor está.

**Valor inicial:** A vista inteira (F para enquadrar).

**Exemplo:** Dar zoom com o cursor no canto da tela joga a câmera para o canto. Com o cursor no detalhe, o zoom vai direto para ele.

### Pan (Pan)

**Grupo:** Vista

**O que é:** O deslocamento da câmera (mover a vista), com o botão direito arrastando ou Shift + botão esquerdo. O pan não move o modelo — move a câmera.

**Quando mexer:** Quando o modelo sair da tela ao girar, use o pan para trazê-lo de volta — ou pressione F para enquadrar tudo.

**Valor inicial:** A vista centrada (F).

**Exemplo:** Ver Capítulo 2, seção 2.3.

### Órbita (Orbit)

**Grupo:** Vista

**O que é:** O giro da câmera ao redor da cena, com o botão esquerdo arrastando. É o movimento básico para olhar a peça de todos os lados — e o que mais se usa no Lychee, junto com o zoom.

**Quando mexer:** Gire a peça e olhe de baixo para cima depois dos suportes: é de baixo que as ilhas aparecem.

**Valor inicial:** A vista padrão.

**Exemplo:** Ver Capítulo 2, seção 2.3.

### Fatiar (Slice)

**Grupo:** Fatiar

**O que é:** O cálculo de cada camada da peça — o botão grande da aba Slice. Gera as imagens das camadas e a estimativa de tempo e resina. Ver Capítulo 9, seção 9.1.

**Quando mexer:** Sempre que mudar a orientação, os suportes, a escavação ou a exposição, fatie de novo.

**Valor inicial:** Disponível quando a cena tem pelo menos um modelo.

**Exemplo:** Ver Capítulo 9, seção 9.1.

### Exportar (Export)

**Grupo:** Exportar

**O que é:** A geração do arquivo de impressão (`.ctb`) na aba Export. Só habilita depois do fatiamento. No Lite, mostra um anúncio antes de liberar o arquivo. Ver Capítulo 9, seção 9.4.

**Quando mexer:** Depois do fatiamento e do Final Check verde.

**Valor inicial:** Disponível após o fatiamento.

**Exemplo:** Ver Capítulo 9, seção 9.4.

### Salvar (Save)

**Grupo:** Arquivo

**O que é:** Salvar o projeto como `.lys` (Ctrl+S). Ver Capítulo 2, seção 2.14.

**Quando mexer:** Sempre que terminar uma etapa.

**Valor inicial:** Ctrl+S.

**Exemplo:** Ver Capítulo 2, seção 2.14.

### Abrir (Open)

**Grupo:** Arquivo

**O que é:** Abrir um projeto `.lys` (Ctrl+O) ou importar um modelo. Ver Apêndice C, seção C.1.

**Quando mexer:** Quando for retomar um projeto ou começar um novo.

**Valor inicial:** Ctrl+O.

**Exemplo:** Ver Apêndice C, seção C.1.

### Desfazer (Undo)

**Grupo:** Editar

**O que é:** Desfazer a última ação (Ctrl+Z). Ver Capítulo 2, seção 2.17.

**Quando mexer:** Quando experimentar uma orientação ou um suporte e quiser voltar atrás.

**Valor inicial:** Ctrl+Z.

**Exemplo:** Ver Capítulo 2, seção 2.17.

### Refazer (Redo)

**Grupo:** Editar

**O que é:** Refazer a ação desfeita (Ctrl+Y).

**Quando mexer:** Quando desfizer demais e quiser voltar para frente.

**Valor inicial:** Ctrl+Y.

**Exemplo:** Ver Capítulo 2, seção 2.17.

### Copiar (Copy)

**Grupo:** Editar

**O que é:** Copiar o modelo selecionado (Ctrl+C). Ver Apêndice C, seção C.1.

**Quando mexer:** Quando for duplicar um modelo com os suportes.

**Valor inicial:** Ctrl+C.

**Exemplo:** Ver Apêndice C, seção C.1.

### Colar (Paste)

**Grupo:** Editar

**O que é:** Colar o modelo copiado (Ctrl+V).

**Quando mexer:** Depois de copiar, cole quantas vezes precisar.

**Valor inicial:** Ctrl+V.

**Exemplo:** Ver Apêndice C, seção C.1.

### Selecionar tudo (Select All)

**Grupo:** Editar

**O que é:** Selecionar todos os modelos da cena (Ctrl+A). Útil para gerar os suportes da cena inteira de uma vez ou para mover tudo junto.

**Quando mexer:** Quando for gerar os suportes de todas as peças de uma vez.

**Valor inicial:** Ctrl+A.

**Exemplo:** Com tudo selecionado, o suporte automático gerou os suportes das 10 miniaturas de uma vez — em vez de uma por uma.

### Enquadrar (Fit)

**Grupo:** Vista

**O que é:** Ajustar a câmera para mostrar a cena inteira (tecla F). Ver Capítulo 2, seção 2.3.

**Quando mexer:** Quando o modelo sair da tela ou quando importar um modelo novo.

**Valor inicial:** Tecla F.

**Exemplo:** Ver Capítulo 2, seção 2.3.

### Tela cheia (Fullscreen)

**Grupo:** Vista

**O que é:** Esconder as bordas do sistema (F11) para dar mais espaço à área 3D.

**Quando mexer:** Nas primeiras semanas, quando os painéis ficam apertados.

**Valor inicial:** F11.

**Exemplo:** Ver Capítulo 2, seção 2.1.

### Mostrar/Ocultar suportes (Show/Hide Supports)

**Grupo:** Vista

**O que é:** Ligar e desligar a visualização dos suportes na área 3D. Com os suportes ocultos, a peça aparece limpa — útil para conferir a geometria sem a 'floresta' de suportes na frente.

**Quando mexer:** Quando quiser ver a peça limpa, oculte os suportes. Para trabalhar neles, mostre de novo.

**Valor inicial:** Suportes visíveis.

**Exemplo:** Com os suportes ocultos, uma marca na capa da miniatura apareceu — escondida atrás de um suporte. Com os suportes visíveis, a marca não era visível.

### Mostrar/Ocultar grade (Show/Hide Grid)

**Grupo:** Vista

**O que é:** Ligar e desligar a grade de referência. Ver 'Grade (Grid)'.

**Quando mexer:** Desligue só para capturas limpas.

**Valor inicial:** Grade ligada.

**Exemplo:** Ver 'Grade (Grid)'.

### Reparar modelo (Repair Model)

**Grupo:** Ferramentas

**O que é:** A verificação e a correção de buracos e normais invertidas no modelo importado. Use quando o Lychee reclamar na importação ou quando o fatiamento falhar sem motivo aparente.

**Quando mexer:** Quando o modelo vier com buracos (de um scan 3D, por exemplo) ou quando o fatiamento falhar.

**Valor inicial:** Ferramentas → Reparar modelo.

**Exemplo:** Um scan 3D com buracos falhava no fatiamento. Reparar o modelo fechou os buracos e o fatiamento passou.

### Simplificar modelo (Simplify Model)

**Grupo:** Ferramentas

**O que é:** A redução do número de triângulos do modelo. Um modelo com milhões de triângulos fatia devagar e trava a vista 3D — simplificar para 100 a 200 mil triângulos não muda o detalhe visível e deixa tudo mais rápido.

**Quando mexer:** Quando o modelo for muito pesado (mais de 50 MB) ou quando o fatiamento demorar demais.

**Valor inicial:** Ferramentas → Simplificar modelo.

**Exemplo:** Um modelo de 120 MB com 3 milhões de triângulos levava 10 minutos para fatiar. Simplificado para 200 mil triângulos (8 MB), fatiou em 40 segundos — e a peça saiu idêntica.

### Verificar atualizações (Check for Updates)

**Grupo:** Ajuda

**O que é:** A procura por uma versão nova do Lychee. As grandes (como a da 7 para a 8) nem sempre aparecem — baixe no site oficial.

**Quando mexer:** Uma vez por mês, ou quando o Lychee avisar.

**Valor inicial:** Ajuda → Verificar atualizações.

**Exemplo:** A atualização da 8.0.7 para a 8.0.8 não apareceu no atualizador interno — o download no site oficial resolveu.

### Sobre (About)

**Grupo:** Ajuda

**O que é:** A tela com a versão do Lychee, a licença e os créditos. É onde você confere se está na 8.0.8.

**Quando mexer:** Quando for conferir a versão (tem que ser 8.0.8 para este guia).

**Valor inicial:** Ajuda → Sobre.

**Exemplo:** Ver Capítulo 1, seção 1.5.

### Tempo de exposição do raft (Raft Exposure Time)

**Grupo:** Exposição

**O que é:** A exposição das camadas do raft (a base única dos suportes) — geralmente igual à exposição da base (32 s), porque o raft é parte da base. Em alguns perfis, o raft tem uma exposição própria, um pouco menor que a da base, para sair mais fácil da plataforma.

**Quando mexer:** Quando o raft grudar demais na plataforma (desça a exposição do raft) ou quando descolar (suba).

**Valor inicial:** 32 s (igual à exposição da base).

**Exemplo:** Ver 'Exposição da base (Bottom Exposure Time)'.

### Espessura do raft (Raft Thickness)

**Grupo:** Suportes

**O que é:** Ver 'Espessura do raft (Raft Thickness)' na lista principal de parâmetros.

**Quando mexer:** Ver a ficha principal.

**Valor inicial:** O padrão do preset.

**Exemplo:** Ver a ficha principal de 'Espessura do raft'.

### Número de suportes (Support Count)

**Grupo:** Suportes

**O que é:** A quantidade total de suportes da cena — o Lychee mostra na barra de status ou no painel de suportes. Não é um ajuste direto: é o resultado do preset, da densidade e dos suportes manuais. Uma miniatura típica tem 30 a 80 suportes; um busto, 200 ou mais.

**Quando mexer:** Confira depois de gerar: se o número for muito baixo para o tamanho da peça, suba a densidade; se for muito alto, desça.

**Valor inicial:** Calculado pelo Lychee (30 a 80 numa miniatura).

**Exemplo:** Uma miniatura com 15 suportes perdeu um braço — poucos demais. Com 50 suportes, a mesma miniatura imprimiu inteira.

### Altura do raft (Raft Height)

**Grupo:** Suportes

**O que é:** A altura da placa do raft, em milímetros — a soma da espessura do raft com as camadas da base que ele ocupa. É o quanto a peça 'sobe' antes de começar: o raft é impresso primeiro, e a peça começa em cima dele.

**Quando mexer:** Não se ajusta diretamente — é consequência da espessura do raft e das camadas da base.

**Valor inicial:** Calculada pelo Lychee.

**Exemplo:** Com raft de 1 mm, a peça começa 1 mm acima da plataforma — e os suportes têm 1 mm a menos de comprimento.

### Distância do raft à peça (Raft Gap)

**Grupo:** Suportes

**O que é:** A distância entre o raft e o começo da peça — geralmente zero (a peça começa em cima do raft, ligada pelos suportes). Em alguns fluxos, há um pequeno vão para facilitar a remoção. O Lychee gerencia esse vão automaticamente.

**Quando mexer:** Quase nunca — deixe no padrão.

**Valor inicial:** O padrão do preset.

**Exemplo:** Com o vão padrão, a peça sai do raft com os suportes — e o raft fica na plataforma. Sem o vão, o raft grudaria na peça.

### Tempo de espera do raft (Raft Wait Time)

**Grupo:** Descanso

**O que é:** O descanso extra nas camadas do raft, para a base assentar bem antes da peça começar. Na Mars 5 Ultra, o padrão é o mesmo dos descansos normais (0,5 s após a retração).

**Quando mexer:** Quase nunca — deixe no padrão.

**Valor inicial:** 0,5 s (padrão).

**Exemplo:** Ver 'Tempo de descanso após retração (Rest Time After Retract)'.

### Exposição de transição (Transition Exposure Time)

**Grupo:** Camadas

**O que é:** Ver 'Tempo de exposição por camada de transição (Transition Exposure)'.

**Quando mexer:** Ver a ficha principal.

**Valor inicial:** Calculada pelo Lychee.

**Exemplo:** Ver 'Tempo de exposição por camada de transição (Transition Exposure)'.

### Camadas de base do raft (Raft Base Layers)

**Grupo:** Camadas

**O que é:** O número de camadas da base que formam o raft — geralmente igual ao número de camadas da base (2). O raft é impresso nas camadas da base, com a exposição da base.

**Quando mexer:** Ver 'Camadas da base (Bottom Layer Count)'.

**Valor inicial:** 2 camadas.

**Exemplo:** Ver 'Camadas da base (Bottom Layer Count)'.

### Velocidade de impressão da base (Base Print Speed)

**Grupo:** Movimento

**O que é:** A velocidade dos movimentos nas camadas da base — geralmente mais devagar que nas camadas normais, para a base grudar com calma. Na Mars 5 Ultra, o movimento é gerenciado pelo perfil de tilt release.

**Quando mexer:** Quase nunca — deixe no padrão do perfil.

**Valor inicial:** O padrão do perfil.

**Exemplo:** Numa impressora com lift, a base impressa devagar grudou melhor que a base impressa rápido — a pressa nas primeiras camadas custa a impressão inteira.

### Tempo total de impressão (Total Print Time)

**Grupo:** Exportar

**O que é:** Ver 'Tempo estimado de impressão (Estimated Print Time)'.

**Quando mexer:** Ver a ficha principal.

**Valor inicial:** Calculado pelo Lychee.

**Exemplo:** Ver 'Tempo estimado de impressão (Estimated Print Time)'.

### Volume total de resina (Total Resin Volume)

**Grupo:** Exportar

**O que é:** Ver 'Volume de resina estimado (Estimated Resin Volume)'.

**Quando mexer:** Ver a ficha principal.

**Valor inicial:** Calculado pelo Lychee.

**Exemplo:** Ver 'Volume de resina estimado (Estimated Resin Volume)'.

### Custo estimado (Estimated Cost)

**Grupo:** Exportar

**O que é:** O custo estimado da impressão, em reais — o volume de resina vezes o preço por litro informado no perfil da resina. O Lychee mostra na barra de status depois do fatiamento. É a estimativa que decide se vale escavar, se vale encher a plataforma e se vale imprimir aquela peça grande.

**Quando mexer:** Informe o preço real da resina (com frete) no perfil, para a estimativa ser útil.

**Valor inicial:** Calculado pelo Lychee (volume × preço/litro).

**Exemplo:** Ver Capítulo 12, seção 12.1.

### Peso estimado (Estimated Weight)

**Grupo:** Exportar

**O que é:** O peso estimado da peça impressa, em gramas — o volume vezes a densidade da resina (1,1 g/ml na Standard). O Lychee mostra depois do fatiamento. É útil para estimar o peso de uma peça que vai ser enviada por correio ou que precisa aguentar carga.

**Quando mexer:** Confira depois do fatiamento, quando o peso importar (envio, carga).

**Valor inicial:** Calculado pelo Lychee (volume × densidade).

**Exemplo:** Uma miniatura de 10 ml pesa 11 g. Um busto de 50 ml pesa 55 g — e o frete é calculado por esse peso.

### Densidade de preenchimento (Infill Density)

**Grupo:** Fatiar

**O que é:** Um termo do FDM (o preenchimento interno da peça) — não se aplica à resina. Em resina, a peça é maciça ou oca (escavada), e não há 'preenchimento' em porcentagem. Se você procura o equivalente, é a espessura da parede (Capítulo 5).

**Quando mexer:** Não se aplica à resina. Use a escavação e a espessura da parede.

**Valor inicial:** Não se aplica.

**Exemplo:** Quem vem do FDM procura o 'infill 20%' no Lychee — e não encontra, porque em resina não existe. A peça é maciça ou oca, e a parede é que decide.

### Paredes (Walls)

**Grupo:** Fatiar

**O que é:** Um termo do FDM (o número de perímetros da peça) — não se aplica à resina do mesmo jeito. Em resina, o equivalente é a espessura da parede da peça escavada (Capítulo 5) e a exposição (que define a 'casca' curada de cada camada).

**Quando mexer:** Não se aplica à resina. Use a espessura da parede.

**Valor inicial:** Não se aplica.

**Exemplo:** Ver 'Densidade de preenchimento (Infill Density)'.

### Retração (Retraction)

**Grupo:** Movimento

**O que é:** Um termo do FDM (o filamento voltando para não vazar) — não se aplica à resina. Em resina, o movimento equivalente é o lift/tilt entre camadas e a retração é a descida da plataforma. Ver 'Velocidade de retração (Retract Speed)'.

**Quando mexer:** Não se aplica à resina.

**Valor inicial:** Não se aplica.

**Exemplo:** Quem vem do FDM procura a 'retração' no Lychee — e encontra o 'retract speed', que é a descida da plataforma, não o filamento voltando. São coisas diferentes com o mesmo nome.

### Temperatura do bico (Nozzle Temperature)

**Grupo:** Impressora

**O que é:** Um termo do FDM — não existe bico em resina. Em resina, a 'temperatura' que importa é a da resina e da sala (25 a 30 °C). Ver 'Temperatura da resina (Resin Temperature)'.

**Quando mexer:** Não se aplica à resina.

**Valor inicial:** Não se aplica.

**Exemplo:** Quem vem do FDM procura a temperatura do bico no Lychee — e não encontra, porque não há bico. A temperatura da resina é que decide a exposição.

### Temperatura da mesa (Bed Temperature)

**Grupo:** Impressora

**O que é:** Um termo do FDM — não existe mesa aquecida em resina. A Mars 5 Ultra não tem mesa aquecida (e o guia avisa: sem aquecimento do tanque, o frio é o inimigo). Ver 'Temperatura da resina (Resin Temperature)'.

**Quando mexer:** Não se aplica à resina.

**Valor inicial:** Não se aplica.

**Exemplo:** Ver 'Temperatura do bico (Nozzle Temperature)'.

### Velocidade de impressão (Print Speed Setting)

**Grupo:** Movimento

**O que é:** Ver 'Velocidade de impressão (Print Speed)'.

**Quando mexer:** Ver a ficha principal.

**Valor inicial:** Calculado.

**Exemplo:** Ver 'Velocidade de impressão (Print Speed)'.

### Aceleração (Acceleration)

**Grupo:** Movimento

**O que é:** Um termo do FDM (a aceleração do bico) — em resina, a aceleração do eixo Z é gerenciada pelo perfil da impressora e não é ajustada pelo usuário no Lychee. Movimentos bruscos no eixo Z criam vibração e linhas na peça — o perfil já limita a aceleração ao seguro.

**Quando mexer:** Não se ajusta no Lychee.

**Valor inicial:** O padrão do perfil.

**Exemplo:** Uma impressora com a aceleração do Z forçada começou a vibrar e as camadas saíram com linhas. Voltar ao padrão do perfil resolveu.

### Jerk (Jerk)

**Grupo:** Movimento

**O que é:** Um termo do FDM (a mudança brusca de velocidade) — não se aplica à resina no Lychee. O movimento do eixo Z em resina é suave por natureza (tilt ou lift lento).

**Quando mexer:** Não se aplica à resina.

**Valor inicial:** Não se aplica.

**Exemplo:** Ver 'Aceleração (Acceleration)'.

### Fluxo (Flow)

**Grupo:** Fatiar

**O que é:** Um termo do FDM (a quantidade de filamento extrudado) — não se aplica à resina. Em resina, o equivalente é a exposição: mais exposição, mais resina curada por camada. Ver 'Exposição normal (Exposure Time)'.

**Quando mexer:** Não se aplica à resina. Ajuste a exposição.

**Valor inicial:** Não se aplica.

**Exemplo:** Quem vem do FDM procura o 'fluxo 100%' no Lychee — e não encontra. O controle da quantidade de material curado, em resina, é a exposição.

### Ventilação (Fan Speed)

**Grupo:** Impressora

**O que é:** Um termo do FDM (o ventilador de resfriamento da peça) — não se aplica à resina. Em resina, não há ventilador resfriando a peça; há a ventilação do ambiente (Capítulo 8, seção 8.2), que é segurança, não parâmetro de impressão.

**Quando mexer:** Não se aplica à resina como parâmetro. Ventile o ambiente por segurança.

**Valor inicial:** Não se aplica.

**Exemplo:** Ver Capítulo 8, seção 8.2.

### Altura do bico (Nozzle Height)

**Grupo:** Impressora

**O que é:** Um termo do FDM — não existe bico em resina. A altura que importa em resina é a altura de camada e a posição Z do modelo. Ver 'Altura de camada (Layer Height)' e 'Posição em Z (Position Z)'.

**Quando mexer:** Não se aplica à resina.

**Valor inicial:** Não se aplica.

**Exemplo:** Ver 'Temperatura do bico (Nozzle Temperature)'.

### Diâmetro do bico (Nozzle Diameter)

**Grupo:** Impressora

**O que é:** Um termo do FDM — não existe bico em resina. O 'diâmetro' que importa em resina é o pixel XY (18 µm na Mars 5 Ultra). Ver 'Tamanho do pixel XY (Pixel Size)'.

**Quando mexer:** Não se aplica à resina.

**Valor inicial:** Não se aplica.

**Exemplo:** Ver 'Tamanho do pixel XY (Pixel Size)'.

### Material (Material)

**Grupo:** Resina

**O que é:** O material de impressão — em resina, é a resina (Standard, ABS-like, lavável em água e outras). O Lychee chama de 'resina' o que o FDM chama de 'material' ou 'filamento'. Ver 'Tipo de resina (Resin Type)'.

**Quando mexer:** Escolha a resina no seletor de resinas, antes de fatiar.

**Valor inicial:** Elegoo Standard Resin, cinza.

**Exemplo:** Ver 'Tipo de resina (Resin Type)'.

### Perfil de material (Material Profile)

**Grupo:** Resina

**O que é:** Ver 'Perfil de resina' no Capítulo 3, seção 3.7 — o conjunto de dados da resina (fabricante, tipo, cor, densidade, exposição de partida).

**Quando mexer:** Ver Capítulo 3, seção 3.7.

**Valor inicial:** Elegoo Standard Resin, cinza.

**Exemplo:** Ver Capítulo 3, seção 3.7.

### Perfil de impressão (Print Profile)

**Grupo:** Fatiar

**O que é:** Ver 'Perfil de impressão' no Capítulo 3, seção 3.13 — o conjunto de parâmetros de fatiamento (altura de camada, exposições, descansos, movimento, suportes).

**Quando mexer:** Ver Capítulo 3, seção 3.13.

**Valor inicial:** Mars 5 Ultra — Standard cinza — 0,05 mm.

**Exemplo:** Ver Capítulo 3, seção 3.13.

### Perfil de impressora (Printer Profile)

**Grupo:** Impressora

**O que é:** Ver Capítulo 3, seções 3.1 a 3.3 — o conjunto de dados da impressora (volume, resolução, formato, movimento).

**Quando mexer:** Ver Capítulo 3, seção 3.2.

**Valor inicial:** Elegoo Mars 5 Ultra.

**Exemplo:** Ver Capítulo 3, seção 3.2.

# Apêndice B — Glossário

Os termos da impressão em resina e do Lychee Slicer, em ordem alfabética. Quando um termo tem uma ficha completa no Apêndice A ou um capítulo dedicado, o verbete indica onde ler.

**ABS-like:** Resina formulada para ser mais resistente a impacto que a Standard — menos quebradiça, parecida com o plástico ABS do FDM. Para peças funcionais e miniaturas de jogo que caem no chão.

**Aderência:** Ver 'Aderência (da base)'.

**Aderência (da base):** A força com que as primeiras camadas grudam na plataforma. Aderência fraca é a peça que descola; aderência forte demais é a base que não sai. Se ajusta com a exposição da base e o número de camadas da base.

**Altura (da peça):** A dimensão em Z depois da orientação — é o que define o número de camadas e o tempo. Ver 'Altura do modelo (Model Height)'.

**AmeraLabs Town:** Modelo de calibração de resina em forma de cidadezinha, com detalhes de vários tamanhos. É o teste padrão para descobrir a exposição certa de uma resina numa impressora.

**Anisotropia:** A diferença de resistência conforme a direção: em resina, a peça é mais fraca entre as camadas (em Z) que dentro de cada camada. É por isso que a peça quebra 'na camada' — a junção entre camadas é o ponto fraco.

**Anti-aliasing:** Suavização das bordas das camadas com tons de cinza nos pixels da borda. Deixa as superfícies inclinadas mais lisas, com menos 'escada'. Ver Apêndice A.

**Arquivo corrompido:** Um `.ctb` copiado pela metade (pendrive tirado antes da hora) ou gerado com erro. Sintoma: a impressora não lê ou para no meio. Exporte de novo e ejete o pendrive com segurança.

**Aço (resina):** Não existe resina de aço — a confusão vem da 'resina ABS-like', que imita o plástico ABS. Para peças de metal, use resina calcinável e funda o metal depois.

**Bambu Studio:** O fatiador de filamento da Bambu Lab — o primeiro guia desta série (215 páginas). Quem vem dele vai reconhecer o fluxo do Lychee, com os nomes trocados.

**Base (raft):** A placa fina (ou as bases individuais) que liga os suportes à plataforma. Distribui a força de sucção e impede que um suporte isolado descole.

**Base de impressão:** Ver 'Base (raft)'.

**Bloqueio de luz:** O pigmento da resina bloqueia a luz UV — é por isso que resina preta precisa de mais exposição que a cinza. Ver Capítulo 7, seção 7.2.

**Bolha:** Ar preso na resina ou na peça. Ver Capítulo 11, seção 11.15.

**Bottom (camadas da base):** As primeiras camadas da impressão, expostas por muito mais tempo (25 a 35 s) para grudar na plataforma. Ver Apêndice A.

**Busto:** Modelo de cabeça e ombros, geralmente grande (80 mm ou mais). É o projeto 6 do Capítulo 13.

**Calcinável:** Resina que queima sem deixar resíduo, para joalheria e fundição. Ver Capítulo 7, seção 7.1.

**Calibração (de exposição):** O processo de descobrir a exposição certa de uma resina numa impressora, imprimindo uma matriz de calibração e lendo o resultado. Ver Capítulo 7, seção 7.4.

**Camada (layer):** Cada fatia horizontal da peça, com a espessura da altura de camada (0,05 mm é o padrão). Uma miniatura de 30 mm tem 600 camadas.

**Cavidade:** O interior oco de uma peça escavada. Precisa de drenos para a resina sair e de suportes internos onde o 'teto' começa no ar.

**Cera (resina):** Algumas resinas calcináveis têm cera na composição, para fundição. Não confundir com cera de verdade.

**Chitubox:** Outro fatiador de resina (MSLA), concorrente do Lychee. É Windows e macOS apenas, sem build Linux atual. É o segundo guia da fase de resina desta série.

**Cianoacrilato:** A supercola usada para colar partes impressas em resina (e para colar peças divididas). Funciona bem em resina curada e lixada.

**Contração:** O encolhimento da resina ao curar (menos de 1% na Standard). Ver 'Compensação de contração (Shrinkage Compensation)' no Apêndice A.

**CTB:** O formato de arquivo de impressão lido pela Mars 5 Ultra e pela maioria das Elegoo e Anycubic. É o arquivo gerado na exportação do Lychee.

**Cubo de calibração:** O cubo de 20 mm usado para conferir escala e exposição. Ver Capítulo 13, seção 13.2, e Capítulo 7, seção 7.5.

**Cura (curing):** A exposição final da peça à luz UV (405 nm), depois da lavagem, que endurece a resina por completo. Sem cura, a peça fica mole, pegajosa e tóxica ao toque.

**Cura (estação):** Ver 'Estação de cura'.

**Cura (tempo):** O tempo sob luz UV depois da lavagem: 2 a 5 minutos, girando a peça. Ver Capítulo 10, seção 10.4.

**Cura ao sol:** A cura usando a luz do sol (que tem UV). Funciona, mas é descontrolada — prefira a estação de cura. Ver Capítulo 8, seção 8.5.

**Cura verde (green state):** O estado da peça depois de impressa e lavada, mas antes da cura final: parcialmente curada, mole e tóxica. É nesse estado que os suportes devem ser removidos.

**Câmara (de cura):** Ver 'Estação de cura'.

**Delaminação:** A separação da peça em camadas, como um folhado. Causa: subexposição, resina fria ou contaminação. Ver Capítulo 11, seção 11.5.

**Descolamento:** Ver 'Levante (peel)'.

**Detalhe:** As partes finas do modelo (dedos, letras, texturas). Detalhes menores que o pixel (18 µm) não imprimem. Ver Capítulo 11, seções 11.6 e 11.7.

**Dreno (drain hole):** O furo por onde a resina líquida sai do interior de uma peça oca. Sempre dois, de 3 a 5 mm, no ponto mais baixo da cavidade. Ver Capítulo 5, seção 5.4.

**Ejeção (do pendrive):** A remoção segura do pendrive no computador — sem ela, o arquivo pode copiar pela metade. Ver Capítulo 9, seção 9.13.

**Elegoo:** Fabricante chinês de impressoras e resinas — a Mars 5 Ultra e a Standard Resin deste guia são da Elegoo.

**Elevação (lift):** O movimento da plataforma subindo para descolar a camada do filme, nas impressoras sem tilt release. Na Mars 5 Ultra, o descolamento é por tilt e o lift não se aplica.

**Encaixe:** A junção entre duas partes (um pino e um furo, por exemplo). Encaixes precisam de medidas exatas — desligue o anti-aliasing e meça com o paquímetro.

**Escada (stair-stepping):** Os degraus visíveis nas superfícies inclinadas, causados pelas camadas. Quanto menor a altura de camada e quanto maior o anti-aliasing, menos visível a escada.

**Escavação (hollowing):** Tirar o interior da peça, deixando só uma casca (a parede) — para economizar resina. Ver Capítulo 5.

**Espátula:** A ferramenta para tirar a peça da plataforma (de plástico, para não riscar) e para mexer a resina no tanque (de plástico, para não riscar o FEP). Nunca use espátula de metal no tanque.

**Estação de cura:** O aparelho com lâmpadas UV que faz a cura final da peça. Pode ser uma estação dedicada ou uma caixa com LEDs UV.

**Estação de lavagem:** O aparelho (ou o pote) com álcool isopropílico que lava a peça depois da impressão. A lavagem em dois estágios (banho sujo + banho limpo) economiza álcool.

**Exaustor:** O ventilador que tira o ar do cômodo de impressão para fora. Ver Capítulo 8, seção 8.11.

**Exposição (exposure):** O tempo que a tela LCD fica acesa para curar cada camada. A exposição normal é de 2,5 a 3 s (Standard cinza, Mars 5 Ultra, 0,05 mm); a da base é de 25 a 35 s.

**Exposição da base (bottom exposure):** O tempo de exposição das primeiras camadas (25 a 35 s), muito maior que o normal, para grudar a peça na plataforma.

**FAT32:** O formato de arquivo do pendrive que as impressoras leem. Pendrives em NTFS ou exFAT não são lidos pela maioria das impressoras.

**Fatiamento:** O cálculo de cada camada da peça — o botão Fatiar da aba Slice. Ver Capítulo 9, seção 9.1.

**FEP:** O filme transparente no fundo do tanque, por onde a luz UV passa. A camada cura grudada no FEP e precisa ser descolada a cada camada (por tilt ou lift). Troque quando ficar opaco ou esticado.

**Filamento:** O material da impressão FDM (Bambu, Prusa, Cura) — um fio de plástico derretido pelo bico. Não confundir com resina: são processos diferentes, com parâmetros diferentes.

**Final Check:** A revisão final da cena antes da exportação, novidade do Lychee 8.0.8: um checklist de ilhas, drenos, modelos fora da área e parâmetros fora do usual. Ver Capítulo 9, seção 9.3.

**FISPQ:** Ficha de Informações de Segurança de Produtos Químicos — o documento do fabricante com os riscos, os primeiros socorros e o descarte correto de cada resina. Baixe a da sua resina.

**Fresnel (lente):** A lente da Mars 5 Ultra que distribui a luz UV uniformemente sobre a tela. É o motivo de a exposição ser tão baixa (2,5 s) comparada às impressoras antigas.

**Furo (hole):** Abertura no modelo. Furos pequenos fecham com superexposição — se um furo de 2 mm sair com 1,7 mm, desça a exposição em 0,2 s.

**Furo de dreno:** Ver 'Dreno (drain hole)'.

**Garrafa (de resina):** O frasco da resina — agite antes de usar (o pigmento decanta) e anote a exposição calibrada na etiqueta. Ver Capítulo 7, seção 7.4.

**GOO:** O formato de arquivo de impressão mais novo da Elegoo, também lido pela Mars 5 Ultra. Na dúvida, use `.ctb`, que é o mais compatível.

**Haste (pillar):** O corpo do suporte, que liga a base à ponta. Ver Capítulo 4, seção 4.2.

**Ilha (island):** Uma região da peça que começa uma camada sem estar conectada a nada — flutuando no ar. Cada ilha precisa de um suporte, ou vira um floco de resina no tanque.

**Impressora MSLA:** A impressora de resina com tela LCD. Ver 'MSLA'.

**Impressora SLA:** A impressora de resina em geral. Ver 'SLA'.

**Impressão noturna:** A impressão que roda à noite, sozinha. Ver Capítulo 10, seção 10.8.

**IPA (álcool isopropílico):** O álcool usado para lavar as peças impressas em resina (exceto as laváveis em água). É inflamável e o IPA sujo é resíduo químico — não vai para o ralo.

**Latência:** Não se aplica à resina — é um termo de rede. Em impressão 3D, o termo parecido é o tempo de descanso (a pausa para a resina assentar).

**LCD (tela):** A tela de cristal líquido da impressora MSLA, que mostra a imagem de cada camada em luz UV. Na Mars 5 Ultra, é uma tela mono de 7 polegadas, 9K (8520 × 4320).

**Levante (peel):** O descolamento da camada curada do filme (FEP) — por tilt (inclinação do tanque) ou por lift (elevação da plataforma).

**Lift:** Ver 'Elevação (lift)'.

**Lite (Lychee Lite):** A edição gratuita do Lychee Slicer — grátis para sempre, com anúncios na exportação. É a edição que este guia cobre. A paga é o Lychee Plus (€ 9,99/mês).

**Lixa:** Ver 'Lixa d'água'.

**Lixa d'água:** A lixa usada molhada, para lixar as marcas dos suportes depois da cura. Use 400 a 800, molhando a peça — a lixa a seco espalha pó de resina.

**Lychee Library:** A biblioteca da Lychee (modelos e perfis), parte dela exclusiva do Plus. No Lite, o acesso é parcial.

**LYS:** O formato de projeto do Lychee — a cena, os suportes, a escavação e os parâmetros. Não é arquivo de impressão: a impressora não lê `.lys`.

**Lâmpada (UV):** Ver 'Lâmpada UV'.

**Lâmpada UV:** A fonte de luz ultravioleta (405 nm) da impressora e da estação de cura. A lâmpada enfraquece com o tempo — se a exposição certa subir sem motivo, suspeite da lâmpada.

**Magic Button:** O recurso do Lychee Plus que orienta, coloca suportes e escava em um clique. No Lite, cada passo é feito à mão — e este guia ensina cada um.

**Mango 3D:** A empresa que desenvolve o Lychee Slicer — hoje chamada Lychee. O domínio antigo (mango3d.io) redireciona para lychee.co.

**Matriz de calibração:** Modelo pequeno com detalhes de vários tamanhos, impresso para descobrir a exposição certa de uma resina. Ver Capítulo 7, seção 7.4.

**Miniatura:** Modelo pequeno e detalhado — 28 mm e 32 mm são os tamanhos clássicos de miniaturas de jogo (RPG e wargame). É o uso mais comum da impressão em resina.

**MSLA:** Masked Stereolithography — a tecnologia das impressoras de resina com tela LCD: a tela mostra a imagem da camada e a luz UV cura a resina onde a imagem está clara.

**Mão (miniatura):** A parte mais difícil de uma miniatura: dedos finos que são ilhas clássicas. Ver Capítulo 4, seção 4.7.

**Mão-de-obra:** O tempo manual por peça: 30 a 45 minutos (lavar, tirar suportes, curar, lixar). É o custo que a produção em lote dilui. Ver Capítulo 12, seção 12.2.

**Nivelamento (leveling):** O ajuste da plataforma paralela à tela. Na Mars 5 Ultra, é automático. Sem nivelamento, a primeira camada não gruda por igual.

**Nivelamento automático:** O nivelamento sem parafusos da Mars 5 Ultra: a impressora nivela a plataforma sozinha. Rode-o quando trocar o FEP ou a plataforma.

**OrcaSlicer:** O fatiador de filamento open-source — o segundo guia desta série (201 páginas).

**Orientação (orientation):** A inclinação da peça na plataforma — o ajuste mais importante do Lychee. Ver Capítulo 3, seções 3.4 a 3.6.

**Papel manteiga:** O papel usado para forrar a bancada de impressão — a resina pinga nele, não na mesa. Ver Capítulo 8, seção 8.7.

**Papel toalha:** O papel para limpar a resina pingada e secar as peças. Vai para o balde de cura antes de descartar (Capítulo 8, seção 8.6).

**Paquímetro:** O instrumento para medir as peças impressas (o cubo de calibração, os encaixes). Um paquímetro digital barato é o melhor amigo de quem imprime em resina.

**Pele (da peça):** A superfície externa da peça — a 'casca' que sobra depois de escavar. Ver 'Espessura da parede (Wall Thickness)'.

**Pendrive:** O USB com o arquivo `.ctb`, formatado em FAT32, com nome curto e sem acento. Ver Capítulo 9, seção 9.13.

**PFA (filme):** O filme transparente do tanque da Mars 5 Ultra (às vezes chamado de FEP). É por ele que a luz passa e é dele que a camada descola a cada camada.

**Pigmento:** O corante da resina. O pigmento bloqueia a luz UV — é por isso que a cor muda a exposição. O pigmento decanta no frasco: agite antes de usar.

**Pixel XY:** O tamanho de cada pixel da tela em X e Y — 18 × 18 µm na Mars 5 Ultra. É o menor detalhe que a impressora reproduz.

**Plataforma (build plate):** A placa de metal onde as peças imprimem — penduradas, de cabeça para baixo. A base dos suportes gruda nela.

**Plus (Lychee Plus):** A edição paga do Lychee Slicer (€ 9,99/mês): sem anúncios na exportação, Magic Button completo, biblioteca completa e presets avançados. Este guia cobre só o Lite gratuito.

**Poeira (do modelo):** Os triângulos minúsculos e os artefatos de um modelo mal feito, que o detector de ilhas pode marcar como ilhas falsas. Ver 'Tolerância de ilha (Island Tolerance)'.

**Ponta (tip):** O ponto de contato do suporte com a peça — uma esferinha ou um cone. O tamanho da ponta decide o tamanho da marca que fica na peça. Ver Capítulo 4, seção 4.8.

**Primer:** A tinta de fundo aplicada antes de pintar a peça — a tinta acrílica não gruda direto na resina lisa. Ver Capítulo 10, seção 10.5.

**Protótipo:** Uma peça impressa para testar um formato ou um encaixe, antes da peça final. Em resina, o protótipo sai com detalhe suficiente para testar medidas.

**PrusaSlicer:** O fatiador de filamento da Prusa — o quarto guia desta série (185 páginas).

**Pré-visualização (preview):** A vista camada por camada depois do fatiamento, com o controle deslizante. É a revisão mais importante antes de exportar. Ver Capítulo 2, seção 2.10.

**Queda (da peça):** A peça que cai da plataforma no meio da impressão. Ver Capítulo 11, seções 11.1 a 11.3.

**Rachadura:** A fenda que aparece na peça depois de pronta — geralmente resina presa dentro da peça oca. Ver Capítulo 11, seção 11.8.

**Raft:** Ver 'Base (raft)'.

**Ralo:** Nunca jogue resina ou IPA sujo no ralo. Ver Capítulo 8, seção 8.6.

**Resina (resin):** O líquido fotossensível que cura com luz UV de 405 nm. Líquida, é irritante e sensibilizante — use luvas e ventilação. Curada, é plástico sólido.

**Resina ABS-like:** Resina mais resistente a impacto que a Standard. Ver Capítulo 7, seção 7.1.

**Resina lavável em água:** Resina que lava com água em vez de álcool isopropílico. Precisa secar bem antes de curar, ou fica com manchas brancas.

**Resina Standard:** A resina de uso geral — dura, com bom detalhe, barata. É a resina de referência deste guia (Elegoo Standard, cinza).

**Resina vencida:** A resina que passou do prazo ou foi mal guardada: cheiro forte, grumos, exposição irregular. Descarte (curada) e compre outra.

**Rest (descanso):** As pausas entre os movimentos, para a resina assentar antes da próxima exposição. Ver Apêndice A.

**Resíduo:** A resina curada que sobra (flocos no tanque, suportes removidos, luvas sujas). Cure antes de descartar — ver Capítulo 8, seção 8.6.

**Retração (retract):** O movimento da plataforma descendo de volta para a próxima camada, depois de subir para descolar. Ver Apêndice A.

**SLA:** Stereolithography — a impressão 3D em resina em geral. MSLA é a variante com tela LCD (a das impressoras domésticas); a SLA original usa laser.

**Slicer:** O fatiador — o programa que transforma o modelo 3D no arquivo de impressão. O Lychee Slicer é o fatiador deste guia.

**STL:** O formato de modelo 3D mais comum — o arquivo que o Lychee importa. Um `.stl` guarda só a geometria (triângulos), sem cor nem material.

**Subexposição:** Exposição menor que a necessária: a camada não cura por inteiro, os detalhes somem e os suportes não seguram. Sintoma: cubo de calibração menor que 20 mm.

**Sucção:** A força que gruda a camada curada no filme (FEP) a cada camada. Camadas grandes e planas geram muita sucção; inclinar a peça reduz a sucção.

**Sujeira (no tanque):** Os flocos de resina curada e a poeira no tanque — filtram-se de volta para o frasco com filtro de papel. Ver Capítulo 11, seção 11.4.

**Superexposição:** Exposição maior que a necessária: a luz vaza para os lados, os detalhes derretem e os furos fecham. Sintoma: cubo de calibração maior que 20 mm.

**Suporte (support):** A estrutura que liga a peça à plataforma, segurando cada parte que começaria no ar. Ver Capítulo 4.

**Suporte de celular:** O projeto 9 do Capítulo 13 — uma peça funcional impressa em resina ABS-like.

**Suporte em árvore:** Suporte ramificado: um tronco grosso se divide em vários galhos finos perto da peça. Segura vários pontos com uma única base. Ver Capítulo 4, seção 4.6.

**Tampa laranja:** A tampa da impressora, que bloqueia a luz UV. Nunca imprima com a tampa aberta ou removida. Ver Capítulo 8, seção 8.5.

**Tanque (vat):** O recipiente com resina líquida, com o filme (FEP) no fundo e a tela LCD embaixo. A plataforma mergulha nele a cada camada.

**Tempo de exposição:** Ver 'Exposição (exposure)'.

**Tempo real (da impressão):** O tempo que a impressão realmente levou — geralmente 10 a 20% a mais que o estimado pelo Lychee. Anote e aprenda a correção da sua impressora.

**Terreno (cenário):** A base de cenário para miniaturas — uma peça grande e plana, o pior caso para a sucção. Ver Capítulo 13, seção 13.8.

**Tilt release:** O descolamento por inclinação do tanque — a Mars 5 Ultra inclina o tanque para descolar a camada, em vez de levantar a plataforma. É mais rápido e gera menos sucção que o lift.

**Tinta:** Ver 'Tinta acrílica'.

**Tinta acrílica:** A tinta usada para pintar miniaturas de resina curada — depois do primer. Ver Capítulo 10, seção 10.5.

**Transição (transition):** As camadas entre a base e as normais, nas quais a exposição cai aos poucos (de 32 s para 2,5 s). Ver Apêndice A.

**Triângulo:** A unidade do modelo 3D (o `.stl` é feito de triângulos). Modelos com triângulos demais (milhões) fatiam devagar — simplifique. Ver 'Simplificar modelo (Simplify Model)'.

**Umidade:** A água no ar, que a resina absorve. Ver Capítulo 7, seção 7.14.

**UV (luz ultravioleta):** A luz de 405 nm que cura a resina. A tela LCD projeta a imagem em UV; a estação de cura usa lâmpadas UV. Nunca olhe direto para a fonte de UV.

**Vapor (de resina):** Os vapores liberados pela resina líquida (VOCs), que irritam olhos, nariz e garganta. Imprima em ambiente ventilado. Ver Capítulo 8, seção 8.2.

**Vat:** Ver 'Tanque (vat)'.

**Vazamento (de resina):** A resina que sai do tanque — por FEP furado ou tanque transbordado. Pare imediatamente, limpe a tela com álcool e papel macio e troque o FEP.

**Velocidade de impressão:** Ver 'Velocidade de impressão (Print Speed)' no Apêndice A.

**Verniz:** A camada protetora aplicada depois de pintar — com proteção UV, evita o amarelado. Ver Capítulo 11, seção 11.20.

**Vida útil (da resina):** O prazo da resina depois de aberta — meses, se bem guardada (longe da luz, em temperatura ambiente). Resina vencida tem cheiro forte e grumos.

**Vida útil (do FEP):** 20 a 30 impressões, em uso normal. Ver Capítulo 12, seção 12.8.

**Volume (do tanque):** A capacidade do tanque da Mars 5 Ultra — cerca de 200 ml. A impressão precisa de volume estimado mais 20% de margem.

**Volume de impressão:** O volume útil da impressora — 153,36 × 77,76 × 165 mm na Mars 5 Ultra. O Lychee não deixa colocar modelo fora dele.

**Wash (lavagem):** A lavagem da peça em álcool isopropílico (ou água, para resinas laváveis) depois da impressão, para tirar a resina líquida. Ver Capítulo 10, seção 10.3.

**Wi-Fi (da impressora):** A conexão sem fio da Mars 5 Ultra, para enviar o arquivo sem pendrive. Nem todas as impressoras têm — e o pendrive continua sendo o mais confiável.

**X (eixo):** O eixo da largura da mesa (153 mm na Mars 5 Ultra). Ver 'Eixo (Axis)'.

**Y (eixo):** O eixo da profundidade da mesa (77 mm na Mars 5 Ultra). Ver 'Eixo (Axis)'.

**Z (eixo):** O eixo vertical da impressora — a altura. A altura de camada é o passo em Z; o número de camadas é a altura da peça dividida pela altura de camada.

**Z (eixo):** Ver 'Z (eixo)' no glossário principal.

**Z-hop:** Um termo do FDM (o bico subindo ao viajar) — não se aplica à resina. Em resina, o movimento equivalente é o lift/tilt entre camadas.

**Zoom (da vista):** Ver 'Zoom (Zoom)' no Apêndice A.

**Ângulo (de orientação):** Ver 'Ângulo de orientação (Orientation Angle)' no Apêndice A.

**Éster:** Não é um termo da impressão em resina — se você leu 'éster' na FISPQ, é parte do nome químico da resina. O que importa na FISPQ são os riscos e os primeiros socorros.

**Óculos (de segurança):** Ver Capítulo 8, seção 8.2 — use na lavagem e na remoção de suportes.

**Óleo (de cozinha):** Não use óleo de cozinha para nada na impressão em resina — nem para limpar, nem para lubrificar. O lubrificante do eixo Z é o do manual da impressora.


# Apêndice C — Menus e atalhos

## C.1 Os menus, um a um

### Arquivo (File)

- **Novo projeto:** começa uma cena vazia. O Lychee pergunta se quer salvar a cena atual, se houver trabalho não salvo.
- **Abrir projeto:** abre um arquivo `.lys` (o projeto do Lychee, com cena, suportes e parâmetros).
- **Salvar projeto (Ctrl+S):** salva a cena atual como `.lys`. Salve sempre que terminar uma etapa: depois dos suportes, depois da escavação, depois do fatiamento.
- **Salvar projeto como:** salva com outro nome ou em outra pasta. Use para guardar uma variação do projeto (a mesma peça com outra orientação, por exemplo).
- **Importar modelo:** traz um arquivo `.stl`, `.obj`, `.3mf`, `.lys` ou outro formato suportado para a cena. Também funciona arrastar o arquivo para a janela.
- **Exportar:** gera o arquivo de impressão (`.ctb` para a Mars 5 Ultra) no estágio Exportar. Só habilita depois do fatiamento.
- **Preferências:** abre as configurações do programa (idioma, unidades, pasta de projetos, qualidade da pré-visualização, avisos). Ver Capítulo 2, seção 2.8.
- **Sair:** fecha o Lychee. Se houver trabalho não salvo, o programa pergunta antes de fechar.

### Editar (Edit)

- **Desfazer (Ctrl+Z):** desfaz a última ação — mover, girar, adicionar ou apagar suportes. Funciona para quase tudo na cena.
- **Refazer (Ctrl+Y):** refaz a ação desfeita.
- **Duplicar (Ctrl+D):** copia o modelo selecionado. Em resina, duplicar é o jeito de encher a plataforma: dez miniaturas iguais imprimem no mesmo tempo que uma.
- **Deletar (Delete):** remove o modelo selecionado da cena.
- **Selecionar tudo (Ctrl+A):** seleciona todos os modelos da cena.
- **Copiar / Colar:** copia o modelo selecionado (com os suportes, conforme o contexto) e cola na cena.

### Vista (View)

- **Perspectiva / Ortográfica:** troca o modo da vista 3D. A perspectiva distorce as medidas nas bordas; a ortográfica mostra as medidas reais — use-a para conferir alinhamentos.
- **Vista de cima / de frente / de lado:** posiciona a câmera nos eixos. A vista de lado é a melhor para conferir a inclinação e os suportes.
- **Enquadrar (F):** ajusta a câmera para mostrar a cena inteira.
- **Tela cheia (F11):** esconde as bordas do sistema e dá mais espaço para a área 3D.
- **Mostrar grade:** liga e desliga a grade de referência da mesa.
- **Mostrar suportes:** liga e desliga a visualização dos suportes (útil para ver a peça limpa).

### Ferramentas (Tools)

- **Orientação automática:** sugere um ângulo para o modelo selecionado (ou para a cena inteira). Ver Capítulo 3, seção 3.6.
- **Suportes automáticos:** gera os suportes do modelo selecionado (ou da cena inteira) conforme o preset escolhido. Ver Capítulo 4, seção 4.3.
- **Detector de ilhas:** marca as ilhas da cena fatiada. Ver Capítulo 2, seção 2.12.
- **Escavar:** abre a ferramenta Escavação e escava o modelo selecionado. Ver Capítulo 5.
- **Reparar modelo:** verifica o modelo importado e tenta corrigir buracos e normais invertidas. Use quando o Lychee reclamar na importação.
- **Simplificar modelo:** reduz o número de triângulos do modelo (para `.stl` muito pesados, que deixam o fatiamento lento).

### Ajuda (Help)

- **Sobre:** mostra a versão do Lychee (tem que ser 8.0.8 para este guia), a licença e os créditos.
- **Verificar atualizações:** procura uma versão nova. As grandes (como a da 7 para a 8) nem sempre aparecem — baixe no site oficial (lychee.co/download-lychee-slicer).
- **Suporte:** abre a central de ajuda da Lychee (support.mango3d.io) no navegador.
- **Atalhos:** mostra a lista de atalhos do programa.

## C.2 Atalhos de teclado

### Arquivo e edição

| Atalho | Ação |
|---|---|
| Ctrl+S | Salvar o projeto (`.lys`) |
| Ctrl+O | Abrir um projeto |
| Ctrl+N | Novo projeto |
| Ctrl+Z | Desfazer |
| Ctrl+Y | Refazer |
| Ctrl+D | Duplicar o modelo selecionado |
| Ctrl+A | Selecionar todos os modelos |
| Ctrl+C / Ctrl+V | Copiar / Colar |
| Delete | Remover o modelo selecionado |

### Vista e navegação

| Atalho | Ação |
|---|---|
| F | Enquadrar a cena na tela |
| F11 | Tela cheia |
| Roda do mouse | Zoom (foca no cursor) |
| Botão esquerdo + arrastar | Girar a vista (órbita) |
| Botão direito + arrastar | Mover a vista (pan) |
| Shift + botão esquerdo + arrastar | Mover a vista (pan) |
| Setas do teclado | Mover o modelo selecionado em passos pequenos |
| Shift + setas | Mover o modelo selecionado em passos grandes |

### Ferramentas

| Atalho | Ação |
|---|---|
| Espaço | Alternar entre as ferramentas de seleção e movimento |
| Ctrl+scroll | Zoom rápido na área 3D |

> **Dica:** os atalhos do Mac usam Cmd no lugar do Ctrl (Cmd+S para salvar, Cmd+Z para desfazer). Os demais atalhos são iguais nos três sistemas.

## C.3 O fluxo em uma página (para colar na parede)

1. **Importar** o modelo (Arquivo → Importar, ou arrastar para a janela).
2. **Orientar** — 30 a 45 graus, detalhe importante para cima (estágio Layout).
3. **Suportes automáticos** — preset médio (estágio Prepare).
4. **Detector de ilhas** — zero ilhas é o objetivo; suportes manuais onde faltar.
5. **Escavar** — parede de 2 mm (ferramenta Escavação, estágio Prepare).
6. **Drenos** — dois, de 3 a 5 mm, no ponto mais baixo da cavidade.
7. **Resina e exposição** — perfil certo, valores calibrados (estágio Exportar).
8. **Fatiar** — e percorrer a pré-visualização camada por camada.
9. **Final Check** — verde antes de exportar.
10. **Exportar** — `.ctb`, nome curto, sem acento.
11. **Imprimir, lavar, curar** — fora do programa (Capítulo 10).
12. **Se falhar, diagnosticar** — Capítulo 11, com 20 fichas.

## C.4 Onde pedir ajuda

- **Central de ajuda da Lychee:** support.mango3d.io — os artigos oficiais, incluindo o de instalação e atualização ("Install, Update or Roll Back Lychee Slicer").
- **Changelog oficial:** lychee.co/changelogs — as novidades de cada versão, incluindo a 8.0.8 (Final Check).
- **Comunidade:** o grupo oficial do Lychee Slicer no Facebook (link no site da Lychee) — para dúvidas de uso e para ver o que os outros estão imprimindo.
- **Este guia:** o Apêndice A (parâmetros), o Apêndice B (glossário) e o Capítulo 11 (20 problemas) resolvem a maioria dos casos sem sair do PDF.
- **Encontrou alguém vendendo este guia?** Denuncie abrindo uma issue no repositório: github.com/ils15/tutoriais-impressao-3d/issues
