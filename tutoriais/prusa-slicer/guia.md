---
title: "PrusaSlicer — Guia Completo"
subtitle: "Do primeiro fatiamento ao domínio das configurações"
lang: pt-BR
date: 2026-12-28
---

---

# Sobre este guia

Este guia é gratuito, sob a licença CC BY-NC-SA 4.0.

Você pode baixar, ler, imprimir e compartilhar de graça, desde que dê os créditos e não use para fins comerciais.

Não pode vender este guia, nem incluí-lo em curso, apostila ou material pago, nem remover os créditos e a licença. Pode adaptar, desde que mantenha a mesma licença.

Baixe sempre a versão atualizada no link oficial: github.com/ils15/tutoriais-impressao-3d

Encontrou alguém vendendo? Denuncie abrindo uma issue no repositório: github.com/ils15/tutoriais-impressao-3d/issues

## Versão coberta e impressora de referência

**Versão coberta: PrusaSlicer 2.9.8** (estável, lançado em 10 de dezembro de 2026). É uma atualização de manutenção sobre a 2.9.7: corrige vulnerabilidades de segurança, um travamento de diálogos no macOS 27 e a falta de trajetórias na pré-visualização com drivers NVIDIA recentes. Se a sua versão for outra, quase tudo aqui continua valendo, mas os nomes de menu e os valores padrão podem diferir em detalhes. Existe uma versão 3.0 em beta desde dezembro de 2026 — este guia cobre a linha estável 2.9, que é a recomendada para o dia a dia.

O PrusaSlicer é um fatiador gratuito e de código aberto, mantido pela Prusa Research. Ele transforma um modelo 3D (`.stl`, `.3mf`, `.obj`, `.step` e outros) em G-code — as instruções que a impressora executa: caminho do bico, filamento, velocidade, temperaturas e suportes. Ele nasceu como o fatiador das impressoras Prusa, mas hoje traz perfis de dezenas de marcas (Creality, Anycubic, Bambu Lab, Elegoo, Voron e muitas outras) e é a base de onde nasceram o Bambu Studio e o OrcaSlicer — quem já usou um deles vai reconhecer quase tudo aqui, com os nomes e os lugares trocados.

Você não precisa ter impressora nenhuma para acompanhar este guia: o PrusaSlicer é gratuito e pode ser instalado em qualquer computador para estudar, fatiar e estimar tempo e custo. A impressora de referência usada em todo o guia é a **Original Prusa MK4S, bico 0,4 mm high-flow**, com filamento **Prusament PLA** e o perfil de impressão **0.20mm SPEED @MK4S 0.4** — a combinação que o próprio assistente de configuração sugere para começar. Todos os valores padrão citados foram lidos na tela do programa: se você repetir os passos com a mesma impressora, vai ver os mesmos números.

**Como usar o guia:** cada capítulo pode ser lido sozinho, mas a ordem foi pensada para quem está começando. Se você já imprime há um tempo, pule direto para o capítulo do assunto que precisa. O Apêndice A explica os parâmetros do programa um a um, para consulta rápida.

**A ficha de consulta:** ao longo do guia, cada ajuste importante aparece no mesmo formato — *o que é*, *quando mexer*, *valor inicial* e *exemplo concreto*. A ideia é que você consiga responder, em segundos, "mexo nisso ou deixo quieto?".

---

# Capítulo 1 — Começando

## 1.1 O que é o PrusaSlicer

O PrusaSlicer é o fatiador da Prusa Research, a fabricante tcheca das impressoras Prusa — as máquinas que popularizaram a impressão 3D doméstica. Ele é gratuito, de código aberto (o código está no GitHub, em github.com/prusa3d/PrusaSlicer) e roda em Windows, macOS e Linux. Na prática, ele faz o mesmo trabalho de qualquer fatiador: pega um modelo 3D, corta em camadas, decide por onde o bico passa, quanto filamento sai em cada ponto, a que temperatura e a que velocidade — e grava tudo em G-code.

O que o PrusaSlicer tem de diferente:

- **É o original.** O Bambu Studio, o OrcaSlicer e o Anycubic Next Slicer nasceram dele (direta ou indiretamente). Quem aprende o PrusaSlicer entende a lógica de todos os outros — os nomes mudam, os conceitos são os mesmos.
- **Perfis de muitas marcas.** Na primeira execução ele oferece impressoras Prusa e de dezenas de outros fabricantes, cada uma com bico, mesa e limites próprios. Você não precisa montar um perfil do zero para a sua impressora.
- **Recursos que os outros copiaram.** Suportes orgânicos (em árvore), altura de camada variável, pintura de suportes e de costura, modo vaso em espiral, ironing, fuzzy skin, torre de purga para multimaterial (MMU3) e o G-code binário (`.bgcode`) nasceram ou amadureceram aqui.
- **Impressão em rede sem nuvem obrigatória.** Com o PrusaLink (na impressora) ou o Prusa Connect, você envia o G-code pela rede local ou pela internet e acompanha a impressão — sem depender de conta em nuvem de fabricante.

> **Dica:** se você já usa o Bambu Studio ou o OrcaSlicer, vai reconhecer quase tudo: a mesa (aqui chamada de Plater), a pré-visualização camada por camada e os perfis de impressão, filamento e impressora são praticamente os mesmos. A diferença aparece nos detalhes — e é neles que este guia se concentra.

## 1.2 Baixar e instalar

O PrusaSlicer é gratuito. A página oficial é prusaslicer.com; as versões são publicadas no GitHub, em github.com/prusa3d/PrusaSlicer/releases.

**Windows.** Baixe o instalador `.exe` da versão 2.9.8 (`PrusaSlicer-2.9.8-setup.exe`, cerca de 92 MB) e execute. Na primeira execução o Windows pode mostrar o aviso de aplicativo desconhecido — clique em "Mais informações" e depois em "Executar assim mesmo".

**macOS.** Baixe o `.dmg` (`PrusaSlicer-2.9.8.dmg`, cerca de 146 MB), abra e arraste o PrusaSlicer para a pasta Aplicativos. Na primeira abertura, o macOS pode bloquear o aplicativo: vá em Ajustes do Sistema → Privacidade e Segurança e clique em "Abrir assim mesmo".

**Linux.** Desde a versão 2.9.0, o Linux recebe o PrusaSlicer **só pelo Flathub, como Flatpak** (`com.prusa3d.PrusaSlicer`, pacote verificado da Prusa Research). O último AppImage oficial foi o da versão 2.8.1, de setembro de 2024 — ele ainda existe no GitHub, mas não recebe as novidades nem as correções de segurança da linha 2.9. Para instalar no Linux:

```bash
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install flathub com.prusa3d.PrusaSlicer
flatpak run com.prusa3d.PrusaSlicer
```

> **Atenção:** se você encontrar por aí um "AppImage do PrusaSlicer 2.9.8", não é oficial. A Prusa publica o Linux só no Flathub desde a 2.9.0. Pacotes de repositórios de distribuição (apt, AUR, Snap) são mantidos por voluntários e podem estar desatualizados.

**Exemplo:** em um computador com Ubuntu 24.04, o caminho completo foi: instalar o Flatpak, adicionar o Flathub, instalar o pacote `com.prusa3d.PrusaSlicer` e rodar. A primeira instalação baixa também o runtime GNOME (a primeira vez demora mais); as atualizações depois são rápidas, com `flatpak update com.prusa3d.PrusaSlicer`.

## 1.3 O assistente de configuração (Configuration Wizard)

Na primeira execução, o PrusaSlicer abre o **Configuration Wizard** (Assistente de Configuração). Vale a pena fazê-lo com calma: as escolhas dele definem os perfis que você vai ver depois. Ele pode ser reaberto a qualquer momento em **Configuration → Configuration Wizard**.

**Passo 1 — Conta Prusa (opcional).** A primeira tela oferece o login na conta Prusa, que sincroniza perfis e dá acesso ao Prusa Connect. Você pode pular sem prejuízo — o guia inteiro funciona sem login.

**Passo 2 — Impressora.** A lista traz as famílias de impressoras: Prusa Research (MK4S, MK4, MINI+, XL, CORE One, MK3S+ e outras), e dezenas de terceiros (Creality, Anycubic, Bambu Lab, Elegoo, Voron...). Marque a **Original Prusa MK4S** com bico **0.4 mm** (o modelo high-flow, que é o bico que acompanha a impressora). Atenção: a MK4S aparece em mais de uma variante — com e sem Input Shaper, com bico 0,4 mm high-flow e com bico 0,4 mm comum. Para acompanhar este guia, escolha a variante com **Input Shaper** e bico **0.4 mm HF**.

**Passo 3 — Filamento.** O assistente lista os filamentos compatíveis com a impressora escolhida, por material e por fabricante. Marque pelo menos o **Prusament PLA** (e, se quiser, o Generic PLA). Deixe os demais desmarcados por enquanto — você pode adicionar outros depois, sem refazer o assistente.

**Passo 4 — Atualizações.** O assistente pergunta se você quer verificar atualizações de perfis e do programa. Deixe marcado: os perfis da Prusa são atualizados com frequência e trazem correções de temperatura e velocidade.

Clique em **Finish**. O programa abre na tela do **Plater**, com a mesa vazia da MK4S e os três seletores no painel direito: Printer, Filament e Print settings.

![Assistente de configuração: escolha da impressora, com a Original Prusa MK4S 0.4 marcada](imagens/cap-01-04.png)

![Tela inicial do PrusaSlicer 2.9.8 após o assistente de configuração: aba Plater com a mesa vazia da MK4S e o painel direito com os três seletores de perfil](imagens/cap-01-01.png)

## 1.4 O primeiro fatiamento em cinco minutos

Você não precisa de modelo nenhum para o primeiro teste: o PrusaSlicer traz primitivas (formas básicas) embutidas. O caminho mais curto até um G-code é:

1. Na barra de ferramentas do topo, clique em **Add** (ou arraste um arquivo `.stl` para dentro da janela).
2. Escolha **Cube** — um cubo de 20 × 20 × 20 mm aparece no centro da mesa.
3. Confira os três seletores do painel direito: Printer **Original Prusa MK4S 0.4**, Filament **Prusament PLA** e Print settings **0.20mm SPEED @MK4S 0.4**.
4. Clique em **Slice now**, no canto inferior direito. O programa muda sozinho para a aba de pré-visualização.
5. Na pré-visualização, confira o tempo e o consumo no canto inferior esquerdo. Clique em **Export G-code** para gravar o arquivo.

**Exemplo:** o cubo de 20 mm com o perfil 0.20mm SPEED leva poucos minutos e usa menos de 2 g de filamento. É o teste ideal para a primeira impressão: se o cubo sair com 20,00 mm nos três eixos, a impressora está calibrada.

> **Dica:** fatiar é grátis. Fatia quantas vezes quiser, mude um parâmetro, fatia de novo e compare o tempo — o programa mostra a estimativa antes de você gastar um grama de filamento. Essa é a forma mais rápida de aprender o que cada ajuste faz.

## 1.5 O projeto de demonstração deste guia

Para que todos os números deste guia sejam reproduzíveis, os exemplos usam sempre o mesmo projeto: três primitivas na mesa da MK4S — um **cubo** de 30 × 30 × 30 mm, uma **esfera** de 25 mm de diâmetro e um **cilindro** de 30 mm de diâmetro por 40 mm de altura — com os perfis Printer **Original Prusa MK4S 0.4**, Filament **Prusament PLA** e Print settings **0.20mm SPEED @MK4S 0.4**. Quando o guia disser "o projeto de demonstração", é este.

### Medidas do projeto de demonstração

| Objeto | Tamanho | Posição |
|---|---|---|
| Cubo | 30 × 30 × 30 mm | centro da mesa |
| Esfera | 25 mm de diâmetro | ao lado do cubo |
| Cilindro | 30 mm de diâmetro × 40 mm de altura | ao lado da esfera |

Para montar o seu: **Add → Cube**, **Add → Sphere**, **Add → Cylinder**, e ajuste os tamanhos com a ferramenta Scale (S). O botão **Arrange** organiza os objetos na mesa sozinho, sem sobreposição.

![Mesa com os três objetos do projeto de demonstração já organizados: cubo, esfera e cilindro, sobre a mesa da MK4S](imagens/cap-01-02.png)

Fatiado com o perfil 0.20mm SPEED, o projeto inteiro leva em torno de 35–40 minutos e usa cerca de 15 g de filamento — os números exatos aparecem no Capítulo 2.5, lidos na tela da pré-visualização.

![Pré-visualização do projeto fatiado, com as linhas coloridas por tipo: perímetros em amarelo e laranja, topo em vermelho e preenchimento em verde](imagens/cap-01-03.png)

## 1.6 Os três modos: Simple, Advanced e Expert

O PrusaSlicer tem três níveis de detalhe nas telas de configuração, escolhidos em **Configuration → Preferences → Mode** (ou no seletor no topo das abas de configuração):

| Modo | O que mostra |
|---|---|
| **Simple** | Só o essencial: altura de camada, preenchimento, suportes, brim e poucos ajustes. Bom para o primeiro mês. |
| **Advanced** | Todas as categorias de Print Settings, Filament Settings e Printer Settings, com os parâmetros mais usados. É o modo deste guia na maior parte. |
| **Expert** | Tudo — incluindo parâmetros de desenvolvedor, G-code personalizado por camada e ajustes de firmware. Só ligue quando o guia pedir. |

Este guia usa o modo **Advanced** o tempo todo, exceto onde diz o contrário — é nele que os valores citados aparecem. Se um parâmetro citado aqui não aparecer na sua tela, confira o modo: nove em cada dez "não acho esse parâmetro" se resolvem aí.

> **Atenção:** mudar de Simple para Advanced não muda os valores do perfil — só mostra mais campos. Você pode trocar de modo sem medo: nada do que já foi configurado se perde.

## 1.7 Os três perfis: impressora, filamento e impressão

Tudo no PrusaSlicer gira em torno de três perfis independentes, que se combinam a cada fatiamento:

- **Printer (impressora):** o hardware — tamanho da mesa, altura máxima, diâmetro do bico, tipo de firmware (G-code flavor), temperaturas máximas, retração do extrusor e o G-code de início e fim. Exemplo: *Original Prusa MK4S 0.4*.
- **Filament (filamento):** o material — tipo (PLA, PETG, ABS...), fabricante, temperaturas de bico e mesa, resfriamento, retração e fluxo. Exemplo: *Prusament PLA*.
- **Print settings (impressão):** o processo — altura de camada, perímetros, preenchimento, suportes, velocidades e acabamento. Exemplo: *0.20mm SPEED @MK4S 0.4*.

Os três se combinam: a mesma impressora com outro filamento muda as temperaturas; o mesmo filamento com outro perfil de impressão muda a qualidade e o tempo. O nome do perfil de impressão termina sempre com `@` + a impressora a que ele pertence — *0.20mm SPEED @MK4S 0.4* só aparece quando a MK4S está selecionada. É por isso que trocar de impressora muda a lista de perfis de impressão: cada impressora tem os seus.

**Exemplo:** para imprimir uma peça decorativa rápida, use *0.20mm SPEED @MK4S 0.4* com Prusament PLA. Para uma peça mecânica que precisa de paredes fortes, troque só o perfil de impressão para *0.20mm STRUCTURAL @MK4S 0.4* — impressora e filamento continuam os mesmos, mas as velocidades caem e as paredes ficam mais resistentes.

## 1.8 Salvar o projeto: .3mf guarda tudo

O PrusaSlicer salva o trabalho em dois formatos:

- **Projeto (`.3mf`):** guarda os modelos, a posição na mesa, os três perfis usados e as configurações por objeto. É o formato para guardar o trabalho e compartilhar com alguém. Use **File → Save Project** (Ctrl+S).
- **G-code (`.gcode` ou `.bgcode`):** o arquivo final que a impressora executa. É gerado com **Export G-code** (Ctrl+G) depois de fatiar. O `.bgcode` é o G-code binário — menor e mais rápido de transferir — e é o padrão da MK4S; o `.gcode` comum pode ser ligado nas preferências (Capítulo 2.9).

> **Dica:** salve o `.3mf` do projeto de demonstração e guarde: ele é a base de quase todos os exemplos deste guia, e você vai reabri-lo em vários capítulos. O arquivo fica pequeno (menos de 1 MB) e reabre exatamente como estava — mesa, perfis e tudo.


## 1.9 O checklist da primeira impressão

Antes de apertar o botão de imprimir pela primeira vez, confira:

1. **A mesa está limpa?** Água e detergente, sem gordura de dedo.
2. **O filamento está carregado?** O bico purgou um fio limpo antes de começar.
3. **O perfil é o certo?** Impressora, filamento e impressão conferidos nos três seletores.
4. **A primeira camada está boa?** Fique olhando os primeiros 2 minutos — é quando quase tudo dá errado.
5. **O G-code é o certo?** O nome do arquivo tem o perfil e o material (o formato padrão do PrusaSlicer já inclui isso).

**Exemplo:** 9 em cada 10 primeiras impressões que falham, falham na primeira camada — e a causa é mesa suja ou Z-offset errado. Ficar olhando os primeiros 2 minutos economiza horas de filamento jogado fora.

## 1.10 Erros comuns na primeira execução

| Erro | Causa | Solução |
|---|---|---|
| O programa não abre no Linux | Falta o runtime do Flatpak | `flatpak update` e tente de novo |
| "No printer selected" | O assistente foi pulado | Configuration → Configuration Wizard |
| A mesa aparece vazia, sem placa | O perfil da impressora não carregou | Reabra o assistente e marque a impressora |
| Os perfis de impressão sumiram | Outra impressora está selecionada | Troque o seletor de Printer |
| O G-code sai como .bgcode | É o padrão da MK4S | Desligue em Preferences → Other se precisar de .gcode |

## 1.11 Atualizar perfis e o programa

O PrusaSlicer verifica atualizações de perfis ao abrir (se a opção estiver marcada nas preferências). Quando há atualização, ele avisa — e os perfis novos trazem correções de temperatura e velocidade dos fabricantes. Aceite as atualizações de perfis sempre; as do programa, quando sair uma versão estável nova.

> **Atenção:** atualizar os perfis embutidos não apaga os seus perfis — os seus ficam separados, na pasta do usuário. Mas se você editou um perfil embutido por cima (em vez de copiar), a atualização pode sobrescrever as suas mudanças. É por isso que o Capítulo 3.7 manda copiar antes de editar.


## 1.12 O que o PrusaSlicer não faz (e o que usar no lugar)

O PrusaSlicer é um fatiador — e só um fatiador. Ele não modela, não repara malhas complexas e não gerencia a impressora. Saber onde ele para evita frustração:

| O que você quer | O PrusaSlicer faz? | Use no lugar |
|---|---|---|
| Modelar uma peça do zero | Não | FreeCAD, Blender, Tinkercad, Fusion 360 |
| Reparar malha com buracos | Só o básico (Fix model) | Meshmixer, Windows 3D Builder, PrusaSlicer mesmo nos casos simples |
| Organizar a fila de impressão | Não | Prusa Connect, OctoPrint, o visor da impressora |
| Monitorar a impressão pela câmera | Não | Prusa Connect, OctoPrint + câmera |
| Gerar suporte de árvore automático em modelo ruim | Sim, mas o modelo precisa estar íntegro | Repare a malha antes de fatiar |
| Simular a resistência da peça | Não | O Capítulo 5 estima; simulação de verdade é trabalho de CAD (Fusion 360, FreeCAD) |

**Exemplo:** um modelo baixado do Printables que não fatia (o programa diz que a malha tem erros): botão direito no objeto → **Fix through Netfabb** (o reparo online da Autodesk, embutido no programa) ou **Fix model**. Se o erro persistir, o modelo precisa de reparo fora do fatiador — não adianta mexer nos parâmetros de impressão, porque o problema está no modelo, não no fatiamento.

> **Atenção:** o "Fix model" do PrusaSlicer corrige erros simples (normais invertidas, buracos pequenos). Modelos com paredes de espessura zero, faces sobrepostas ou geometria não-manifold precisam de reparo de verdade — e o fatiador não é a ferramenta para isso. Fatia o modelo reparado, não o original: um modelo ruim fatiado é uma peça ruim impressa.

## 1.13 A primeira semana com o programa: o que esperar

A primeira semana com o PrusaSlicer tem uma curva previsível — e saber o que vem pela frente evita desistir no dia 2:

**Dia 1 — instalação e primeiro cubo.** O assistente de configuração, o primeiro fatiamento e a primeira impressão. O objetivo é um cubo de 20 mm medindo 20,00 mm. Se o cubo sair torto, o problema é a impressora, não o fatiador — e o Capítulo 8.7 mostra os testes.

**Dia 2 — a interface.** Plater, pré-visualização e estimativa. O objetivo é fatiar o projeto de demonstração e ler a estimativa sem medo. A tabela de tempos por tipo de linha (Capítulo 2.5) é a ferramenta mais útil da semana.

**Dia 3 — o primeiro perfil próprio.** Copiar o perfil 0.20mm SPEED, mudar a altura de camada para 0,28 mm e salvar com o seu nome. O objetivo é entender que perfil é cópia, não edição — e que o nome do perfil é a documentação dele.

**Dia 4 — a primeira peça útil.** O suporte de celular do Projeto 4, com 4 perímetros. O objetivo é uma peça que você usa — não um teste. Peças úteis motivam mais que cubos.

**Dia 5 — o primeiro problema.** Alguma coisa vai dar errado: a peça descola, sai com fios ou o topo fica furado. O objetivo é usar o Capítulo 11 como consulta — sintoma, causa, solução — e resolver sem mexer em dez parâmetros ao mesmo tempo.

**Dia 6 — o primeiro material novo.** PETG ou TPU, com o perfil genérico e a torre de temperatura. O objetivo é entender que cada rolo é um perfil novo — e que calibrar um rolo leva 30 minutos e economiza rolos inteiros.

**Dia 7 — o primeiro projeto completo.** O organizador do Projeto 11, ou o vaso do Projeto 3. O objetivo é fechar a semana com uma peça que fica na mesa — a prova de que a semana valeu.

**Exemplo:** quem segue esse roteiro chega ao fim da semana com três coisas que a maioria dos donos de impressora leva um mês para ter: um cubo calibrado, um perfil próprio que funciona e uma peça útil impressa. O resto do guia é aprofundamento — a base já está pronta.

> **Dica:** anote os valores que funcionaram num caderno (ou no campo Notes do perfil). Daqui a três meses, quando um rolo novo pedir calibração, você vai agradecer por ter anotado a temperatura e o fluxo que funcionaram — em vez de adivinhar tudo de novo.

## 1.14 O PrusaSlicer no dia a dia: o fluxo de trabalho completo

Depois da primeira semana, o trabalho no PrusaSlicer vira rotina — e a rotina tem um fluxo que vale decorar:

**1. Abrir o projeto (.3mf) ou o modelo (.stl).** Se é um modelo novo, ele vem pelo Add ou arrastado para a janela. Se é um projeto em andamento, ele vem pelo File → Open Project — com a mesa, os perfis e as configurações por objeto exatamente como estavam.

**2. Conferir os três seletores.** Printer, Filament e Print settings — os três certos, antes de qualquer outra coisa. Nove em cada dez erros de impressão começam aqui: o perfil errado selecionado, o filamento errado, a impressora errada. É a conferência de 5 segundos que evita horas de reimpressão.

**3. Posicionar e orientar.** Arrange para organizar, Place on Face para deitar a peça na orientação certa, Scale se o tamanho precisar mudar. A orientação é decidida agora — não depois de fatiar (Capítulo 5.6).

**4. Fatiar e ler a estimativa.** Slice now, depois a pré-visualização: tempo, filamento, custo e a tabela por tipo de linha. Se o tempo ou o custo assustar, é agora que se ajusta — altura de camada, preenchimento, suportes — e se fatia de novo. Fatiar é grátis; imprimir, não.

**5. Conferir a pré-visualização camada por camada.** O controle de camada (Capítulo 2.16) é a última chance de pegar um erro: a primeira camada cobrindo a base, os suportes onde deveriam estar, a costura no canto, o topo fechado. Cinco minutos de conferência evitam uma impressão inteira jogada fora.

**6. Exportar o G-code e imprimir.** Export G-code (Ctrl+G) e enviar para a impressora — pelo cartão, pelo pen drive ou pela rede (PrusaLink/Connect). O nome do arquivo já vem com o perfil e o material (Apêndice A.13).

**7. Olhar a primeira camada.** Os primeiros 2 minutos decidem a impressão: a primeira camada grudando, sem falhas, sem excesso nas bordas (Capítulo 4.17). Se ela estiver ruim, pare agora — não daqui a 2 horas.

**Exemplo:** o fluxo completo do suporte de celular do Projeto 4 leva 5 minutos no fatiador (abrir, conferir os perfis, orientar, fatiar, conferir, exportar) e 2 horas na impressora. Os 5 minutos no fatiador são os mais baratos da impressão — e os que mais evitam erro. Quem pula a conferência da pré-visualização paga com filamento e tempo.

> **Dica:** crie o hábito de salvar o projeto (.3mf) antes de exportar o G-code. O .3mf guarda a mesa, os perfis e as configurações — e se a impressão falhar, você reabre o projeto exatamente como estava, ajusta um parâmetro e fatia de novo, sem remontar nada.

## 1.15 O que fazer quando o programa não abre

O PrusaSlicer pode não abrir — e a causa quase sempre é uma destas:

| Sintoma | Causa provável | Solução |
|---|---|---|
| Nada acontece ao clicar no ícone (Linux) | Falta o runtime do Flatpak ou a instalação está incompleta | `flatpak update` e `flatpak run com.prusa3d.PrusaSlicer` no terminal para ver o erro |
| Janela abre e fecha na hora | Perfil corrompido na pasta de configuração | Apague (ou renomeie) a pasta `~/.config/PrusaSlicer` — o programa recria os perfis padrão |
| Erro de OpenGL / "failed to create context" | Driver de vídeo sem aceleração 3D | Rode com `LIBGL_ALWAYS_SOFTWARE=1` (renderização por software) |
| O assistente de configuração abre toda vez | A pasta de configuração é somente leitura | Confira as permissões da pasta `~/.config/PrusaSlicer` |
| O programa abre, mas a mesa está vazia e sem perfis | O assistente foi pulado ou os perfis não carregaram | Configuration → Configuration Wizard e refaça a escolha da impressora |

**Exemplo:** no Linux, o erro mais comum é o Flatpak desatualizado: o programa não abre e não diz por quê. No terminal, `flatpak update com.prusa3d.PrusaSlicer` resolve em 9 de cada 10 casos — e o terminal mostra o erro real, que a interface esconde. Antes de reinstalar, rode pelo terminal: o erro que aparece lá é o diagnóstico.

> **Atenção:** apagar a pasta `~/.config/PrusaSlicer` apaga os seus perfis — faça backup antes (File → Export → Export Config Bundle, Capítulo 3.10). Renomear a pasta (em vez de apagar) é mais seguro: se o problema não for o perfil, você restaura a pasta e os perfis voltam.

## 1.16 O assistente de configuração em detalhes

O Capítulo 1.3 apresentou o Configuration Wizard em quatro passos. Aqui vai o detalhe de cada tela — porque cada escolha do assistente define os perfis que você vai ver depois:

**A tela da conta Prusa.** A primeira tela oferece o login na conta Prusa, que sincroniza os perfis entre computadores e dá acesso ao Prusa Connect (o monitoramento remoto). Você pode pular sem prejuízo — o guia inteiro funciona sem login. A conta só vale a pena se você tem duas impressoras ou quer acompanhar a impressão pelo celular: sem ela, tudo funciona localmente, sem nuvem.

**A tela da impressora.** A lista traz as famílias: Prusa Research (MK4S, MK4, MINI+, XL, CORE One, MK3S+) e dezenas de terceiros. Cada impressora marcada traz os seus perfis de impressora, filamento e impressão — e os perfis de uma impressora não aparecem quando outra está selecionada. Marque só as impressoras que você tem: marcar 20 impressoras que você não tem polui os seletores com perfis que você nunca vai usar.

**A tela do filamento.** O assistente lista os filamentos compatíveis com as impressoras marcadas, por material e por fabricante. Marque pelo menos o Prusament PLA — e, se quiser, o Generic PLA. Os demais filamentos podem ser adicionados depois, sem refazer o assistente: Configuration → Configuration Wizard, marque o filamento novo e clique em Finish. O assistente só acrescenta — nunca apaga o que já estava marcado.

**A tela de atualizações.** O assistente pergunta se você quer verificar atualizações de perfis e do programa. Deixe marcado: os perfis da Prusa são atualizados com frequência e trazem correções de temperatura e velocidade dos fabricantes. As atualizações de perfis não apagam os seus perfis — os seus ficam separados, na pasta do usuário (Capítulo 3.10).

**Exemplo:** um usuário que marcou a MK4S e a MINI+ no assistente: no Plater, o seletor de Printer oferece as duas — e, ao trocar de uma para a outra, os seletores de Filament e Print settings passam a mostrar só os perfis daquela impressora. É o mesmo programa, dois conjuntos de perfis — e o assistente é o lugar onde os dois conjuntos nascem.

## 1.17 O primeiro mês: o que aprender depois da primeira semana

A primeira semana (Capítulo 1.13) deixa a base pronta. O primeiro mês aprofunda — e tem uma ordem que vale seguir:

**Semana 2 — os três testes de calibração.** Torre de temperatura, fluxo e retração (Capítulo 8.7), um rolo por vez. O objetivo é um perfil de filamento calibrado para cada rolo que você usa — com a temperatura, o fluxo e a retração anotados no campo Notes do perfil.

**Semana 3 — os suportes.** A esfera com e sem suporte (Projeto 2), o suporte orgânico e o Paint-on supports (Capítulo 6). O objetivo é saber quando o suporte é necessário e quando ele só atrapalha — e pintar o suporte onde ele precisa estar, em vez de deixar o programa decidir sozinho.

**Semana 4 — a primeira peça para vender ou presentear.** O organizador do Projeto 11, a luminária do Projeto 12 ou o letreiro do Projeto 7. O objetivo é uma peça que alguém usa — e a precificação do Capítulo 12.11, se for vender.

**Exemplo:** quem segue esse roteiro chega ao fim do primeiro mês com três coisas que a maioria dos donos de impressora leva três meses para ter: perfis calibrados para cada rolo, o domínio dos suportes e uma peça útil ou vendável. O resto do guia é aprofundamento — a base já está pronta, e o mês seguinte é só prática.

> **Dica:** no fim do primeiro mês, exporte o pacote de configuração (File → Export → Export Config Bundle) e guarde com o backup do computador. Os seus perfis são o seu patrimônio: se o disco falhar, o pacote devolve meses de ajuste fino em um minuto.

## 1.18 O PrusaSlicer no Linux, no Windows e no Mac: as diferenças

O guia usa o PrusaSlicer 2.9.8 no Linux (Flatpak), mas o programa é o mesmo no Windows e no Mac — e as diferenças são poucas:

| | Linux (Flatpak) | Windows | Mac |
|---|---|---|---|
| Instalação | Flathub (ou AppImage) | Instalador .exe | .dmg |
| Local dos perfis | `~/.config/PrusaSlicer/` | `%APPDATA%\PrusaSlicer\` | `~/Library/Application Support/PrusaSlicer/` |
| Atalhos | Ctrl / Alt | Ctrl / Alt | Cmd / Option |
| Desempenho | Igual, com aceleração de software | Igual | Igual, no Apple Silicon e no Intel |

**A diferença que importa.** No Mac, a tecla Cmd substitui o Ctrl em todos os atalhos: Cmd+C copia, Cmd+V cola, Cmd+Z desfaz — e o atalho Ctrl+clique do botão direito vira Cmd+clique no Mac. No resto, o programa é idêntico: os mesmos menus, os mesmos perfis, os mesmos valores. Os prints deste guia foram feitos no Linux, mas valem para os três sistemas — e o arquivo .3mf do projeto abre igual nos três.

**Exemplo:** um projeto .3mf criado no Linux abre no Windows e no Mac sem nenhuma conversão — e os perfis exportados em .ini ou .3mf também. O PrusaSlicer é multiplataforma de verdade: o trabalho que você faz num sistema vale no outro, sem adaptação.

# Capítulo 2 — Interface do PrusaSlicer: telas, painéis e atalhos

## 2.1 As quatro abas

O topo do PrusaSlicer tem quatro abas. Cada uma é uma etapa do trabalho:

| Aba | Para que serve |
|---|---|
| **Plater** | Montar a mesa, escolher impressora, filamento e impressão, e fatiar |
| **Print Settings** | As configurações do processo (camadas, perímetros, preenchimento, suportes, velocidades) |
| **Filament Settings** | As configurações do material (temperaturas, resfriamento, retração, fluxo) |
| **Printer Settings** | As configurações da máquina (mesa, bico, firmware, G-code de início e fim) |

O fluxo normal é Plater → (Slice now) → pré-visualização → (Export G-code). As outras três abas são os editores dos perfis: você quase nunca precisa abrir o editor de impressora no dia a dia, abre o de filamento quando troca de material, e o de impressão quando quer ajustar um parâmetro — mas na maior parte do tempo os três seletores do painel direito do Plater bastam.

**Exemplo:** para imprimir o projeto de demonstração, você não sai do Plater: escolhe os três perfis nos seletores, clica em Slice now e exporta o G-code. As abas de configuração só entram quando um parâmetro precisa mudar — e este guia diz em qual aba ele mora.

![As quatro abas no topo: Plater, Print Settings, Filament Settings e Printer Settings](imagens/cap-02-01.png)

## 2.2 O Plater, parte por parte

A tela do Plater tem três regiões: a barra de ferramentas no topo, a mesa no centro e o painel direito.

A barra de ferramentas, da esquerda para a direita, traz: **Add** (adicionar modelo — arrastar um arquivo para a janela faz o mesmo), **Delete** e **Delete All**, **Arrange** (organizar os objetos na mesa), **Copy** e **Paste**, e os botões de desfazer e refazer. A maioria dos ícones fica cinza até você selecionar um objeto — é o programa dizendo "isso aqui só faz sentido com algo selecionado".

À esquerda da mesa fica a barra vertical de ferramentas (os "gizmos"): **Move** (M), **Rotate** (R), **Scale** (S), **Place on Face** (F), **Cut** (C), **Paint-on supports**, **Paint-on seam**, **Emboss text** e **Measure**. Cada um abre um painel próprio com os seus campos — os Capítulos 5 e 9 explicam os mais usados.

O painel direito tem três blocos, de cima para baixo:

- **Printer:** a impressora e o bico (neste guia, Original Prusa MK4S 0.4). O ícone de lápis ao lado abre o editor da impressora (aba Printer Settings).
- **Filament:** o filamento da mesa (neste guia, Prusament PLA). O lápis ao lado abre o editor de filamento (aba Filament Settings).
- **Print settings:** o perfil de impressão (neste guia, 0.20mm SPEED @MK4S 0.4). O lápis ao lado abre o editor de impressão (aba Print Settings).

Abaixo dos três seletores fica a **lista de objetos** da mesa — cada objeto com o seu nome, e um clique com o botão direito abre as configurações por objeto (Capítulo 5.5). No canto inferior direito ficam os botões **Slice now** e, depois de fatiar, **Export G-code** e **Send to printer**.

![Painel direito do Plater: seletores de impressora, filamento e impressão, lista de objetos e o botão Slice now](imagens/cap-02-02.png)

> **Dica:** o ícone de disquete ao lado de cada seletor salva as mudanças que você fez naquele perfil. Se você mudou um valor e o nome do perfil ganhou um asterisco ou ficou em itálico, ele ainda não foi salvo — clique no disquete ou use "Save current preset" para guardar. Sem salvar, a mudança vale só para o fatiamento atual e se perde ao fechar o programa.

## 2.3 A mesa e os controles de vista

A mesa é a representação da área de impressão. No caso da MK4S, ela mostra a placa de aço PEI e o volume de 250 × 210 × 220 mm. Os objetos aparecem em laranja; ao selecionar um, ele ganha uma caixa ao redor e a barra de status (em baixo) mostra nome, tamanho, volume e número de triângulos.

Os controles de vista ficam no canto inferior esquerdo da mesa: **Top**, **Front** e os botões de zoom. O cubo de órbita gira a câmera. Atalhos úteis: **0** volta à vista isométrica, **1** à vista de cima, **2** à frente. A roda do mouse dá zoom (para frente aproxima, para trás afasta); arrastar com o botão direito gira a câmera; arrastar com o botão do meio (ou Shift + botão direito) move a mesa.

**Exemplo:** para ver a peça por baixo, clique em "Front" e arraste a mesa com o botão direito do mouse. Para voltar à vista de cima, clique em "Top" ou pressione 1.

## 2.4 A pré-visualização (Preview)

Depois de fatiar, o Plater muda para a pré-visualização: o G-code desenhado camada por camada. O que você vê:

- **O modelo colorido** pelo esquema escolhido no seletor de cor (o padrão é **Feature type**, tipo de linha): perímetro externo em laranja, perímetro interno em amarelo, topo em vermelho, preenchimento em verde, suportes em azul, deslocamentos ocultos por padrão.
- **A tabela da direita** com o tempo e o consumo de cada tipo de linha, e o total embaixo.
- **O controle de camada** à direita da mesa: arraste para subir e descer as camadas e ver como cada camada foi impressa. Abaixo dele, o seletor de vista da camada (uma camada só ou todas até ela).
- **O painel de informações** embaixo: tempo estimado, filamento usado (em metros e gramas) e custo estimado, quando o preço do filamento está preenchido no perfil.

![Pré-visualização com o seletor de cor em Feature type e a tabela de tempos por tipo de linha](imagens/cap-02-03.png)

Outros esquemas de cor úteis no mesmo seletor: **Height** (altura — mostra as camadas em degradê), **Speed** (velocidade — onde o bico acelera e onde freia), **Volumetric flow rate** (fluxo — onde o extrusor trabalha no limite) e **Tool** (ferramenta — qual extrusor imprime cada parte, no multimaterial). O Capítulo 7 usa o esquema Speed para diagnosticar impressões lentas.

**Exemplo:** suspeita que a costura ficou no meio da peça? Na pré-visualização, procure os pontos brancos de retração (ative "Retractions" na legenda) — a costura aparece como uma linha vertical de pequenos pontos. Se ela estiver numa face visível, troque a Seam position no Capítulo 9.

## 2.5 A estimativa: tempo, filamento e custo

Depois de fatiar o projeto de demonstração, a pré-visualização mostra a estimativa no canto inferior esquerdo: tempo total, comprimento e peso de filamento, e o custo (se o preço por quilo estiver no perfil do filamento). A tabela da direita detalha o tempo por tipo de linha — é ali que você descobre onde o tempo vai: perímetros, preenchimento, topo, suportes e deslocamentos.

![Estimativa do projeto de demonstração: tempo total, filamento em metros e gramas, e o custo estimado](imagens/cap-02-04.png)

> **Dica:** a estimativa do PrusaSlicer costuma errar por menos de 5% para mais ou para menos — é uma das mais confiáveis entre os fatiadores. Se o tempo estimado for muito diferente do real (mais de 15%), o culpado costuma ser a aceleração: confira se o perfil da impressora tem os limites de aceleração certos (Capítulo 7.5) e se o Input Shaper está ligado no perfil de impressão.

## 2.6 A aba Print Settings

A aba Print Settings é o editor do perfil de impressão. No modo Advanced, a coluna da esquerda lista as categorias:

| Categoria | O que controla |
|---|---|
| **Layers and perimeters** | Altura de camada, perímetros, topo e base, costura |
| **Infill** | Preenchimento: densidade, padrão, camadas sólidas |
| **Skirt and brim** | Saia, brim e raft |
| **Support material** | Suportes: tipo, ângulo, contato |
| **Speed** | Velocidades de impressão, deslocamento e primeira camada |
| **Multiple extruders** | Troca de filamento, torre de purga (MMU3) |
| **Advanced** | Largura de extrusão, pontes, balanços, fuzzy skin |
| **Output options** | Nome do arquivo, G-code binário, miniaturas |
| **Notes** | Anotações livres sobre o perfil |
| **Dependencies** | Perfis de impressora e filamento compatíveis |

No modo Simple, a mesma aba mostra só os campos essenciais — altura de camada, perímetros, preenchimento, suportes e brim — numa única página. O modo Expert acrescenta campos de desenvolvedor e de G-code por camada.

![Aba Print Settings no modo Advanced: categorias na coluna da esquerda e os campos de Layers and perimeters](imagens/cap-02-05.png)

**Exemplo:** para mudar a altura de camada, você não precisa abrir esta aba: o seletor de Print settings no Plater já oferece os perfis prontos (0.10mm DETAIL, 0.15mm QUALITY, 0.20mm SPEED...). A aba só entra quando você quer um valor que nenhum perfil pronto tem — por exemplo, 0,16 mm.

## 2.7 A aba Filament Settings

A aba Filament Settings é o editor do perfil de filamento, com as categorias:

| Categoria | O que controla |
|---|---|
| **Filament** | Tipo, fabricante, cor, densidade, preço, temperaturas |
| **Cooling** | Ventilador, tempo mínimo por camada, pontes |
| **Advanced** | Multiplicador de extrusão, retração, Z-hop |
| **Multimaterial** | Volumes de purga e torre de purga (MMU3) |
| **Notes** | Anotações livres sobre o rolo |
| **Dependencies** | Perfis de impressora dependentes |

É aqui que ficam as duas temperaturas mais importantes do guia: a do bico (Capítulo 8.2) e a da mesa (Capítulo 8.3). E é aqui que você anota o preço do rolo — sem ele, a estimativa de custo da pré-visualização fica em branco.

![Aba Filament Settings: categoria Filament com tipo, temperaturas e preço do Prusament PLA](imagens/cap-02-06.png)

## 2.8 A aba Printer Settings

A aba Printer Settings é o editor do perfil de impressora, com as categorias:

| Categoria | O que controla |
|---|---|
| **General** | Mesa, altura máxima, bico, firmware, limites |
| **Custom G-code** | G-code de início, fim, troca de camada e de ferramenta |
| **Extruder 1** | Diâmetro do bico, retração, Z-hop, ventoinha |
| **Notes** | Anotações livres sobre a impressora |
| **Dependencies** | Perfis de impressão e filamento compatíveis |

É a aba que você menos abre: os valores dela vêm prontos do assistente de configuração e só mudam quando o hardware muda (bico novo, mesa nova, firmware novo). O Capítulo 3.10 explica o que vale a pena olhar aqui — e o que é melhor não tocar.

![Aba Printer Settings: categoria General com o tamanho da mesa e o diâmetro do bico da MK4S](imagens/cap-02-07.png)

## 2.9 Preferências (Configuration → Preferences)

As preferências globais ficam em **Configuration → Preferences** (Ctrl+P). As que mais importam para este guia:

- **Mode:** Simple, Advanced ou Expert (Capítulo 1.6).
- **General → Remember output directory:** o programa lembra a última pasta de exportação do G-code.
- **General → Show splash screen:** a tela de abertura ao iniciar (pode desligar).
- **Other → Use binary G-code (.bgcode):** ligado por padrão na MK4S. Desligue se a sua impressora (ou o seu OctoPrint antigo) não aceitar `.bgcode`.
- **Other → Suppress " - default" suffix:** tira o sufixo " - default" dos nomes de perfil.
- **GUI → Use custom widgets / Dark mode:** a aparência do programa.
- **Presets → Update built-in presets automatically:** verifica atualizações dos perfis da Prusa ao abrir.

> **Dica:** se o seu OctoPrint ou o seu servidor de impressão reclamar de arquivo `.bgcode`, não é erro do fatiador: é o formato binário que o servidor não conhece. Desligue o "Use binary G-code" nas preferências e exporte de novo como `.gcode` comum — o conteúdo é o mesmo.

![Janela de preferências: modo Advanced, G-code binário e atualização automática de perfis](imagens/cap-02-08.png)

## 2.10 Atalhos que valem decorar

| Atalho | O que faz |
|---|---|
| Ctrl+I | Adicionar modelo |
| Ctrl+S | Salvar projeto (.3mf) |
| Ctrl+G | Exportar G-code |
| Ctrl+Z / Ctrl+Shift+Z | Desfazer / refazer |
| M / R / S | Move / Rotate / Scale (gizmos) |
| F | Place on Face (apoiar a peça na mesa) |
| C | Cut (cortar a peça) |
| A | Arrange (organizar na mesa) |
| 0 / 1 / 2 | Vista isométrica / topo / frente |
| Ctrl+P | Preferências |
| Shift+arrastar | Mover a peça no plano da mesa |

O Apêndice C lista todos os menus e atalhos. Por enquanto, decore só estes: Ctrl+I, Ctrl+G, M, R, S e A — eles cobrem 90% do trabalho no Plater.


## 2.11 Os esquemas de cor da pré-visualização

O seletor de cor da pré-visualização muda o que as cores significam — e cada esquema responde uma pergunta diferente:

| Esquema | Pergunta que responde |
|---|---|
| **Feature type** | O que é cada linha? (perímetro, topo, preenchimento, suporte) |
| **Height** | Em que altura está cada parte? (degradê por Z) |
| **Width** | Qual é a largura de cada linha? (onde o Arachne variou) |
| **Speed** | Onde o bico vai rápido e onde vai devagar? |
| **Volumetric flow rate** | Onde o extrusor trabalha no limite? |
| **Tool** | Qual filamento imprime cada parte? (multimaterial) |
| **Fan speed** | Onde o ventilador está ligado? |
| **Temperature** | Onde o bico está mais quente? (primeira camada vs resto) |

**Exemplo:** uma peça que demora demais: mude para Speed e procure as regiões vermelhas (devagar) — são os gargalos. Uma peça com sub-extrusão nas partes rápidas: mude para Volumetric flow rate e procure as regiões no limite (vermelho) — é o fluxo, não a velocidade, que está segurando.

> **Dica:** o esquema **Speed** é o melhor amigo de quem otimiza tempo. Se a peça inteira está azul (devagar), o problema é a aceleração — não a velocidade máxima. Se só o topo está vermelho (rápido), o problema é o Top solid infill.

## 2.12 A lista de objetos e o botão direito

A lista de objetos, no painel direito do Plater, é mais que uma lista: é o controle fino da mesa. Com o botão direito num objeto, você pode:

- **Add settings:** adicionar configurações só para aquele objeto (Capítulo 5.5).
- **Add modifier:** adicionar um modificador (um volume que muda as configurações numa região — por exemplo, mais preenchimento só na base).
- **Split:** dividir o objeto em partes (to objects / to parts).
- **Mirror / Rotate / Scale:** as mesmas ferramentas dos gizmos, por menu.
- **Fix model:** reparar a malha do modelo (buracos, normais invertidas).
- **Export as STL:** exportar o objeto de volta como STL.

**Exemplo:** um modelo com a base fraca e o resto bom: botão direito → Add modifier → Cylinder, posicione o cilindro na base e coloque Fill density 40% no modificador. Só a base fica reforçada — o resto continua a 15%.

## 2.13 A barra de status: o que ela conta

A barra de status, embaixo da mesa, mostra sempre: o nome do objeto selecionado, o tamanho em X/Y/Z, o volume em mm³ e o número de triângulos da malha. O número de triângulos importa: modelos com mais de 1 milhão de triângulos fatiam devagar e podem travar o programa em computadores fracos. Se o fatiamento está lento, olhe os triângulos — e simplifique o modelo (Mesh → Simplify) antes de culpar o programa.


## 2.14 Os gizmos, um a um

A barra vertical à esquerda da mesa tem as ferramentas de manipulação do objeto. Cada uma abre um painel com os seus campos:

| Gizmo | Atalho | O que faz |
|---|---|---|
| **Move** | M | Mover o objeto em X, Y e Z (ou arrastar) |
| **Rotate** | R | Girar o objeto nos três eixos |
| **Scale** | S | Escalar o objeto (em mm ou em %) |
| **Place on Face** | F | Apoiar uma face do objeto na mesa |
| **Cut** | C | Cortar o objeto num plano |
| **Paint-on supports** | — | Pintar onde o suporte pode ou não ir |
| **Paint-on seam** | — | Pintar onde a costura pode ficar |
| **Emboss text** | — | Gravar texto em relevo na peça |
| **Measure** | — | Medir distâncias no modelo |
| **Variable layer height** | — | Variar a altura de camada ao longo da peça |

**Exemplo:** para escalar o cubo de 20 mm para 30 mm: selecione o cubo, pressione S, digite 30 no campo X (o Y e o Z acompanham, se o cadeado estiver fechado) e pressione Enter. Para escalar só a altura: abra o cadeado e mude só o Z.

> **Dica:** o cadeado no painel Scale trava as proporções: com ele fechado, mudar um eixo muda todos; com ele aberto, cada eixo muda sozinho. Para um vaso mais alto sem ficar mais largo, abra o cadeado e mude só o Z.

## 2.15 Mover, girar e escalar com precisão

Os gizmos têm dois modos: **arrastar** (rápido, impreciso) e **digitar** (lento, exato). Para mover o objeto 10 mm para a direita: selecione o Move, clique no campo X e digite +10. Para girar 90°: selecione o Rotate, clique no campo Z e digite 90. Para centralizar: botão direito → Place on Face, ou o botão Arrange.

**Exemplo:** o encosto do Projeto 4 precisa de 60° no eixo X: selecione o cubo, pressione R, digite 60 no campo X e pressione Enter. O cubo gira exatamente 60° — sem arrastar e sem adivinhar.

## 2.16 A pré-visualização em detalhe: o controle de camada

O controle de camada, à direita da mesa na pré-visualização, tem duas partes: o **slider vertical** (arraste para subir e descer as camadas) e o **seletor de vista** (uma camada só, ou todas até ela). Abaixo, o painel de G-code mostra o código gerado, linha por linha.

**Exemplo:** para conferir se a costura ficou no canto: suba o slider até a metade da peça e procure os pontos brancos de retração. Para conferir se o suporte toca a peça no lugar certo: desça até a primeira camada do suporte e veja onde ele nasce. O controle de camada é a radiografia da peça — use-o antes de imprimir, não depois.


## 2.17 A barra de ferramentas completa do Plater

O Capítulo 2.2 apresentou a barra de ferramentas do topo. Aqui vai o resto dela — os botões que só aparecem quando fazem sentido:

| Botão | Quando aparece | O que faz |
|---|---|---|
| **Add** | Sempre | Adicionar modelo (STL, OBJ, 3MF, STEP) |
| **Delete / Delete All** | Com objeto selecionado | Apagar o objeto ou todos os objetos |
| **Arrange** | Com objetos na mesa | Organizar os objetos sem sobreposição |
| **Copy / Paste** | Com objeto selecionado | Copiar e colar o objeto (o colado fica deslocado 10 mm) |
| **Undo / Redo** | Sempre | Desfazer e refazer a última ação |
| **Slice now** | Sempre | Fatiar o projeto com os perfis atuais |
| **Export G-code** | Depois de fatiar | Gravar o G-code (Ctrl+G) |
| **Send to printer** | Depois de fatiar, com PrusaLink/Connect | Enviar o G-code para a impressora pela rede |

**Exemplo:** para duplicar o cubo de demonstração 4 vezes na mesa: selecione o cubo, Ctrl+C, Ctrl+V três vezes e clique em Arrange. Os quatro cubos ficam organizados sem sobreposição — e o fatiamento mostra o tempo total dos quatro juntos, que é menor que 4 vezes o tempo de um só (o aquecimento e a purga são divididos).

> **Dica:** o botão **Arrange** respeita a folga do extrusor (Capítulo 9.6): ele afasta os objetos o suficiente para o bico passar entre eles sem bater. Se o Arrange deixar muito espaço vazio, é a folga trabalhando — não um erro. Para juntar os objetos, desative a folga nas preferências (só se você souber o que está fazendo).

## 2.18 O painel de camadas e o G-code gerado

A pré-visualização tem um recurso que o Capítulo 2.16 só mencionou: o **painel de G-code**. Abaixo do controle de camada, ele mostra o código gerado, linha por linha, com a linha atual destacada conforme você move o slider. É a radiografia da peça em texto:

- **Cada linha é um comando:** `G1 X10 Y20 E0.5` move o bico para (10, 20) extrudando 0,5 mm de filamento; `M104 S225` ajusta a temperatura do bico para 225 °C.
- **O que procurar:** comandos `M600` (troca de filamento, Capítulo 10.2) e `M104` com temperaturas diferentes (trocas de temperatura por camada, Capítulo 8.12).
- **Para que serve:** conferir se uma pausa, uma troca de cor ou uma mudança de temperatura entrou no G-code no lugar certo — antes de imprimir, não depois.

**Exemplo:** você marcou uma troca de cor na camada 20 (Projeto 7). No painel de G-code, mova o slider até a camada 20 e procure o `M600`: ele deve aparecer logo no início da camada. Se ele estiver na camada 19 ou 21, a troca foi marcada na altura errada — volte e ajuste. É a conferência de 30 segundos que evita uma peça com as cores trocadas.

> **Atenção:** o G-code gerado é o que a impressora executa — o programa não guarda o "projeto" no G-code. Se você editar o G-code à mão (num editor de texto) e depois refatiar, as edições se perdem. Edições no G-code valem só para aquela exportação; ajustes permanentes vão no perfil ou no G-code por camada (Apêndice A.7).

## 2.19 O menu de contexto da mesa

O botão direito na mesa (fora de qualquer objeto) abre um menu que o Capítulo 2.12 só mencionou de passagem. Aqui vai ele completo:

| Item | O que faz |
|---|---|
| **Add** | Adicionar modelo à mesa |
| **Arrange** | Organizar os objetos sem sobreposição |
| **Delete All** | Apagar todos os objetos da mesa |
| **Copy / Paste** | Copiar e colar os objetos selecionados |
| **Select All** | Selecionar todos os objetos |
| **Undo / Redo** | Desfazer e refazer |
| **Place on Face** | Apoiar o objeto selecionado numa face |
| **Fix model** | Reparar a malha do objeto selecionado |

**Exemplo:** para limpar a mesa e começar de novo: botão direito na mesa vazia → Delete All. Para duplicar todos os objetos da mesa: botão direito → Select All → Copy → Paste — os objetos colados ficam deslocados 10 mm, e o Arrange organiza tudo. É mais rápido que duplicar um por um.

> **Dica:** o menu de contexto muda com o que está selecionado: com um objeto selecionado, ele mostra as opções do objeto (Add settings, Add modifier, Split, Mirror); com a mesa vazia, mostra as opções da mesa. Se uma opção que você procura não aparece, confira o que está selecionado — o menu só mostra o que faz sentido naquele momento.

## 2.20 Várias mesas e o modo sequencial na prática

O PrusaSlicer tem **várias mesas** (plates): cada mesa é um conjunto de objetos que pode ser fatiado e impresso separadamente — no mesmo projeto. É o recurso do Capítulo 2.12 que quase ninguém usa — e que resolve dois problemas:

**Problema 1 — peças demais para uma mesa.** Dez peças pequenas não cabem numa mesa de 250 × 210 mm. Com duas mesas (5 peças em cada), o projeto continua um só — e você imprime uma mesa de cada vez, sem remontar nada.

**Problema 2 — peças com perfis diferentes.** Uma mesa com PLA e outra com PETG, no mesmo projeto: cada mesa tem os seus objetos e os seus perfis. É o jeito de organizar um lote com materiais diferentes sem misturar.

**Exemplo:** um lote de 10 suportes de celular para vender: 5 na mesa 1 e 5 na mesa 2. Imprima a mesa 1, depois a mesa 2 — sem remontar o projeto. Se a mesa 1 falhar, a mesa 2 continua intacta. E o modo sequencial (Capítulo 9.6) imprime as peças de uma mesa uma a uma — se uma falhar, as outras já estão prontas.

> **Atenção:** as mesas compartilham os três seletores de perfil — mudar o perfil numa mesa muda em todas. Se as mesas precisam de perfis diferentes, use as configurações por objeto (Capítulo 5.5) em cada mesa — não os seletores.

## 2.21 A pré-visualização em detalhe: os esquemas de cor na prática

O Capítulo 2.11 listou os esquemas de cor. Aqui vai quando usar cada um — com o problema que cada um resolve:

| Esquema | Use quando | O que procurar |
|---|---|---|
| **Feature type** | Sempre (o padrão) | O que é cada linha: perímetro, topo, preenchimento, suporte |
| **Speed** | A peça demora demais | As regiões vermelhas (rápidas) e azuis (devagar) — onde o tempo vai |
| **Volumetric flow rate** | A peça subextrui nas partes rápidas | As linhas em vermelho (no limite do fluxo) |
| **Height** | A peça tem alturas diferentes | O degradê por Z — onde a peça é alta e onde é baixa |
| **Width** | Paredes com espessura irregular | Onde o Arachne variou a largura da linha |
| **Tool** | Multimaterial | Qual filamento imprime cada parte |
| **Fan speed** | Balanços caindo | Onde o ventilador está ligado — e onde não está |
| **Temperature** | A primeira camada soltando | Onde o bico está mais quente (primeira camada vs resto) |

**Exemplo:** uma peça que demora demais: mude para Speed e procure as regiões vermelhas (devagar) — são os gargalos. Uma peça com sub-extrusão nas partes rápidas: mude para Volumetric flow rate e procure as regiões no limite (vermelho) — é o fluxo, não a velocidade, que está segurando. Uma peça com a costura no lugar errado: mude para Feature type e ative "Retractions" na legenda — a costura aparece como uma linha vertical de pontos brancos.

> **Dica:** o esquema Speed é o melhor amigo de quem otimiza tempo. Se a peça inteira está azul (devagar), o problema é a aceleração — não a velocidade máxima. Se só o topo está vermelho (rápido), o problema é o Top solid infill.

## 2.22 O painel de informações: tempo, filamento e custo

O painel de informações, embaixo da pré-visualização, mostra três números — e cada um responde uma pergunta diferente:

**Tempo estimado.** Quanto a impressão leva, sem contar o aquecimento (2–5 minutos, Capítulo 7.9). A estimativa erra por menos de 5% na maioria dos casos — e quando erra mais, o culpado é a aceleração real (diferente da configurada) ou o Input Shaper desligado.

**Filamento usado.** Em metros e em gramas — e o custo estimado, quando o preço do rolo está no perfil do filamento (Capítulo 3.4). Sem o preço no perfil, o custo fica em branco — e a pré-visualização não mostra quanto a peça custa.

**A tabela por tipo de linha.** À direita da mesa, a tabela detalha o tempo de cada tipo de linha: perímetros, preenchimento, topo, suportes e deslocamentos. É ali que você descobre onde o tempo vai — e é a ferramenta mais útil para otimizar uma peça lenta (Capítulo 7.13).

**Exemplo:** o projeto de demonstração: 35 minutos, 15 g de filamento, R$ 1,80 de custo — e a tabela mostra 14 minutos de perímetros, 10 de preenchimento, 5 de topo e base, 4 de suportes e 2 de deslocamentos. Tirar o suporte da esfera corta 4 minutos; subir a camada para 0,28 mm corta 8. A tabela diz onde cortar — antes de você mexer em qualquer parâmetro.

## 2.23 A barra de status e o que ela mostra

Na parte de baixo da janela, a barra de status mostra quatro informações — e cada uma evita um erro:

**O objeto selecionado.** O nome do objeto e as suas dimensões (X × Y × Z). É ali que você confirma o tamanho antes de imprimir: um modelo que devia ter 30 mm e mostra 300 mm está com a escala errada (Capítulo 5.10) — e a barra de status mostra isso antes de você fatiar.

**A posição.** As coordenadas X, Y e Z do objeto na mesa. Um objeto fora da mesa (X negativo, ou além dos 250 mm) não imprime — e a barra de status mostra a posição antes do erro.

**O perfil ativo.** A impressora, o filamento e o perfil de impressão selecionados. É ali que você confirma que está imprimindo com o perfil certo: um perfil de PETG com filamento PLA é o erro mais comum de quem troca de material e esquece de trocar o perfil.

**O estado do programa.** "Pronto" ou "Fatiando..." — e a mensagem de erro, quando há. Um erro de fatiamento aparece na barra de status antes de qualquer outro lugar.

**Exemplo:** um modelo importado que mostra 300 × 300 × 300 mm na barra de status: a escala está em metros, não em milímetros — e o modelo precisa ser reduzido para 10% (Capítulo 5.10). A barra de status é o lugar mais rápido de confirmar o tamanho: antes de fatiar, antes de imprimir, antes de desperdiçar filamento.

# Capítulo 3 — Impressora, perfis e filamento: o que cada perfil controla

## 3.1 Os três perfis, na prática

O Capítulo 1.7 apresentou os três perfis. Aqui vai o detalhe de cada um — o que ele controla, onde ele mora e quando você precisa mexer nele.

| Perfil | Controla | Onde editar |
|---|---|---|
| **Printer** | Mesa, bico, firmware, limites, G-code de início/fim | Aba Printer Settings |
| **Filament** | Temperaturas, resfriamento, retração, fluxo, preço | Aba Filament Settings |
| **Print settings** | Camadas, perímetros, preenchimento, suportes, velocidades | Aba Print Settings |

A regra de ouro: **mexa no perfil mais específico possível**. Temperatura do bico é coisa do filamento; velocidade é coisa da impressão; tamanho da mesa é coisa da impressora. Mexer no lugar errado cria um perfil que só funciona naquela combinação — e depois você não lembra por que a peça saiu diferente.

## 3.2 A impressora de referência: Original Prusa MK4S

A impressora de referência deste guia é a **Original Prusa MK4S**, com bico **0,4 mm high-flow** (o bico que acompanha a impressora). Os números dela:

| Característica | Valor |
|---|---|
| Volume de impressão | 250 × 210 × 220 mm |
| Bico | 0,4 mm high-flow (brass CHT) |
| Extrusor | Nextruder, direct-drive, com Loadcell |
| Mesa | Placa de aço PEI removível, magnética |
| Firmware | Marlin 2 (G-code flavor `marlin2`) |
| Input Shaper | Sim, nativo no firmware |
| Multimaterial | MMU3 (até 5 filamentos, opcional) |

A MK4S tem o extrusor direct-drive (o motor fica no cabeçote, empurrando o filamento direto para o bico) — por isso a retração dela é curta, menos de 1 mm. Impressoras Bowden (com o motor longe do bico e um tubo no meio) precisam de retrações de 4–6 mm. Se você usa outra impressora, os valores de retração do Capítulo 8.5 não valem para ela — use os do perfil da sua impressora.

![Seletor de impressora no Plater: Original Prusa MK4S 0.4 selecionada](imagens/cap-03-01.png)

> **Dica:** o bico high-flow (HF) da MK4S tem um furo interno maior e derrete mais filamento por segundo que um bico comum — é ele que permite as velocidades do perfil SPEED. Se você trocar o bico por um comum (não-HF) e mantiver o perfil HF, a impressão vai subextruir nas partes rápidas. O perfil da impressora tem que combinar com o bico instalado: HF com HF, comum com comum.

## 3.3 Outras impressoras: o PrusaSlicer não é só para Prusa

O assistente de configuração (Configuration → Configuration Wizard) lista dezenas de fabricantes além da Prusa: Creality (Ender, K1), Anycubic (Kobra), Bambu Lab, Elegoo, Voron, Qidi, Flashforge e muitas outras. Cada uma traz os seus perfis de impressora, filamento e impressão prontos — com mesa, bico e limites certos.

Para adicionar uma impressora depois: abra o assistente, marque a impressora nova e clique em Finish. Os perfis antigos continuam lá — o assistente só acrescenta.

**Exemplo:** se você tem uma Ender-3 V2 além da MK4S, marque as duas no assistente. No Plater, o seletor de Printer passa a oferecer as duas — e, ao trocar, os seletores de Filament e Print settings passam a mostrar só os perfis daquela impressora. É o mesmo programa, dois conjuntos de perfis.

> **Atenção:** perfis de impressora de terceiros (da comunidade) podem ter temperaturas e velocidades erradas para a sua máquina. Antes de imprimir com um perfil novo, confira pelo menos a temperatura do bico e da mesa no editor de filamento — um perfil com 250 °C para PLA vai entupir o bico e queimar o filamento.

## 3.4 O perfil de filamento: o que vem dentro

O perfil de filamento (aba Filament Settings → Filament) guarda:

| Campo | Prusament PLA (MK4S) | O que significa |
|---|---|---|
| Filament type | PLA | O material |
| Vendor | Prusament | O fabricante |
| Nozzle temperature (1ª camada) | 230 °C | Temperatura do bico na primeira camada |
| Nozzle temperature | 225 °C | Temperatura do bico nas demais camadas |
| Bed temperature (1ª camada) | 60 °C | Temperatura da mesa na primeira camada |
| Bed temperature | 60 °C | Temperatura da mesa nas demais camadas |
| Density | 1,24 g/cm³ | Densidade, para o cálculo de peso |
| Spool weight | 1000 g | Peso do rolo, para o cálculo de custo |
| Filament cost | (preço do rolo) | Preço, para a estimativa de custo |

Os valores acima são os do perfil **Prusament PLA @MK4S** na versão 2.9.8, lidos na tela. Repare: a MK4S imprime PLA mais quente que as Prusas antigas (a MK3S usava 215 °C) — o bico high-flow e o resfriamento de 360° permitem derreter mais rápido, e o perfil compensa com temperatura mais alta.

![Aba Filament Settings com as temperaturas do Prusament PLA: 230 °C na primeira camada, 225 °C nas demais, mesa a 60 °C](imagens/cap-03-02.png)

**Exemplo:** se o seu PLA é de outra marca, não use o perfil Prusament às cegas: crie uma cópia com o nome da marca (Capítulo 3.7) e ajuste as temperaturas conforme a embalagem do rolo — a maioria dos PLAs pede 200–220 °C. O perfil Prusament é o ponto de partida, não a verdade universal.

## 3.5 Trocar de filamento

Trocar de filamento no meio de um projeto é só trocar o seletor **Filament** no Plater. Mas atenção a três coisas:

1. **O filamento tem que estar habilitado para a sua impressora.** O seletor só mostra os filamentos que o assistente de configuração marcou para aquela impressora. Se o que você quer não aparece, abra o assistente e marque-o.
2. **Trocar o filamento não troca o perfil de impressão.** Um perfil 0.20mm SPEED continua 0.20mm SPEED — só as temperaturas e a retração mudam.
3. **A cor do filamento no seletor é só visual.** Ela muda a cor do modelo na mesa e na pré-visualização — não muda nada no G-code. A cor real é a do rolo que está na impressora.

**Exemplo:** para imprimir o projeto de demonstração em PETG em vez de PLA: troque o seletor para **Prusament PETG**, fatia de novo e confira a estimativa. O tempo muda pouco; as temperaturas sobem para 240 °C no bico e 85 °C na mesa — e o programa avisa se o perfil de impressão não for compatível com o material.

![Seletor de filamento no Plater: Prusament PLA selecionado, com os perfis de PETG e de outras marcas na lista](imagens/cap-03-05.png)

## 3.6 O perfil de impressão

O perfil de impressão (aba Print Settings) é o que mais muda o resultado — e o que este guia mais explica. Os perfis prontos da MK4S na 2.9.8:

| Perfil | Altura de camada | Para que serve |
|---|---|---|
| 0.05mm ULTRATHIN | 0,05 mm | Detalhe extremo, peças minúsculas |
| 0.10mm DETAIL | 0,10 mm | Detalhe alto, peças pequenas |
| 0.15mm QUALITY | 0,15 mm | Bom equilíbrio para peças visíveis |
| 0.20mm SPEED | 0,20 mm | O padrão: rápido e bom o bastante |
| 0.20mm STRUCTURAL | 0,20 mm | Peças mecânicas: mais lento, mais forte |
| 0.30mm DRAFT | 0,30 mm | Rascunho rápido, peças grandes e simples |

Cada perfil traz ainda uma variante **IS** (Input Shaper) quando a impressora suporta — na MK4S, os perfis de velocidade usam o Input Shaper do firmware para imprimir mais rápido sem vibrar. O perfil de referência deste guia é o **0.20mm SPEED @MK4S 0.4**.

![Seletor de Print settings no Plater: 0.20mm SPEED @MK4S 0.4 selecionado](imagens/cap-03-03.png)

**Exemplo:** um vaso decorativo de 100 mm de altura leva cerca de 3 horas no 0.15mm QUALITY e cerca de 2 horas no 0.20mm SPEED — a diferença está só na altura de camada e nas velocidades. Para uma peça que vai ficar na prateleira, o SPEED basta; para uma peça que vai ser fotografada de perto, o QUALITY vale o tempo extra.

## 3.7 Criar um perfil próprio

Nunca edite um perfil pronto por cima — crie uma cópia com o seu nome. O caminho, em qualquer uma das três abas:

1. Selecione o perfil que vai servir de base.
2. Clique no ícone de **disquete com +** (Save preset as new) ou em **Save current preset as**.
3. Dê um nome claro, com o que ele muda: `0.20mm SPEED PLA seda` é melhor que `Meu perfil 1`.
4. Faça as mudanças e clique no **disquete** (Save current preset) para guardar.

O perfil novo aparece no seletor com o seu nome — e só existe no seu computador, até você exportá-lo (Capítulo 3.10).

> **Dica:** o nome do perfil é a documentação dele. Inclua o material e o uso: `PETG 0.20mm forte`, `PLA 0.12mm miniaturas`, `TPU 0.20mm flexível`. Daqui a três meses, você vai agradecer.

## 3.8 Guia de filamentos: qual usar para cada peça

| Filamento | Bico / mesa | Difícil? | Use para |
|---|---|---|---|
| **PLA** | 225 / 60 °C | Fácil | Peças decorativas, protótipos, tudo no começo |
| **PETG** | 240 / 85 °C | Médio | Peças que pegam sol ou calor moderado, suportes |
| **ASA** | 260 / 105 °C | Difícil | Peças externas, precisa de câmara fechada |
| **ABS** | 255 / 100 °C | Difícil | Peças mecânicas, precisa de câmara fechada |
| **TPU** | 230 / 50 °C | Médio | Peças flexíveis (capas, juntas, pés) |
| **PA (nylon)** | 270 / 100 °C | Difícil | Engrenagens, peças de desgaste, precisa secar |
| **PC** | 270 / 110 °C | Difícil | Peças de alta temperatura e resistência |

As temperaturas são as dos perfis Prusament na MK4S — outros fabricantes pedem valores próximos, mas confira a embalagem do rolo. A regra geral: **comece pelo PLA**. Ele não empena, não precisa de câmara fechada e perdoa quase tudo. Só passe para PETG quando o PLA não aguentar o uso da peça — e para ABS/ASA quando tiver câmara fechada.

**Exemplo:** um suporte de celular para o carro (sol + calor) em PLA vai deformar no primeiro verão. Em PETG, aguenta. Um gancho de parede para o banheiro (umidade) em PLA dura anos. A escolha do material é uma decisão de engenharia, não de gosto — e o Capítulo 12 mostra quanto cada um custa por peça.

## 3.9 Bicos e variantes: quando trocar

O bico padrão da MK4S é o **0,4 mm high-flow**. Outros diâmetros mudam tudo:

| Bico | Altura de camada útil | Use para |
|---|---|---|
| 0,25 mm | 0,05–0,15 mm | Miniaturas, letras miúdas, detalhe extremo |
| 0,4 mm | 0,10–0,30 mm | O padrão: serve para quase tudo |
| 0,6 mm | 0,15–0,40 mm | Peças grandes e rápidas, menos detalhe |
| 0,8 mm | 0,20–0,60 mm | Peças muito grandes, vasos, protótipos rápidos |

Trocar o bico no programa é trocar o perfil de impressora: o assistente de configuração tem uma variante da MK4S para cada diâmetro (MK4S 0.25, 0.4, 0.6, 0.8). Troque o bico físico, troque o perfil no seletor — e fatia de novo: as velocidades, as larguras de linha e os tempos mudam todos.

> **Atenção:** bico de aço (hardened) ou ObXidian é obrigatório para filamentos abrasivos (com fibra de carbono, fibra de vidro ou glow-in-the-dark). Um bico de latão comum é comido por dentro em poucas horas com esses materiais — o furo alarga, a extrusão fica irregular e o bico vai para o lixo.

## 3.10 Gerenciar perfis: importar, exportar e fazer backup

Os perfis vivem em três lugares:

- **Perfis embutidos (built-in):** os da Prusa e os do assistente. São atualizados pelo programa e não podem ser apagados — só copiados.
- **Perfis do usuário:** os que você criou ou importou. Ficam na pasta de configuração do programa (`~/.config/PrusaSlicer`, no Linux).
- **Pacotes de configuração (`.ini`):** arquivos de texto com perfis completos, para compartilhar ou guardar.

Para exportar os seus perfis: **File → Export → Export Config Bundle** — ele grava todos os seus perfis (impressora, filamento e impressão) num só arquivo `.ini`. Guarde esse arquivo junto com o backup do computador: se o disco falhar, ele devolve anos de ajuste fino em um minuto. Para importar: **File → Import → Import Config Bundle**.

![Menu File → Export → Export Config Bundle, para guardar todos os perfis num arquivo .ini](imagens/cap-03-04.png)

> **Dica:** faça o backup do pacote de configuração toda vez que criar um perfil que funciona bem. O arquivo é pequeno (menos de 1 MB) e é a diferença entre "perdi tudo" e "importei e continuei".

## 3.11 O editor de filamento, aba por aba

A aba Filament Settings tem quatro categorias que valem conhecer (o Capítulo 8 detalha cada parâmetro):

- **Filament:** tipo, fabricante, cor, densidade, preço, temperaturas de bico e mesa. É a identidade do rolo.
- **Cooling:** ventilador de peça (quando liga, quanto sopra), tempo mínimo por camada e resfriamento de pontes. É o que mais afeta o acabamento em PLA.
- **Advanced:** multiplicador de extrusão (flow), retração, Z-hop e pressão. É onde mora a calibração do filamento.
- **Multimaterial:** volumes de purga e torre de purga, para quem tem MMU3 (Capítulo 10).

**Exemplo:** para um PLA que deixa fios (stringing), o ajuste é na aba Advanced do filamento: subir a retração de 0,8 para 1,2 mm. Para um PLA que empena nas pontas, o ajuste é na aba Cooling: baixar o ventilador nas primeiras camadas. O mesmo sintoma, dois lugares diferentes — e o Capítulo 11 diz qual é qual.

## 3.12 Quando criar um perfil novo de impressora

Quase nunca. O perfil de impressora só precisa ser criado quando o hardware muda de verdade: bico de outro diâmetro, mesa nova, extrusor trocado, firmware com G-code diferente. Para todo o resto, o perfil certo já existe no assistente — ou é um perfil de impressão ou de filamento que você precisa, não de impressora.

Se você tem uma impressora sem perfil pronto (modelo raro ou montada em casa), o caminho é: copie o perfil da impressora mais parecida, ajuste o tamanho da mesa e a altura máxima na aba Printer Settings → General, e fatia um cubo de teste antes de qualquer peça séria.

## 3.13 Filamento de outra marca no perfil genérico

O PrusaSlicer traz perfis **Generic PLA**, **Generic PETG** e **Generic ABS** para cada impressora — são os perfis para filamentos sem perfil próprio. Use-os como base para qualquer marca: selecione o genérico, ajuste as temperaturas conforme a embalagem do rolo e salve uma cópia com o nome da marca (`PLA 3D Lab 220°C`).

A diferença entre o perfil Prusament e o genérico está nos detalhes: o Prusament tem a densidade e o diâmetro medidos daquele rolo, a temperatura exata e o preço. O genérico usa valores médios — funciona, mas a estimativa de custo e de peso fica aproximada.

## 3.14 Guardar rolos: umidade, poeira e o saco com sílica

O filamento absorve umidade do ar — e filamento úmido imprime mal (fios, bolhas, estalos no bico). A regra é simples: **rolo aberto, rolo guardado**. Depois de imprimir, guarde o rolo num saco fechado com sílica (aqueles saquinhos que vêm na embalagem) ou numa caixa seca. PLA aguenta semanas fora; PETG e nylon pedem secagem antes de usar se ficaram dias expostos.

> **Dica:** se o filamento estala e solta fumaça ao sair do bico, ele está úmido — não é o perfil que está errado. Seque o rolo (estufa a 45–50 °C por 4–6 horas para PLA, ou um secador de filamento) e imprima de novo antes de mexer em qualquer parâmetro.


## 3.15 Perfis de impressora da comunidade: quando usar (e quando desconfiar)

Além dos perfis oficiais da Prusa e dos fabricantes, existem perfis da comunidade (no Printables, no GitHub e em fóruns). Eles valem quando a sua impressora não tem perfil oficial — e pedem desconfiança sempre:

- **Confira as temperaturas** antes de imprimir: um perfil com 250 °C para PLA vai entupir o bico.
- **Confira o tamanho da mesa:** um perfil com a mesa errada pode mandar o bico para fora da área de impressão.
- **Confira o G-code de início:** um Start G-code de outra impressora pode aquecer o bico errado ou mover eixos que não existem.

**Exemplo:** um perfil da comunidade para uma impressora chinesa sem perfil oficial: importe, confira mesa (220 × 220 mm), bico (0,4 mm) e temperaturas (PLA 210 °C), fatia um cubo de teste e só então imprima uma peça séria. O cubo de teste é o filtro que separa um perfil bom de um perfil perigoso.

## 3.16 O que o perfil de impressora controla — e o que ele não controla

O perfil de impressora controla o hardware: mesa, bico, firmware, limites de temperatura e velocidade, retração do extrusor e o G-code de início e fim. Ele **não** controla a qualidade da peça — isso é do perfil de impressão — nem o material — isso é do perfil de filamento.

**Exemplo:** uma peça com a parede feia não é problema do perfil de impressora — é do perfil de impressão (velocidade, altura de camada) ou do filamento (temperatura, fluxo). Mexer no perfil de impressora para corrigir a parede é como trocar o pneu do carro porque o rádio chia: o lugar está errado.

## 3.17 Filamento de outra marca no perfil genérico — o passo a passo

1. Selecione o perfil **Generic PLA** (ou o genérico do material) no seletor de Filament.
2. Abra a aba Filament Settings e ajuste as temperaturas conforme a embalagem do rolo.
3. Salve uma cópia com o nome da marca: **Save preset as new** → `PLA 3DLab 215°C`.
4. Imprima o cubo de teste e ajuste o fluxo (Capítulo 8.7).
5. Anote o preço do rolo no perfil — a estimativa de custo passa a funcionar.

**Exemplo:** um PLA nacional que pede 200–220 °C: comece com 210 °C no bico e 60 °C na mesa, imprima a torre de temperatura e ajuste. Em duas impressões, o perfil genérico vira um perfil da marca — e você nunca mais precisa adivinhar.


## 3.18 A MK4S contra as outras Prusas: MINI+, XL e CORE One

O guia usa a MK4S como referência — mas o assistente oferece outras Prusas, e os valores mudam entre elas:

| Impressora | Mesa | Bico | O que muda no guia |
|---|---|---|---|
| **MK4S** (referência) | 250 × 210 × 220 mm | 0,4 mm HF, Nextruder | Nada — é a base de todos os valores |
| **MINI+** | 180 × 180 × 180 mm | 0,4 mm, Bowden | Retração de 3,2 mm (não 0,8 mm); velocidades menores; sem Input Shaper |
| **XL** | 360 × 360 × 360 mm | 0,6 mm, Nextruder | Mesa maior, bico maior, perfis próprios; o multimaterial é por troca de ferramenta, não MMU3 |
| **CORE One** | 250 × 220 × 270 mm | 0,4 mm HF, Nextruder | Câmara fechada (ABS/ASA sem empenar); velocidades parecidas com a MK4S |
| **MK3S+** | 250 × 210 × 210 mm | 0,4 mm, E3D V6 | Sem Input Shaper, sem bico HF: os perfis SPEED são mais lentos |

**Exemplo:** o mesmo cubo de demonstração na MINI+ leva mais tempo que na MK4S — não porque a MINI+ seja pior, mas porque o extrusor Bowden pede retração maior e aceleração menor. Os conceitos do guia valem para todas; os números, só para a MK4S. Se a sua impressora é outra, use os perfis dela no assistente e leia os valores na tela — o guia diz onde cada parâmetro mora, e o perfil da sua impressora diz quanto ele vale.

> **Dica:** se você tem duas Prusas (uma MK4S e uma MINI+, por exemplo), o PrusaSlicer gerencia as duas no mesmo programa: o seletor de Printer troca a impressora e os perfis juntos. É o mesmo fluxo do Capítulo 3.3 — só que com duas máquinas da mesma marca.

## 3.19 Perfis de terceiros na prática: Ender, Kobra e Voron

O Capítulo 3.3 listou os fabricantes terceiros. Aqui vai o que muda na prática para os três mais comuns no Brasil:

**Creality Ender-3 (e K1).** A Ender-3 é Bowden: retração de 4–6 mm (não 0,8 mm) e velocidades mais baixas — os perfis de velocidade da MK4S não valem para ela. A K1 já é direct-drive e rápida, com perfis próprios no assistente. O erro clássico é usar o perfil da MK4S numa Ender-3: a peça sai com fios (retração curta demais) e o tempo estimado fica errado.

**Anycubic Kobra (S1, 2, 3).** A Kobra S1 tem perfil oficial no assistente, com a mesa e o bico certos. O cuidado é a temperatura: o perfil da Kobra usa 210–220 °C para PLA (não 225 °C, como a MK4S) — e a primeira camada pede 60 °C na mesa, igual. Quem usa o perfil da MK4S numa Kobra imprime PLA quente demais e com fios.

**Voron (2.4, Trident, 0.2).** As Voron são montadas em casa e não têm perfil único: o assistente traz perfis da comunidade, que pedem conferência (Capítulo 3.15). O cuidado é o firmware: as Voron usam Klipper, e o G-code flavor tem que ser Klipper (não Marlin) — com o flavor errado, a impressora ignora comandos ou trava.

**Exemplo:** um usuário com Ender-3 V2 e MK4S no mesmo programa: no seletor de Printer, a Ender-3 mostra os perfis dela (retração 5 mm, velocidades 50–80 mm/s) e a MK4S mostra os dela (retração 0,8 mm, 200 mm/s). Trocar de impressora sem trocar o perfil é o erro mais comum de quem tem duas máquinas — e o sintoma é sempre o mesmo: a peça sai diferente do que a estimativa prometia.

## 3.20 O perfil da impressora na prática: o que olhar

O Capítulo 3.10 disse que a aba Printer Settings é a que você menos abre. Aqui vai o que vale olhar nela — e o que é melhor não tocar:

**Vale olhar:**

| Campo | Por quê |
|---|---|
| **Bed shape** | Confere se a mesa é a da sua impressora — um perfil com a mesa errada manda o bico para fora da área |
| **Max print height** | A altura máxima: uma peça mais alta que isso não cabe — e o programa avisa |
| **Nozzle diameter** | Tem que combinar com o bico instalado: HF com HF, comum com comum (Capítulo 3.2) |
| **G-code flavor** | Marlin 2 na MK4S, Klipper na Voron — com o flavor errado, a impressora ignora comandos |
| **Retraction — Length** | 0,8 mm na MK4S, 3,2 mm na MINI+, 4–6 mm na Ender-3 — é o valor que muda com o extrusor |

**Melhor não tocar:**

| Campo | Por quê |
|---|---|
| **Start G-code / End G-code** | O G-code de início e fim vem pronto do perfil — mexer nele pode aquecer o bico errado ou mover eixos que não existem |
| **Bed shape — custom** | Só se a mesa foi trocada de verdade (mesa nova, extrusor novo) |
| **Firmware — Retraction** | A retração por firmware só vale se o firmware foi configurado para ela — na MK4S, a retração é do fatiador |

**Exemplo:** um usuário com uma MK4S que trocou o bico de 0,4 mm HF por um de 0,6 mm HF: no assistente, ele marca a variante MK4S 0.6 — e o perfil muda sozinho: mesa igual, bico 0,6 mm, velocidades e larguras recalculadas. Trocar só o bico físico sem trocar o perfil é o erro clássico: o programa continua fatiando para 0,4 mm, e a peça sai com sobre-extrusão.

## 3.21 Filamento: como escolher o rolo certo

O Capítulo 3.8 comparou os materiais. Aqui vai a decisão de compra — porque o rolo certo depende do uso, não do preço:

**Para começar (as primeiras 10 impressões):** PLA de uma marca conhecida, branco ou cinza — a cor clara mostra os defeitos (e os acertos) melhor que o preto. Um rolo de 1 kg custa R$ 100–150 e rende ~100 cubos de demonstração.

**Para peças que pegam sol ou calor:** PETG — o PLA deforma a 60 °C (um carro no sol passa disso). O PETG aguenta 80 °C e custa quase o mesmo que o PLA.

**Para peças mecânicas:** PETG-CF ou PA-CF — a fibra de carbono deixa a peça rígida, mas pede bico de aço (Capítulo 8.16) e custa 2–3 vezes o PLA.

**Para peças flexíveis:** TPU 95A — o mais fácil dos flexíveis. TPU 85A é mais mole e mais difícil de imprimir; comece pelo 95A.

**Para peças externas:** ASA — aguenta sol e chuva, mas pede câmara fechada (ou a CORE One). Sem câmara, o ASA empena.

**Exemplo:** o rolo certo para o suporte de celular do Projeto 4 é o PLA — ele não pega sol direto, não sofre força extrema e o PLA é o mais fácil de imprimir. O rolo certo para o mesmo suporte no carro é o PETG — o sol do carro deforma o PLA em um verão. A escolha do material é uma decisão de engenharia: onde a peça vai ficar, o que ela vai aguentar e por quanto tempo.

> **Dica:** guarde a embalagem do rolo com as temperaturas recomendadas — e anote no perfil do filamento (campo Notes) a temperatura que funcionou para aquele rolo. Cada rolo é um perfil: o mesmo PLA de duas marcas pede temperaturas diferentes, e o perfil certo é o do rolo, não o do material.

## 3.22 O perfil de impressão na prática: os seis perfis prontos

O Capítulo 3.6 listou os seis perfis prontos da MK4S. Aqui vai quando usar cada um — com o tempo e a qualidade que cada um entrega:

| Perfil | Altura | Tempo (cubo 30 mm) | Use para |
|---|---|---|---|
| 0.05mm ULTRATHIN | 0,05 mm | ~90 min | Detalhe extremo, peças minúsculas, letras miúdas |
| 0.10mm DETAIL | 0,10 mm | ~55 min | Detalhe alto, peças pequenas, miniaturas |
| 0.15mm QUALITY | 0,15 mm | ~45 min | Peças visíveis, bom equilíbrio |
| 0.20mm SPEED | 0,20 mm | ~35 min | O padrão: rápido e bom o bastante |
| 0.20mm STRUCTURAL | 0,20 mm | ~50 min | Peças mecânicas: mais lento, mais forte |
| 0.30mm DRAFT | 0,30 mm | ~23 min | Rascunho rápido, peças grandes e simples |

**Exemplo:** o mesmo cubo de 30 mm leva 90 minutos no ULTRATHIN e 23 minutos no DRAFT — e a diferença visível é só nas curvas: no ULTRATHIN, os degraus somem; no DRAFT, eles são visíveis de longe. Para um protótipo que vai ser testado e jogado fora, o DRAFT basta; para uma peça que vai ser fotografada de perto, o DETAIL vale o tempo extra. O perfil certo é o que entrega a qualidade que a peça precisa — não a maior qualidade possível.

> **Atenção:** o perfil STRUCTURAL não é só "mais lento" — ele muda as velocidades, as acelerações e o fluxo para dar mais adesão entre camadas. Uma peça mecânica impressa no SPEED pode parecer igual à do STRUCTURAL — mas quebra com metade da força. Para peças que vão sofrer força de verdade, o STRUCTURAL não é luxo: é o perfil certo.

## 3.24 O que fazer quando um perfil some

Perfis somem — e o motivo quase sempre é o mesmo: o programa atualizou e o perfil era de uma versão antiga, ou o arquivo de configuração foi corrompido. O que fazer, em ordem:

1. **Confira o seletor de Printer.** Os perfis de filamento e de impressão são filtrados pela impressora selecionada (Capítulo 3.2). Se você trocou de impressora, os perfis da outra não aparecem — e não sumiram, só estão escondidos.
2. **Confira o modo Simple/Advanced/Expert.** Alguns parâmetros e perfis só aparecem nos modos avançados (Capítulo 3.3).
3. **Restaure o pacote de configuração.** File → Import → Import Config Bundle, com o arquivo que você exportou (Capítulo 1.17). O pacote devolve todos os perfis de uma vez.
4. **Se não houver backup:** o assistente de configuração (Configuration → Configuration Wizard) recria os perfis prontos da Prusa — mas os seus perfis personalizados se perderam. É por isso que o backup do Capítulo 1.17 existe: sem ele, meses de ajuste fino somem em um segundo.

**Exemplo:** um perfil que sumiu depois de uma atualização: o assistente recriou os perfis prontos, e o Import Config Bundle devolveu os personalizados. O tempo total de recuperação foi de 2 minutos — porque o backup existia. Sem o backup, seriam horas de reconfiguração. Exporte o pacote de configuração toda vez que mudar um perfil: é o seguro mais barato do guia.

# Capítulo 4 — Qualidade: altura de camada, perímetros, topo e base

## 4.1 A categoria Layers and perimeters, de cima a baixo

A categoria **Layers and perimeters** (Print Settings, modo Advanced) é a que mais influencia o aspecto da peça. De cima para baixo, ela tem: Layer height, First layer height, Vertical shells (perímetros), Horizontal shells (topo e base), Seam, e as seções de precisão. Os valores abaixo são os do perfil **0.20mm SPEED @MK4S 0.4**, lidos na tela.

![Categoria Layers and perimeters, parte superior: altura de camada, perímetros e cascas](imagens/cap-04-01.png)

## 4.2 Layer height — altura de camada

| Parâmetro | Valor padrão |
|---|---|
| Layer height | 0,2 mm |
| First layer height | 0,2 mm |

A altura de camada é a espessura de cada fatia. Ela define a resolução vertical da peça: a 0,2 mm, uma parede inclinada mostra degraus visíveis de 0,2 mm; a 0,08 mm, os degraus quase somem — mas a impressão leva 2,5 vezes mais tempo.

A **First layer height** (primeira camada) vale a pena deixar igual à altura normal na maioria dos casos. Uma primeira camada mais grossa (0,25–0,3 mm) ajuda a compensar uma mesa levemente desnivelada; uma mais fina melhora a aderência em mesas bem niveladas.

**Exemplo:** o cubo de demonstração tem 30 mm de altura. A 0,2 mm, são 150 camadas — o número que aparece no indicador de camada da pré-visualização. A 0,12 mm seriam 250 camadas e o tempo subiria de cerca de 35 para cerca de 55 minutos.

> **Dica:** a altura de camada não pode passar de 75% do diâmetro do bico. Com bico 0,4 mm, o teto é 0,3 mm — acima disso o filamento não é "amassado" contra a camada anterior e a adesão entre camadas cai. É por isso que o perfil DRAFT para em 0,30 mm.

## 4.3 Perimeters — paredes

| Parâmetro | Valor padrão |
|---|---|
| Perimeters (mínimo) | 2 |
| Extra perimeters if needed | Marcado |
| Ensure vertical shell thickness | Marcado |
| Thin walls | Desmarcado |
| Detect thin walls | Marcado |

Os perímetros são as paredes da peça — as linhas que formam o contorno de cada camada. O número de perímetros define a espessura da parede: com 2 perímetros de 0,45 mm, a parede tem 0,9 mm. Mais perímetros = peça mais forte e topo mais bonito, mas mais tempo e mais filamento.

O **Extra perimeters if needed** adiciona um perímetro extra onde a peça precisa (em balanços e transições), sem você pedir. O **Thin walls** força o programa a imprimir paredes mais finas que o bico — só marque quando uma parede fina some da impressão (Capítulo 4.13).

**Exemplo:** uma caixa de 100 × 70 × 40 mm com 2 perímetros usa cerca de 25 g de filamento. Com 4 perímetros, usa cerca de 35 g — e aguenta o dobro de peso na tampa. Para peças decorativas, 2 bastam; para peças funcionais, 3–4 são o ponto certo.

## 4.4 Horizontal shells — topo e base

| Parâmetro | Valor padrão |
|---|---|
| Solid layers — Top | 5 |
| Solid layers — Bottom | 3 |
| Minimum shell thickness — Top | 0,8 mm |
| Minimum shell thickness — Bottom | 0,6 mm |

As cascas horizontais são as camadas sólidas que fecham a peça em cima e embaixo. O topo precisa de mais camadas que a base (5 contra 3) porque o topo é impresso sobre o preenchimento — e as primeiras camadas de topo afundam um pouco nos vazios do infill. Se o topo mostra o desenho do preenchimento por baixo, aumente as camadas de topo para 6–7 (ficha 11.4).

**Exemplo:** uma peça com 15% de preenchimento e 3 camadas de topo mostra o padrão do infill através do topo. Com 5 camadas, o topo fica liso. A diferença é de poucos minutos — e é a diferença entre "parece impresso" e "parece comprado".

## 4.5 Seam — a costura

| Parâmetro | Valor padrão |
|---|---|
| Seam position | Aligned |
| Preferred seam position | Rear |

A costura (seam) é o ponto onde cada camada começa e termina — e onde o bico para e recomeça a extrusão. Ela sempre deixa uma marquinha. A **Seam position** decide onde essa marca fica:

- **Aligned:** todas as camadas começam no mesmo ponto — a marca vira uma linha vertical discreta, fácil de esconder num canto.
- **Rear:** no fundo da peça (o lado oposto à câmera).
- **Nearest / Random:** espalha a marca, o que disfarça em peças orgânicas mas deixa pontinhos em todo lugar.

**Exemplo:** no cubo de demonstração, a costura Aligned fica numa das arestas verticais — praticamente invisível. Em um vaso redondo, a mesma configuração cria uma linha vertical visível do lado de fora; aí vale testar a posição Rear ou pintar a costura manualmente (ferramenta de pintura de costura, Capítulo 9.2).

> **Dica:** o **Scarf seam** (costura em lenço, no modo Expert) é um recurso novo que sobrepõe o início e o fim da camada em vez de deixar um ponto — promete costuras quase invisíveis em peças cilíndricas. Ainda é experimental: teste em uma peça pequena antes de confiar.

## 4.6 Quality — precisão

| Parâmetro | Valor padrão |
|---|---|
| Slice gap closing radius | 0,049 mm |
| Resolution | 0,012 mm |
| Arc fitting | Enabled |
| X-Y hole compensation | 0 mm |
| X-Y contour compensation | 0 mm |
| Elephant foot compensation | 0,15 mm |
| Precise wall | Marcado |
| Precise Z height | Desmarcado |

A seção de precisão tem os ajustes que mais parecem "mágicos" — e dois deles resolvem problemas clássicos:

- **Elephant foot compensation (0,15 mm):** a primeira camada tende a "espalhar" na mesa (o famoso pé de elefante). O programa encolhe a primeira camada em 0,15 mm para compensar. Se a base da sua peça continua maior que o resto, aumente para 0,2–0,3 mm.
- **X-Y hole compensation:** furos impressos sempre saem menores que o modelo (o plástico contrai e o bico arredonda as bordas). Um furo de 3 mm para um parafuso M3 pode sair com 2,7 mm. Coloque 0,1–0,2 mm aqui e o furo volta ao tamanho certo — sem precisar redesenhar a peça.

![Categoria Layers and perimeters, meio: costura e precisão](imagens/cap-04-02.png)

## 4.7 Ironing — passar a ferro

| Parâmetro | Valor padrão |
|---|---|
| Enable ironing | Desmarcado |
| Ironing type | Top surfaces |
| Flow rate | 15% |
| Spacing between ironing passes | 0,1 mm |
| Ironing speed | 30 mm/s |

O ironing (passar a ferro) faz o bico voltar sobre o topo da peça, sem extrudir quase nada, alisando a superfície com o calor. O resultado é um topo liso, quase sem linhas visíveis — mas custa tempo: o ironing pode dobrar o tempo de uma peça plana.

**Exemplo:** uma plaquinha de 100 × 60 mm com o topo liso leva 25 minutos sem ironing e 40 minutos com ironing. Para uma peça que vai ficar visível (uma tampa, um letreiro), vale. Para uma peça interna, não.

> **Atenção:** o ironing só funciona bem com o bico limpo e a primeira camada de topo bem feita. Se o topo tem falhas, o ironing não corrige — ele só espalha o problema. Resolva o topo primeiro (ficha 11.4) e só então ligue o ironing.

## 4.8 Perimeter generator: Classic x Arachne

| Parâmetro | Valor padrão |
|---|---|
| Perimeter generator | Arachne |

O gerador de perímetros decide como as paredes são desenhadas. O **Arachne** (o padrão desde a 2.6) varia a largura da linha para preencher paredes de espessura irregular — uma parede de 1 mm vira duas linhas de 0,5 mm em vez de uma linha de 0,42 mm mais um vão. O **Classic** usa largura fixa e deixa vãos onde a parede não cabe num número inteiro de linhas.

**Exemplo:** uma parede de 1 mm de espessura com Arachne sai sólida, com duas linhas de 0,5 mm. Com Classic, sai uma linha de 0,42 mm de cada lado e um vão de 0,16 mm no meio — que o programa tenta preencher com gap fill, nem sempre com sucesso. Para quase tudo, deixe o Arachne.

## 4.9 A primeira camada, em detalhes

A primeira camada decide se a impressão vai dar certo: ela é a fundação de tudo. Três ajustes mandam nela:

1. **First layer height (0,2 mm):** igual à altura normal, por padrão. Mais grossa compensa mesa desnivelada; mais fina melhora a aderência.
2. **First layer speed (20 mm/s):** devagar, de propósito — o filamento precisa de tempo para grudar. Nunca suba a velocidade da primeira camada acima de 30 mm/s sem testar.
3. **Elephant foot compensation (0,15 mm):** encolhe a primeira camada para compensar o espalhamento.

**Exemplo:** se a primeira camada solta no meio da impressão, a ordem de verificação é: mesa limpa → velocidade da primeira camada → temperatura da mesa → Z-offset (calibração da impressora, não do fatiador). A ficha 11.1 detalha cada passo.

## 4.10 Qual altura de camada usar

| Altura | Tempo relativo | Use para |
|---|---|---|
| 0,05–0,08 mm | 3–4× mais lento | Miniaturas, letras miúdas |
| 0,10–0,12 mm | 2× mais lento | Peças pequenas com detalhe |
| 0,15–0,20 mm | Padrão | Quase tudo |
| 0,24–0,30 mm | 30–40% mais rápido | Peças grandes e simples |

A regra prática: **a altura de camada é o ajuste que mais muda o tempo e o que menos muda a resistência**. Uma peça a 0,3 mm é quase tão forte quanto a 0,15 mm — só mais feia nas curvas. Para protótipos e peças internas, use 0,28–0,30 mm sem culpa.

## 4.11 Altura de camada variável: detalhe onde precisa, velocidade onde não precisa

A ferramenta **Variable layer height** (ícone na barra de ferramentas da esquerda, ou Edit → Variable layer height) deixa você variar a altura de camada ao longo da peça: fina onde tem detalhe (curvas, rostos, letras) e grossa onde é reto. O programa mostra um gráfico da peça com a altura de cada faixa — arraste para afinar ou engrossar.

**Exemplo:** um vaso com a base reta e o gargalo curvo: deixe a base a 0,28 mm e o gargalo a 0,12 mm. O tempo fica perto do da peça toda a 0,28 mm, e o gargalo sai liso como se fosse a 0,12 mm. É o melhor custo-benefício do programa — e quase ninguém usa.

> **Dica:** depois de ajustar a altura variável, o perfil de impressão ganha um asterisco: a altura variável é uma configuração do objeto, não do perfil. Ela fica salva no projeto (.3mf), não no perfil — se você fatiar outro modelo, a altura variável não vai junto.

![Ferramenta de altura de camada variável: o gráfico da peça com as faixas finas no gargalo e grossas na base](imagens/cap-04-03.png)

## 4.12 Quando a parede some: paredes finas e o limite do bico

Uma parede mais fina que a largura de linha (0,45 mm) não pode ser impressa como parede — o programa precisa de pelo menos uma linha para fazê-la. Com **Detect thin walls** marcado (o padrão), ele tenta imprimir paredes finas com uma linha só. Com **Thin walls** marcado, ele força a impressão mesmo quando a parede é mais fina que o bico.

**Exemplo:** um modelo com parede de 0,3 mm some do fatiamento — na pré-visualização, a parede simplesmente não aparece. A solução não é mexer no fatiador: é engrossar a parede no modelo para pelo menos 0,45 mm (uma linha) ou 0,9 mm (duas linhas). Se o modelo não pode mudar, marque Thin walls e aceite uma parede frágil.

## 4.13 Topo e base: cascas, padrão sólido e o teto que afunda

O topo de uma peça é impresso sobre o preenchimento — e as primeiras camadas de topo afundam nos vazios. Três ajustes evitam isso:

- **Top solid layers (5):** mais camadas de topo cobrem o afundamento. Suba para 6–7 se o topo mostra o infill.
- **Top fill pattern (Monotonic):** o padrão monotônico imprime as linhas sempre na mesma direção, sem zigue-zague — o topo fica mais uniforme e sem marcas de mudança de direção.
- **Infill / Top interface:** o **Solid infill** usa 100% nas camadas de topo; o padrão **Rectilinear** é o mais rápido, o **Monotonic** é o mais bonito.

**Exemplo:** uma tampa de caixa com 15% de infill e 3 camadas de topo mostra o desenho do grid através do topo. Com 5 camadas e padrão Monotonic, o topo fica liso. A diferença é de 2 minutos numa peça de 1 hora.

## 4.14 A ordem de impressão das paredes: dentro para fora, ou fora para dentro?

| Parâmetro | Valor padrão |
|---|---|
| External perimeters first | Desmarcado |

Com o padrão (desmarcado), o programa imprime as paredes de dentro para fora: primeiro as internas, depois a externa. Isso dá mais tempo para a parede interna esfriar antes da externa passar — e a externa, que é a que se vê, sai mais limpa. Marque **External perimeters first** quando a peça tem balanços: a parede externa impressa primeiro sustenta o balanço melhor.

**Exemplo:** uma peça com um balanço de 45° na parede externa sai com a borda caída no modo padrão. Com External perimeters first, a borda sai mais limpa — mas a parede externa pode ficar com marcas da parede interna por baixo. É troca: acabamento por sustentação.


## 4.15 A espessura da parede e o bico: a conta que decide tudo

A parede da peça é um número inteiro de linhas: com largura de linha de 0,45 mm, uma parede de 0,9 mm são 2 linhas; de 1,35 mm, 3 linhas. Uma parede de 1,0 mm não cabe num número inteiro — o programa faz 2 linhas (0,9 mm) e preenche o resto com gap fill, ou usa o Arachne para variar a largura (Capítulo 4.8).

**Exemplo:** ao modelar uma caixa, faça as paredes com espessura múltipla de 0,45 mm (0,9 / 1,35 / 1,8 mm). A peça sai sólida, sem vãos e sem gap fill. Uma parede de 1,0 mm sai com um vão de 0,1 mm no meio — que o programa tenta preencher, nem sempre com sucesso.

> **Dica:** se você modela em CAD, configure a espessura de parede padrão para 0,9 mm (2 perímetros) ou 1,8 mm (4 perímetros). É o detalhe que separa um modelo que imprime bem de um modelo que dá trabalho.

## 4.16 Quando o topo afunda: o teto que cede

O topo de uma peça grande e plana, impresso sobre um preenchimento baixo (5–10%), afunda: as primeiras camadas de topo não têm apoio suficiente e cedem nos vazios. Três soluções, em ordem de custo:

1. **Mais camadas de topo** (5 → 7): as camadas de cima cobrem o afundamento das de baixo. Custo: poucos minutos.
2. **Mais preenchimento** (15% → 25%): o topo tem mais apoio. Custo: mais filamento.
3. **Padrão de preenchimento mais denso no topo** (Support cubic): o preenchimento fica mais denso perto do topo, sem gastar filamento embaixo. Custo: quase nada.

**Exemplo:** uma tampa de 100 × 100 mm com 10% de infill e 5 camadas de topo afunda no meio. Com 7 camadas de topo, o afundamento some. Com Support cubic a 15%, o topo sai perfeito com o mesmo filamento — é a solução mais elegante.

## 4.17 A primeira camada vista de perto: o que procurar

Depois de imprimir a primeira camada, olhe para ela antes de deixar a impressora sozinha. Uma primeira camada boa tem:

- **Linhas juntas, sem falhas:** as linhas se tocam, sem buracos entre elas.
- **Sem excesso nas bordas:** a borda da peça não tem rebarba de plástico.
- **Textura uniforme:** a superfície é lisa, sem ondulações.

Se as linhas estão separadas, o bico está longe demais da mesa (Z-offset alto) ou o fluxo está baixo. Se há excesso nas bordas, o bico está perto demais ou o fluxo está alto. Se a superfície ondula, a mesa está desnivelada. A primeira camada é o diagnóstico mais rápido que existe — e ela acontece nos primeiros 2 minutos da impressão.


## 4.18 Bridging e Overhangs — pontes e balanços

As pontes e os balanços são os dois casos em que o filamento é impresso no ar — e os dois têm ajustes próprios na categoria Advanced:

| Parâmetro | Valor padrão | Quando mudar |
|---|---|---|
| Bridge flow ratio | 1,0 | Desça para 0,9 se a ponte afunda |
| Bridge speed | 50 mm/s | Desça para 30 mm/s se a ponte cai |
| Bridge fan speed | 100% | Raramente — ponte precisa de vento máximo |
| Overhangs — fan speed | 100% | Raramente |

**Exemplo:** uma ponte de 15 mm entre duas paredes sai caída com Bridge speed a 50 mm/s. A 30 mm/s, com o ventilador a 100%, ela sai reta. A ponte é o teste mais honesto do resfriamento: se as pontes caem, o ventilador não está dando conta — ou a temperatura está alta demais.

## 4.19 Small features: os detalhes que somem

Detalhes pequenos (letras de 2 mm, pinos de 1 mm) somem do fatiamento quando são menores que a largura de linha. Três soluções:

1. **Baixe a altura de camada** para 0,12 mm: os detalhes verticais aparecem.
2. **Troque o bico** para 0,25 mm: os detalhes horizontais aparecem.
3. **Marque Thin walls** (Capítulo 4.3): o programa força a impressão dos detalhes finos.

**Exemplo:** um texto em relevo de 2 mm de altura some a 0,2 mm de camada — são só 10 camadas, e as letras se fundem. A 0,12 mm, o texto aparece legível. Para texto, a altura de camada importa mais que o bico.

## 4.20 A ordem de impressão das paredes — o resto da história

O Capítulo 4.14 apresentou o External perimeters first. Aqui vai o resto: a ordem das paredes afeta também a **aderência entre camadas**. Com as paredes de dentro para fora (o padrão), cada parede apoia na anterior — e a parede externa, que é a última, tem onde grudar. Com as paredes de fora para dentro, a parede externa é impressa no ar (sobre o preenchimento) e pode ficar solta.

**Exemplo:** uma parede fina (2 perímetros) impressa de fora para dentro sai com a parede externa solta — ela não tem onde grudar. De dentro para fora, ela gruda na parede interna. Para paredes finas, deixe o padrão. Para balanços, marque o External perimeters first só naquela peça (configuração por objeto, Capítulo 5.5).


## 4.21 Arachne em detalhes: quando o Classic ainda vale

O Capítulo 4.8 apresentou o Arachne como padrão. Aqui vai o resto da história — porque o Classic ainda existe, e há casos em que ele é melhor:

| Situação | Arachne | Classic |
|---|---|---|
| Parede de espessura irregular (0,9–1,2 mm) | Melhor: varia a largura e preenche tudo | Deixa vãos que o gap fill tenta cobrir |
| Parede fina exata (0,45 mm, uma linha) | Igual | Igual |
| Letras e detalhes pequenos | Melhor: a linha se adapta ao detalhe | Pode sumir com detalhes menores que a largura |
| Peças com tolerância apertada (encaixes, roscas) | Pior: a largura variável muda as dimensões | Melhor: largura fixa, dimensões previsíveis |
| Velocidade de fatiamento | Mais lento (calcula a largura em cada ponto) | Mais rápido |
| Compatibilidade com firmwares antigos | Igual | Igual |

**Exemplo:** uma porca M6 impressa com Arachne pode sair com a rosca 0,05 mm maior que o modelo — porque a largura da linha variou para preencher a parede. Com Classic, a rosca sai no tamanho certo (ou com um vão previsível, que o gap fill cobre). Para peças de precisão, troque o gerador para Classic só naquela peça (configuração por objeto, Capítulo 5.5) e deixe o Arachne no resto.

> **Dica:** se você não sabe qual gerador usar, deixe o Arachne — ele é o padrão por um motivo. Só troque para Classic quando uma peça de precisão sair com as dimensões erradas e você já tiver descartado fluxo e compensação (Capítulo 4.6). O gerador é o último suspeito, não o primeiro.

## 4.22 Camadas adaptativas: o resumo do capítulo

A altura de camada variável (Capítulo 4.11) é poderosa — e tem um resumo que vale guardar:

1. **Onde usar:** peças com detalhe concentrado numa região (um rosto no topo, letras na lateral, um gargalo curvo).
2. **Onde não usar:** peças uniformes (um cubo, uma caixa) — a altura variável não ganha nada e só complica o fatiamento.
3. **Quanto afinar:** no máximo 2,5× de diferença (0,28 mm na base, 0,12 mm no detalhe). Mais que isso, a transição fica visível como uma linha na peça.
4. **Onde salvar:** a altura variável é configuração do objeto — fica no projeto (.3mf), não no perfil (Capítulo 4.11).
5. **Quanto economiza:** numa peça típica, 20–30% de tempo contra a peça toda fina — com o detalhe igual.

**Exemplo:** um busto de 150 mm de altura: a base e o peito a 0,28 mm, o rosto a 0,12 mm. O tempo fica em ~4 horas (contra ~6 horas tudo a 0,12 mm) e o rosto sai tão liso quanto. É o ajuste que mais economiza tempo por qualidade entregue — e o que mais gente ignora.

## 4.23 Primeira camada: o guia completo

O Capítulo 4.9 apresentou a primeira camada. Aqui vai o guia completo — porque a primeira camada decide a impressão inteira:

**O que a primeira camada precisa fazer:** grudar na mesa, cobrir a base sem falhas e ter a espessura certa. Três ajustes mandam nela — e a ordem de verificação é sempre a mesma:

1. **Mesa limpa.** Água e detergente neutro, sem gordura de dedo. A placa PEI não gosta de álcool isopropílico — ele deixa resíduo que piora a adesão com o tempo. Lave, seque e não toque na área de impressão.
2. **First layer height (0,2 mm).** Igual à altura normal, por padrão. Mais grossa (0,25–0,3 mm) compensa mesa desnivelada; mais fina (0,15 mm) melhora a aderência em mesa bem nivelada.
3. **First layer speed (20 mm/s).** Devagar, de propósito. O filamento precisa de tempo para grudar — e a primeira camada é o único lugar onde devagar é sempre melhor.
4. **Elephant foot compensation (0,15 mm).** Encolhe a primeira camada para compensar o espalhamento na mesa.
5. **Temperatura da mesa (60 °C para PLA).** A mesa quente mantém a base aquecida para ela não contrair e descolar.

**O que procurar na primeira camada impressa:**

| O que você vê | O que significa | O que fazer |
|---|---|---|
| Linhas juntas, sem falhas, textura uniforme | Primeira camada boa — pode deixar imprimindo | Nada |
| Linhas separadas, com buracos entre elas | Bico longe demais da mesa, ou fluxo baixo | Desça o Z-offset, ou suba o fluxo para 1,02 |
| Excesso nas bordas, rebarba de plástico | Bico perto demais, ou fluxo alto | Suba o Z-offset, ou desça o fluxo para 0,98 |
| Superfície ondulada | Mesa desnivelada | Rode o Mesh Bed Leveling (ficha 11.19) |
| A peça solta no meio da impressão | Mesa suja, ou primeira camada rápida demais | Lave a mesa, desça a First layer speed para 15 mm/s |

**Exemplo:** a primeira camada do cubo de demonstração com linhas separadas e buracos: o Z-offset estava 0,1 mm alto. Depois de ajustar o Z-offset na impressora (não no fatiador — o Z-offset é calibração da máquina), a primeira camada saiu junta e uniforme — e o cubo inteiro saiu certo. A primeira camada é o diagnóstico mais rápido que existe, e ela acontece nos primeiros 2 minutos.

> **Atenção:** o Z-offset é calibração da impressora, não do fatiador — ele é ajustado no menu da impressora (ou no First Layer Calibration da MK4S), não no PrusaSlicer. Se a primeira camada está ruim em todas as peças, o culpado é o Z-offset — e nenhum parâmetro do fatiador resolve.

## 4.24 Topo e base: o acabamento das superfícies planas

O Capítulo 4.4 apresentou as cascas. Aqui vai o acabamento completo das superfícies planas — topo e base:

**O topo.** O topo é impresso sobre o preenchimento, e as primeiras camadas de topo afundam nos vazios (Capítulo 4.16). O acabamento do topo depende de três coisas: o número de camadas sólidas (5, por padrão), o padrão (Monotonic, por padrão) e o ironing (desligado, por padrão). Para um topo que vai ser visto: 6–7 camadas sólidas, padrão Monotonic e ironing ligado — o topo sai liso, sem o desenho do preenchimento e sem linhas visíveis.

**A base.** A base é impressa sobre a mesa — e o acabamento dela depende da placa: a placa PEI lisa deixa a base lisa e brilhante; a placa texturizada deixa a base com textura. A base não precisa de ironing nem de muitas camadas sólidas — 3 bastam, porque a mesa sustenta tudo.

**O padrão sólido.** O padrão Monotonic imprime as linhas sempre na mesma direção — o topo fica uniforme, sem as marcas de zigue-zague do Rectilinear. O Concentric faz círculos concêntricos — bonito em peças redondas, ruim em peças quadradas (deixa cantos vazios). O Hilbert Curve faz curvas — lento, mas com o acabamento mais uniforme de todos para peças que vão ser fotografadas.

**Exemplo:** uma tampa de caixa com 5 camadas de topo e padrão Monotonic: o topo sai liso, sem o desenho do grid. A mesma tampa com 3 camadas e padrão Rectilinear: o topo mostra o grid por baixo e as idas e voltas do bico. A diferença é de 2 minutos numa peça de 1 hora — e é a diferença entre "parece impresso" e "parece comprado".

## 4.25 Seam: o guia completo da costura

O Capítulo 4.5 apresentou a costura. Aqui vai o guia completo — porque a costura é o defeito mais visível das peças impressas, e o mais fácil de esconder:

**O que é a costura.** Cada camada começa e termina num ponto — e nesse ponto o bico para e recomeça a extrusão, deixando uma marquinha. A costura é inevitável: toda camada tem um começo e um fim. O que muda é onde ela fica — e se ela aparece.

**As posições:**

| Posição | Onde a costura fica | Use para |
|---|---|---|
| **Aligned** | No mesmo ponto em todas as camadas — uma linha vertical | Peças com um canto agudo: a linha some no canto |
| **Rear** | No fundo da peça (o lado oposto à câmera) | Peças que vão ficar encostadas na parede |
| **Nearest** | No ponto mais próximo da camada anterior | Peças orgânicas, sem canto definido |
| **Random** | Espalhada aleatoriamente | Peças orgânicas — disfarça, mas deixa pontinhos em todo lugar |

**As técnicas para esconder:**

1. **Aligned + canto:** a costura Aligned já vai para o canto mais agudo da peça. Se a peça tem um canto atrás, a costura some.
2. **Rear:** força a costura para o fundo — o lado que ninguém vê.
3. **Paint-on seam:** pinte a costura no canto de trás com a ferramenta (Capítulo 9.2) — a costura vai para onde você mandou.
4. **Scarf seam:** no modo Expert, a costura em lenço sobrepõe o início e o fim da camada — quase invisível em cilindros.

**Exemplo:** um vaso redondo com a costura Aligned mostra uma linha vertical do lado de fora. Com Rear, a linha vai para o fundo. Com Paint-on seam, a linha vai para o canto que você escolheu. Com Scarf seam, a linha some de todos os lados. Quatro técnicas, quatro níveis de invisibilidade — e a escolha depende de onde a peça vai ficar.

## 4.26 Bridge: pontes no detalhe

O Capítulo 4.6 apresentou a ponte. Aqui vai o detalhe — porque a ponte é a técnica que mais impressiona quem vê, e a que mais frustra quem tenta:

**O que a ponte precisa.** Uma ponte é uma linha esticada entre dois apoios — e ela só funciona se o plástico esfriar no ar, sem cair. Três coisas decidem se a ponte sai reta: o ventilador a 100% (o plástico precisa endurecer no ar), a velocidade de bridge alta (60 mm/s — o plástico estica rápido antes de cair) e o fluxo de bridge em 1,0 (sem excesso, que pesa a linha).

**O comprimento máximo.** Uma ponte de 10–20 mm sai reta na MK4S com os valores padrão. De 20–50 mm, a ponte afunda um pouco no meio — e o acabamento da parte de baixo fica áspero, mas a peça funciona. Acima de 50 mm, a ponte afunda muito — e é melhor redesenhar a peça (um arco em vez de uma ponte reta) ou usar suporte (Capítulo 6.3).

**A direção da ponte.** O programa estica a ponte na direção mais curta entre os apoios — e é por isso que a orientação da peça importa: um buraco retangular de 20 × 50 mm tem pontes de 20 mm se a ponte cruzar o lado curto, e de 50 mm se cruzar o lado longo. O programa escolhe o lado curto sozinho — mas se o modelo for modelado com o buraco na direção errada, a ponte fica longa demais.

**Exemplo:** um suporte de parede com um buraco de 20 × 50 mm para o parafuso: a ponte cruza o lado de 20 mm e sai reta, sem suporte. O mesmo buraco girado 90° tem pontes de 50 mm — e afunda no meio. A orientação do modelo decide o comprimento da ponte, e o comprimento decide se a ponte funciona.

> **Dica:** o teste de ponte é o teste mais rápido que existe: imprima uma ponte de 10, 20, 30 e 50 mm (há modelos prontos no Printables) e anote até onde a sua impressora chega com o seu filamento. O resultado vale para todas as peças que você fizer com aquele material — e evita surpresas no meio de uma peça importante.

# Capítulo 5 — Resistência: preenchimento, paredes e orientação da peça

## 5.1 A categoria Infill, de cima a baixo

A categoria **Infill** (Print Settings) controla o interior da peça: densidade, padrão e as camadas que ligam o preenchimento às paredes. Os valores abaixo são os do perfil **0.20mm SPEED @MK4S 0.4**, lidos na tela.

![Categoria Infill: densidade, padrão e camadas de ligação](imagens/cap-05-01.png)

## 5.2 Fill density — quanto de preenchimento

| Parâmetro | Valor padrão |
|---|---|
| Fill density | 15% |
| Fill pattern | Grid |

A densidade do preenchimento é a porcentagem do interior que é plástico. A regra que quase ninguém conta: **acima de 30%, o ganho de resistência é pequeno e o custo é grande**. Uma peça com 15% já aguenta a maior parte dos usos; com 40%, ela pesa o dobro e demora o dobro — e fica só um pouco mais forte. O que mais aumenta a resistência é o número de perímetros (Capítulo 4.3), não o preenchimento.

| Densidade | Use para |
|---|---|
| 0% | Vasos em modo espiral, peças ocas |
| 5–10% | Peças decorativas leves |
| 15% | O padrão: protótipos e peças do dia a dia |
| 20–25% | Peças funcionais com carga moderada |
| 30–40% | Peças mecânicas com carga real |
| 100% | Peças que precisam de massa (pesos, moldes) — quase nunca vale |

**Exemplo:** um suporte de celular com 15% de infill e 3 perímetros aguenta o celular sem flexionar. O mesmo suporte com 50% de infill e 2 perímetros flexiona mais — porque a parede, não o miolo, é o que resiste à flexão. Se a peça precisa ser forte, suba os perímetros primeiro.

> **Dica:** o preenchimento não precisa ser uniforme: o **Infill combination** (combinar preenchimento) e o **Support cubic** (padrão que aumenta a densidade perto do topo) economizam filamento onde ele não faz falta. O Capítulo 12 detalha.

## 5.3 Top/bottom shells — cascas de topo e base

As cascas já foram apresentadas no Capítulo 4.4 — aqui vai o resto: o **padrão** das camadas sólidas.

| Parâmetro | Valor padrão |
|---|---|
| Top fill pattern | Monotonic |
| Bottom fill pattern | Monotonic |
| Solid infill threshold area | 70 mm² |

O padrão **Monotonic** imprime as linhas do topo sempre na mesma direção, sem voltar — o resultado é um topo uniforme, sem as marcas de zigue-zague do padrão Rectilinear. O **Rectilinear** é mais rápido e suficiente para peças que não vão ser vistas. O **Concentric** faz círculos concêntricos — bonito em peças redondas, ruim em peças quadradas (deixa cantos vazios).

**Exemplo:** a tampa de uma caixa impressa com Top fill pattern Monotonic sai com o topo liso e sem marcas. Com Rectilinear, o topo mostra as idas e voltas do bico — visível sob luz rasante. Para uma peça que vai na prateleira, a diferença é visível; para uma peça interna, não existe.

## 5.4 Padrões de preenchimento em detalhes

| Padrão | Velocidade | Resistência | Use para |
|---|---|---|---|
| **Grid** | Rápido | Média, igual nos dois eixos | O padrão: serve para quase tudo |
| **Triangles** | Rápido | Boa, triangular | Peças que precisam de rigidez |
| **Cubic** | Médio | Boa, 3D | Peças com carga em várias direções |
| **Gyroid** | Lento | Ótima, isotrópica | Peças mecânicas, leve e forte |
| **Honeycomb** | Lento | Boa | Peças leves com boa aparência interna |
| **Rectilinear** | Muito rápido | Média | Protótipos rápidos |
| **Lightning** | Muito rápido | Baixa | Peças decorativas: só sustenta o topo |
| **Support cubic** | Médio | Boa no topo | Economiza filamento embaixo, reforça em cima |

O **Gyroid** é o queridinho das peças mecânicas: é forte em todas as direções, imprime sem cruzar linhas (o bico não passa duas vezes no mesmo lugar) e usa pouco filamento. O **Lightning** é o oposto: ele só coloca material onde o topo precisa de apoio — uma peça decorativa com Lightning usa metade do filamento de uma com Grid.

**Exemplo:** um gancho de parede com Gyroid a 20% aguenta o mesmo peso que um com Grid a 30% — e usa menos filamento. Para peças que vão sofrer força de verdade, troque o padrão antes de subir a densidade.

![Pré-visualização com preenchimento Gyroid: as curvas contínuas do padrão dentro da peça](imagens/cap-05-03.png)

## 5.5 Configurações por objeto: quando só uma parte precisa de mais

Nem toda a peça precisa do mesmo tratamento. Com o botão direito no objeto na lista do Plater, você adiciona **configurações por objeto**:

- **Infill density diferente:** uma parte da peça com 40% e o resto com 15%.
- **Perímetros extras:** só onde a peça sofre força.
- **Altura de camada diferente:** detalhe só onde precisa (também via Variable layer height, Capítulo 4.11).
- **Suporte só num objeto:** os outros imprimem sem.

**Exemplo:** um suporte de monitor com a base oca e o braço reforçado: selecione o braço, botão direito → Add settings → Infill, e coloque 40%. A base continua a 15% — a peça fica forte onde precisa e leve onde não precisa.

![Menu de configurações por objeto: Add settings no botão direito do objeto](imagens/cap-05-02.png)

> **Dica:** as configurações por objeto ficam salvas no projeto (.3mf), não no perfil. Se você fatiar o mesmo modelo num projeto novo, elas não vão junto — é preciso refazer. Para ajustes que você usa sempre, crie um perfil de impressão (Capítulo 3.7).

## 5.6 Orientação: a resistência está na direção das camadas

A impressão 3D é anisotrópica: a peça é forte ao longo das camadas e fraca entre elas. Uma peça impressa em pé quebra na horizontal com pouca força; a mesma peça deitada aguenta muito mais. A orientação decide onde a peça vai quebrar.

- **Força de tração:** oriente a peça para que a força puxe ao longo das camadas, nunca entre elas.
- **Força de flexão:** a peça flexiona melhor quando as camadas estão na vertical (o esforço distribui ao longo das linhas).
- **Detalhe:** a face de cima sai mais bonita que a de baixo (que fica sobre suporte ou sobre a mesa).

**Exemplo:** um gancho que vai segurar peso: imprima deitado, com as camadas na horizontal — a força puxa ao longo das camadas. Impresso em pé, o mesmo gancho quebra na primeira camada acima da base, com metade do peso. O gizmo Place on Face (F) ajuda a deitar a peça na orientação certa.

## 5.7 Paredes e cascas: o resumo da resistência

Se você só lembrar de uma coisa deste capítulo: **perímetros primeiro, preenchimento depois**. A ordem de impacto na resistência é:

1. **Número de perímetros** (2 → 4 dobra a rigidez de uma parede).
2. **Orientação** (a direção das camadas decide onde quebra).
3. **Densidade do preenchimento** (15% → 30% ajuda, 30% → 60% quase não).
4. **Padrão do preenchimento** (Gyroid > Grid para carga multidirecional).

**Exemplo:** duas versões do mesmo suporte: uma com 2 perímetros e 50% de infill, outra com 4 perímetros e 15% de infill. A segunda é mais forte, mais leve e mais rápida. É o teste que vale fazer uma vez para acreditar.


## 5.8 Infill combination: o preenchimento em camadas grossas

O **Infill combination** combina camadas de preenchimento: em vez de imprimir o infill em todas as camadas, ele imprime a cada 2–3 camadas, com linhas mais grossas. O resultado é o mesmo preenchimento, com menos viagens do bico — e menos tempo.

**Exemplo:** uma peça alta com 15% de infill e Infill combination em 3 camadas: o preenchimento é impresso a cada 3 camadas, com o triplo da altura. O tempo cai ~10% e a resistência quase não muda. Para peças grandes e simples, é um ganho grátis.

> **Atenção:** o Infill combination não funciona bem com preenchimento alto (acima de 30%) nem com padrões que precisam de apoio a cada camada (Gyroid). Use com Grid ou Triangles, em peças grandes.

## 5.9 Solid infill every N layers: a rigidez interna

O **Solid infill every N layers** insere uma camada sólida a cada N camadas de preenchimento — como uma laje dentro da peça. É o reforço interno para peças altas que precisam de rigidez sem pesar muito.

**Exemplo:** uma coluna de 200 mm de altura com uma camada sólida a cada 20 camadas: ela fica rígida como se tivesse 30% de infill, mas usa o filamento de 15%. É o truque para peças altas e esbeltas que precisam ficar retas.

## 5.10 O exemplo completo: a caixa que aguenta peso

Uma caixa de 100 × 70 × 40 mm para guardar ferramentas pesadas. A receita:

- **Perímetros:** 4 (a parede é o que resiste).
- **Fill density:** 20% com padrão Gyroid (resistência em todas as direções).
- **Top solid layers:** 6 (a tampa vai levar peso).
- **Bottom solid layers:** 4 (a base apoia tudo).
- **Orientação:** deitada, com a abertura para cima — as camadas ficam na horizontal e a caixa não abre no meio.

O resultado: uma caixa com ~60 g de filamento que aguenta 5 kg de ferramentas. A mesma caixa com 2 perímetros e 50% de infill usa mais filamento e aguenta menos — porque a parede, não o miolo, é o que resiste.


## 5.11 Paredes e preenchimento: o exemplo numérico

Uma caixa de 100 × 70 × 40 mm, impressa de três jeitos:

| Configuração | Filamento | Tempo | Resistência |
|---|---|---|---|
| 2 perímetros, 15% Grid | 25 g | 1h10 | Básica |
| 4 perímetros, 15% Grid | 35 g | 1h30 | 2× mais rígida |
| 2 perímetros, 50% Grid | 45 g | 1h50 | 1,3× mais rígida |

A segunda opção é a mais forte com menos filamento que a terceira. É a prova numérica do Capítulo 5.2: perímetros primeiro, preenchimento depois.

## 5.12 Quando a peça precisa de 100% de preenchimento

Quase nunca. O preenchimento a 100% só vale quando a peça precisa de **massa** (um peso, um contrapeso) ou quando vai ser **usinada** depois (furada, rosqueada, fresada). Para resistência, 30–40% com Gyroid já é o teto útil — acima disso, o ganho é mínimo e o custo é linear.

**Exemplo:** um peso de porta de 500 g: imprima com 100% de infill e o peso sai certo. Uma peça mecânica com 100% de infill pesa o dobro e demora o dobro — e é só 10% mais forte que com 40%. Para massa, 100%; para força, 40%.

## 5.13 O preenchimento e o topo: a ligação entre eles

O preenchimento sustenta o topo — e a ligação entre os dois é a **interface sólida**. Com preenchimento baixo (5–10%), o topo precisa de mais camadas sólidas para não afundar (Capítulo 4.16). Com preenchimento alto (30%+), 3 camadas de topo bastam.

**Exemplo:** uma tampa com 5% de infill e 5 camadas de topo mostra o desenho do infill. A mesma tampa com 5% de infill e 8 camadas de topo sai lisa. Ou com 25% de infill e 5 camadas: também lisa — e com menos tempo que as 8 camadas. A escolha depende do que é mais barato naquela peça: filamento (infill) ou tempo (camadas).


## 5.14 Encaixes e tolerâncias: a conta da folga

O Projeto 5 introduziu os encaixes. Aqui vai a conta completa — porque a folga certa depende do material, do tamanho e da impressora:

| Tipo de encaixe | Folga por lado | Use para |
|---|---|---|
| Deslizante (gaveta, tampa) | 0,2–0,3 mm | Peças que entram e saem com a mão |
| Com pressão (tampa que não cai) | 0,1–0,15 mm | Tampas, conectores, encaixes firmes |
| Solto (peça que gira livre) | 0,4–0,5 mm | Articulações, engrenagens, brinquedos |
| Rosca impressa (M6) | 0,2 mm + X-Y hole compensation | Porcas e parafusos impressos |

A folga é **por lado**: uma gaveta de 100 mm num vão de 100,4 mm tem 0,2 mm de folga de cada lado. E a folga depende do material: PLA encolhe ~0,3%, PETG ~0,5% e ABS ~0,7% — uma peça de ABS precisa de mais folga que a mesma peça em PLA, porque ela encolhe mais ao esfriar.

**Exemplo:** uma gaveta de PLA de 100 mm de largura: o vão precisa de 100,4 mm (0,2 mm por lado). A mesma gaveta em ABS: o vão precisa de 100,6 mm — porque o ABS encolhe 0,7% ao esfriar e a gaveta sai com 99,3 mm. Quem usa a folga do PLA no ABS fica com a gaveta grudada — e culpa o fatiador, quando o culpado é o encolhimento do material.

> **Atenção:** a folga certa varia com a impressora — e a única forma de descobrir é o teste de tolerância: imprima duas peças pequenas (20 mm) com folgas de 0,1 / 0,2 / 0,3 mm e veja qual encaixa. É o teste de 15 minutos que economiza horas de reimpressão de peças grandes. O Capítulo 13.5 mostra o passo a passo.

## 5.15 Peças ocas: quando o vazio é a resposta

Nem toda peça precisa de interior. Peças ocas (0% de preenchimento, com paredes grossas) são mais leves, mais rápidas e mais baratas — e às vezes mais fortes que as cheias:

| Peça | Oca (0% + 4 perímetros) | Cheia (15% + 2 perímetros) |
|---|---|---|
| Vaso decorativo | 25 g, 1 hora | 90 g, 3 horas |
| Tampa de caixa | 12 g, 30 min | 25 g, 1 hora |
| Suporte de parede | 20 g, 45 min | 40 g, 1h30 |
| Peça mecânica com carga | Fraca — não use | Use 20–30% com Gyroid |

A regra: **peça oca vale quando a carga é só o próprio peso** (decoração, vasos, tampas, organizadores). Quando a peça sofre força de fora, o interior precisa existir — e o Capítulo 5.7 diz quanto.

**Exemplo:** um organizador de mesa com 3 gavetas (Projeto 11) impresso oco (0% + 4 perímetros) usa 90 g e leva 3 horas — contra 150 g e 5 horas com 15% de preenchimento. As gavetas não sofrem força nenhuma além do peso dos parafusos — o interior é desperdício. É a mesma peça, 40% mais barata, só porque o interior sumiu.

> **Dica:** peças ocas precisam de topo e base suficientes — sem preenchimento por baixo, o topo afunda (Capítulo 4.16). Com 0% de infill, suba as Top solid layers para 6–7: as camadas de topo são o único teto da peça.

## 5.16 Orientação: o guia de decisão

O Capítulo 5.6 explicou que a orientação decide onde a peça quebra. Aqui vai o guia de decisão — a ordem de perguntas antes de fatiar:

**Pergunta 1 — Onde a peça vai sofrer força?** Oriente para que a força puxe ao longo das camadas, nunca entre elas. Um gancho que segura peso: deitado, com as camadas na horizontal. Uma coluna que suporta peso de cima: em pé, com as camadas na horizontal (a força comprime as camadas, não as separa).

**Pergunta 2 — Qual face precisa do melhor acabamento?** A face de cima sai mais bonita que a de baixo (que fica sobre suporte ou sobre a mesa). A face que vai ser vista fica para cima; a que ninguém vê fica para baixo (ou sobre suporte).

**Pergunta 3 — Quanto suporte a orientação pede?** Uma peça deitada pode eliminar os suportes (Capítulo 6.10) — e cada grama de suporte é filamento jogado fora. Gire a peça em todas as orientações e compare a estimativa: o menor tempo quase sempre é a orientação certa.

**Pergunta 4 — A peça cabe na mesa nessa orientação?** Uma peça alta demais para a mesa em pé pode caber deitada — e vice-versa. A orientação também é uma questão de tamanho: a mesa da MK4S tem 250 × 210 × 220 mm, e a peça precisa caber nela em alguma orientação.

**Exemplo:** o suporte de celular do Projeto 4: o encosto inclinado a 60° precisa de suporte se impresso em pé. Deitado, o encosto fica na horizontal — sem suporte, com as camadas na direção da força e com a face bonita para cima. A mesma peça, três vantagens, só por girar 60°. Antes de fatiar, gire a peça em todas as orientações e compare: o menor tempo, o menor suporte e a melhor face quase sempre coincidem.

> **Dica:** o gizmo Place on Face (F) é a ferramenta da orientação: selecione a face que vai ficar na mesa e o programa deita a peça nela. É mais rápido que girar manualmente — e garante que a face escolhida fica perfeitamente plana na mesa.

## 5.17 Peças com encaixe: o teste de tolerância

O Capítulo 5.14 deu a conta da folga. Aqui vai o teste que descobre a folga certa para a sua impressora — em 15 minutos:

1. **Modele um teste pequeno:** dois cilindros de 20 mm de diâmetro — um com um furo de 20 mm, outro com 20,2 mm, 20,4 mm e 20,6 mm (três versões, uma de cada folga).
2. **Imprima os três** com o perfil que você vai usar na peça final (mesmo filamento, mesma temperatura, mesmo fluxo).
3. **Teste o encaixe:** o cilindro de 20,2 mm deve entrar com pressão; o de 20,4 mm, deslizante; o de 20,6 mm, solto.
4. **Anote o resultado** no campo Notes do perfil: "folga deslizante: 0,2 mm por lado (PLA, MK4S, 225 °C)".

**Exemplo:** numa MK4S calibrada com PLA, a folga deslizante é 0,2 mm por lado. Numa impressora com o fluxo 0,02 alto, a mesma folga é 0,3 mm — porque a peça sai maior que o modelo. O teste de tolerância mede a sua impressora, não o guia: a folga certa é a que funciona na sua máquina, com o seu filamento, no seu perfil.

> **Atenção:** a folga muda com o material (Capítulo 5.14) e com o tamanho da peça: uma gaveta de 150 mm precisa de mais folga que um cilindro de 20 mm, porque o encolhimento é proporcional ao tamanho. O teste de tolerância vale para peças do mesmo tamanho — para peças muito maiores, some 0,1 mm de folga por cada 100 mm a mais.

## 5.18 Infill: o guia de decisão

O Capítulo 5.2 apresentou a densidade. Aqui vai a decisão completa — densidade e padrão juntos, em 30 segundos:

**Passo 1 — A peça sofre força?** Não (decoração, vaso, tampa) → 5–10% com Lightning ou Grid. Sim → passo 2.

**Passo 2 — A força é em uma direção ou em várias?** Uma direção (um gancho que puxa para baixo) → Grid ou Triangles a 20%. Várias direções (uma peça mecânica que sofre força de todo lado) → Gyroid a 20%.

**Passo 3 — A peça precisa ser leve?** Sim → Support cubic a 15% (denso no topo, leve embaixo). Não → Gyroid a 20–25%.

**Passo 4 — A peça vai ser usinada depois (furada, rosqueada)?** Sim → 40–100% (o material precisa estar lá para furar). Não → o valor dos passos anteriores.

**Exemplo:** um gancho de parede que segura 3 kg: sofre força (sim), numa direção (para baixo) → Grid a 20% com 4 perímetros. Um suporte de monitor que sofre força de vários lados: Gyroid a 25% com 4 perímetros. Um vaso decorativo: Lightning a 10% com 2 perímetros. Três peças, três decisões — e nenhuma delas precisou de 50% de preenchimento.

> **Dica:** o preenchimento é o ajuste que mais gente exagera — e o que menos muda a resistência (Capítulo 5.7). Antes de subir a densidade, suba os perímetros: 4 perímetros com 15% de infill é mais forte que 2 perímetros com 50% — e usa menos filamento.

## 5.19 Configurações por objeto: o guia completo

O Capítulo 5.5 apresentou as configurações por objeto. Aqui vai o guia completo — todas as opções do menu e quando usar cada uma:

| Opção | O que faz | Use para |
|---|---|---|
| **Add settings → Infill** | Densidade e padrão só naquele objeto | Uma parte reforçada, o resto leve |
| **Add settings → Perimeters** | Perímetros extras só naquele objeto | Uma parede que sofre força, o resto normal |
| **Add settings → Layer height** | Altura de camada só naquele objeto | Detalhe só onde precisa |
| **Add settings → Support** | Suporte só naquele objeto | Um objeto com balanço, os outros sem |
| **Add settings → Seam** | Costura só naquele objeto | Uma costura escondida num objeto, visível no outro |
| **Add modifier → Cylinder/Box/Sphere** | Um volume que muda as configurações numa região | Mais preenchimento só na base, sem mudar o resto |
| **Split → To objects / To parts** | Dividir o objeto em partes | Separar um modelo em peças que imprimem melhor separadas |
| **Mirror** | Espelhar o objeto | A peça do lado esquerdo, espelhada para o direito |
| **Fix model** | Reparar a malha do objeto | Modelos com buracos ou normais invertidas |

**Exemplo:** um suporte de monitor com a base oca e o braço reforçado: selecione o braço, botão direito → Add settings → Infill, e coloque 40%. A base continua a 15% — a peça fica forte onde precisa e leve onde não precisa. E um modificador cilíndrico na base, com 40% de preenchimento só na região do cilindro: a base fica reforçada sem pesar a peça inteira.

> **Atenção:** as configurações por objeto ficam salvas no projeto (.3mf), não no perfil (Capítulo 5.5). Se você fatiar o mesmo modelo num projeto novo, elas não vão junto — é preciso refazer. Para ajustes que você usa sempre, crie um perfil de impressão (Capítulo 3.7).

## 5.20 Top solid infill e Bottom solid infill: o acabamento completo

O Capítulo 4.24 apresentou o topo e a base. Aqui vão os parâmetros que decidem o acabamento deles:

**Top solid infill pattern.** O padrão das camadas sólidas do topo: Monotonic (o padrão — linhas sempre na mesma direção, acabamento uniforme), Rectilinear (idas e voltas, mais rápido, mas com marcas visíveis) e Concentric (círculos, bonito em peças redondas). Para peças que vão ser vistas, Monotonic; para peças internas, Rectilinear.

**Bottom solid infill pattern.** O mesmo, para a base: Monotonic para base lisa, Rectilinear para base interna. A base quase nunca é vista — e o padrão dela raramente importa.

**Top solid infill speed.** A velocidade do topo: 50 mm/s, por padrão. Mais devagar (30 mm/s) deixa o topo mais liso; mais rápido (80 mm/s) economiza tempo, mas deixa o topo com marcas. Para peças visíveis, 30–40 mm/s; para peças internas, 60 mm/s.

**Exemplo:** uma tampa de caixa com o topo em Monotonic a 30 mm/s sai lisa, sem marcas — e leva 2 minutos a mais que a mesma tampa em Rectilinear a 50 mm/s. A diferença é de 2 minutos numa peça de 1 hora — e é a diferença entre "parece impresso" e "parece comprado" (Capítulo 4.24). O topo é a face que todo mundo vê: o tempo que você investe nele é o tempo que a peça parece profissional.

# Capítulo 6 — Suportes: normal, orgânico e snug — quando usar cada um

## 6.1 A categoria Support material, de cima a baixo

A categoria **Support material** (Print Settings) controla os suportes — as estruturas que sustentam as partes da peça impressas no ar. Os valores abaixo são os do perfil **0.20mm SPEED @MK4S 0.4**, lidos na tela. Por padrão, os suportes vêm **desligados**: é você quem liga quando a peça precisa.

![Categoria Support material: tipo de suporte, ângulo limite e contato](imagens/cap-06-01.png)

## 6.2 Quando a peça precisa de suporte

A regra é o ângulo: partes com mais de **45° de inclinação** em relação à vertical (ou seja, mais de 45° de balanço) não se sustentam sozinhas. O **Overhang threshold** (padrão: 45°) decide: acima dele, o programa coloca suporte; abaixo, ele confia que o filamento se sustenta.

- **Ponte curta (até ~10 mm):** não precisa de suporte — o filamento esticado entre dois apoios se sustenta.
- **Balanço até 45°:** não precisa — cada camada apoia um pouco na anterior.
- **Balanço acima de 45°:** precisa — ou a peça desaba.
- **Base plana no ar:** sempre precisa — não há nada embaixo para apoiar a primeira camada.

**Exemplo:** a esfera de demonstração (25 mm) tem a base arredondada: as primeiras camadas são impressas quase no ar. Sem suporte, a base sai áspera, com fios — mas a esfera fica inteira. Com suporte, a base sai mais limpa, mas com marcas de contato. Para uma esfera pequena, o suporte quase não faz diferença; para uma esfera de 50 mm, ele é obrigatório.

## 6.3 Os três tipos de suporte

| Tipo | Como funciona | Use para |
|---|---|---|
| **Normal (auto)** | Torres verticais com padrão de grade | Peças com bases planas no ar, balanços longos |
| **Snug** | Torres que encostam na parede da peça | Balanços próximos à parede, menos material |
| **Organic** | Galhos em árvore que se ramificam | Peças orgânicas, esculturas, rostos |

O **Normal** é o mais forte e o mais gastador: ele sustenta tudo, mas deixa marcas grandes de contato e usa muito filamento. O **Snug** é um normal mais econômico: as torres sobem coladas na parede da peça, em vez de subirem retas do chão — usam menos material e deixam menos marca. O **Organic** (o suporte em árvore) é o mais bonito de remover: os galhos tocam a peça em poucos pontos e saem quase sem marca — mas não sustentam bases planas grandes.

**Exemplo:** um busto (rosto) com o queixo em balanço: suporte Organic, que toca o queixo em 3–4 pontos e sai sem deixar marca no rosto. Uma caixa com a tampa plana no ar: suporte Normal, que sustenta a tampa inteira. Um braço mecânico com balanço perto da parede: Snug, que encosta na parede e economiza material.

![Suporte orgânico na pré-visualização: galhos em árvore tocando a peça em poucos pontos](imagens/cap-06-02.png)

## 6.4 Support on build plate only — e quando desligar

| Parâmetro | Valor padrão |
|---|---|
| Support on build plate only | Desmarcado |
| Support material / Contact Z distance | 0,2 mm |
| Support material / Pattern | Rectilinear |
| Support material / Pattern spacing | 2,5 mm |

Com **Support on build plate only** marcado, os suportes só nascem da mesa — nunca de cima da peça. É mais seguro (o suporte não marca a peça no meio), mas deixa sem apoio os balanços que ficam sobre a peça. Desmarcado (o padrão), o suporte pode nascer sobre a peça — sustenta tudo, mas marca onde encosta.

O **Contact Z distance** (0,2 mm) é a folga entre o suporte e a peça: é ela que permite remover o suporte depois. Folga menor (0,1 mm) sustenta melhor e deixa mais marca; folga maior (0,3 mm) sai mais fácil e sustenta pior. Para PLA, 0,2 mm é o equilíbrio.

**Exemplo:** uma peça com um balanço no meio (uma janela, por exemplo): com "on build plate only" marcado, o balanço fica sem suporte e desaba. Desmarque e o suporte nasce da base da janela — sustenta, e a marca fica escondida dentro da peça.

## 6.5 Pintar suportes: onde colocar e onde tirar

A ferramenta **Paint-on supports** (na barra de gizmos, à esquerda da mesa) deixa você pintar onde o suporte pode ou não pode ir:

- **Enforcer (azul):** força suporte na região pintada, mesmo abaixo do ângulo limite.
- **Blocker (vermelho):** proíbe suporte na região pintada, mesmo acima do ângulo limite.

**Exemplo:** uma peça com um balanço que precisa de suporte e um detalhe fino que não pode ser marcado: pinte o balanço de azul (Enforcer) e o detalhe de vermelho (Blocker). O programa coloca suporte só onde você mandou — e o detalhe sai limpo. É o controle fino que separa um suporte bom de um suporte que estraga a peça.

> **Dica:** pinte com o pincel grande primeiro (o balanço inteiro) e refine com o pincel pequeno (as bordas). O tamanho do pincel muda com a roda do mouse. E lembre: a pintura fica salva no projeto (.3mf), não no perfil.

![Ferramenta Paint-on supports: a peça com a região de suporte forçado pintada de azul](imagens/cap-06-03.png)

## 6.6 Remover suportes sem estragar a peça

A remoção é parte do trabalho — e tem técnica:

1. **Espere a peça esfriar.** Suporte quente gruda mais; frio, quebra limpo.
2. **Comece pelas bordas.** Um alicate de corte (ou as unhas) levanta a borda do suporte; depois puxe devagar, na direção da peça.
3. **Lixe o contato.** Uma lixa 220 tira as marcas de contato sem riscar a peça. Para PLA, lixa d'água funciona melhor.
4. **Se o suporte não sai,** a folga de contato (Contact Z distance) está pequena demais — suba para 0,25–0,3 mm no próximo fatiamento.

**Exemplo:** um suporte orgânico sai quase inteiro com a mão, em segundos. Um suporte normal com folga de 0,1 mm precisa de alicate e lixa — e deixa marca. A diferença não está na peça: está nos 0,1 mm de folga que você escolheu.

> **Atenção:** nunca force o suporte com uma chave ou faca grande — a peça quebra antes do suporte. Se o suporte não sai com a mão e o alicate, corte-o em pedaços pequenos em vez de puxar tudo de uma vez.


## 6.7 Suporte em pontes: quando a ponte precisa de ajuda

Pontes curtas (até ~10 mm) não precisam de suporte — o filamento esticado se sustenta. Pontes longas (acima de 20 mm) quase sempre precisam. O parâmetro **Don't support bridges** (marcado por padrão) diz ao programa para não colocar suporte sob pontes — porque na maioria dos casos a ponte se sustenta sozinha.

**Exemplo:** uma janela de 30 mm de largura numa parede: com Don't support bridges marcado, a janela sai com a parte de cima caída. Desmarque e o suporte sustenta a janela — ou reoriente a peça para a janela ficar na vertical, sem ponte. A segunda opção é melhor: nenhuma ponte, nenhum suporte.

## 6.8 Suporte solúvel: quando vale o custo

O suporte solúvel (BVOH para PLA) custa caro — o rolo de BVOH custa 3–4 vezes o PLA — mas resolve o que nenhum outro suporte resolve: cavidades internas. Uma peça com um canal interno que precisa de suporte não pode usar suporte normal — você nunca tira o suporte de dentro. Com BVOH, é só mergulhar em água.

**Exemplo:** um tubo com um canal interno em L: com suporte normal, o canal fica entupido para sempre. Com BVOH, o canal sai limpo depois de algumas horas em água morna. O custo é um rolo de BVOH e algumas horas de espera — contra a impossibilidade de fazer a peça de outro jeito.

## 6.9 A conta do suporte: quanto ele custa

O suporte é filamento jogado fora — e tempo também. Na pré-visualização, a tabela mostra o tempo e o consumo do suporte separado. Use-a para decidir:

| Suporte | Filamento | Tempo | Marca na peça |
|---|---|---|---|
| Sem suporte | 0 g | 0 min | Nenhuma (mas a base fica áspera) |
| Organic | ~2 g | ~4 min | Mínima |
| Snug | ~3 g | ~5 min | Pequena |
| Normal | ~5 g | ~7 min | Visível |

**Exemplo:** a esfera de demonstração com suporte normal usa 5 g de suporte e 7 minutos — para uma peça de 15 g e 35 minutos. É 30% do filamento e 20% do tempo jogados fora. Com suporte orgânico, cai para 2 g e 4 minutos. Sem suporte, zero — e a base sai só um pouco mais áspera. A decisão é sua: quanto vale uma base perfeita?


## 6.10 Suporte em peças grandes: o que muda

O Capítulo 6 tratou de suportes em peças pequenas. Em peças grandes (acima de 150 mm), três coisas mudam:

1. **O suporte vira estrutura.** Um suporte normal numa peça de 200 mm de altura usa mais filamento que a própria peça — e demora mais que ela. O suporte orgânico vira obrigatório: ele usa metade do material do normal em peças grandes.
2. **O contato vira o problema.** Numa peça grande, a marca de contato do suporte é maior — e mais visível. A folga de contato (Contact Z distance) de 0,2 mm continua valendo, mas o **Pattern spacing** deve subir para 3–3,5 mm: o suporte fica menos denso, sai mais fácil e marca menos.
3. **A orientação vira a solução.** Em peças grandes, reorientar a peça para eliminar o suporte economiza mais que qualquer ajuste de suporte. Uma peça de 200 mm deitada pode eliminar 100 g de suporte — e 2 horas de impressão.

**Exemplo:** um suporte de monitor de 200 mm de altura impresso em pé, com suporte normal: 80 g de suporte e 6 horas. O mesmo suporte impresso deitado, sem suporte: 50 g e 3 horas. A peça é a mesma — a orientação é que mudou tudo. Em peças grandes, a primeira pergunta nunca é "que suporte usar?" — é "preciso mesmo de suporte?".

> **Atenção:** peças grandes com suporte normal correm o risco de o suporte descolar da mesa no meio da impressão — e o suporte solto bate no bico e desloca as camadas (ficha 11.6). Em peças grandes, use brim no suporte (Brim width 3–5 mm nas configurações de suporte) ou o suporte orgânico, que tem a base mais larga e gruda melhor.

## 6.11 Interface do suporte: a camada que decide o acabamento

Entre o suporte e a peça há uma **interface** — 3 camadas densas (o padrão) que fazem o contato. É ela que decide se a superfície apoiada sai lisa ou áspera:

| Parâmetro | Valor padrão | Efeito |
|---|---|---|
| Interface layers | 3 | Mais camadas = superfície mais lisa, suporte mais difícil de remover |
| Interface pattern spacing | 0,2 mm | Menor = contato mais denso e mais liso |
| Contact Z distance | 0,2 mm | A folga que permite remover o suporte |

**Exemplo:** uma peça com a base apoiada em suporte normal, com 3 camadas de interface: a base sai com marcas leves, que uma lixa 220 tira. Com 5 camadas de interface, a base sai quase lisa — mas o suporte gruda mais e precisa de alicate para sair. Com 1 camada de interface, o suporte sai com a mão — mas a base sai áspera, com o desenho do suporte marcado. O ponto certo para PLA é 3 camadas; para peças que vão ser vistas por baixo, 4–5.

> **Dica:** a interface do suporte é o ajuste que mais afeta o acabamento da superfície apoiada — e o que menos gente conhece. Se a base da sua peça sai áspera, não é o suporte que está errado: é a interface. Suba as camadas de interface antes de trocar o tipo de suporte.

## 6.12 Suporte: o guia de decisão rápida

O Capítulo 6.3 comparou os três tipos. Aqui vai a decisão em 30 segundos — uma pergunta por vez:

**A peça tem base plana no ar?** Sim → suporte Normal (o único que sustenta bases planas grandes). Não → continue.

**A peça é orgânica (rosto, escultura, curvas)?** Sim → suporte Organic (toca em poucos pontos, sai sem marca). Não → continue.

**O balanço está perto da parede?** Sim → suporte Snug (encosta na parede, economiza material). Não → suporte Normal.

**A peça é pequena e o suporte é mais trabalho que a peça?** Sim → imprima sem suporte e aceite a base áspera (a esfera de 25 mm do Projeto 2).

**Exemplo:** um busto com o queixo em balanço: base plana no ar? Não. Orgânico? Sim → Organic. Um braço mecânico com balanço perto da parede: base plana? Não. Orgânico? Não. Perto da parede? Sim → Snug. Uma caixa com a tampa plana no ar: base plana? Sim → Normal. Três perguntas, três respostas — e o suporte certo em 30 segundos.

## 6.13 Pintar suportes: o passo a passo completo

O Capítulo 6.5 apresentou o Paint-on supports. Aqui vai o passo a passo completo — com os detalhes que fazem a diferença:

1. **Selecione a ferramenta** Paint-on supports na barra de gizmos (à esquerda da mesa). O painel abre com três pincéis: Enforcer (azul, força suporte), Blocker (vermelho, proíbe suporte) e Eraser (apaga a pintura).
2. **Ajuste o tamanho do pincel** com a roda do mouse: pincel grande para o balanço inteiro, pincel pequeno para as bordas e os detalhes.
3. **Pinte o balanço de azul** (Enforcer): a região que precisa de suporte, mesmo abaixo do ângulo limite.
4. **Pinte o detalhe de vermelho** (Blocker): a região que não pode ser marcada — um texto em relevo, uma face visível, um encaixe.
5. **Fatice e confira na pré-visualização:** o suporte deve aparecer só onde você pintou de azul — e em nenhum lugar vermelho.
6. **Imprima e avalie:** se o suporte faltou num lugar, pinte de azul na próxima; se sobrou num lugar, pinte de vermelho.

**Exemplo:** uma peça com um balanço que precisa de suporte e um texto em relevo que não pode ser marcado: o balanço pintado de azul, o texto de vermelho. O programa coloca suporte só no balanço — e o texto sai limpo, sem marca de contato. Sem a pintura, o suporte cobriria o texto — e a peça ficaria estragada.

> **Dica:** a pintura fica salva no projeto (.3mf), não no perfil (Capítulo 6.5). Se você fatiar o mesmo modelo num projeto novo, a pintura não vai junto — é preciso refazer. Para peças que você imprime sempre, guarde o projeto .3mf com a pintura pronta: é o arquivo que vale ouro.

## 6.14 Suporte orgânico em detalhes

O Capítulo 6.3 apresentou o suporte orgânico. Aqui vai o detalhe — porque ele é o suporte mais usado e o menos entendido:

**Como ele funciona.** O suporte orgânico cresce como uma árvore: um tronco grosso na base, que se ramifica em galhos finos até tocar a peça em poucos pontos. Cada galho toca a peça numa área pequena — e é por isso que ele sai quase sem marca: o contato é mínimo.

**Quando usar:**

| Situação | Organic vale? |
|---|---|
| Peças orgânicas (rostos, esculturas, bustos) | Sim — é o suporte feito para elas |
| Bases planas grandes no ar | Não — o orgânico não sustenta bases planas |
| Balanços longos e finos | Sim — os galhos alcançam onde o normal não chega |
| Peças com muitos detalhes finos | Sim — o contato mínimo não marca os detalhes |

**Os ajustes que importam:**

| Parâmetro | Valor padrão | Quando mudar |
|---|---|---|
| Branch diameter | 3 mm | Suba para 4–5 mm em peças grandes (galhos mais grossos sustentam mais) |
| Branch angle | 30° | Desça para 20° se os galhos não alcançarem o balanço |
| Tip diameter | 0,8 mm | Desça para 0,5 mm se a marca de contato incomodar |

**Exemplo:** um busto com o queixo em balanço: suporte orgânico, que toca o queixo em 3–4 pontos e sai sem deixar marca no rosto. O mesmo busto com suporte normal: o suporte cobre o rosto inteiro — e a remoção deixa marcas que a lixa não tira. Para peças orgânicas, o orgânico não é uma opção: é o suporte certo.

## 6.15 Suporte em peças altas: o desafio

Peças altas com balanços no topo são o pior caso para o suporte — e o motivo é a altura: o suporte precisa crescer desde a mesa até o balanço, e quanto mais alto, mais instável.

**O problema.** Um suporte de 150 mm de altura balança com a vibração da mesa — e o balanço no topo sai torto. O suporte alto também usa muito filamento: uma torre de suporte de 150 mm pode usar mais filamento que a peça.

**As soluções:**

| Solução | Quando usar |
|---|---|
| **Suporte orgânico** | O tronco grosso na base sustenta melhor que o normal — e os galhos chegam ao topo |
| **Cortar a peça** | Dividir em duas partes (Capítulo 9.14) e imprimir cada uma com o suporte baixo |
| **Reorientar** | Deitar a peça (Capítulo 5.16) — o balanço some, e o suporte também |
| **Brim no suporte** | Um brim de 5 mm na base do suporte (Suporte → Brim) segura a torre no lugar |

**Exemplo:** um busto de 180 mm com o queixo em balanço no topo: suporte orgânico com brim de 5 mm na base — a torre fica firme até o topo, e o queixo sai limpo. O mesmo busto com suporte normal: a torre balança, o queixo sai torto e o filamento gasto é o dobro. Para peças altas, o suporte orgânico com brim é a combinação que funciona — e cortar a peça é a que economiza mais.

# Capítulo 7 — Velocidade e aceleração: onde ganhar tempo sem perder qualidade

## 7.1 A categoria Speed, de cima a baixo

A categoria **Speed** (Print Settings) controla as velocidades de impressão e de deslocamento. Os valores abaixo são os do perfil **0.20mm SPEED @MK4S 0.4**, lidos na tela — são velocidades altas, possíveis graças ao bico high-flow e ao Input Shaper da MK4S.

![Categoria Speed: velocidades de perímetros, preenchimento, topo e deslocamento](imagens/cap-07-01.png)

## 7.2 As velocidades do perfil SPEED

| Parâmetro | Valor padrão |
|---|---|
| Perimeters | 200 mm/s |
| External perimeters | 170 mm/s |
| Small perimeters | 40 mm/s |
| Infill | 200 mm/s |
| Solid infill | 200 mm/s |
| Top solid infill | 100 mm/s |
| Support material | 170 mm/s |
| Support material interface | 100 mm/s |
| Bridges | 50 mm/s |
| Gap fill | 120 mm/s |
| Travel | 300 mm/s |
| First layer speed | 20 mm/s |

Repare na lógica: o **preenchimento** e os **perímetros internos** vão rápido (200 mm/s) porque ninguém vê; o **perímetro externo** vai mais devagar (170 mm/s) porque ele é a cara da peça; o **topo sólido** vai a 100 mm/s porque precisa de acabamento; as **pontes** vão a 50 mm/s porque o filamento está no ar e precisa de tempo para esfriar; a **primeira camada** vai a 20 mm/s porque precisa grudar.

**Exemplo:** uma peça com muito topo visível (uma tampa) gasta mais tempo no Top solid infill a 100 mm/s do que no resto. Se a tampa não precisa de acabamento perfeito, subir o Top solid infill para 150 mm/s corta minutos — e o topo continua bom.

> **Dica:** a velocidade que o programa usa é sempre a menor entre a velocidade configurada e o limite do fluxo volumétrico (Max volumetric speed, Capítulo 8.4). Se você subir a velocidade e o tempo não mudar, o limite é o fluxo — e subir a velocidade sozinho não adianta nada.

## 7.3 Onde o tempo vai: a tabela da pré-visualização

A forma mais rápida de descobrir onde o tempo vai é a tabela da pré-visualização (Capítulo 2.5): ela mostra o tempo de cada tipo de linha. Numa peça típica com o perfil SPEED:

| Tipo de linha | Parte do tempo |
|---|---|
| Perímetros | ~40% |
| Preenchimento | ~30% |
| Topo e base sólidos | ~15% |
| Suportes | ~10% |
| Deslocamentos | ~5% |

Se os perímetros dominam, a peça tem muita parede — suba a altura de camada ou reduza os perímetros. Se o preenchimento domina, reduza a densidade (Capítulo 5.2). Se os suportes dominam, repense a orientação (Capítulo 5.6) — uma peça deitada pode eliminar os suportes.

**Exemplo:** o projeto de demonstração leva cerca de 35 minutos: ~14 de perímetros, ~10 de preenchimento, ~5 de topo e base, ~4 de suportes (a esfera) e ~2 de deslocamentos. Tirar o suporte da esfera (imprimindo-a sem suporte) corta 4 minutos — e a base sai só um pouco mais áspera.

## 7.4 Aceleração e Input Shaper: o que faz a MK4S ser rápida

A velocidade máxima importa menos que a **aceleração**: numa peça pequena, o bico nunca chega a 200 mm/s — ele acelera e freia o tempo todo. A MK4S usa o **Input Shaper** do firmware para acelerar forte sem vibrar: o firmware prevê a vibração da máquina e compensa o movimento.

| Parâmetro | Valor padrão |
|---|---|
| Acceleration — Perimeters | 4000 mm/s² |
| Acceleration — Infill | 4000 mm/s² |
| Acceleration — First layer | 1000 mm/s² |
| Input Shaper | Ligado no perfil de impressão |

**Exemplo:** um cubo de 20 mm com aceleração de 500 mm/s² leva quase o dobro do tempo do mesmo cubo com 4000 mm/s² — porque o bico passa mais tempo acelerando e freando do que imprimindo. É por isso que o perfil SPEED da MK4S é tão mais rápido que o de uma impressora antiga: não é a velocidade de pico, é a aceleração.

> **Atenção:** aceleração alta demais vibra a máquina e cria ondulações na parede (ringing/ghosting). Se as paredes mostrarem ondinhas que repetem o desenho da peça, a aceleração está alta demais para a sua máquina — ou o Input Shaper está desligado. Baixe a aceleração dos perímetros para 2000 mm/s² e teste de novo.

## 7.5 Travel speed — o deslocamento

| Parâmetro | Valor padrão |
|---|---|
| Travel | 300 mm/s |
| Travel acceleration | 4000 mm/s² |

O deslocamento (travel) é o movimento do bico sem extrudir — de uma parte da peça para outra. Ele é rápido (300 mm/s) porque não há plástico saindo. Se a peça tem muitos deslocamentos (várias partes separadas na mesa), o travel domina o tempo — e a solução é imprimir as peças uma de cada vez (Sequential printing, Capítulo 9.6) ou juntá-las numa só mesa com menos viagens.

**Exemplo:** dez peças pequenas na mesma mesa levam mais tempo que uma peça grande com o mesmo volume — porque o bico viaja entre as peças o tempo todo. Se o tempo importa, imprima as dez separadas (ou use o modo sequencial) em vez de todas juntas.

## 7.6 Velocidade volumétrica: o limite real

| Parâmetro | Valor padrão |
|---|---|
| Max volumetric speed (PLA) | 24 mm³/s |

A velocidade volumétrica é quanto plástico o bico consegue derreter por segundo. Com bico 0,4 mm e camada 0,2 mm, 24 mm³/s equivalem a uma linha de 0,45 mm de largura a ~260 mm/s — ou seja, o perfil SPEED já trabalha perto do limite do bico high-flow. Subir as velocidades acima disso não muda nada: o programa limita pelo fluxo.

**Exemplo:** se você subir o Infill para 300 mm/s e o tempo não mudar, olhe o esquema de cor **Volumetric flow rate** na pré-visualização: as linhas no limite aparecem em vermelho — é o fluxo, não a velocidade, que está segurando a impressão. Para ir mais rápido, suba o Max volumetric speed (com cuidado: acima de 28–30 mm³/s o PLA começa a subextruir) ou suba a temperatura do bico em 5 °C.


## 7.7 Como ler o gráfico de velocidade na pré-visualização

O esquema **Speed** da pré-visualização pinta cada linha com a velocidade que o bico usou ali: azul é devagar, vermelho é rápido. O que procurar:

- **Peça toda azul:** a aceleração está segurando tudo — a velocidade máxima configurada nunca é atingida. Subir a velocidade não adianta; subir a aceleração (com Input Shaper) sim.
- **Topo vermelho, perímetro azul:** o topo está rápido demais para o acabamento — desça o Top solid infill.
- **Preenchimento vermelho, perímetro azul:** o ideal — o miolo rápido, a cara devagar.

**Exemplo:** uma peça pequena (20 mm) impressa com o perfil SPEED mostra quase tudo azul: o bico nunca chega a 200 mm/s, porque a peça é curta demais para acelerar. Numa peça dessas, a velocidade máxima é irrelevante — o que manda é a aceleração. É por isso que peças pequenas demoram proporcionalmente mais que peças grandes.

![Pré-visualização no esquema Speed: o miolo vermelho (rápido) e os perímetros azuis (devagar)](imagens/cap-07-02.png)

## 7.8 Aceleração por tipo de linha: por que a primeira camada é lenta

A primeira camada tem aceleração de 1000 mm/s² — um quarto da dos perímetros. O motivo: a primeira camada precisa grudar, e aceleração alta vibra a mesa e descola a peça. As demais camadas usam 4000 mm/s² porque já estão grudadas umas nas outras.

**Exemplo:** se a primeira camada está soltando, não suba a aceleração dela — desça. A primeira camada é o único lugar onde devagar é sempre melhor.

## 7.9 O tempo estimado e o tempo real: por que diferem

A estimativa do PrusaSlicer costuma errar por menos de 5%. Quando erra mais, os culpados são:

1. **Aceleração real diferente da configurada:** o firmware limita a aceleração (M201) abaixo do que o perfil pede.
2. **Input Shaper desligado:** sem ele, o firmware freia mais que o previsto.
3. **Tempo de aquecimento:** a estimativa não conta o aquecimento do bico e da mesa (2–5 minutos).
4. **Pausas manuais:** trocas de filamento e pausas não entram na conta.

**Exemplo:** uma peça estimada em 35 minutos que leva 42 na vida real: 5 minutos de aquecimento + 2 minutos de diferença de aceleração. Não é erro do fatiador — é o aquecimento que a estimativa não conta. Some 5 minutos a toda estimativa e a conta fecha.


## 7.10 Velocidade e qualidade: o ponto de equilíbrio

Cada velocidade tem um custo de qualidade. A tabela resume o que acontece quando você sobe cada uma:

| Velocidade | Se subir demais | Sintoma |
|---|---|---|
| Perímetros | Acima de 250 mm/s | Paredes com ondulações e falhas |
| Perímetro externo | Acima de 200 mm/s | Acabamento ruim, linhas visíveis |
| Preenchimento | Acima do fluxo máximo | Sub-extrusão no miolo |
| Topo sólido | Acima de 150 mm/s | Topo com falhas e linhas separadas |
| Pontes | Acima de 60 mm/s | Pontes caídas |
| Primeira camada | Acima de 30 mm/s | Peça descola da mesa |

**Exemplo:** o perfil SPEED já está no ponto de equilíbrio para a MK4S: subir as velocidades sem subir o fluxo (ou a temperatura) não deixa a peça mais rápida — deixa a peça pior. O ganho de velocidade vem do fluxo e da aceleração, não do número no campo de velocidade.

## 7.11 O perfil STRUCTURAL: quando devagar é melhor

O perfil **0.20mm STRUCTURAL** é o oposto do SPEED: perímetros a 45–80 mm/s, aceleração menor, mais tempo — e paredes mais fortes, com melhor adesão entre camadas e brilho uniforme. Use-o quando:

- A peça é mecânica e vai sofrer força de verdade.
- O filamento é brilhante (silk PLA) e o brilho precisa ser uniforme.
- As tolerâncias são apertadas (encaixes, roscas).

**Exemplo:** um suporte de monitor em SPEED leva 2 horas e aguenta 3 kg. Em STRUCTURAL, leva 2h40 e aguenta 4 kg — com o acabamento mais bonito. Para uma peça que vai ficar na mesa por anos, os 40 minutos extras valem.


## 7.12 Aceleração na prática: o teste do cubo rápido

O Capítulo 7.4 explicou a aceleração. Aqui vai o teste que mostra o efeito dela — em 15 minutos, com um cubo:

1. Imprima o cubo de 20 mm (Projeto 1) com o perfil SPEED (aceleração 4000 mm/s²) e anote o tempo.
2. Imprima o mesmo cubo com a aceleração dos perímetros em 1000 mm/s² (Print Settings → Speed → Acceleration) e anote o tempo.
3. Compare: o segundo cubo leva quase o dobro do tempo — e as paredes saem iguais (ou até mais lisas, porque vibram menos).

**Exemplo:** o cubo a 4000 mm/s² leva ~12 minutos; a 1000 mm/s², ~20 minutos. A diferença é toda de aceleração — a velocidade máxima é a mesma (200 mm/s) nos dois. É a prova de que, em peças pequenas, a aceleração manda mais que a velocidade: o bico nunca chega a 200 mm/s num cubo de 20 mm, porque não há espaço para acelerar.

> **Dica:** se você quer uma peça rápida, suba a aceleração — não a velocidade. E se a peça sair com ondulações (ficha 11.14), desça a aceleração antes de descer a velocidade: a vibração vem da aceleração, não da velocidade de pico.

## 7.13 Otimização passo a passo de uma peça lenta

Uma peça que demora demais pede um método — não chutes. A ordem é sempre a mesma:

**Passo 1 — Leia a tabela.** Na pré-visualização, veja onde o tempo vai (Capítulo 7.3): perímetros, preenchimento, topo, suportes ou deslocamentos.

**Passo 2 — Ataque o maior.** Se os perímetros dominam, suba a altura de camada (0,2 → 0,28 mm) ou reduza os perímetros. Se o preenchimento domina, desça a densidade ou troque o padrão para Lightning. Se os suportes dominam, reoriente a peça. Se os deslocamentos dominam, imprima em modo sequencial ou reduza o número de objetos na mesa.

**Passo 3 — Confira o fluxo.** No esquema Volumetric flow rate, procure as linhas em vermelho: são os lugares onde o fluxo limita a velocidade. Suba o Max volumetric speed em 2 mm³/s de cada vez (Capítulo 7.6) — ou suba a temperatura do bico em 5 °C.

**Passo 4 — Confira a aceleração.** No esquema Speed, procure a peça toda azul: é a aceleração segurando tudo. Suba a aceleração dos perímetros (se o Input Shaper estiver ligado) — ou aceite que a peça é pequena demais para ser rápida.

**Passo 5 — Meça de novo.** Fatia de novo e compare a estimativa. Um bom alvo é cortar 20–30% do tempo sem mudar a qualidade visível. Mais que isso, alguma coisa vai piorar — e a pré-visualização mostra o quê.

**Exemplo:** uma caixa de 100 × 70 × 40 mm que leva 2 horas: a tabela mostra 45 minutos de perímetros, 40 de preenchimento, 20 de topo e 15 de deslocamentos. Subir a camada para 0,28 mm corta 25 minutos; descer o infill de 15% para 10% corta 10; o modo sequencial corta 5. Total: 1h20 — 33% mais rápido, com a mesma resistência (a caixa tem 4 perímetros, que não mudaram).

## 7.14 Input Shaper: o que é e quando desligar

O Capítulo 7.4 apresentou o Input Shaper. Aqui vai o resto — porque ele é o recurso que mais confunde quem vem de impressoras antigas:

**O que ele faz.** O Input Shaper é uma compensação de vibração no firmware: quando o bico acelera forte, a máquina vibra — e a vibração aparece na parede como ondulações (ficha 11.14). O Input Shaper prevê a vibração e compensa o movimento do bico, cancelando a ondulação antes que ela apareça. É por isso que a MK4S imprime a 200 mm/s sem ondular as paredes: o firmware corrige a vibração em tempo real.

**Quando ele está ligado.** Nos perfis da MK4S com o sufixo **IS** (Input Shaper) — que são os perfis de velocidade do assistente. Se o seu perfil não tem IS no nome, o Input Shaper pode estar desligado — e a aceleração alta vai vibrar a máquina.

**Quando desligar.** Quase nunca — mas há dois casos:

| Caso | Por quê desligar |
|---|---|
| Peças com tolerância apertada (encaixes, roscas) | O Input Shaper suaviza os cantos — e a dimensão muda 0,05 mm |
| Impressora sem Input Shaper no firmware | O perfil IS não funciona sem o firmware certo — a peça sai com ondulações piores |

**Exemplo:** uma porca M6 impressa com o perfil IS sai com a rosca 0,05 mm maior que o modelo — porque o Input Shaper suavizou os cantos da rosca. Com o perfil sem IS (e a aceleração em 2000 mm/s²), a rosca sai no tamanho certo. Para peças de precisão, desligue o Input Shaper e desça a aceleração: devagar e exato, em vez de rápido e aproximado.

> **Atenção:** o Input Shaper depende do firmware — e o firmware da MK4S já vem com ele. Se você atualizou o firmware e as paredes começaram a ondular, confira se o Input Shaper continua ligado no perfil de impressão: uma atualização de firmware pode resetar a configuração.

## 7.15 Peças pequenas: por que demoram tanto

Peças pequenas demoram proporcionalmente mais que peças grandes — e o motivo é a aceleração (Capítulo 7.4) mais o tempo mínimo por camada (Capítulo 8.6):

**A aceleração.** Num cubo de 20 mm, o bico nunca chega a 200 mm/s: ele acelera por 5 mm, freia por 5 mm e vira — o tempo todo. A velocidade máxima configurada é irrelevante; o que manda é a aceleração. É por isso que o cubo de 20 mm leva 12 minutos, e não 5: o bico passa mais tempo acelerando e freando do que imprimindo.

**O tempo mínimo por camada.** Em peças pequenas, cada camada é impressa em segundos — e o programa freia o bico para a camada anterior esfriar (10 segundos por camada, no padrão). Uma torre fina de 5 mm de diâmetro e 50 mm de altura tem 250 camadas — e cada uma espera 10 segundos: são 40 minutos só de espera.

**O que fazer:**

| Problema | Solução |
|---|---|
| Peça pequena demora demais | Imprima várias peças juntas — o bico viaja entre elas e cada camada esfria naturalmente, sem esperar |
| Torre fina torta | Suba o tempo mínimo por camada para 15 s — a torre esfria antes da próxima camada |
| Peça pequena com pressa | Desça o tempo mínimo para 5 s e suba o ventilador para 100% — a camada esfria pelo vento, não pela espera |

**Exemplo:** dez pinos de 5 mm impressos um por vez: cada um leva 15 minutos (10 de impressão, 5 de espera). Os dez juntos, na mesma mesa: 40 minutos no total — 4 minutos por pino. A diferença é o tempo mínimo por camada: juntos, o bico viaja entre os pinos e cada camada esfria naturalmente. Para peças pequenas, imprimir em lote não é só mais rápido — é a forma certa.

## 7.16 Travel: o deslocamento na prática

O Capítulo 7.5 apresentou o Travel. Aqui vai a prática — porque o deslocamento é o tempo invisível da impressão:

**O que é o travel.** É o movimento do bico sem extrudir — de uma parte da peça para outra, ou de uma peça para outra na mesma mesa. Ele é rápido (300 mm/s) porque não há plástico saindo — mas ele não é grátis: cada deslocamento tem aceleração, frenagem e uma retração (para não deixar fios).

**Quando o travel domina o tempo:**

| Situação | Por quê | Solução |
|---|---|---|
| Muitas peças pequenas na mesa | O bico viaja entre as peças o tempo todo | Modo sequencial (Capítulo 9.6) ou menos peças por mesa |
| Peça com muitas ilhas (partes separadas) | Cada camada tem vários deslocamentos | Juntar as ilhas no modelo, ou imprimir as partes separadas |
| Peça com suportes longe da peça | O bico viaja até o suporte e volta | Suporte orgânico (mais perto da peça) ou reorientar |

**Exemplo:** dez peças pequenas na mesma mesa levam mais tempo que uma peça grande com o mesmo volume — porque o bico viaja entre as peças o tempo todo. No modo sequencial, as dez saem uma a uma — e o tempo total cai, porque o bico não viaja entre peças já prontas. Se o tempo importa, imprima as dez separadas (ou no modo sequencial) em vez de todas juntas.

> **Dica:** a tabela da pré-visualização (Capítulo 2.5) mostra o tempo de deslocamento separado. Se ele passar de 10% do tempo total, o problema é o travel — e a solução é o modo sequencial ou menos objetos na mesa. Abaixo de 5%, o travel não é problema: deixe como está.

## 7.17 Aceleração: o guia completo

O Capítulo 7.4 apresentou a aceleração. Aqui vai o guia completo — porque a aceleração é o ajuste que mais afeta o tempo, e o que menos gente entende:

**O que a aceleração faz.** Ela decide quanto tempo o bico leva para chegar à velocidade máxima — e quanto tempo leva para parar. Num movimento de 10 mm, o bico nunca chega a 200 mm/s: ele acelera por 5 mm e freia por 5 mm. A velocidade máxima configurada só importa em movimentos longos (acima de 50 mm) — e a maioria dos movimentos de uma peça é curta.

**Os valores:**

| Aceleração | Tempo (cubo 30 mm) | Qualidade |
|---|---|---|
| 1000 mm/s² (conservador) | ~50 min | Ótima — sem vibração, sem ondulação |
| 2000 mm/s² (padrão MK4S sem IS) | ~35 min | Boa — o padrão do perfil SPEED |
| 5000 mm/s² (com Input Shaper) | ~25 min | Boa — o Input Shaper cancela a vibração |
| 10000 mm/s² (extremo) | ~20 min | Ruim — vibração visível, mesmo com IS |

**Exemplo:** o mesmo cubo de 30 mm leva 50 minutos a 1000 mm/s² e 25 minutos a 5000 mm/s² com Input Shaper — e a qualidade é a mesma. A diferença é o dobro do tempo — e é a aceleração, não a velocidade, que decide. Quem quer peças rápidas sem perder qualidade: suba a aceleração e ligue o Input Shaper (Capítulo 7.14). Quem quer peças perfeitas sem se preocupar com vibração: desça a aceleração para 1000 mm/s² e espere.

# Capítulo 8 — Temperatura, retração e fluxo: o trio do acabamento

## 8.1 O trio, em uma frase cada

- **Temperatura:** decide se o plástico derrete bem, gruda nas camadas e não queima.
- **Retração:** decide se o bico deixa fios ao viajar entre as partes.
- **Fluxo:** decide se sai plástico demais (sobre-extrusão) ou de menos (sub-extrusão).

Os três vivem no perfil de filamento (aba Filament Settings) — e os três são calibrados com testes, não com chute. Este capítulo explica cada um; o Capítulo 8.7 explica os testes.

## 8.2 Temperatura do bico

| Parâmetro | Prusament PLA | Prusament PETG |
|---|---|---|
| Nozzle — 1ª camada | 230 °C | 240 °C |
| Nozzle — outras camadas | 225 °C | 240 °C |
| Bed — 1ª camada | 60 °C | 85 °C |
| Bed — outras camadas | 60 °C | 85 °C |

A primeira camada é mais quente (230 °C no PLA) para grudar melhor na mesa; as demais caem para 225 °C. A diferença parece pequena, mas é o suficiente para a primeira camada fluir bem sem queimar o resto da peça.

**Exemplo:** PLA com fios e brilho excessivo está quente demais — baixe 5 °C. PLA com camadas que não grudam e aspecto fosco está frio demais — suba 5 °C. O teste da torre de temperatura (Capítulo 8.7) acha o valor exato para o seu rolo em uma só impressão.

> **Dica:** a temperatura da embalagem do rolo é um intervalo (por exemplo, 200–220 °C), não um valor. Comece pelo meio do intervalo e ajuste com a torre de temperatura. O valor do perfil Prusament (225 °C) é para o rolo Prusament — o seu rolo pode pedir 210 °C ou 230 °C.

## 8.3 Temperatura da mesa

A mesa quente mantém a base da peça aquecida para ela não contrair e descolar (warping). Cada material tem a sua:

| Filamento | Mesa |
|---|---|
| PLA | 60 °C |
| PETG | 85 °C |
| ASA / ABS | 100–105 °C |
| TPU | 50 °C |
| PA (nylon) | 90–100 °C |

**Exemplo:** uma peça de ABS com a mesa a 60 °C empena nas pontas em minutos. Com a mesa a 100 °C e a câmara fechada, ela fica reta. A mesa é o primeiro lugar a olhar quando a peça descola — antes de qualquer parâmetro do fatiador.

## 8.4 Fluxo: extrusion multiplier e velocidade volumétrica

| Parâmetro | Valor padrão |
|---|---|
| Extrusion multiplier | 1,0 |
| Max volumetric speed | 24 mm³/s |

A figura abaixo mostra a aba Filament Settings, categoria Advanced, onde ficam os dois parâmetros — o multiplicador de extrusão e a velocidade volumétrica máxima (24 mm³/s).

![Aba Filament Settings, categoria Advanced: Print speed override e Max volumetric speed 24 mm³/s](imagens/cap-08-04.png)

O **Extrusion multiplier** (multiplicador de extrusão) é o ajuste fino do fluxo: 1,0 é o fluxo nominal. Se a peça sai com paredes separadas e topo com falhas, o fluxo está baixo — suba para 1,02–1,05. Se sai com bolhas, excesso nas bordas e dimensões maiores que o modelo, o fluxo está alto — desça para 0,95–0,98.

**Exemplo:** o cubo de demonstração mediu 30,2 mm em X e Y (0,2 mm a mais): sobre-extrusão. Desça o multiplicador para 0,98 e meça de novo. Mediu 29,8 mm: sub-extrusão — suba para 1,02. O valor certo é o que deixa o cubo em 30,00 mm.

> **Atenção:** nunca ajuste o fluxo para compensar um problema de temperatura ou de retração. Fluxo alto demais esconde sub-extrusão e cria bolhas; fluxo baixo demais esconde sobre-extrusão e enfraquece a peça. Calibre na ordem: temperatura → fluxo → retração.

## 8.5 Retração: o fim dos fios

| Parâmetro | Prusament PLA (MK4S) |
|---|---|
| Retraction length | 0,8 mm |
| Lift Z (Z-hop) | 0,4 mm |
| Retraction speed | 35 mm/s |
| Deretraction speed | 35 mm/s |
| Retraction minimum travel | 1 mm |
| Wipe while retracting | Marcado |

A retração puxa o filamento para trás quando o bico viaja sem extrudir — para o plástico não vazar e deixar fios (stringing). Na MK4S, com extrusor direct-drive, 0,8 mm basta. Impressoras Bowden precisam de 4–6 mm — é a diferença entre empurrar o filamento de perto e de longe.

O **Z-hop** (0,4 mm) levanta o bico durante o deslocamento, para ele não raspar na peça. O **Wipe** limpa o bico no fim de cada linha, antes de retrair — tira o restinho de plástico que viraria fio.

**Exemplo:** a peça saiu com teias finas entre as partes: suba a retração de 0,8 para 1,2 mm e o wipe para 3 mm. Se os fios continuarem, o culpado é o filamento úmido ou a temperatura alta — não a retração. Se a peça sair com falhas no início das linhas (falta plástico depois do deslocamento), a retração está longa demais — desça para 0,6 mm.

![Aba Filament Settings, categoria Advanced: retração, Z-hop e wipe do Prusament PLA](imagens/cap-08-01.png)

## 8.6 Resfriamento: o ventilador de peça

| Parâmetro | Prusament PLA |
|---|---|
| Fan speed — Mínima | 35% |
| Fan speed — Máxima | 100% |
| Fan — Pontes | 100% |
| Disable fan for first layers | 3 camadas |
| Min print speed / Min layer time | 15 mm/s / 10 s |

O ventilador de peça esfria o plástico assim que sai do bico — é o que permite balanços e pontes. No PLA, o ventilador fica desligado nas 3 primeiras camadas (para grudar na mesa) e sobe para 100% depois. O **tempo mínimo por camada** (10 s) freia o bico em camadas pequenas, para a camada anterior esfriar antes da próxima.

**Exemplo:** uma torre fina (um pino de 5 mm) impressa sem tempo mínimo sai torta — cada camada é impressa sobre a anterior ainda mole. Com o tempo mínimo de 10 s, o bico freia e a torre sai reta. Se a peça é pequena e o tempo estimado parece longo demais, o culpado é quase sempre o tempo mínimo por camada.

![Aba Filament Settings, categoria Cooling: ventilador, tempo mínimo por camada e resfriamento de pontes](imagens/cap-08-02.png)

## 8.7 Calibração: a torre de temperatura e os testes

O PrusaSlicer não tem um gerador de testes embutido como o OrcaSlicer — os testes de calibração ficam na **Prusa Knowledge Base** e em modelos do Printables. Os três testes que valem fazer para cada rolo novo:

**Teste 1 — Torre de temperatura.** Um modelo com vários andares, cada um impresso a uma temperatura diferente (por exemplo, 200–230 °C em passos de 5 °C). O andar mais bonito (sem fios, com boa adesão entre camadas) é a temperatura do rolo. Como fazer: baixe a torre do Printables, fatia uma vez para cada temperatura (ou use o G-code por camada, Apêndice A) e imprima.

**Teste 2 — Fluxo (extrusion multiplier).** Imprima o cubo de 20 mm (Projeto 1) com o multiplicador em 1,0 e meça com o paquímetro. Ajuste em passos de 0,02 até o cubo medir 20,00 mm nos três eixos. Anote o valor no perfil do filamento.

**Teste 3 — Retração.** Imprima um teste de stringing (duas torres com um vão entre elas) com a retração em 0,8 mm. Se houver fios, suba para 1,2 mm; se houver falhas no início das linhas, desça para 0,6 mm. O valor sem fios e sem falhas é o certo.

> **Dica:** faça os testes na ordem — temperatura, fluxo, retração. Cada teste depende do anterior: a temperatura certa muda o fluxo, e o fluxo certo muda a retração. Fazer fora de ordem é refazer o trabalho.

## 8.8 O trio em resumo: quando mexer em cada um

| Sintoma | Mexa em | Capítulo |
|---|---|---|
| Fios entre as partes | Retração (+0,4 mm) ou temperatura (−5 °C) | 8.5 |
| Camadas não grudam | Temperatura (+5 °C) | 8.2 |
| Peça maior que o modelo | Fluxo (−0,02) | 8.4 |
| Peça menor que o modelo | Fluxo (+0,02) | 8.4 |
| Balanço caindo | Ventilador (+20%) ou temperatura (−5 °C) | 8.6 |
| Primeira camada soltando | Mesa (+5 °C) ou 1ª camada mais devagar | 4.9 |
| Topo com falhas | Fluxo (+0,02) ou topo com mais camadas | 4.4 |


## 8.9 Secagem de filamento: quando, quanto e como

Filamento úmido é o problema mais comum e o menos diagnosticado: ele imprime mal de um jeito que parece erro de parâmetro. Os sinais: estalos no bico, fumaça, bolhas na peça, fios que nenhum ajuste tira, superfície áspera.

| Filamento | Temperatura de secagem | Tempo |
|---|---|---|
| PLA | 45–50 °C | 4–6 horas |
| PETG | 60–65 °C | 4–6 horas |
| ABS / ASA | 70–80 °C | 4–6 horas |
| TPU | 50–55 °C | 4–6 horas |
| PA (nylon) | 70–80 °C | 6–12 horas |

**Exemplo:** um rolo de PETG aberto há 3 semanas numa cidade úmida imprime com fios e bolhas. Depois de 5 horas a 65 °C, o mesmo rolo imprime limpo — sem mexer em nenhum parâmetro. Antes de ajustar retração, temperatura ou fluxo, pergunte: o rolo está seco?

> **Dica:** um secador de filamento (que mantém o rolo aquecido durante a impressão) custa menos que dois rolos estragados. Para PETG e nylon, ele não é luxo — é ferramenta.

## 8.10 TPU: o filamento flexível pede calma

O TPU (poliuretano flexível) imprime bem na MK4S — mas pede ajustes:

- **Velocidade:** desça os perímetros para 40–60 mm/s. TPU rápido entope o extrusor (o filamento flexível dobra dentro do extrusor).
- **Retração:** desça para 0,4–0,6 mm. Retração longa puxa o filamento flexível para dentro do extrusor e entope.
- **Ventilador:** 50–70%. TPU com vento máximo fica frágil.
- **Mesa:** 50 °C, com cola bastão se descolar.

**Exemplo:** uma capa de celular em TPU com o perfil de PLA entope o bico na metade. Com o perfil de TPU (40 mm/s, retração 0,5 mm), ela sai inteira — e flexível como uma capa comprada. O segredo do TPU é a paciência: devagar e sempre.

## 8.11 O trio em resumo — o cartão de bolso

| Material | Bico | Mesa | Retração | Ventilador |
|---|---|---|---|---|
| PLA | 225 °C | 60 °C | 0,8 mm | 100% |
| PETG | 240 °C | 85 °C | 0,8 mm | 50–70% |
| ASA | 260 °C | 105 °C | 0,8 mm | 0–30% |
| ABS | 255 °C | 100 °C | 0,8 mm | 0–30% |
| TPU | 230 °C | 50 °C | 0,5 mm | 50–70% |
| PA | 270 °C | 100 °C | 0,8 mm | 0% |

Imprima este cartão e cole na impressora. São os valores dos perfis Prusament na MK4S — o ponto de partida para qualquer rolo.


## 8.12 A torre de temperatura na prática: o passo a passo

1. Baixe uma torre de temperatura do Printables (procure "temperature tower PLA").
2. Abra no PrusaSlicer e fatia uma vez, sem mudar nada.
3. Na pré-visualização, anote em que camada cada andar começa (a torre tem marcas).
4. Use o G-code por camada (clique com o botão direito na barra de camadas → Add custom G-code) para mudar a temperatura em cada andar: `M104 S215` no andar de 215 °C, `M104 S210` no de 210 °C, e assim por diante.
5. Imprima e compare os andares: o mais bonito (sem fios, com boa adesão) é a temperatura do rolo.

**Exemplo:** uma torre de 200–230 °C em passos de 5 °C: o andar de 230 °C sai com fios e brilho excessivo; o de 200 °C sai fosco e com as camadas separadas; o de 215 °C sai limpo e forte. A temperatura do rolo é 215 °C — anote no perfil do filamento.

> **Dica:** a torre de temperatura é o teste mais útil do guia — e o mais barato: uma torre usa ~10 g de filamento e 30 minutos, e responde a pergunta que você faria em dez impressões.

## 8.13 Pressure equalizer: o ajuste fino dos cantos

O **Pressure equalizer** (modo Expert) compensa a pressão no bico durante acelerações e desacelerações: quando o bico freia num canto, a pressão continua empurrando filamento — e o canto incha. O equalizador reduz o fluxo antes do canto e aumenta depois, para o canto sair limpo.

| Valor | Efeito |
|---|---|
| 0 (desligado) | Cantos inchados em velocidades altas |
| 0,02 | Ponto de partida para PLA na MK4S |
| 0,05 | Para velocidades muito altas (300 mm/s) |

**Exemplo:** um cubo impresso a 200 mm/s com os cantos inchados: ative o Pressure equalizer em 0,02 e imprima de novo. Os cantos saem retos. Se os cantos saírem com falha (falta plástico), o valor está alto demais — desça para 0,01.

## 8.14 Velocidade volumétrica por material

Cada material tem um limite de fluxo — quanto plástico o bico consegue derreter por segundo. Os valores dos perfis Prusament na MK4S:

| Filamento | Max volumetric speed |
|---|---|
| PLA | 24 mm³/s |
| PETG | 20 mm³/s |
| ASA / ABS | 22 mm³/s |
| TPU | 8 mm³/s |
| PA | 15 mm³/s |

**Exemplo:** um PETG impresso com o Max volumetric speed do PLA (24 mm³/s) subextrui nas partes rápidas — o PETG derrete mais devagar que o PLA. O valor certo é o do material, não o da impressora. Se a peça subextrui só nas partes rápidas, o culpado é quase sempre o limite volumétrico.


## 8.15 Calibrar PETG e ABS: o que muda em relação ao PLA

O Capítulo 8.7 calibrou o PLA. PETG e ABS pedem os mesmos três testes — com diferenças que valem saber:

| Teste | PLA | PETG | ABS / ASA |
|---|---|---|---|
| Torre de temperatura | 200–230 °C | 230–250 °C | 240–260 °C |
| Fluxo (cubo 20 mm) | 1,00 | 0,98–1,00 | 1,00–1,02 |
| Retração | 0,8 mm | 0,8 mm | 0,8 mm |
| Ventilador | 100% | 50–70% | 0–30% |
| Mesa | 60 °C | 85 °C | 100–105 °C |
| Câmara fechada | Não precisa | Ajuda | Obrigatória |

**PETG — o cuidado é a adesão.** O PETG gruda na mesa com força demais: ele pode arrancar pedaços da placa PEI ao descolar. Use cola bastão (ou fita) como camada de separação — e nunca imprima PETG direto na placa PEI lisa sem nada entre eles. O PETG também faz mais fios que o PLA: se a torre de temperatura não resolver, baixe a retração para 0,6 mm e suba o wipe para 4 mm.

**ABS/ASA — o cuidado é o empenamento.** O ABS encolhe 0,7% ao esfriar e empena sem câmara fechada. Na MK4S (aberta), o ABS só funciona em peças pequenas e com brim de 8 mm. Na CORE One (fechada), ele imprime como PLA. Se você não tem câmara fechada, não comece pelo ABS — comece pelo ASA, que empena menos, ou fique no PETG.

**Exemplo:** um suporte de celular para o carro em PETG: torre de temperatura 230–250 °C (o ponto certo foi 240 °C), fluxo 0,98, ventilador 60%, mesa 85 °C, cola bastão na placa. O suporte aguenta o sol do carro sem deformar — e a peça saiu sem fios, porque o PETG foi calibrado antes de imprimir a peça final.

## 8.16 Filamentos com fibra: carbono, vidro e o bico certo

Filamentos com fibra de carbono ou fibra de vidro são mais fortes e mais rígidos que o PLA comum — e destroem bicos de latão:

| Filamento | Bico obrigatório | Temperatura | O que muda |
|---|---|---|---|
| PLA-CF (fibra de carbono) | Aço endurecido ou ObXidian | 220–230 °C | Desgaste do bico em horas com latão |
| PETG-CF | Aço endurecido ou ObXidian | 250–260 °C | Mais rígido, menos flexível que o PETG comum |
| PA-CF (nylon com carbono) | Aço endurecido ou ObXidian | 270–280 °C | Precisa secar antes de imprimir; câmara fechada ajuda |
| PLA com glow-in-the-dark | Aço endurecido | 215–225 °C | O pigmento brilhante é abrasivo como fibra |

**Exemplo:** um bico de latão imprimindo PLA-CF alarga o furo de 0,4 mm para 0,5 mm em poucas horas — e a peça passa a sair com sobre-extrusão, sem que nenhum parâmetro explique. O sintoma clássico de bico gasto por fibra é a extrusão que piora de repente, sem mudança de perfil: troque o bico por um de aço e o problema some. Um bico de aço custa o preço de dois rolos — e dura centenas de horas com fibra.

> **Atenção:** filamento com fibra também entope mais fácil: as fibras se acumulam no bico e formam um tampão. Se a extrusão falhar no meio de uma impressão com fibra, faça um cold pull (ficha 11.7) antes de culpar o perfil — e nunca deixe o filamento com fibra parado no bico quente: ele carboniza e entope.

## 8.17 Resfriamento: o ventilador na prática

O Capítulo 8.6 apresentou o ventilador. Aqui vai a prática — porque o ventilador é o ajuste que mais afeta o acabamento e o que menos gente entende:

**O que o ventilador faz.** Ele esfria o plástico assim que sai do bico — e o plástico frio endurece rápido, segurando balanços e pontes. Sem ventilador, o plástico fica mole e desaba; com ventilador demais, as camadas não grudam (o plástico esfria antes de aderir).

**Por material:**

| Filamento | Ventilador | Por quê |
|---|---|---|
| PLA | 100% | O PLA gosta de vento: balanços, pontes e detalhes pedem resfriamento máximo |
| PETG | 50–70% | O PETG com vento máximo fica frágil — as camadas não grudam |
| ABS / ASA | 0–30% | O ABS com vento empena — o resfriamento rápido contrai o plástico |
| TPU | 50–70% | O TPU com vento máximo fica frágil e quebra |
| PA (nylon) | 0% | O nylon com vento delamina — as camadas se separam |

**O ventilador nas primeiras camadas.** Nas 3 primeiras camadas, o ventilador fica desligado — para a peça grudar na mesa. Se a primeira camada solta, não suba o ventilador: ele é o culpado, não a solução. O ventilador só entra depois que a peça já está grudada.

**Exemplo:** uma peça de PLA com balanços caindo: o ventilador estava em 50% (o perfil estava errado). Com 100%, os balanços saíram limpos — sem mudar nada além do ventilador. O ventilador é o primeiro lugar a olhar quando um balanço cai — antes do suporte, antes da temperatura, antes da velocidade.

> **Dica:** o ventilador de peça da MK4S sopra a 360° ao redor do bico — é o resfriamento mais uniforme entre as impressoras domésticas. Se os balanços caem só de um lado, o culpado não é o ventilador: é a orientação da peça (o lado que cai está contra o vento) ou a temperatura do bico.

## 8.18 O teste do cubo: o passo a passo completo

O Capítulo 8.7 apresentou os três testes. Aqui vai o teste do cubo completo — o teste de fluxo que calibra qualquer rolo em 30 minutos:

1. **Imprima o cubo de 20 mm** (Projeto 1) com o multiplicador de extrusão em 1,0 e anote as medidas com o paquímetro: X, Y e Z.
2. **Interprete o resultado:**
   - **20,00 mm em tudo:** o fluxo está certo. Anote 1,0 no perfil e pare por aqui.
   - **20,2 mm em X e Y:** sobre-extrusão. Desça o multiplicador para 0,98 e imprima de novo.
   - **19,8 mm em X e Y:** sub-extrusão. Suba o multiplicador para 1,02 e imprima de novo.
   - **20,0 em X e Y, 19,8 em Z:** o problema é a altura de camada, não o fluxo — confira o Z-offset e a calibração do eixo Z.
3. **Ajuste em passos de 0,02** até o cubo medir 20,00 mm nos três eixos. Cada ajuste pede uma impressão nova — e cada impressão leva 15 minutos.
4. **Anote o valor no perfil** do filamento (campo Notes): "fluxo 1,02 (PLA 3DLab, MK4S, 215 °C, 28/12/2026)".

**Exemplo:** um rolo de PLA nacional que pediu fluxo 1,04: o cubo com 1,0 mediu 19,8 mm; com 1,02, 19,9 mm; com 1,04, 20,00 mm. O rolo tinha o diâmetro real de 1,72 mm (não 1,75 mm) — e o fluxo maior compensou o filamento mais fino. O teste do cubo mede o rolo, não o guia: cada rolo tem o seu fluxo, e o valor certo é o que deixa o cubo em 20,00 mm.

> **Atenção:** o teste do cubo só vale com a temperatura certa — faça a torre de temperatura antes (Capítulo 8.7). Um cubo impresso com a temperatura errada mede errado, e o fluxo ajustado sobre a temperatura errada está errado também. A ordem é sempre: temperatura → fluxo → retração.

## 8.19 Temperatura: o guia por material

O Capítulo 8.2 deu as temperaturas do PLA e do PETG. Aqui vai o guia completo — todos os materiais, com o que muda em cada um:

| Filamento | Bico (1ª / outras) | Mesa | Ventilador | Câmara |
|---|---|---|---|---|
| PLA | 230 / 225 °C | 60 °C | 100% | Não precisa |
| PLA seda (silk) | 220 / 215 °C | 60 °C | 100% | Não precisa |
| PETG | 240 / 240 °C | 85 °C | 50–70% | Ajuda |
| ASA | 260 / 260 °C | 105 °C | 0–30% | Obrigatória |
| ABS | 255 / 255 °C | 100 °C | 0–30% | Obrigatória |
| TPU 95A | 230 / 230 °C | 50 °C | 50–70% | Não precisa |
| PA (nylon) | 270 / 270 °C | 100 °C | 0% | Ajuda |
| PC | 270 / 270 °C | 110 °C | 0% | Obrigatória |
| PLA-CF | 230 / 225 °C | 60 °C | 100% | Não precisa |

**A primeira camada é sempre mais quente.** A primeira camada usa 5 °C a mais que as demais (230 °C contra 225 °C no PLA) para grudar melhor na mesa. A diferença parece pequena, mas é o suficiente para a primeira camada fluir bem sem queimar o resto da peça.

**Exemplo:** um PLA seda (silk) impresso com a temperatura do PLA comum (225 °C) sai sem brilho — o silk precisa de 215 °C para o brilho aparecer. A temperatura não é só "quente o bastante para derreter": ela muda o acabamento, a resistência e a cor da peça. Cada material tem a sua temperatura — e cada marca, a sua variação dentro do intervalo.

## 8.20 Fluxo: o teste do cubo e o da torre

O Capítulo 8.18 detalhou o teste do cubo. Aqui vai o teste da torre — o outro teste de fluxo que vale fazer:

**A torre de fluxo.** Uma torre com vários andares, cada um impresso com um multiplicador de extrusão diferente (0,95 / 0,98 / 1,00 / 1,02 / 1,05). O andar mais bonito (sem falhas, sem excesso, com as paredes juntas) é o fluxo do rolo. Como fazer: baixe uma torre de fluxo do Printables, ou use o G-code por camada (Apêndice A.7) para mudar o multiplicador em cada andar.

**Quando usar cada teste:**

| Teste | Quando usar | O que mede |
|---|---|---|
| **Cubo 20 mm** | Sempre (o teste padrão) | O fluxo geral do rolo — rápido e preciso |
| **Torre de fluxo** | Quando o cubo não resolve | O fluxo em vários valores de uma só vez — sem imprimir 5 cubos |

**Exemplo:** um rolo de PETG que o cubo mediu 20,2 mm com fluxo 1,0 (sobre-extrusão) e 19,9 mm com 0,98: o fluxo certo está entre 0,98 e 1,0 — e a torre de fluxo mostra que 0,99 é o ponto exato. O cubo dá a direção (sobe ou desce); a torre dá o valor exato. Para rolos novos, o cubo basta; para rolos difíceis, a torre resolve.

## 8.21 O filamento úmido: o teste e a secagem

O Capítulo 3.14 apresentou o armazenamento. Aqui vai o teste que descobre se o rolo está úmido — e a secagem que resolve:

**O teste.** Imprima um cubo de 20 mm e observe as paredes: se saírem com bolhas, estalos e uma superfície áspera (como lixa), o filamento está úmido. O estalo durante a impressão é o sinal mais claro: é a água evaporando dentro do bico. Um rolo seco imprime silencioso; um rolo úmido estala.

**A secagem:**

| Filamento | Temperatura | Tempo |
|---|---|---|
| PLA | 45 °C | 4–6 horas |
| PETG | 65 °C | 4–6 horas |
| ABS / ASA | 70 °C | 4–6 horas |
| TPU | 45 °C | 4–6 horas |
| PA (nylon) | 70 °C | 8–12 horas |

**Como secar.** Num secador de filamento (o ideal), num forno elétrico com termostato (nunca a gás — a chama umidifica) ou na própria mesa da impressora (o rolo sobre a mesa a 65 °C, coberto com uma caixa, por 4 horas). Depois de seco, guarde fechado com sílica (Capítulo 3.14) — e não deixe o rolo aberto por semanas.

**Exemplo:** um rolo de PETG que ficou 2 meses aberto no verão: o cubo saiu com bolhas e estalos. Depois de 6 horas a 65 °C no secador, o mesmo rolo imprimiu limpo — sem bolhas, sem estalos, com as paredes lisas. O rolo não estava estragado: estava úmido. E a secagem custa menos que um rolo novo — e salva o rolo que você já tem.

# Capítulo 9 — Acabamento: costura, ironing e superfícies

## 9.1 O que é acabamento

Acabamento é tudo que faz a peça parecer comprada em vez de impressa: a costura escondida, o topo liso, as paredes sem marcas. Quase tudo aqui é ajuste fino — os Capítulos 4 a 8 já deixaram a peça boa; este capítulo deixa a peça bonita.

## 9.2 Costura: esconder a marca

A costura já foi apresentada no Capítulo 4.5. Aqui vão as técnicas para escondê-la de verdade:

1. **Aligned + canto:** a costura Aligned já vai para o canto mais agudo da peça. Se a peça tem um canto atrás, a costura some.
2. **Rear:** força a costura para o fundo da peça — o lado que ninguém vê.
3. **Pintar a costura:** a ferramenta **Paint-on seam** (gizmo à esquerda da mesa) deixa você pintar onde a costura pode ficar. Pinte o canto de trás de azul (botão esquerdo: Enforce seam) e o resto de vermelho (botão direito: Block seam) — a costura vai para onde você mandou.
4. **Scarf seam:** no modo Expert, a costura em lenço sobrepõe o início e o fim da camada — quase invisível em cilindros.

**Exemplo:** um vaso redondo com a costura Aligned mostra uma linha vertical do lado de fora. Pinte a costura no fundo do vaso (o lado oposto à câmera) com o Paint-on seam — a linha some da vista. Para um vaso que vai girar na prateleira, use o Scarf seam: a linha some de todos os lados.

![Ferramenta Paint-on seam: a costura pintada no fundo do vaso, longe da vista](imagens/cap-09-01.png)

## 9.3 Ironing em detalhes: quando vale, quanto custa, como ajustar

O ironing (Capítulo 4.7) vale quando o topo é a cara da peça: tampas, letreiros, bases de troféus. Os ajustes:

| Parâmetro | Valor padrão | Quando mudar |
|---|---|---|
| Ironing type | Top surfaces | All surfaces alisa também as paredes de cima |
| Flow rate | 15% | Suba para 20–25% se o topo tem falhas |
| Spacing | 0,1 mm | Menor = mais liso e mais lento |
| Ironing speed | 30 mm/s | Mais devagar = mais liso |

**Exemplo:** uma plaquinha de 100 × 60 mm com ironing a 15% e 30 mm/s sai com o topo liso em 15 minutos extras. Com flow a 25%, o topo sai ainda mais liso — mas o bico pode deixar excesso nas bordas. O ponto certo é 15–20% para PLA.

> **Atenção:** o ironing não corrige um topo ruim — ele alisa um topo bom. Se o topo tem buracos, resolva primeiro (ficha 11.4) e só então ligue o ironing. E nunca use ironing em peças com texto em relevo no topo: ele apaga os detalhes finos.

## 9.4 Fuzzy skin: a textura de grip

| Parâmetro | Valor padrão |
|---|---|
| Fuzzy skin | Desmarcado |
| Fuzzy skin thickness | 0,3 mm |
| Fuzzy skin point distance | 0,8 mm |

O **Fuzzy skin** (pele felpuda) aplica uma textura áspera e irregular na superfície da peça — imitando grip, lixa ou tecido. É ótimo para cabos de ferramenta, capas de celular e peças que precisam de atrito. A espessura (0,3 mm) é o quanto a textura sobe da parede; a distância entre pontos (0,8 mm) é o quão fina é a textura.

**Exemplo:** um cabo de ferramenta com Fuzzy skin a 0,3 mm não escorrega na mão — e esconde as linhas de camada. Sem Fuzzy skin, o mesmo cabo é liso e escorregadio. O custo é tempo: a textura é impressa com movimentos curtos e aleatórios, que são mais lentos.

> **Dica:** o Fuzzy skin pode ser aplicado só numa parte da peça (via configurações por objeto, Capítulo 5.5): o cabo com textura, o resto liso. É o uso mais comum — textura onde a mão pega, liso onde não precisa.

## 9.5 Skirt, brim e raft: a base da impressão

| Parâmetro | Valor padrão |
|---|---|
| Skirt — Loops | 2 |
| Skirt — Distance from object | 2 mm |
| Skirt — Minimal filament length | 15 mm |
| Brim — Brim width | 0 mm (desligado) |
| Raft — Raft layers | 0 (desligado) |

- **Skirt (saia):** um contorno ao redor da peça, a 2 mm de distância. Não segura nada — serve para purgar o bico antes de começar e para confirmar que a mesa está nivelada. É o padrão e quase nunca precisa mudar.
- **Brim:** uma aba fina grudada na base da peça, que aumenta a área de contato com a mesa. É a solução para peças que descolam (ficha 11.1): brim de 5 mm segura quase tudo, de 8 mm segura ABS.
- **Raft:** uma base completa sob a peça, com várias camadas. É o último recurso — para peças que não grudam de jeito nenhum ou mesas muito desniveladas. Custa tempo e filamento, e deixa a base áspera.

**Exemplo:** uma peça alta e fina (uma torre de 10 × 10 × 100 mm) descola da mesa no meio da impressão. Com brim de 5 mm, ela fica até o fim. Sem brim, ela cai na metade. O brim é o ajuste mais barato do guia — e o mais esquecido.

## 9.6 Impressão sequencial: uma peça de cada vez

| Parâmetro | Valor padrão |
|---|---|
| Complete individual objects | Desmarcado |
| Extruder clearance radius / height | 40 mm / 20 mm |

Com **Complete individual objects** marcado, o programa imprime um objeto inteiro antes de passar ao próximo — em vez de imprimir camada por camada de todos ao mesmo tempo. As vantagens: cada peça fica pronta mais cedo, e o bico viaja menos entre as peças. O risco: o bico pode bater numa peça já impressa — por isso o programa pede a folga do extrusor (o raio e a altura que o cabeçote precisa para passar).

**Exemplo:** dez peças pequenas na mesma mesa, no modo sequencial, saem uma a uma — se a impressão falhar na sétima, as seis primeiras já estão prontas. No modo normal (por camada), a falha estraga as dez. Para lotes de peças pequenas, o sequencial vale muito — desde que as peças caibam na folga do extrusor.

> **Atenção:** o modo sequencial precisa que os objetos estejam espaçados (a folga do extrusor é de 40 mm de raio). Se o programa avisar de colisão, afaste os objetos com o Arrange ou volte ao modo por camada.

## 9.7 Spiral vase — o modo vaso

| Parâmetro | Valor padrão |
|---|---|
| Spiral vase | Desmarcado |

O **Spiral vase** (modo vaso em espiral) imprime a peça numa só parede contínua, subindo em espiral sem parar — sem costura, sem topo e sem preenchimento. É o modo dos vasos, luminárias e peças decorativas ocas.

**Exemplo:** um vaso de 60 × 100 mm em modo espiral usa ~25 g de filamento e leva ~1 hora — contra ~90 g e 3 horas no modo normal com 15% de preenchimento. O resultado é uma casca leve, translúcida (se o filamento for translúcido) e com a superfície lisa.

![Pré-visualização do vaso em modo espiral: uma só parede contínua, sem costura e sem topo](imagens/cap-09-02.png)

> **Atenção:** o modo espiral não aceita topo nem preenchimento. Se a peça precisar de fundo, use o Bottom solid layers; se precisar de tampa, imprima a tampa separada. E a peça precisa ter a base fechada — um modelo aberto embaixo não funciona no modo espiral.


## 9.8 Texto em relevo: o Emboss

A ferramenta **Emboss text** (gizmo à esquerda da mesa, ou o ícone "T") grava texto em relevo na peça: um nome, uma data, um número de série. Escolha a fonte, o tamanho, a profundidade e a face onde o texto vai — e o programa modela o texto na peça.

**Exemplo:** um porta-chaves com o nome da família em relevo: selecione a face de cima, digite o nome, ajuste o tamanho para caber e fatia. O texto sai em relevo, legível e durável — muito melhor que uma etiqueta colada.

> **Atenção:** texto em relevo com menos de 3 mm de altura sai ilegível — as letras se fundem. Para texto pequeno, use uma altura de camada de 0,12 mm e uma fonte sem serifa (como a Inter, a mesma deste guia).

## 9.9 Cortar o modelo: a ferramenta Cut

A ferramenta **Cut** (C) divide o modelo em duas partes, num plano que você escolhe. É a ferramenta do Projeto 10 — e de mais três usos:

1. **Peça grande demais para a mesa:** corte em duas e cole depois.
2. **Peça com base ruim:** corte a base torta e imprima só a parte boa.
3. **Peça com overhang impossível:** corte no ângulo certo e imprima as duas partes sem suporte.

**Exemplo:** um busto com o queixo em balanço impossível: corte o busto na altura do pescoço, imprima as duas partes sem suporte e cole. O resultado é melhor que com suporte — e sem marcas de contato no rosto.

## 9.10 A peça depois de impressa: acabamento manual

O fatiador entrega a peça; o acabamento final é manual:

- **Remover brim e suportes:** alicate de corte e lixa 220.
- **Lixar:** lixa 220 → 400 → 800, sempre com água (lixa d'água) para PLA.
- **Alisar com calor:** um soprador térmico (ou o bico quente, com cuidado) alisa as linhas de camada — mas pode deformar a peça se exagerar.
- **Pintar:** primer para plástico + tinta acrílica. O primer é obrigatório — tinta direto no PLA descasca.

**Exemplo:** uma peça decorativa lixada com 220 → 400 → 800 e com primer + tinta acrílica fica indistinguível de uma peça injetada. O tempo de acabamento é o mesmo da impressão — mas é ele que faz a peça parecer comprada.


## 9.11 Texturas e acabamento: além do Fuzzy skin

O Fuzzy skin (Capítulo 9.4) é uma textura — mas não é a única. O acabamento de superfície tem um cardápio:

| Técnica | Onde | Efeito | Custo |
|---|---|---|---|
| **Fuzzy skin** | No fatiador | Textura áspera, tipo grip | Tempo (movimentos curtos) |
| **Ironing** | No fatiador | Topo liso, sem linhas | Tempo (o bico repassa o topo) |
| **Top fill pattern Concentric** | No fatiador | Círculos concêntricos no topo | Nada (só o padrão) |
| **Lixa d'água 220 → 400 → 800** | Depois de impresso | Superfície lisa, sem linhas de camada | Tempo manual |
| **Primer + tinta acrílica** | Depois de impresso | Acabamento de peça injetada | Material e tempo |
| **Soprador térmico** | Depois de impresso | Alisa as linhas de camada | Risco de deformar a peça |

**Exemplo:** uma peça decorativa que vai para a prateleira: Fuzzy skin no cabo (grip), ironing no topo (liso), lixa 400 nas laterais e primer + tinta acrílica por cima. O resultado é indistinguível de uma peça comprada — e o tempo de acabamento é o mesmo da impressão. O fatiador faz metade do acabamento; a outra metade é manual, e é ela que faz a peça parecer comprada.

> **Dica:** o acabamento manual tem uma ordem: lixar → limpar o pó → primer → lixar de novo (400) → tinta. Pular o primer é o erro mais comum: a tinta direto no PLA descasca em semanas. O primer é obrigatório — não opcional.

## 9.12 Pintura pós-impressão: primer, tinta e verniz

A pintura é o acabamento final — e tem um passo a passo que funciona sempre:

1. **Lixe** a peça com lixa d'água 220, depois 400. O objetivo é tirar as linhas de camada mais visíveis, não deixar a peça lisa como vidro.
2. **Limpe** com água e sabão, seque bem. Pó de lixa sob a tinta vira bolha.
3. **Primer** para plástico (em spray), 2 demãos finas, com 15 minutos entre elas. O primer preenche as linhas de camada que restaram.
4. **Lixe de novo** com lixa 400, só para tirar o excesso de primer.
5. **Tinta acrílica** em spray, 2–3 demãos finas. Demão grossa escorre — várias finas cobrem melhor.
6. **Verniz** (fosco ou brilhante) por cima, para proteger a tinta.

**Exemplo:** um busto impresso em PLA cinza, pintado com primer cinza + tinta acrílica branca + verniz fosco: o resultado parece uma peça de resina. O custo é ~R$ 40 de material (primer + tinta + verniz) e 2 horas de trabalho — contra uma peça que, sem pintura, parece impressa. Para peças que vão ser vistas de perto, a pintura vale mais que qualquer parâmetro do fatiador.

## 9.13 Emboss: texto em relevo na prática

O Capítulo 9.8 apresentou o Emboss. Aqui vai a prática — porque o texto em relevo tem detalhes que fazem a diferença entre legível e ilegível:

**A fonte.** Use uma fonte sem serifa (como a Inter, a mesma deste guia) e com espessura suficiente: fontes finas somem na impressão. O tamanho mínimo é 3 mm de altura por letra — menos que isso, as letras se fundem.

**A profundidade.** O relevo precisa de pelo menos 0,4 mm de profundidade (2 camadas a 0,2 mm) para ser legível ao toque — e 0,6–0,8 mm para ser legível à vista. Relevo mais fundo que 1 mm cria balanços nas letras — e precisa de suporte.

**A face.** O texto vai numa face plana, voltada para cima — nunca numa face curva ou inclinada. O programa projeta o texto na face escolhida; numa face curva, as letras deformam.

**A altura de camada.** Para texto pequeno, use 0,12 mm de altura de camada: as letras saem nítidas. A 0,2 mm, o texto de 3 mm tem só 15 camadas — e as letras se fundem.

**Exemplo:** um porta-chaves com o nome da família em relevo, 5 mm de altura, fonte Inter, profundidade 0,6 mm, na face de cima, com altura de camada 0,12 mm: o texto sai legível, durável e bonito — muito melhor que uma etiqueta colada. O mesmo texto a 0,2 mm de camada sai com as letras fundidas — e ilegível de perto.

> **Dica:** o Emboss também grava números de série, datas e códigos: um número de série em relevo na peça é a forma mais durável de identificar uma peça impressa — não apaga, não descola e não precisa de etiqueta.

## 9.14 Cortar o modelo: quando e como

O Capítulo 9.9 apresentou o Cut. Aqui vai quando cortar — e quando não cortar:

**Quando cortar:**

| Situação | Por quê |
|---|---|
| Peça maior que a mesa | Dividir em duas e colar é a única forma de imprimir |
| Base torta ou com defeito | Cortar a base ruim e imprimir só a parte boa |
| Overhang impossível | Cortar no ângulo certo e imprimir as duas partes sem suporte |
| Peça com duas cores sem MMU3 | Cortar na altura da troca de cor e imprimir cada parte com a sua cor |

**Quando não cortar:**

| Situação | Por quê |
|---|---|
| Peça que precisa ser forte na junção | A cola é sempre mais fraca que a peça inteira — a junção é o ponto fraco |
| Peça pequena que cabe na mesa | Cortar uma peça pequena só cria trabalho — imprima inteira |
| Peça com encaixe preciso na junção | A colagem nunca é tão precisa quanto a impressão — o encaixe fica torto |

**Como cortar bem:**

1. Escolha o plano de corte numa seção reta — nunca numa curva. Seções retas colam bem; curvas, não.
2. Use o gizmo Cut (C) e arraste o plano até a altura certa. O programa mostra as duas partes separadas.
3. Use Place on Face (F) para deitar as duas partes na mesa — cada uma com a face de corte para baixo (a face de corte fica lisa e cola bem).
4. Imprima as duas partes e cole com cianoacrilato (supercola) ou solda de filamento.

**Exemplo:** um busto com o queixo em balanço impossível: corte na altura do pescoço (seção reta), imprima as duas partes sem suporte e cole. O resultado é melhor que com suporte — sem marcas de contato no rosto, e com a junção escondida no pescoço, onde ninguém vê. O corte certo é o que some na peça final.

## 9.15 Skirt, brim e raft: o guia de decisão

O Capítulo 9.5 apresentou os três. Aqui vai a decisão em 30 segundos — uma pergunta por vez:

**A peça descola da mesa?** Não → skirt (2 voltas, o padrão). Sim → brim de 5 mm. Ainda descola → brim de 8 mm. Ainda descola → raft de 3 camadas.

**A peça é alta e fina (uma torre)?** Sim → brim de 5 mm, mesmo sem descolar antes: a torre descola no meio da impressão, quando já está alta — e o brim segura até o fim.

**A peça é de ABS ou ASA?** Sim → brim de 8 mm e câmara fechada: o ABS empena sem brim, e o brim é a primeira defesa.

**A mesa está desnivelada?** Sim → raft de 3 camadas: o raft compensa o desnível (a peça imprime sobre o raft, não sobre a mesa torta).

**Exemplo:** uma torre de 10 × 10 × 100 mm sem brim descola na metade. Com brim de 5 mm, ela fica até o fim. O brim é o ajuste mais barato do guia — e o mais esquecido. E o raft é o último recurso: ele custa tempo e filamento, deixa a base áspera e só vale quando nada mais segura a peça.

> **Dica:** o brim pode ser removido com a mão depois de impresso — e a marca que ele deixa na base sai com lixa 220. Não tenha medo de usar brim: o custo é uma lixada de 30 segundos, e o benefício é uma peça que não descola.

# Capítulo 10 — Multimaterial e MMU3: cores, trocas e desperdício

## 10.1 O que é o multimaterial

O multimaterial é imprimir com mais de um filamento na mesma peça: cores diferentes, material de suporte solúvel, ou partes flexíveis e rígidas juntas. Na Prusa, o sistema é o **MMU3** (Multi-Material Upgrade): um acessório que alimenta até 5 filamentos na mesma impressora e troca entre eles durante a impressão.

Sem o MMU3, o PrusaSlicer também faz multimaterial "manual": ele pausa a impressão para você trocar o filamento (troca por camada) ou usa a troca por objeto. Este capítulo cobre os dois.

## 10.2 Troca de filamento por camada

O jeito mais simples de ter duas cores sem MMU3: **troca por camada**. Na pré-visualização, clique com o botão direito na barra de camadas e escolha **Add color change** (ou **Change filament**) na altura que você quer. O programa insere uma pausa (M600) no G-code: a impressora para, você troca o rolo, e ela continua.

**Exemplo:** um letreiro com a base preta e as letras brancas: imprima a base em preto até a camada 10, troque para branco e imprima as letras. O resultado é um letreiro bicolor com uma só impressora e nenhum acessório.

![Troca de cor por camada na pré-visualização: o modelo em duas cores (laranja até 19,80 mm, azul acima) e a marca da troca na barra de camadas](imagens/cap-10-01.png)

> **Dica:** a troca por camada só funciona bem com camadas planas — a troca acontece numa altura exata, numa camada inteira. Para trocar de cor no meio de uma camada (um logo no lado da peça), é preciso o MMU3 ou a pintura por objeto.

## 10.3 O MMU3: como funciona

O MMU3 tem 5 entradas de filamento e um seletor que empurra o filamento certo para o extrusor a cada troca. Cada troca tem um custo: o filamento antigo precisa ser purgado (limpo) antes do novo entrar — e essa purga vai para a **torre de purga** (wipe tower), uma torre impressa ao lado da peça só para limpar o bico.

| Parâmetro | Valor padrão |
|---|---|
| Wipe tower | Marcado (com MMU3) |
| Wipe tower width | 60 mm |
| Purging volumes | Automático por par de cores |

**Exemplo:** uma peça com 2 cores e 100 trocas usa cerca de 30% do filamento na torre de purga. Com 5 cores e 500 trocas, a torre pode usar mais filamento que a peça. O multimaterial é poderoso — e caro. O Capítulo 10.5 mostra como cortar o desperdício.

## 10.4 Pintar por cor: a ferramenta de pintura multimaterial

A ferramenta **Paint-on** (o pincel na barra de gizmos) deixa você pintar as cores direto no modelo: escolha a cor no painel, pinte a região, e o programa gera as trocas sozinho. É o jeito de fazer peças multicolor sem modelar cada parte separada.

**Exemplo:** um boneco com o corpo azul, os olhos brancos e a boca vermelha: pinte cada parte com a sua cor e fatia. O programa calcula as trocas e a torre de purga — e a pré-visualização mostra a peça colorida, camada por camada, para você conferir antes de imprimir.

[ILUSTRAÇÃO: Ferramenta de pintura multimaterial — o modelo pintado com três cores (laranja, azul e verde) e a torre de purga ao lado, na pré-visualização. Captura pendente: exige impressora multimaterial (MMU) ativa; o PrusaSlicer 2.7.2 disponível neste ambiente não traz perfil MK4S MMU e a pintura multimaterial não pôde ser ativada.]

## 10.5 Cortar o desperdício da torre de purga

A torre de purga é o custo do multimaterial. Três formas de cortar:

1. **Menos trocas:** pinte regiões maiores com a mesma cor, em vez de trocar a cada camada. Uma peça com 20 trocas usa 5 vezes menos purga que uma com 100.
2. **Purgar para dentro (Purge into infill):** o filamento purgado vai para dentro do preenchimento da peça, em vez da torre. Funciona quando as cores são próximas (preto dentro de azul escuro não aparece).
3. **Torre menor:** reduza a largura da torre (Wipe tower width) de 60 para 40 mm quando as cores são parecidas — a purga necessária é menor.

**Exemplo:** um letreiro bicolor com troca por camada e 2 trocas não precisa de torre — a purga cabe no preenchimento. O mesmo letreiro com 50 trocas por camada precisa da torre completa. A diferença é de 10 g de filamento jogado fora.

## 10.6 Suporte solúvel: o outro uso do multimaterial

O segundo filamento não precisa ser cor — pode ser **material de suporte solúvel** (BVOH para PLA, ou HIPS para ABS). O suporte é impresso com o material solúvel e dissolvido em água depois — sem marcas de contato, sem lixa, sem risco de quebrar a peça.

**Exemplo:** uma peça com cavidades internas que precisam de suporte: com suporte normal, você nunca tira o suporte de dentro. Com BVOH, é só mergulhar a peça em água morna por algumas horas — o suporte dissolve e a cavidade sai limpa. É o uso mais valioso do multimaterial — mais que as cores.


## 10.7 Troca de cor manual com um só extrusor: o M600

Sem MMU3, a troca de cor é manual — e o comando que faz isso é o **M600** (troca de filamento). O PrusaSlicer insere o M600 quando você usa o Add color change (Capítulo 10.2). O que acontece na impressora:

1. O bico vai para o canto e retrai o filamento.
2. A impressora apita e mostra "Trocar filamento" no visor.
3. Você tira o rolo antigo, coloca o novo e confirma.
4. A impressora purga o filamento novo e continua de onde parou.

**Exemplo:** um letreiro com 3 cores precisa de 2 trocas manuais — 2 pausas de 1 minuto cada. É trabalhoso, mas funciona — e é o jeito mais barato de ter peças multicolor sem comprar o MMU3.

> **Atenção:** durante a pausa, não toque na mesa nem na peça — a impressora lembra a posição, mas qualquer movimento manual desloca a impressão. Troque o filamento com a impressora parada, sem encostar em nada.

## 10.8 A torre de purga em detalhe: o que ela faz

A torre de purga tem duas funções: **limpar** o bico (tirar o filamento antigo) e **estabilizar** a pressão (o fluxo do filamento novo). Ela é impressa ao lado da peça, camada por camada, junto com a peça — e cada troca adiciona uma camada na torre.

**Exemplo:** uma peça com 100 trocas tem uma torre com 100 camadas de purga — e a torre pode ficar maior que a peça. Para cortar: reduza as trocas (pinte regiões maiores com a mesma cor), purgue para dentro (Capítulo 10.5) ou use a troca por camada (Capítulo 10.2) em vez do multimaterial por objeto.

## 10.9 Multimaterial por objeto: cada objeto com a sua cor

O jeito mais simples de multimaterial com MMU3: **cada objeto com um filamento**. Coloque dois objetos na mesa, selecione o primeiro e escolha o filamento 1; selecione o segundo e escolha o filamento 2. O programa imprime os dois, trocando o filamento a cada camada — sem pintar nada.

**Exemplo:** um conjunto de peças (um botão vermelho e uma base preta) na mesma mesa: o botão com o filamento 1, a base com o filamento 2. Uma impressão, duas cores, nenhuma pintura. É o multimaterial mais simples que existe — e o que menos desperdiça purga.


## 10.10 MMU3 na prática: instalação e primeira impressão

O MMU3 é um acessório físico — e a instalação dele tem um passo a passo que vale conhecer antes de comprar:

1. **Instale o hardware** seguindo o manual da Prusa: o seletor de filamentos fica em cima da impressora, com 5 tubos PTFE ligando o seletor ao extrusor. A instalação leva 2–3 horas e pede atenção aos tubos (eles não podem ter curvas fechadas).
2. **Atualize o firmware** da impressora para a versão com suporte ao MMU3 — sem ela, a impressora não reconhece o seletor.
3. **No PrusaSlicer, marque a impressora com MMU3** no assistente de configuração (a variante "MK4S + MMU3") — os perfis mudam: aparece o seletor de 5 filamentos e a torre de purga.
4. **Carregue os 5 filamentos** no seletor e faça o primeiro teste: uma peça bicolor simples (o letreiro do Projeto 7, com MMU3 em vez de troca manual).
5. **Calibre os volumes de purga** (Capítulo 10.5): a primeira impressão multimaterial quase sempre mistura as cores — suba o volume de purga em 10 mm³ de cada vez até a cor nova sair limpa.

**Exemplo:** a primeira impressão com MMU3 de quem segue este passo a passo é um letreiro bicolor de 2 cores e 2 trocas — e sai limpo na primeira tentativa. Quem pula a calibração dos volumes de purga imprime o mesmo letreiro com as letras manchadas de preto — e culpa o MMU3, quando o culpado é o volume de purga.

> **Atenção:** o MMU3 pede filamentos secos e com a ponta cortada em ângulo (para entrar no seletor sem travar). Filamento úmido ou com a ponta reta trava no seletor — e a impressão para no meio. Corte a ponta de cada rolo em 45° antes de carregar.

## 10.11 Desperdício: a conta completa do multimaterial

O multimaterial desperdiça filamento em três lugares — e a conta completa assusta quem não fez:

| Onde vai o filamento | Quanto (peça 2 cores, 100 trocas) | Como cortar |
|---|---|---|
| A peça em si | 20 g | — |
| A torre de purga | 15 g | Menos trocas, purga para dentro, torre menor |
| A purga inicial e as trocas | 5 g | Filamento seco, ponta cortada, volumes calibrados |
| **Total** | **40 g** | A peça é metade do gasto |

**Exemplo:** um boneco bicolor de 20 g com 100 trocas usa 40 g de filamento no total — metade vai para o lixo. O mesmo boneco com 20 trocas (regiões maiores pintadas com a mesma cor) usa 25 g no total. A diferença não está na peça: está em quantas vezes o programa precisou trocar de cor. Pintar regiões grandes com a mesma cor é o ajuste que mais economiza no multimaterial — mais que qualquer volume de purga.

> **Dica:** antes de imprimir uma peça multimaterial, olhe a estimativa: ela mostra o filamento da peça e o da torre separados. Se a torre usar mais que a peça, repense a pintura — ou imprima as partes separadas (cada uma com a sua cor) e cole depois. Às vezes, duas impressões de uma cor só são mais baratas que uma multimaterial.

## 10.12 Troca de cor manual: o M600 na prática

O Capítulo 10.7 apresentou o M600. Aqui vai a prática — porque a troca manual tem detalhes que fazem a diferença entre uma peça bicolor e uma peça estragada:

**Antes da impressão:**

1. Marque as trocas na pré-visualização (Add color change, Capítulo 10.2) — uma por cor, na altura certa.
2. Deixe os dois rolos ao lado da impressora, com as pontas cortadas em 45° (para entrar no extrusor sem travar).
3. Confira a purga: o programa pergunta quanto purgar na pausa — 15–20 mm de filamento é o suficiente para limpar o bico entre cores próximas (preto → azul), e 30 mm entre cores distantes (preto → branco).

**Durante a pausa:**

1. A impressora apita e mostra "Trocar filamento" no visor. Não toque na mesa nem na peça — a impressora lembra a posição, mas qualquer movimento manual desloca a impressão.
2. Tire o rolo antigo, coloque o novo e confirme no visor.
3. A impressora purga o filamento novo (o tanto que você configurou) e continua de onde parou.

**Depois da troca:**

1. Confira as primeiras camadas com a cor nova: se saírem misturadas, a purga foi curta — purgue mais na próxima troca.
2. Se a peça deslocou durante a pausa, o problema foi o toque na mesa — na próxima, não encoste em nada durante a troca.

**Exemplo:** um letreiro com 3 cores (preto, branco e vermelho) precisa de 2 trocas manuais — 2 pausas de 1 minuto cada. O resultado é um letreiro tricolor com uma só impressora e nenhum acessório — e o custo é 2 minutos de atenção. Para peças com muitas trocas (10+), o MMU3 vale o investimento: a troca manual a cada 10 minutos cansa — e cada pausa é uma chance de deslocar a peça.

## 10.13 Multimaterial por objeto: o passo a passo

O Capítulo 10.9 apresentou o multimaterial por objeto. Aqui vai o passo a passo completo:

1. **Coloque os objetos na mesa:** dois objetos, cada um com a sua cor — um botão vermelho e uma base preta, por exemplo.
2. **Selecione o primeiro objeto** e escolha o filamento 1 no seletor de Filament do painel direito (o seletor muda por objeto quando há multimaterial).
3. **Selecione o segundo objeto** e escolha o filamento 2.
4. **Fatice e confira na pré-visualização:** o esquema de cor Tool mostra qual filamento imprime cada parte — e a torre de purga aparece ao lado da peça.
5. **Imprima:** o programa troca o filamento a cada camada, imprimindo os dois objetos juntos.

**Exemplo:** um conjunto de peças (um botão vermelho e uma base preta) na mesma mesa: o botão com o filamento 1, a base com o filamento 2. Uma impressão, duas cores, nenhuma pintura — e o desperdício de purga é mínimo, porque as trocas são poucas (uma por camada, não uma por região). É o multimaterial mais simples que existe — e o que menos desperdiça.

> **Dica:** o multimaterial por objeto é o jeito mais barato de ter peças multicolor sem pintar nada — mas só funciona quando cada objeto tem uma cor só. Para um objeto com duas cores (um boneco com o corpo azul e os olhos brancos), é preciso a pintura multimaterial (Capítulo 10.4) — não o multimaterial por objeto.

## 10.14 A torre de purga: o guia completo

O Capítulo 10.8 apresentou a torre. Aqui vai o guia completo — porque a torre é o custo do multimaterial, e entender ela é entender o multimaterial:

**O que a torre faz.** Duas coisas: **limpar** o bico (tirar o filamento antigo) e **estabilizar** a pressão (o fluxo do filamento novo). Ela é impressa ao lado da peça, camada por camada, junto com a peça — e cada troca adiciona uma camada na torre.

**Os ajustes:**

| Parâmetro | Valor padrão | Quando mudar |
|---|---|---|
| Wipe tower width | 60 mm | Desça para 40 mm quando as cores são parecidas |
| Purging volumes | Automático | Suba quando a cor nova sai misturada; desça quando as cores são próximas |
| Purge into infill | Desmarcado | Marque quando as cores são próximas — a purga vai para dentro da peça |
| Wipe tower brim | Desmarcado | Marque se a torre descola da mesa (a torre é alta e fina) |

**Quando a torre não vale a pena.** Se a torre usar mais filamento que a peça, repense: pinte regiões maiores com a mesma cor (menos trocas), purgue para dentro, ou imprima as partes separadas (cada uma com a sua cor) e cole depois. Às vezes, duas impressões de uma cor só são mais baratas que uma multimaterial.

**Exemplo:** um boneco bicolor de 20 g com 100 trocas usa 15 g na torre — quase tanto quanto a peça. O mesmo boneco com 20 trocas (regiões maiores pintadas com a mesma cor) usa 5 g na torre. A diferença não está na peça: está em quantas vezes o programa precisou trocar de cor. Pintar regiões grandes com a mesma cor é o ajuste que mais economiza no multimaterial.

# Capítulo 11 — 20 problemas comuns, com causa e solução

Cada problema abaixo segue o mesmo formato: **sintoma**, **causa provável** e **solução**. Comece sempre pela solução mais simples e barata — na maioria dos casos, o problema está no filamento, na primeira camada ou em um parâmetro que você acabou de mudar.

## 11.0 Como diagnosticar: o método em três perguntas

Antes de abrir a lista de problemas, faça três perguntas. Elas resolvem metade dos casos sem precisar ler nenhuma ficha:

**1. O problema apareceu de repente ou sempre existiu?** Se apareceu de repente, algo mudou: o filamento (rolo novo, rolo úmido), a temperatura ambiente, o bico (gasto ou entupido) ou um parâmetro que você mexeu. Volte o que mudou. Se sempre existiu, é configuração — e a ficha certa está abaixo.

**2. O problema está em toda a peça ou só em um lugar?** Em toda a peça, o culpado é um ajuste global (temperatura, fluxo, velocidade). Só em um lugar (um canto, uma altura, uma face), o culpado é local (suporte, costura, orientação, resfriamento).

**3. O problema se repete com outro filamento e outro modelo?** Se sim, o problema está na impressora (bico, mesa, mecânica). Se não, está no filamento ou no modelo — e a solução é calibrar o filamento (Capítulo 8) ou reparar o modelo.

**Exemplo:** a peça saiu com fios. Pergunta 1: apareceu de repente? Sim — troquei o rolo ontem. Pergunta 2: em toda a peça? Sim. Pergunta 3: com outro filamento? Não testei. Diagnóstico: o rolo novo está úmido ou precisa de mais retração. Ação: secar o filamento e, se persistir, subir a retração (ficha 11.2). Tempo total de diagnóstico: dois minutos — contra horas tentando ajustar parâmetros no escuro.

![Pré-visualização com as retrações ligadas: os pontos brancos mostram onde o bico retraiu em cada camada](imagens/cap-11-01.png)

> **Dica:** guarde uma peça boa de referência — o cubo de calibração do Projeto 1, por exemplo. Quando um problema aparecer, imprima o cubo: se o cubo sair bom, o problema está no modelo novo; se o cubo sair ruim, o problema está na impressora ou no filamento. É o teste mais rápido que existe.

## 11.1 A peça não gruda na mesa

**Sintoma:** a primeira camada solta, enrola no bico ou a peça descola no meio da impressão.

**Causa provável:** mesa suja ou com gordura, primeira camada rápida demais, temperatura da mesa baixa, ou Z-offset alto (bico longe demais da mesa).

**Solução:** lave a mesa com água e detergente neutro (nada de álcool isopropílico em placa PEI — ele deixa resíduo), seque bem e tente de novo. Reduza a First layer speed para 20 mm/s. Confira se a placa selecionada é a que está na impressora — a temperatura da mesa muda com a placa. Se nada resolver, um brim de 5 mm (Capítulo 9.5) segura quase tudo.

## 11.2 Fios finos entre as partes (stringing)

**Sintoma:** teias finas de plástico ligando uma parte à outra, como teia de aranha.

**Causa provável:** retração curta demais, temperatura alta demais ou filamento úmido.

**Solução:** suba a retração de 0,8 para 1,2 mm (Capítulo 8.5) e o wipe para 3 mm. Se não resolver, baixe o bico 5 °C. Se ainda persistir, seque o filamento: PLA úmido faz fios que nenhum ajuste tira. O teste de retração (Capítulo 8.7) acha o valor mínimo sem fios.

## 11.3 Cantos inchados e falhas no início da linha

**Sintoma:** os cantos da peça têm uma bolha de plástico, ou falta plástico logo depois do canto.

**Causa provável:** pressão no bico desajustada — o fluxo não acompanha a aceleração (o equivalente ao pressure advance dos outros fatiadores; no PrusaSlicer, o ajuste é o **Pressure equalizer**, no modo Expert).

**Solução:** no modo Expert, ative o Pressure equalizer e ajuste o valor (comece em 0,02). Cantos inchados pedem um valor maior; cantos com falha pedem um valor menor. Se o problema for leve, baixar a aceleração dos perímetros para 2000 mm/s² já resolve.

## 11.4 Topo com furinhos ou com o preenchimento aparecendo

**Sintoma:** o topo da peça mostra buracos ou o desenho do preenchimento por baixo.

**Causa provável:** poucas camadas sólidas de topo, ou fluxo baixo no topo.

**Solução:** aumente as Top solid layers de 5 para 6 ou 7 (Capítulo 4.4). Se o problema for fluxo, suba o Extrusion multiplier de 1,0 para 1,03. Confira também o fluxo do filamento com o teste do cubo (Capítulo 8.7).

## 11.5 Peça empenada (warping)

**Sintoma:** os cantos da peça levantam da mesa durante a impressão, e a base fica torta.

**Causa provável:** contração do plástico ao esfriar — comum em ABS, ASA e PETG, raro em PLA.

**Solução:** use brim de 8 mm ou raft de 3 camadas (Capítulo 9.5). Para ABS/ASA, feche a impressora (ou a câmara) e desligue o ventilador de peça. Se a peça for grande e plana, imprima com a mesa 5 °C mais quente.

## 11.6 Camadas deslocadas (layer shift)

**Sintoma:** a peça sai "cortada" — uma parte deslocada para o lado a partir de certa altura.

**Causa provável:** o bico bateu na peça (empenamento, suporte solto, ou peça que soltou da mesa), ou a correia/mecânica falhou.

**Solução:** confira se a peça está bem grudada (11.1) e se não há suporte solto no caminho do bico. Reduza a Travel speed para 200 mm/s e a aceleração (Capítulo 7.4). Se o deslocamento se repete na mesma altura, verifique as correias e as polias da impressora.

## 11.7 Sub-extrusão: falhas e paredes fracas

**Sintoma:** a peça tem falhas, linhas separadas e parece frágil; o topo tem buracos.

**Causa provável:** fluxo baixo, temperatura baixa, bico parcialmente entupido ou filamento com diâmetro irregular.

**Solução:** suba o Extrusion multiplier para 1,03 e a temperatura do bico em 5 °C. Se não resolver, faça uma limpeza do bico (cold pull): esquente a 220 °C, empurre filamento, esfrie a 90 °C e puxe — o filamento sai com a sujeira grudada. Confira também o diâmetro do filamento no perfil (1,75 mm) e o Max volumetric speed (Capítulo 7.6).

## 11.8 Sobre-extrusão: bolhas e dimensões erradas

**Sintoma:** a peça tem bolhas, excesso de plástico nas bordas e mede mais que o modelo.

**Causa provável:** fluxo alto demais ou temperatura alta demais.

**Solução:** desça o Extrusion multiplier para 0,97 e meça o cubo de calibração. Se as dimensões continuarem erradas, confira o X-Y contour compensation (Capítulo 4.6): um valor negativo de −0,05 mm encolhe a peça sem mexer no fluxo.

## 11.9 Balanços caindo (overhangs)

**Sintoma:** as partes inclinadas da peça saem com fios, caídas ou com a superfície áspera.

**Causa provável:** balanço acima de 45° sem suporte, ventilador fraco ou temperatura alta.

**Solução:** ligue o suporte (Capítulo 6) ou reoriente a peça para reduzir o balanço (Capítulo 5.6). Se o balanço é pequeno (até 60°), suba o ventilador para 100% e baixe o bico 5 °C — o PLA esfria rápido e se sustenta. Para balanços longos, só o suporte resolve.

## 11.10 Pontes caindo (bridging)

**Sintoma:** o trecho de filamento entre dois apoios afunda no meio, com fios pendurados.

**Causa provável:** ponte longa demais, velocidade de ponte alta ou ventilador fraco.

**Solução:** baixe a Bridge speed para 30 mm/s e suba o ventilador de pontes para 100% (Capítulo 8.6). Pontes de até 10 mm saem bem; acima de 20 mm, quase sempre precisam de suporte — ou de reorientar a peça para a ponte ficar mais curta.

## 11.11 Pé de elefante na base

**Sintoma:** a base da peça é mais larga que o resto — um "pé" alargado nas primeiras camadas.

**Causa provável:** a primeira camada é esmagada contra a mesa (Z-offset baixo ou primeira camada grossa demais).

**Solução:** suba o Elephant foot compensation de 0,15 para 0,25 mm (Capítulo 4.6). Se o pé continuar, a primeira camada está grossa demais — desça a First layer height para 0,15 mm. Não suba o Z-offset sem necessidade: ele afeta a aderência da peça inteira.

## 11.12 Costura visível no meio da peça

**Sintoma:** uma linha vertical de pontinhos numa face visível da peça.

**Causa provável:** a costura (seam) ficou numa face visível.

**Solução:** troque a Seam position para Rear (Capítulo 4.5) ou pinte a costura para um canto com o Paint-on seam (Capítulo 9.2). Em peças cilíndricas, o Scarf seam (modo Expert) quase elimina a marca.

## 11.13 Peça frágil: quebra entre as camadas

**Sintoma:** a peça quebra com pouca força, sempre entre duas camadas (delaminação).

**Causa provável:** temperatura baixa, velocidade alta demais para o fluxo, ou filamento úmido.

**Solução:** suba o bico 10 °C e baixe a velocidade dos perímetros para 100 mm/s. Se a peça for de ABS/ASA, feche a câmara — o vento frio entre as camadas é o maior causador de delaminação. Confira também a orientação (Capítulo 5.6): a força não pode puxar entre as camadas.

## 11.14 Ondulações na parede (ringing/ghosting)

**Sintoma:** ondinhas na parede que repetem o desenho da peça, como um eco.

**Causa provável:** vibração da máquina em aceleração alta, ou Input Shaper desligado.

**Solução:** confira se o perfil de impressão usa o Input Shaper (os perfis IS da MK4S). Se as ondulações continuarem, baixe a aceleração dos perímetros para 2000 mm/s² e a velocidade do perímetro externo para 100 mm/s. Ondulações que só aparecem num eixo indicam correia frouxa nesse eixo.

## 11.15 Suporte que não sai (ou que sai com a peça)

**Sintoma:** o suporte gruda na peça e não sai, ou sai levando pedaços da peça.

**Causa provável:** folga de contato (Contact Z distance) pequena demais, ou suporte com padrão muito denso.

**Solução:** suba o Contact Z distance de 0,2 para 0,3 mm (Capítulo 6.4) e o Pattern spacing de 2,5 para 3 mm. Para a próxima peça, use o suporte Organic — ele toca a peça em menos pontos e sai mais fácil. Se o suporte for de material solúvel (BVOH), dissolva em água em vez de puxar (Capítulo 10.6).

## 11.16 Suporte que não sustenta

**Sintoma:** a parte apoiada pelo suporte sai caída, como se o suporte não existisse.

**Causa provável:** folga de contato grande demais, ou suporte com pouca densidade.

**Solução:** desça o Contact Z distance para 0,1 mm e o Pattern spacing para 2 mm. Se a parte é uma base plana grande, troque o suporte Organic pelo Normal — o orgânico não sustenta bases planas.

## 11.17 Furos menores que o modelo

**Sintoma:** um furo de 3 mm para um parafuso M3 sai com 2,7 mm e o parafuso não entra.

**Causa provável:** o plástico contrai e o bico arredonda as bordas do furo.

**Solução:** coloque 0,1–0,2 mm no X-Y hole compensation (Capítulo 4.6) e imprima de novo. Se o furo é crítico (rolamento, parafuso), imprima um teste com 3 valores (0,1 / 0,15 / 0,2 mm) e use o que deixar o furo exato.

## 11.18 Peça com bolhas e estalos (filamento úmido)

**Sintoma:** o bico estala e solta fumaça, a peça tem bolhas e a superfície fica áspera.

**Causa provável:** filamento úmido — absorveu água do ar.

**Solução:** seque o rolo (estufa a 45–50 °C por 4–6 horas para PLA, 60–65 °C para PETG, ou um secador de filamento) e imprima de novo. Nenhum parâmetro do fatiador corrige filamento úmido. Depois de seco, guarde o rolo fechado com sílica (Capítulo 3.14).

## 11.19 Primeira camada irregular: falhas e linhas separadas

**Sintoma:** a primeira camada tem falhas, linhas separadas ou partes sem filamento.

**Causa provável:** mesa desnivelada, Z-offset alto, ou primeira camada rápida demais.

**Solução:** rode o nivelamento da mesa na impressora (a MK4S tem nivelamento automático com Loadcell — rode o Mesh Bed Leveling). Reduza a First layer speed para 20 mm/s e suba a First layer height para 0,25 mm. Se as falhas forem sempre no mesmo lugar da mesa, o problema é a mesa — não o fatiador.

![Controle de camada na primeira camada: as linhas da base vistas de cima, juntas e sem falhas](imagens/cap-11-02.png)

## 11.20 O fatiador não mostra um parâmetro (ou o perfil sumiu)

**Sintoma:** um parâmetro citado no guia não aparece na tela, ou um perfil que existia sumiu do seletor.

**Causa provável:** o modo está em Simple (Capítulo 1.6), ou o perfil pertence a outra impressora.

**Solução:** mude o modo para Advanced (Configuration → Preferences → Mode). Se o perfil sumiu, confira o seletor de Printer: os perfis de impressão e filamento são filtrados pela impressora selecionada — troque de impressora e eles voltam. Se o perfil foi apagado sem querer, reimporte o pacote de configuração do backup (Capítulo 3.10).


## 11.21 A peça gruda na mesa e não sai

**Sintoma:** depois de impressa, a peça não descola da placa — nem puxando, nem com a espátula.

**Causa provável:** mesa quente demais para o material, ou PETG impresso direto na placa PEI sem separação (Capítulo 8.15).

**Solução:** espere a mesa esfriar até 30 °C — a peça descola sozinha quando a placa esfria. Se continuar grudada, flexione a placa de aço (ela é magnética e flexível) para soltar as bordas. Nunca force com uma faca: a placa risca e a peça quebra. Para PETG, use cola bastão como separação na próxima impressão — e nunca imprima PETG direto na PEI lisa.

## 11.22 Z-wobble: as linhas horizontais que se repetem

**Sintoma:** linhas horizontais regulares em toda a peça, sempre no mesmo espaçamento — como uma escada suave na parede.

**Causa provável:** o fuso do eixo Z está torto ou sujo, ou a porca do Z está gasta. É um problema mecânico, não do fatiador.

**Solução:** limpe e lubrifique o fuso do Z (graxa de lítio) e confira se ele gira reto. Se as linhas continuarem com o mesmo espaçamento, o fuso está torto — e precisa ser trocado. Nenhum parâmetro do PrusaSlicer corrige Z-wobble: a altura de camada só disfarça (camadas mais grossas escondem as linhas, sem resolver a causa).

## 11.23 Camadas com linhas visíveis demais

**Sintoma:** as linhas de camada são muito visíveis, mesmo com altura de camada baixa — a peça parece "impressa" de longe.

**Causa provável:** temperatura alta demais (o plástico escorre e as linhas se fundem mal), ou fluxo alto demais (sobre-extrusão, ficha 11.8).

**Solução:** baixe o bico 5 °C e confira o fluxo com o teste do cubo (Capítulo 8.7). Se as linhas continuarem, o culpado é a altura de camada: desça para 0,12 mm nas partes visíveis (ou use a altura variável, Capítulo 4.11). Para peças decorativas, o ironing (Capítulo 9.3) e a lixa (Capítulo 9.10) fazem mais que qualquer parâmetro.

## 11.24 A peça tem cheiro forte durante a impressão

**Sintoma:** cheiro forte de plástico queimado durante a impressão — e, às vezes, fumaça.

**Causa provável:** temperatura alta demais para o material, ou filamento com aditivos (ABS, ASA e nylon cheiram mais que PLA e PETG).

**Solução:** baixe o bico 5–10 °C e ventile o ambiente — nunca imprima ABS ou ASA num quarto fechado sem ventilação. Se o cheiro persistir com PLA a 225 °C, o filamento pode estar contaminado (ou ser de uma marca ruim) — troque o rolo. O cheiro forte com fumaça é sinal de temperatura alta demais: pare a impressão e baixe a temperatura antes de continuar.

## 11.25 O fatiador trava ou demora para fatiar

**Sintoma:** o PrusaSlicer demora minutos para fatiar, ou trava no meio do fatiamento.

**Causa provável:** modelo com muitos triângulos (acima de 1 milhão), ou altura de camada muito baixa com perímetros demais.

**Solução:** confira o número de triângulos na barra de status (Capítulo 2.13) e simplifique o modelo (botão direito → Simplify) antes de fatiar. Se o modelo é detalhado demais para simplificar, suba a altura de camada para 0,2 mm e desça os perímetros para 2 — o fatiamento acelera. Em computadores fracos, feche outros programas antes de fatiar: o fatiamento usa todos os núcleos do processador.

## 11.26 A impressão para no meio

**Sintoma:** a impressora para no meio da impressão, sem erro no visor — ou com o bico parado no ar.

**Causa provável:** o filamento acabou, o filamento travou no tubo, ou o cartão com o G-code falhou (cartão corrompido ou solto).

**Solução:** confira o filamento (acabou? travou? enrolado no rolo?) e o cartão (tire e coloque de novo). Se o filamento acabou, a MK4S pausa sozinha (o sensor de filamento detecta) — coloque o rolo novo e continue. Se o cartão falhou, o G-code se perdeu — e a impressão não volta. Para impressões longas, use o PrusaLink ou o Prusa Connect (o G-code vai pela rede, não pelo cartão).

## 11.27 O bico entope

**Sintoma:** o filamento para de sair no meio da impressão — ou sai fino e falhado.

**Causa provável:** filamento com fibra sem bico de aço (Capítulo 8.16), filamento úmido carbonizado no bico, ou temperatura baixa demais para o material.

**Solução:** faça um cold pull (ficha 11.7): esquente a 220 °C, empurre filamento, esfrie a 90 °C e puxe — o filamento sai com a sujeira grudada. Se o entupimento persistir, troque o bico: um bico entupido de verdade não se limpa — e um bico novo custa menos que uma impressão perdida. Nunca deixe o filamento parado no bico quente: ele carboniza e entope.

## 11.28 A mesa não aquece

**Sintoma:** a mesa fica fria, ou aquece muito devagar — e a impressão não começa.

**Causa provável:** o cabo da mesa solto, o termistor da mesa com problema, ou a fonte de alimentação fraca.

**Solução:** confira o cabo da mesa (ele se move com a mesa e pode soltar com o tempo) e o conector na placa. Se a mesa aquecer devagar, confira a fonte: a MK4S precisa de 24 V e a fonte original — fontes genéricas aquecem a mesa devagar e o bico nem tanto. É um problema de hardware, não do fatiador: nenhum parâmetro do PrusaSlicer aquece a mesa — ele só pede a temperatura ao firmware.

## 11.29 O filamento quebra no extrusor

**Sintoma:** o filamento quebra dentro do extrusor — e a impressão para, com o bico no ar e sem plástico saindo.

**Causa provável:** filamento velho ou úmido (o PLA velho fica quebradiço), ou retração longa demais (o filamento vai e volta até quebrar).

**Solução:** tire o pedaço quebrado (abra o extrusor e puxe com cuidado), seque o rolo se ele estiver úmido e desça a retração para 0,6 mm. Filamento que quebra com a mão está velho demais para imprimir: guarde os rolos fechados com sílica (Capítulo 3.14) e não deixe o rolo aberto por meses.

## 11.30 A impressão desloca no meio

**Sintoma:** a peça sai "cortada" — uma parte deslocada para o lado a partir de certa altura (o mesmo sintoma da ficha 11.6, mas com outra causa).

**Causa provável:** o bico bateu numa parte da peça que empenou e levantou — ou o filamento enrolou no rolo e puxou a mesa.

**Solução:** confira se o rolo gira livre (o filamento enrolado puxa a mesa e desloca as camadas) e se nenhuma parte da peça empenou e levantou no caminho do bico. Reduza a Travel speed para 200 mm/s e a aceleração (Capítulo 7.4). Se o deslocamento se repete sempre na mesma altura, o problema é mecânico: confira as correias e as polias do eixo que deslocou.

## 11.31 A peça sai com cheiro de plástico queimado

**Sintoma:** cheiro forte de plástico queimado durante a impressão — diferente do cheiro normal do filamento (ficha 11.24, "cheiro forte").

**Causa provável:** temperatura do bico alta demais para o material, ou filamento parado no bico quente por muito tempo.

**Solução:** desça a temperatura do bico em 5 °C e confira se o filamento está fluindo (se ele parou, o bico esquenta o mesmo pedaço até queimar). Se o cheiro persistir, faça um cold pull (ficha 11.7) e troque o bico se ele estiver carbonizado por dentro. Nunca deixe a impressora parada com o bico quente e o filamento dentro: o filamento carboniza, entope o bico e o cheiro fica no ambiente.

## 11.32 O G-code não imprime

**Sintoma:** o arquivo .gcode não aparece na impressora, ou aparece mas não imprime — a impressora ignora o arquivo.

**Causa provável:** o G-code foi exportado para a impressora errada (o perfil de impressora selecionado não era o da sua máquina), ou o cartão está corrompido.

**Solução:** confira o seletor de Printer no Plater (Capítulo 2.3) antes de exportar — o G-code da MK4S não imprime na MINI+, e vice-versa. Se o perfil estiver certo, formate o cartão (FAT32) e exporte de novo. Para impressões longas, prefira o PrusaLink ou o Prusa Connect: o G-code vai pela rede, sem cartão.

# Capítulo 12 — Economia de filamento: onde cortar sem enfraquecer a peça

## 12.1 O filamento é o custo — e o tempo também

Cada peça tem dois custos: o filamento (em gramas e em reais) e o tempo (em horas de impressora). A pré-visualização mostra os dois — e este capítulo mostra onde cortar cada um sem enfraquecer a peça.

**Exemplo:** o projeto de demonstração usa cerca de 15 g de PLA e leva cerca de 35 minutos. Com os ajustes deste capítulo, ele usa cerca de 11 g e leva cerca de 25 minutos — a mesma peça, 25% mais barata e mais rápida.

## 12.2 Preenchimento: o maior gasto

O preenchimento é o maior consumidor de filamento depois das paredes. A tabela mostra o que cada densidade custa no cubo de demonstração (30 mm):

| Densidade | Filamento | Tempo |
|---|---|---|
| 0% (oco) | 7 g | 18 min |
| 15% | 9 g | 22 min |
| 30% | 12 g | 28 min |
| 50% | 16 g | 36 min |
| 100% | 25 g | 55 min |

A peça com 15% já aguenta a maior parte dos usos (Capítulo 5.2). Subir para 30% custa 30% mais filamento por um ganho pequeno de resistência. A regra: **só suba o preenchimento quando a peça precisa — e suba os perímetros antes**.

**Exemplo:** uma caixa decorativa com 15% de infill usa 9 g. A mesma caixa com 50% usa 16 g — e ninguém nota a diferença na prateleira. Para peças decorativas, 5–10% basta; para peças funcionais, 15–20% é o ponto certo.

## 12.3 Padrão Lightning: só onde o topo precisa

O padrão **Lightning** (Capítulo 5.4) só coloca material onde o topo precisa de apoio — o resto fica oco. Numa peça decorativa, ele usa metade do filamento do Grid — e o topo sai igual.

**Exemplo:** um busto decorativo com Grid a 15% usa 40 g. Com Lightning a 15%, usa 22 g — e por fora é idêntico. A diferença só aparece se você cortar a peça ao meio. Para peças que ninguém vai abrir, o Lightning é dinheiro no bolso.

## 12.4 Altura de camada: o maior ganho de tempo

Subir a altura de camada de 0,2 para 0,28 mm corta o tempo em ~30% — e o filamento em ~10% (menos perímetros sobrepostos). A peça fica com degraus mais visíveis nas curvas, mas a resistência quase não muda.

| Altura | Tempo (cubo 30 mm) | Qualidade |
|---|---|---|
| 0,12 mm | 55 min | Muito boa |
| 0,20 mm | 35 min | Boa |
| 0,28 mm | 25 min | Aceitável |
| 0,30 mm | 23 min | Rascunho |

**Exemplo:** um protótipo que vai ser testado e jogado fora não precisa de 0,12 mm. Imprima a 0,28 mm, teste, ajuste o modelo e imprima a versão final a 0,2 mm. Você economiza horas no ciclo de projeto.

## 12.5 Suportes: o filamento que vai para o lixo

Todo suporte é filamento jogado fora. Três formas de cortar:

1. **Reoriente a peça** (Capítulo 5.6): uma peça deitada pode eliminar os suportes.
2. **Use o suporte orgânico** (Capítulo 6.3): ele usa menos material que o normal.
3. **Pinte os suportes** (Capítulo 6.5): suporte só onde precisa, nunca onde não precisa.

**Exemplo:** a esfera de demonstração com suporte normal usa 4 g de suporte. Com suporte orgânico, usa 2 g. Sem suporte, usa 0 g — e a base sai só um pouco mais áspera. Para uma esfera decorativa, a terceira opção é a certa.

## 12.6 Modo vaso: a maior economia do guia

O modo espiral (Capítulo 9.7) é a maior economia de filamento que existe: um vaso de 60 × 100 mm usa ~25 g em modo espiral contra ~90 g no modo normal. É uma economia de 70% — e a peça fica mais bonita.

**Exemplo:** uma luminária com a parede em modo espiral e filamento translúcido usa 25 g e leva 1 hora. A mesma luminária no modo normal usa 90 g e leva 3 horas. Para peças ocas e decorativas, o modo espiral não é uma opção — é a resposta.

## 12.7 Quanto custa cada peça: a conta

A pré-visualização mostra o custo quando o preço do rolo está no perfil do filamento (Capítulo 3.4). A conta é simples:

**Custo = (gramas usadas ÷ 1000) × preço do rolo**

| Peça | Filamento | Custo (PLA a R$ 120/kg) |
|---|---|---|
| Cubo 30 mm | 9 g | R$ 1,08 |
| Projeto de demonstração | 15 g | R$ 1,80 |
| Vaso em modo espiral | 25 g | R$ 3,00 |
| Suporte de celular | 35 g | R$ 4,20 |
| Caixa 100 × 70 × 40 mm | 60 g | R$ 7,20 |

**Exemplo:** um rolo de 1 kg a R$ 120 imprime cerca de 110 cubos de demonstração — ou 40 vasos em modo espiral. Quando alguém disser que impressão 3D é cara, mostre esta tabela: o filamento é o menor custo da peça. O custo real é o tempo — e é ele que os ajustes deste capítulo economizam.

![Painel de informações da pré-visualização: tempo, filamento em gramas e custo estimado da peça](imagens/cap-12-01.png)


## 12.8 Imprimir em lote: o tempo por peça cai

Imprimir 10 peças iguais de uma vez leva menos tempo por peça que imprimir uma de cada vez — porque o aquecimento, a purga inicial e o deslocamento são divididos. Mas há um limite: peças demais na mesa aumentam os deslocamentos (Capítulo 7.5) e o risco (se uma falha, todas falham).

| Lote | Tempo total | Tempo por peça |
|---|---|---|
| 1 peça | 22 min | 22 min |
| 4 peças | 70 min | 17,5 min |
| 10 peças | 160 min | 16 min |

**Exemplo:** 10 suportes de celular para vender: imprima em lotes de 4, no modo sequencial (Capítulo 9.6). Se uma falhar, as outras 3 do lote já estão prontas — e o tempo por peça fica perto do mínimo.

## 12.9 Orientação para economizar tempo (e suporte)

A orientação da peça muda o tempo mais que qualquer parâmetro: uma peça deitada pode levar metade do tempo da mesma peça em pé — porque tem menos camadas e menos suporte.

**Exemplo:** um suporte de 100 mm de altura impresso em pé: 500 camadas a 0,2 mm, 2 horas, com suporte. O mesmo suporte deitado: 200 camadas, 1 hora, sem suporte. A peça é a mesma — a orientação é que muda tudo. Antes de fatiar, gire a peça em todas as orientações e compare o tempo na estimativa. O menor tempo quase sempre é o certo.

## 12.10 O custo real: tempo de impressora

O filamento é barato (Capítulo 12.7). O custo real é o **tempo de impressora**: cada hora de impressão é uma hora que a impressora não faz outra peça — e uma hora de desgaste (bico, mesa, correias). Para quem vende peças, a conta é:

**Preço da peça = filamento + (horas × valor da hora) + acabamento**

**Exemplo:** uma peça com 20 g de filamento (R$ 2,40) e 2 horas de impressão, com a hora a R$ 10: o preço justo é R$ 2,40 + R$ 20 + acabamento. O filamento é 10% do preço — o tempo é 90%. É por isso que os ajustes de tempo deste capítulo valem mais que os de filamento.


## 12.11 Vender peças: a precificação passo a passo

O Capítulo 12.10 deu a fórmula. Aqui vai o passo a passo para precificar de verdade:

1. **Some o filamento:** (gramas ÷ 1000) × preço do rolo. Uma peça de 60 g com PLA a R$ 120/kg custa R$ 7,20.
2. **Some o tempo:** horas de impressão × valor da hora. O valor da hora cobre desgaste e eletricidade: R$ 5–15/hora é o intervalo usual para impressoras domésticas. Uma peça de 2 horas a R$ 10/hora custa R$ 20.
3. **Some o acabamento:** lixa, primer, tinta e o tempo manual. Uma peça pintada leva 1 hora de acabamento — some o valor da sua hora de trabalho.
4. **Some a margem:** 20–30% sobre o total, para cobrir falhas e reimpressões (uma em cada dez peças falha — e o cliente não paga a falha).
5. **Compare com o mercado:** uma peça impressa compete com a peça comprada pronta. Se o preço final ficar acima do produto industrializado, a peça só vende se for personalizada — e aí o valor é a personalização, não o plástico.

**Exemplo:** o suporte de celular do Projeto 4: R$ 4,20 de filamento + R$ 20 de tempo (2 horas) + R$ 5 de acabamento = R$ 29,20. Com 25% de margem: R$ 36,50. O suporte comprado pronto custa R$ 30–50 — o preço está na faixa. Se o cliente pedir 10 unidades, o tempo por peça cai (Capítulo 12.8) e o preço pode cair para R$ 28 — sem perder margem.

> **Atenção:** o erro mais comum de quem começa a vender é precificar só o filamento — e descobrir depois que o tempo não foi pago. O filamento é 10–20% do preço; o tempo é 70–80%. Quem cobra só o filamento trabalha de graça.

## 12.12 O custo da eletricidade: quanto a impressora gasta

A impressora gasta eletricidade — e a conta é menor que a maioria imagina:

| Impressora | Consumo médio | Custo por hora (R$ 0,90/kWh) |
|---|---|---|
| MK4S (PLA, mesa 60 °C) | ~120 W | ~R$ 0,11 |
| MK4S (ABS, mesa 100 °C) | ~180 W | ~R$ 0,16 |
| MINI+ (PLA) | ~80 W | ~R$ 0,07 |

**Exemplo:** uma peça de 2 horas na MK4S custa ~R$ 0,22 de eletricidade — menos que o filamento de uma peça pequena. A eletricidade só pesa em impressões longas (10+ horas) ou com a mesa muito quente (ABS a 100 °C). Para precificar, some R$ 0,10–0,15 por hora — é o custo real, e é pequeno perto do tempo de impressora (Capítulo 12.10).

## 12.13 Imprimir em lote: o planejamento

O Capítulo 12.8 mostrou que o lote reduz o tempo por peça. Aqui vai o planejamento — porque o lote tem um tamanho certo:

| Lote | Tempo por peça | Risco |
|---|---|---|
| 1 peça | 22 min | Baixo — se falhar, perde 1 |
| 4 peças | 17,5 min | Médio — se falhar, perde 4 |
| 10 peças | 16 min | Alto — se falhar, perde 10 |
| 4 peças, modo sequencial | 18 min | Baixo — se falhar, as prontas já estão prontas |

**O tamanho certo:** 4 peças por lote, no modo sequencial (Capítulo 9.6). O tempo por peça fica perto do mínimo (17,5–18 min contra 16 min no lote de 10) — e o risco é baixo: se uma falhar, as outras 3 já estão prontas. O lote de 10 só vale quando a peça é simples e o perfil é testado — e quando o tempo importa mais que o risco.

**Exemplo:** 10 suportes de celular para vender: 3 lotes de 4 + 4 + 2, no modo sequencial. Se um lote falhar, os outros continuam — e o tempo total é quase o mesmo do lote de 10. O planejamento do lote é gestão de risco: o tempo economizado no lote grande não vale a perda de 10 peças numa falha.

## 12.14 O custo do tempo: a hora da impressora

O Capítulo 12.10 deu a fórmula do preço. Aqui vai o valor da hora — porque ele é o número que mais varia:

| Quem imprime | Valor da hora | Por quê |
|---|---|---|
| Hobby (para você mesmo) | R$ 0–5 | O tempo é seu — e a impressora já está paga |
| Venda casual (amigos, grupo) | R$ 5–10 | Cobre desgaste e eletricidade, sem lucro |
| Venda profissional (loja, encomenda) | R$ 10–20 | Cobre desgaste, eletricidade, falhas e o seu tempo |
| Peças técnicas (tolerância, material caro) | R$ 20–40 | Cobre o risco e a especialização |

**Exemplo:** uma peça de 2 horas com 20 g de filamento (R$ 2,40) e a hora a R$ 10: o preço justo é R$ 2,40 + R$ 20 + acabamento. Com a hora a R$ 5 (venda casual): R$ 2,40 + R$ 10 = R$ 12,40. A diferença não está na peça: está em quem imprime e para quem. O valor da hora é uma decisão de negócio, não de fatiador — e é ele que define se vender peças vale a pena.

> **Atenção:** quem vende sem contar a hora trabalha de graça — e descobre tarde. Some a hora sempre, mesmo que seja R$ 5: é ela que paga o próximo bico, a próxima correia e o próximo rolo.

## 12.15 O que fazer com as peças que deram errado

Nem toda peça vira produto — e as que deram errado não precisam ir para o lixo:

| Destino | Para quê |
|---|---|
| **Teste de tolerância** | Peças erradas são o melhor material de teste: meça, anote e aprenda |
| **Protótipo de encaixe** | Uma peça com a medida errada ainda testa o encaixe — antes de imprimir a certa |
| **Material de reciclagem** | PLA pode ser triturado e reextrudado (há serviços de reciclagem de filamento) |
| **Peça de decoração** | Uma peça torta pode virar decoração — o erro vira textura |
| **Lixo reciclável** | O PLA é biodegradável em compostagem industrial — e reciclável como plástico #7 |

**Exemplo:** um vaso que saiu torto por causa da orientação errada vira um teste de tolerância — e o próximo vaso sai certo. O erro não é desperdício quando ele ensina alguma coisa: é o custo da aprendizagem. E o custo é pequeno: uma peça de 20 g custa R$ 2,40 de filamento (Capítulo 12.10) — menos que um café. O erro caro é o que se repete sem aprender: a mesma peça errada duas vezes custa o dobro — e ensina a mesma lição.

## 12.16 O acabamento pós-impressão: lixa, cola e tinta

A peça sai da impressora — e o acabamento começa. Três etapas, em ordem:

**Lixar.** A lixa remove as marcas de suporte, a costura e as linhas de camada visíveis. A ordem é 120 → 220 → 400: a 120 tira o grosso, a 220 alisa e a 400 deixa pronto para pintar. Lixe sempre com água (lixa d'água): o pó do plástico não voa, a lixa dura mais e o acabamento fica melhor. Para PLA, a lixa d'água é o único jeito de lixar sem derreter o plástico pelo atrito.

**Colar.** As peças cortadas (Capítulo 9.14) e as peças grandes divididas colam com cianoacrilato (supercola) — e a cola certa depende do material: PLA cola bem com supercola; PETG precisa de cola específica para PETG (ou solda de filamento); ABS cola com acetona (a acetona dissolve a superfície e funde as peças). Para uma junção forte, lixe as duas faces antes de colar: a superfície áspera segura a cola melhor que a lisa.

**Pintar.** A tinta acrílica (spray ou pincel) adere ao PLA e ao PETG depois de lixado — e o primer (fundo) é obrigatório: sem ele, a tinta descasca. A ordem é: lixa 220 → primer (2 demãos, esperando secar entre elas) → tinta (2–3 demãos finas, nunca uma grossa) → verniz (para proteger). Uma demão grossa escorre e cobre os detalhes; três finas cobrem igual e mantêm o relevo.

**Exemplo:** um busto impresso em PLA, lixado com 220, com 2 demãos de primer e 2 de tinta acrílica spray, fica com o acabamento de uma peça de resina — e o custo é R$ 15 de tinta e 1 hora de trabalho. O acabamento é o que separa uma peça impressa de uma peça comprada: o tempo de impressão é o mesmo, e o acabamento é o que todo mundo vê. Quem vende peças impressas sabe disso: o cliente não vê a altura de camada nem o preenchimento — ele vê a superfície, a cor e o acabamento, e é por eles que ele decide se a peça vale o preço.

**O acabamento por material:**

| Material | Lixa | Cola | Tinta |
|---|---|---|---|
| PLA | Lixa d'água 120–400 | Supercola | Acrílica com primer |
| PETG | Lixa d'água 120–400 | Cola para PETG ou solda | Acrílica com primer |
| ABS / ASA | Lixa seca 120–400 | Acetona (solda química) | Acrílica com primer |
| TPU | Não lixa bem (o material é flexível) | Supercola flexível | Tinta para tecido |
| PA (nylon) | Lixa seca 220–400 | Epóxi | Tinta para plástico |

O PLA é o material mais fácil de acabar: lixa bem, cola bem e aceita tinta com primer. O TPU é o mais difícil: a lixa não pega no material flexível, e a tinta descasca quando a peça dobra. Para peças flexíveis, o acabamento é a cor do filamento — escolha o rolo certo, porque depois não dá para corrigir.

# Capítulo 13 — Exemplos práticos passo a passo

Os quinze projetos abaixo usam só o que este guia já ensinou — e só modelos que já estão no programa ou que você monta com primitivas. Faça na ordem: cada um treina uma habilidade que o próximo usa.

## 13.1 Projeto 1 — O cubo de calibração (30 minutos)

**O que você aprende:** montar a mesa, fatiar, ler a estimativa e medir a peça pronta.

**Modelo:** Add → Cube (20 × 20 × 20 mm).

**Passo a passo:**

1. Clique em **Add → Cube**. O cubo aparece no centro da mesa.
2. Confira os perfis: Printer Original Prusa MK4S 0.4, Filament Prusament PLA, Print settings 0.20mm SPEED @MK4S 0.4.
3. Clique em **Slice now**. A estimativa deve ficar perto de: 10–15 minutos e ~2 g de filamento.
4. Na pré-visualização, confira a primeira camada: ela deve cobrir a base do cubo sem falhas.
5. Exporte o G-code (Ctrl+G) e imprima.
6. Depois de impresso, meça o cubo com o paquímetro nos três eixos. O alvo é 20,00 mm em X, Y e Z.

**Como interpretar o resultado:**

- **20,00 mm em tudo:** a impressora está calibrada. Pode confiar nas medidas.
- **20,2 mm em X e Y, 20,0 em Z:** sobre-extrusão ou pé de elefante. Ajuste o fluxo (Capítulo 8.4) e o Elephant foot compensation (Capítulo 4.6).
- **19,8 mm em X e Y:** sub-extrusão ou encolhimento. Confira o fluxo e o diâmetro do filamento (Capítulo 3.4).
- **20,0 em X e Y, 19,8 em Z:** a altura de camada real é menor que a configurada — confira o Z-offset e a calibração do eixo Z.

**Exemplo:** o cubo de demonstração deste guia mediu 20,00 × 20,00 × 20,00 mm na primeira impressão — e foi o que validou todos os valores padrão citados nos capítulos anteriores. Se o seu cubo medir diferente, não é o guia que está errado: é a sua impressora pedindo calibração, e o Capítulo 8 mostra como fazer.

![Pré-visualização do cubo de calibração fatiado: a primeira camada cobrindo a base sem falhas](imagens/cap-13-01.png)

## 13.2 Projeto 2 — A esfera e o teste de balanço (40 minutos)

**O que você aprende:** quando o suporte é necessário e quando ele só atrapalha.

**Modelo:** Add → Sphere (25 mm de diâmetro).

**Passo a passo:**

1. Adicione a esfera na mesa. Ela aparece no centro.
2. Fatia **sem** suporte (o padrão). Na pré-visualização, repare na base da esfera: as primeiras camadas são impressas no ar.
3. Imprima e observe a base: ela sai áspera, com fios — mas a esfera fica inteira.
4. Agora ligue o suporte: Print Settings → Support material → Generate support material, tipo Organic. Fatia de novo e compare o tempo e o filamento na estimativa.
5. Imprima com suporte, remova-o e compare as duas esferas: a com suporte tem a base mais limpa, mas com marcas de contato; a sem suporte tem a base áspera, mas sem marcas.

**Como interpretar o resultado:**

- **Esfera pequena (até ~30 mm):** o suporte quase não faz diferença — o balanço é curto e o PLA se sustenta. Imprima sem suporte e poupe tempo.
- **Esfera grande (acima de 50 mm):** o suporte é obrigatório — sem ele, a base desaba.
- **Meio-termo:** use o suporte orgânico com Overhang threshold de 45°: ele só apoia o pior do balanço e usa menos filamento.

**Exemplo:** a esfera de demonstração (25 mm) foi impressa sem suporte no projeto deste guia e ficou boa — a base tem uma leve aspereza, visível só de perto. É o tipo de decisão que você passa a tomar no olho: peça pequena e redonda, sem suporte; peça grande ou com base plana, com suporte.

## 13.3 Projeto 3 — O vaso em modo espiral (1 hora)

**O que você aprende:** o modo Spiral vase, a parede única e o acabamento de superfície.

**Modelo:** Add → Cylinder, com 60 mm de diâmetro e 100 mm de altura. Para mudar o tamanho: selecione o cilindro, pressione S (Scale) e ajuste Z para 100 mm e X/Y para 60 mm.

**Passo a passo:**

1. Adicione o cilindro e ajuste o tamanho para 60 × 60 × 100 mm.
2. Em Print Settings → Layers and perimeters, marque **Spiral vase**.
3. Confirme: Perimeters 1 (o modo espiral usa uma parede só) e Fill density 0% (o vaso é oco).
4. Coloque a altura de camada em 0,2 mm e as Top solid layers em 0 (o vaso não tem topo).
5. Fatia e confira na pré-visualização: a peça deve ser uma casca contínua, sem costura e sem topo.
6. Imprima. O resultado é um vaso leve, translúcido (se o filamento for translúcido) e com a superfície lisa.

**Como interpretar o resultado:**

- **Parede lisa e contínua:** o modo espiral funcionou. A peça tem uma só parede de 0,45 mm — frágil, mas bonita.
- **Vazamento na base:** a primeira camada não fechou. Aumente o Bottom solid layers para 4–5.
- **Parede com falhas:** o fluxo está baixo para o modo espiral. Suba o Extrusion multiplier em 0,02.

**Exemplo:** um vaso de 60 × 100 mm em modo espiral usa ~25 g de filamento e leva ~1 hora — contra ~90 g e 3 horas no modo normal com 15% de preenchimento. É a maior economia de filamento deste guia, e o motivo pelo qual o modo espiral é o favorito para peças decorativas.

![Pré-visualização do vaso do Projeto 3: a casca em espiral, sem topo e sem preenchimento](imagens/cap-13-02.png)

> **Atenção:** o modo espiral não aceita topo nem preenchimento. Se a peça precisar de fundo, use o Bottom solid layers; se precisar de tampa, imprima a tampa separada.

## 13.4 Projeto 4 — O suporte de celular funcional (2 horas)

**O que você aprende:** peça funcional com paredes grossas, suporte e orientação.

**Modelo:** monte com primitivas: um cubo achatado para a base (100 × 70 × 10 mm) e um segundo cubo inclinado para o encosto (100 × 70 × 8 mm, girado 60° no eixo X). Use o gizmo Rotate (R) para inclinar o encosto e o Move (M) para encostá-lo na base.

**Passo a passo:**

1. Adicione o primeiro cubo (a base) e escale para 100 × 70 × 10 mm.
2. Adicione o segundo cubo (o encosto), escale para 100 × 70 × 8 mm e gire 60° no eixo X.
3. Mova o encosto até encostar na base.
4. Em Print Settings, coloque Perimeters 4 e Fill density 20% — é uma peça funcional, precisa de paredes fortes.
5. Fatia e confira: o encosto inclinado precisa de suporte — ligue o suporte Organic.
6. Imprima e teste com o celular: ele deve ficar firme, sem balançar.

**Como interpretar o resultado:**

- **Celular firme, sem flexionar:** os 4 perímetros e os 20% de infill bastaram.
- **Encosto flexionando:** suba para 5 perímetros ou 30% de infill — ou imprima o encosto deitado (Capítulo 5.6), para as camadas ficarem na direção da força.
- **Base descolando:** brim de 5 mm na próxima impressão.

**Exemplo:** um suporte de celular em PLA com 4 perímetros aguenta qualquer celular — e usa ~35 g de filamento (R$ 4,20). O mesmo suporte comprado pronto custa R$ 30–50. É a conta que faz a impressão 3D valer a pena.

## 13.5 Projeto 5 — A caixa com tampa e encaixe (3 horas)

**O que você aprende:** tolerâncias, furos e encaixes — a impressão 3D como ferramenta de medida.

**Modelo:** monte com primitivas: uma caixa (100 × 70 × 40 mm, oca — use um cubo e corte o interior com a ferramenta Cut, ou modele duas paredes) e uma tampa (102 × 72 × 5 mm) que encaixa por cima.

**Passo a passo:**

1. Monte a caixa com paredes de 2 mm (4–5 perímetros) e Fill density 15%.
2. Monte a tampa com 2 mm de folga em cada lado (a tampa é 2 mm maior que a caixa em X e Y).
3. Fatia as duas juntas (ou separadas) e imprima.
4. Teste o encaixe: a tampa deve entrar com uma leve pressão, sem folga e sem forçar.

**Como interpretar o resultado:**

- **Tampa entra justa:** a tolerância de 2 mm estava certa para a sua impressora.
- **Tampa não entra:** a peça está maior que o modelo (sobre-extrusão) — ou a folga é pequena demais. Aumente a folga para 3 mm ou desça o fluxo para 0,98.
- **Tampa entra folgada:** a peça está menor que o modelo — diminua a folga para 1 mm ou suba o fluxo para 1,02.

**Exemplo:** a folga certa varia com a impressora: numa MK4S calibrada, 0,2–0,3 mm de folga por lado bastam para um encaixe deslizante; 0,5 mm para um encaixe com pressão. Faça um teste pequeno (duas peças de 20 mm) antes da caixa inteira — é o teste de tolerância que economiza horas.

## 13.6 Projeto 6 — O gancho de parede (1 hora)

**O que você aprende:** orientação e resistência — a peça que segura peso.

**Modelo:** um gancho em L: uma base vertical (60 × 10 × 80 mm) e um braço horizontal (60 × 10 × 40 mm) no topo. Monte com dois cubos.

**Passo a passo:**

1. Monte o gancho com os dois cubos.
2. **Imprima deitado** (Place on Face, F): a força vai puxar ao longo das camadas, não entre elas (Capítulo 5.6).
3. Use Perimeters 4 e Fill density 25% com padrão Gyroid.
4. Fatia e imprima.
5. Teste: pendure peso no gancho aos poucos (1 kg, 2 kg, 3 kg) e anote quando ele quebra.

**Como interpretar o resultado:**

- **Aguenta 3 kg sem flexionar:** a orientação e os perímetros estavam certos.
- **Quebra na junção do braço com a base:** a junção é o ponto fraco — engrosse o braço para 15 mm ou adicione um triângulo de reforço (gusset) na junção.
- **Quebra entre camadas:** a peça foi impressa em pé (ou o fluxo está baixo). Reimprima deitada.

**Exemplo:** o mesmo gancho impresso em pé quebra com 1 kg; deitado, aguenta 3 kg. A diferença não está no filamento — está na orientação. É o teste que mais ensina sobre resistência em impressão 3D.

## 13.7 Projeto 7 — O letreiro bicolor por troca de camada (2 horas)

**O que você aprende:** troca de filamento por camada, sem MMU3.

**Modelo:** uma placa (120 × 60 × 4 mm) com letras em relevo por cima (2 mm de altura). Monte com um cubo achatado e cilindros/cubos pequenos para as letras — ou baixe um modelo de letreiro do Printables.

**Passo a passo:**

1. Monte a placa e as letras (as letras são objetos separados, sobre a placa).
2. Fatia com o filamento preto (ou a cor da base).
3. Na pré-visualização, clique com o botão direito na barra de camadas, na altura onde as letras começam, e escolha **Add color change**.
4. Exporte o G-code e imprima. Quando a impressora pausar, troque o rolo para branco e continue.
5. O resultado é um letreiro com a base preta e as letras brancas.

**Como interpretar o resultado:**

- **Letras limpas, sem mistura de cor:** a troca foi na camada certa e a purga foi suficiente.
- **Letras com a cor da base misturada:** a purga foi curta — purgue mais filamento na troca (o programa pergunta quanto purgar na pausa).
- **Letras deslocadas:** a impressora perdeu a posição na pausa — confira se a mesa não foi tocada durante a troca.

**Exemplo:** um letreiro de 120 × 60 mm com 2 trocas de cor usa ~20 g de filamento e leva ~2 horas. É o projeto ideal para presentear: barato, rápido e com um acabamento que parece comprado.

## 13.8 Projeto 8 — A peça com rosca (2 horas)

**O que você aprende:** furos, roscas e tolerância — a impressão 3D como ferramenta de precisão.

**Modelo:** um cilindro com um furo roscado M6 no centro (baixe um modelo de teste de rosca do Printables, ou modele um furo de 5 mm e passe um macho M6 depois).

**Passo a passo:**

1. Baixe um modelo de teste de rosca M6 (porca e parafuso) do Printables.
2. Fatia com Perimeters 4 e Fill density 30% — roscas precisam de paredes fortes.
3. Imprima a porca e o parafuso.
4. Teste: o parafuso deve entrar na porca girando com a mão, sem forçar e sem folga.

**Como interpretar o resultado:**

- **Entra girando, sem folga:** a calibração de fluxo e de furo está certa.
- **Não entra:** o furo saiu menor que o modelo — suba o X-Y hole compensation para 0,15 mm (Capítulo 4.6).
- **Entra folgado:** o furo saiu maior — desça o X-Y hole compensation para 0,05 mm ou o fluxo para 0,98.

**Exemplo:** roscas impressas funcionam — mas com folga maior que as de metal. Para uma rosca que vai ser usada de verdade (um parafuso que aperta e solta todo dia), imprima o furo 0,5 mm menor e passe o macho de metal depois: a rosca fica perfeita e dura anos.

## 13.9 Projeto 9 — O brinquedo articulado (4 horas)

**O que você aprende:** folgas, impressão de peças móveis e o modo sequencial.

**Modelo:** um boneco articulado (braços e pernas separados, com pinos) do Printables — ou um conjunto de engrenagens que giram juntas.

**Passo a passo:**

1. Baixe o modelo e abra no PrusaSlicer.
2. Confira as folgas no modelo: as juntas precisam de 0,3–0,5 mm de folga para girar depois de impressas.
3. Fatia com Perimeters 3 e Fill density 15%.
4. Imprima. Depois de frio, mova as juntas com cuidado até soltarem — a primeira vez é mais dura.

**Como interpretar o resultado:**

- **Juntas giram livres:** as folgas estavam certas.
- **Juntas grudadas:** a folga é pequena demais para a sua impressora — ou o fluxo está alto. Suba a folga para 0,5 mm ou desça o fluxo para 0,98.
- **Juntas folgadas demais:** a folga é grande demais — desça para 0,2 mm.

**Exemplo:** brinquedos articulados são o teste definitivo de calibração: se as juntas giram, a impressora está calibrada em fluxo, temperatura e tolerância. Se não giram, o Capítulo 11 diz o que ajustar — e o Projeto 1 (o cubo) diz o quanto.

## 13.10 Projeto 10 — A peça grande em partes (6 horas)

**O que você aprende:** dividir um modelo grande, imprimir em partes e colar — a mesa da MK4S tem limite, a imaginação não.

**Modelo:** uma peça maior que a mesa (por exemplo, um suporte de 300 mm) dividida em duas partes com a ferramenta **Cut** (C).

**Passo a passo:**

1. Abra o modelo grande no PrusaSlicer.
2. Use a ferramenta **Cut** (C) para dividir o modelo em duas partes, no plano certo (de preferência numa seção reta, fácil de colar).
3. Use **Place on Face** (F) para deitar as duas partes na mesa.
4. Fatia e imprima as duas partes (juntas ou separadas).
5. Cole com cola de cianoacrilato (supercola) ou com solda de filamento (um pedaço de filamento aquecido com o ferro de solda).

**Como interpretar o resultado:**

- **Junção invisível:** o corte foi numa seção reta e a cola foi bem aplicada — lixe a junção com lixa 220 e ela some.
- **Junção visível ou torta:** o corte foi numa seção curva, ou as partes empenaram. Corte sempre em seções retas e use brim nas partes grandes.
- **Partes não encaixam:** uma das partes empenou — confira a aderência (ficha 11.1) e a temperatura da mesa.

**Exemplo:** um suporte de monitor de 300 mm dividido em duas partes de 150 mm usa ~120 g de filamento e leva ~6 horas no total — contra a impossibilidade de imprimir inteiro numa mesa de 250 mm. Dividir e colar é como a impressão 3D vence o tamanho da mesa.

---


## 13.11 Projeto 11 — O organizador de mesa com gavetas (5 horas)

**O que você aprende:** juntar tudo — tolerância, orientação, suportes e acabamento num projeto real.

**Modelo:** um organizador com 3 gavetas (150 × 120 × 100 mm), montado com cubos: o corpo (uma caixa oca) e as 3 gavetas (caixas menores que deslizam dentro).

**Passo a passo:**

1. Monte o corpo: uma caixa de 150 × 120 × 100 mm, com paredes de 2 mm (4 perímetros) e Fill density 15%.
2. Monte as gavetas: 3 caixas de 140 × 110 × 28 mm, com 0,5 mm de folga em cada lado (a gaveta é 1 mm menor que o vão, em cada eixo).
3. Imprima o corpo deitado (a abertura para cima) e as gavetas separadas.
4. Teste o deslizamento: as gavetas devem entrar e sair com uma leve pressão. Se grudarem, lixe as laterais com lixa 220; se ficarem folgadas, o fluxo está baixo.
5. Monte e use: o organizador pronto guarda parafusos, porcas e ferramentas pequenas.

**Como interpretar o resultado:**

- **Gavetas deslizam suaves:** as folgas e o fluxo estavam certos.
- **Gavetas grudam:** a folga é pequena demais — ou o fluxo está alto. Aumente a folga para 0,8 mm ou desça o fluxo para 0,98.
- **Corpo empenado:** a peça é grande e plana — use brim de 8 mm na próxima impressão.

**Exemplo:** um organizador com 3 gavetas usa ~150 g de filamento (R$ 18) e leva ~5 horas. O mesmo organizador comprado pronto custa R$ 60–100 — e não tem as medidas exatas da sua mesa. É o projeto que fecha o guia: tudo o que você aprendeu, numa peça que você vai usar todo dia.

---

## 13.12 Projeto 12 — A luminária em modo espiral (2 horas)

**O que você aprende:** modo espiral com filamento translúcido, e uma peça que usa luz.

**Modelo:** um cilindro oco de 80 mm de diâmetro e 150 mm de altura, com a parede em modo espiral (Capítulo 9.7). Use filamento PETG translúcido ou PLA translúcido — a luz passa pela parede.

**Passo a passo:**

1. Adicione o cilindro e ajuste para 80 × 80 × 150 mm.
2. Marque **Spiral vase** e confirme: Perimeters 1, Fill density 0%, Top solid layers 0.
3. Coloque Bottom solid layers em 5 (a base precisa ser sólida para apoiar a luminária).
4. Fatia e imprima com o filamento translúcido.
5. Depois de pronta, coloque uma fita de LED ou uma lâmpada pequena dentro — a parede translúcida espalha a luz.

**Como interpretar o resultado:**

- **Luz uniforme, sem pontos escuros:** a parede em espiral distribui a luz por igual.
- **Parede com falhas:** o fluxo está baixo para o modo espiral — suba o Extrusion multiplier em 0,02.
- **Base vazando luz pelas bordas:** o Bottom solid layers está baixo — suba para 6–7.

**Exemplo:** uma luminária de 80 × 150 mm em PETG translúcido usa ~30 g de filamento e leva ~2 horas — e com uma fita de LED dentro, vira uma luminária de mesa que parece comprada. É o projeto que mostra o modo espiral fora do vaso: a mesma técnica, outro uso.

## 13.13 Projeto 13 — O suporte com rosca impressa (3 horas)

**O que você aprende:** rosca impressa que funciona, com tolerância e compensação de furo.

**Modelo:** um suporte de parede com um parafuso M6 impresso (a porca e o parafuso do Projeto 8, aplicados num suporte real). Baixe um modelo de parafuso e porca M6 do Printables, ou modele um furo de 5 mm e passe o macho M6 depois (Capítulo 13.8).

**Passo a passo:**

1. Monte o suporte: uma base de 60 × 40 × 10 mm com dois furos de 5 mm para os parafusos de parede.
2. Imprima a porca e o parafuso M6 com Perimeters 4, Fill density 30% e X-Y hole compensation de 0,15 mm.
3. Teste o parafuso na porca: deve entrar girando com a mão, sem folga e sem forçar.
4. Monte o suporte na parede com os parafusos impressos (para cargas leves) ou com parafusos de metal (para cargas reais).

**Como interpretar o resultado:**

- **Parafuso entra girando, sem folga:** a calibração de fluxo e de furo está certa — e o suporte está pronto para uso.
- **Parafuso não entra:** o furo saiu menor — suba o X-Y hole compensation para 0,2 mm (Capítulo 4.6).
- **Parafuso entra folgado:** o furo saiu maior — desça para 0,1 mm ou o fluxo para 0,98.

**Exemplo:** um suporte de parede com rosca impressa aguenta 1–2 kg com parafusos impressos — e 5 kg com parafusos de metal nos mesmos furos. A rosca impressa é o teste definitivo de tolerância: se ela funciona, a impressora está calibrada em fluxo, temperatura e furo — e qualquer encaixe do guia vai funcionar.

## 13.14 Projeto 14 — O porta-copos com texto em relevo (1 hora)

**O que você aprende:** texto em relevo (Emboss) numa peça útil, com acabamento.

**Modelo:** um cilindro achatado de 100 mm de diâmetro e 8 mm de altura (a base do porta-copos), com o texto em relevo na face de cima — um nome, uma data ou um logotipo simples.

**Passo a passo:**

1. Adicione o cilindro e ajuste para 100 × 100 × 8 mm.
2. Use a ferramenta **Emboss text** (gizmo à esquerda da mesa): escolha a face de cima, digite o texto, ajuste o tamanho para caber (letras de 5 mm de altura) e a profundidade para 0,6 mm.
3. Fatice com altura de camada 0,12 mm (o texto pequeno pede camadas finas, Capítulo 9.13) e Perimeters 3.
4. Imprima e confira: o texto deve sair legível, em relevo, sem letras fundidas.

**Como interpretar o resultado:**

- **Texto legível, em relevo:** o Emboss funcionou — e o porta-copos está pronto para uso.
- **Letras fundidas:** a altura de camada está alta demais para o texto — desça para 0,12 mm (ou aumente o texto para 8 mm de altura).
- **Texto torto ou deformado:** a face escolhida não era plana — o texto precisa de uma face plana, voltada para cima.

**Exemplo:** um porta-copos com o nome da família em relevo usa ~15 g de filamento e leva ~1 hora — e é um presente que parece comprado. É o projeto que mostra o Emboss fora do manual: a mesma ferramenta, num objeto que você usa todo dia.

---

## 13.15 Projeto 15 — O suporte de parede com bucha (2 horas)

**O que você aprende:** furos para bucha, tolerância e uma peça que vai para a parede de verdade.

**Modelo:** um suporte de parede de 80 × 60 × 15 mm, com dois furos de 6 mm para buchas de parede (bucha S6, para parafuso de 4 mm). Monte com um cubo achatado e dois cilindros (os furos) — ou baixe um modelo de suporte de parede do Printables.

**Passo a passo:**

1. Monte o suporte: uma base de 80 × 60 × 15 mm, com dois furos de 6 mm espaçados 50 mm.
2. Fatice com Perimeters 4, Fill density 25% com padrão Gyroid e X-Y hole compensation de 0,15 mm (o furo precisa sair no tamanho certo para a bucha entrar).
3. Imprima e teste: a bucha S6 deve entrar no furo com uma leve pressão — sem folga e sem forçar.
4. Monte na parede: fure a parede, coloque as buchas, parafuse o suporte e pendure peso aos poucos (1 kg, 2 kg, 3 kg).

**Como interpretar o resultado:**

- **Bucha entra justa, suporte aguenta 3 kg:** a tolerância e os perímetros estavam certos — e o suporte está pronto para uso.
- **Bucha não entra:** o furo saiu menor — suba o X-Y hole compensation para 0,2 mm (Capítulo 4.6).
- **Bucha entra folgada:** o furo saiu maior — desça para 0,1 mm ou o fluxo para 0,98.
- **Suporte quebra na parede:** os perímetros estão baixos para a carga — suba para 5 perímetros ou 30% de infill.

**Exemplo:** um suporte de parede com bucha impresso em PETG (não PLA — o PETG aguenta o calor do ambiente e a umidade do banheiro) usa ~40 g de filamento e leva ~2 horas — e aguenta 3 kg na parede. O mesmo suporte comprado pronto custa R$ 20–30 — e não tem as medidas exatas da sua parede. É o projeto que fecha o guia com uma peça que fica na parede por anos.

---

## Roteiro de 7 dias: do zero à primeira peça útil

Se você tem uma semana e uma impressora, este é o caminho:

| Dia | O que fazer | Capítulo |
|---|---|---|
| 1 | Instalar, assistente de configuração, primeiro cubo | 1 |
| 2 | Interface: Plater, pré-visualização, estimativa | 2 |
| 3 | Perfis: imprimir o projeto de demonstração | 3 |
| 4 | Qualidade: altura de camada, perímetros, topo | 4 |
| 5 | Resistência e suportes: a esfera com e sem suporte | 5–6 |
| 6 | Temperatura, retração e fluxo: os três testes | 8 |
| 7 | Projeto 4 (suporte de celular) do início ao fim | 13.4 |

No fim da semana, você tem um suporte de celular funcional, um cubo calibrado e os seus primeiros perfis salvos. É o começo — e é mais que a maioria dos donos de impressora 3D faz no primeiro mês.

---

## Como continuar aprendendo

Você terminou o guia — e está no começo. O caminho natural a partir daqui:

1. **Imprima os 15 projetos** na ordem, com o filamento que você tem. Cada um treina uma habilidade que o próximo usa.
2. **Calibre cada rolo novo** com os três testes do Capítulo 8.7 — temperatura, fluxo e retração. É meia hora que economiza rolos inteiros.
3. **Guarde os seus perfis** (Capítulo 3.10): exporte o pacote de configuração e guarde com o backup. Os seus perfis são o seu patrimônio.
4. **Participe da comunidade:** o Printables (printables.com) tem milhares de modelos gratuitos e os fóruns da Prusa têm resposta para quase tudo — em português, no grupo Impressão 3D Brasil.
5. **Leia o Apêndice A** como consulta: quando um parâmetro aparecer numa discussão, procure aqui o que ele faz antes de mexer.

E lembre: o melhor fatiador é o que você conhece. Agora você conhece o PrusaSlicer.

---

# Apêndice A — Os parâmetros do PrusaSlicer explicados um a um

Este apêndice explica os parâmetros do PrusaSlicer um a um, agrupados por categoria — para consulta rápida. Cada entrada segue o formato: *o que é*, *valor padrão* (perfil 0.20mm SPEED @MK4S 0.4 com Prusament PLA, quando aplicável) e *quando mexer*. Os valores foram lidos na tela do programa na versão 2.9.8.

## A.1 Layers and perimeters — altura de camada, perímetros e costura

### Layer height

O que é: a espessura de cada camada impressa. Padrão: 0,2 mm. Quando mexer: para mais detalhe, desça para 0,12 ou 0,08 mm; para imprimir mais rápido, suba para 0,24 ou 0,28 mm. O limite é 75% do diâmetro do bico.

### First layer height

O que é: a espessura da primeira camada. Padrão: 0,2 mm. Quando mexer: suba para 0,25–0,3 mm se a mesa estiver levemente desnivelada; desça para 0,15 mm se quiser mais aderência em mesa bem nivelada.

### Perimeters

O que é: o número mínimo de paredes (perímetros) da peça. Padrão: 2. Quando mexer: suba para 3–4 em peças funcionais; desça para 1 em vasos e peças decorativas leves.

### Extra perimeters if needed

O que é: adiciona um perímetro extra onde a peça precisa (balanços e transições). Padrão: marcado. Quando mexer: desmarque só se os perímetros extras estiverem criando marcas na parede externa.

### Ensure vertical shell thickness

O que é: garante a espessura mínima da parede vertical, adicionando perímetros onde a geometria pede. Padrão: marcado. Quando mexer: raramente — só em modelos com paredes de espessura variável que saem frágeis.

### Thin walls

O que é: força a impressão de paredes mais finas que o bico. Padrão: desmarcado. Quando mexer: marque quando uma parede fina some da impressão (Capítulo 4.12).

### Detect thin walls

O que é: detecta paredes finas e tenta imprimi-las com uma linha só. Padrão: marcado. Quando mexer: desmarque se as paredes finas estiverem criando linhas extras indesejadas.

### Top solid layers

O que é: o número de camadas sólidas no topo da peça. Padrão: 5. Quando mexer: suba para 6–7 se o topo mostra o preenchimento por baixo (ficha 11.4).

### Bottom solid layers

O que é: o número de camadas sólidas na base da peça. Padrão: 3. Quando mexer: suba para 4–5 se a base mostra falhas ou se a peça vai ser lixada por baixo.

### Top fill pattern

O que é: o padrão das camadas sólidas do topo. Padrão: Monotonic. Quando mexer: troque para Rectilinear se o topo não precisa de acabamento (mais rápido) ou para Concentric em peças redondas.

### Bottom fill pattern

O que é: o padrão das camadas sólidas da base. Padrão: Monotonic. Quando mexer: raramente — a base quase nunca é vista.

### Seam position

O que é: onde a costura (o ponto de início/fim de cada camada) fica. Padrão: Aligned. Quando mexer: troque para Rear quando a costura aparece numa face visível (ficha 11.12).

### Slice gap closing radius

O que é: o raio usado para fechar pequenos vãos ao fatiar. Padrão: 0,049 mm. Quando mexer: quase nunca — só em modelos com falhas de malha que criam buracos no fatiamento.

### Resolution

O que é: a resolução do fatiamento (o menor detalhe que o programa considera). Padrão: 0,012 mm. Quando mexer: quase nunca — subir a resolução aumenta o tempo de fatiamento sem melhorar a peça.

### Arc fitting

O que é: converte sequências de segmentos curtos em arcos (G2/G3), deixando o G-code menor e o movimento mais suave. Padrão: Enabled. Quando mexer: desmarque se a sua impressora não aceitar G2/G3 (firmwares antigos).

### X-Y hole compensation

O que é: compensa o encolhimento dos furos — aumenta os furos no modelo. Padrão: 0 mm. Quando mexer: coloque 0,1–0,2 mm quando os furos saem menores que o modelo (ficha 11.17).

### X-Y contour compensation

O que é: compensa as dimensões externas da peça — encolhe ou aumenta o contorno. Padrão: 0 mm. Quando mexer: coloque −0,05 mm se a peça sai sistematicamente maior que o modelo.

### Elephant foot compensation

O que é: encolhe a primeira camada para compensar o espalhamento na mesa. Padrão: 0,15 mm. Quando mexer: suba para 0,2–0,3 mm se a base continua mais larga que o resto (ficha 11.11).

### Spiral vase

O que é: o modo vaso em espiral — uma parede contínua, sem costura, topo ou preenchimento. Padrão: desmarcado. Quando mexer: marque para vasos e peças ocas decorativas (Capítulo 9.7).

## A.2 Infill — preenchimento

### Fill density

O que é: a porcentagem do interior que é plástico. Padrão: 15%. Quando mexer: suba para 20–30% em peças funcionais; desça para 5–10% em peças decorativas (Capítulo 5.2).

### Fill pattern

O que é: o desenho do preenchimento. Padrão: Grid. Quando mexer: troque para Gyroid em peças mecânicas, Lightning em peças decorativas (Capítulo 5.4).

### Top solid infill / Solid infill threshold area

O que é: a área mínima para o programa considerar uma região como sólida. Padrão: 70 mm². Quando mexer: raramente — só quando pequenas regiões do topo saem com preenchimento em vez de sólido.

### Infill combination

O que é: combina camadas de preenchimento (imprime o infill a cada 2–3 camadas, mais grosso). Padrão: desmarcado. Quando mexer: marque para economizar tempo em peças grandes com preenchimento baixo.

### Solid infill every N layers

O que é: insere uma camada sólida a cada N camadas de preenchimento. Padrão: 0 (desligado). Quando mexer: coloque 10–20 em peças altas que precisam de rigidez interna.

### Fill angle

O que é: o ângulo das linhas do preenchimento. Padrão: 45°. Quando mexer: raramente — só para alinhar o preenchimento com a direção da força na peça.

### Solid fill angle

O que é: o ângulo das linhas das camadas sólidas. Padrão: 45°. Quando mexer: raramente.

### Bridging angle

O que é: o ângulo das pontes (o filamento impresso no ar). Padrão: 0° (automático). Quando mexer: ajuste manualmente quando uma ponte específica sai caída (ficha 11.10).

### Infill / Top interface — Ironing

O que é: o ironing nas camadas de interface do preenchimento. Padrão: desmarcado. Quando mexer: marque para um topo mais liso em peças com preenchimento baixo.

## A.3 Skirt and brim — saia, brim e raft

### Skirts

O que é: o número de voltas da saia ao redor da peça. Padrão: 2. Quando mexer: suba para 3–4 quando o bico precisa de mais purga antes de começar (filamento novo, bico recém-limpo).

### Skirt distance

O que é: a distância da saia até a peça. Padrão: 2 mm. Quando mexer: raramente.

### Skirt height

O que é: a altura da saia, em camadas. Padrão: 1 camada. Quando mexer: suba para 2–3 camadas se quiser usar a saia como proteção contra vento (um quebra-vento improvisado).

### Minimal filament length (skirt)

O que é: o comprimento mínimo de filamento que a saia deve purgar. Padrão: 15 mm. Quando mexer: suba para 30 mm se o bico chega sujo na primeira camada.

### Brim width

O que é: a largura da aba (brim) grudada na base da peça. Padrão: 0 mm (desligado). Quando mexer: coloque 5 mm para peças que descolam (ficha 11.1), 8 mm para ABS/ASA.

### Brim separation gap

O que é: a folga entre o brim e a peça (para remover o brim depois). Padrão: 0 mm. Quando mexer: coloque 0,1 mm se o brim estiver difícil de remover sem marcar a peça.

### Raft layers

O que é: o número de camadas da base (raft) sob a peça. Padrão: 0 (desligado). Quando mexer: coloque 3–4 camadas como último recurso para peças que não grudam de jeito nenhum.

## A.4 Support material — suportes

### Generate support material

O que é: liga os suportes. Padrão: desmarcado. Quando mexer: marque quando a peça tem balanços acima de 45° ou bases planas no ar (Capítulo 6.2).

### Support type

O que é: o tipo de suporte — Normal (auto), Snug ou Organic. Padrão: Normal (auto). Quando mexer: troque para Organic em peças orgânicas e Snug em balanços perto da parede (Capítulo 6.3).

### Overhang threshold

O que é: o ângulo a partir do qual o programa coloca suporte. Padrão: 45°. Quando mexer: suba para 55–60° se o PLA se sustenta bem nos balanços; desça para 30° se os balanços caem.

### Support on build plate only

O que é: os suportes só nascem da mesa, nunca de cima da peça. Padrão: desmarcado. Quando mexer: marque para não marcar a peça no meio; desmarque quando um balanço no meio da peça precisa de apoio.

### Contact Z distance

O que é: a folga entre o suporte e a peça. Padrão: 0,2 mm. Quando mexer: suba para 0,3 mm se o suporte não sai (ficha 11.15); desça para 0,1 mm se o suporte não sustenta (ficha 11.16).

### Support pattern / Pattern spacing

O que é: o desenho do suporte e o espaçamento das linhas. Padrão: Rectilinear, 2,5 mm. Quando mexer: suba o espaçamento para 3 mm para economizar filamento; desça para 2 mm para sustentar melhor.

### Support material / Interface layers

O que é: o número de camadas de interface (o contato denso) entre o suporte e a peça. Padrão: 3. Quando mexer: suba para 4–5 se a superfície apoiada sai muito áspera.

### Support material / XY separation

O que é: a folga lateral entre o suporte e a parede da peça. Padrão: 0,5 mm. Quando mexer: raramente.

### Don't support bridges

O que é: não coloca suporte sob pontes (o filamento esticado se sustenta sozinho). Padrão: marcado. Quando mexer: desmarque só para pontes muito longas que caem (ficha 11.10).

## A.5 Speed — velocidades, aceleração e jerk

### Perimeters

O que é: a velocidade das paredes. Padrão: 200 mm/s. Quando mexer: desça para 100 mm/s se as paredes saem com defeitos; suba só se o fluxo permitir (Capítulo 7.6).

### External perimeters

O que é: a velocidade da parede externa (a que se vê). Padrão: 170 mm/s. Quando mexer: desça para 80–100 mm/s quando o acabamento importa mais que o tempo.

### Small perimeters

O que é: a velocidade de perímetros pequenos (detalhes, furos). Padrão: 40 mm/s. Quando mexer: raramente — devagar é o certo para detalhes.

### Infill

O que é: a velocidade do preenchimento. Padrão: 200 mm/s. Quando mexer: suba para 250 mm/s em peças grandes, se o fluxo permitir.

### Solid infill

O que é: a velocidade das camadas sólidas (topo e base). Padrão: 200 mm/s. Quando mexer: desça para 100 mm/s se o topo sai com falhas.

### Top solid infill

O que é: a velocidade das camadas sólidas do topo. Padrão: 100 mm/s. Quando mexer: suba para 150 mm/s se o topo não precisa de acabamento perfeito.

### Support material

O que é: a velocidade dos suportes. Padrão: 170 mm/s. Quando mexer: raramente — o suporte não precisa de acabamento.

### Bridges

O que é: a velocidade das pontes. Padrão: 50 mm/s. Quando mexer: desça para 30 mm/s se as pontes caem (ficha 11.10).

### Gap fill

O que é: a velocidade do preenchimento de vãos (gap fill). Padrão: 120 mm/s. Quando mexer: raramente.

### Travel

O que é: a velocidade de deslocamento (bico sem extrudir). Padrão: 300 mm/s. Quando mexer: desça para 200 mm/s se as camadas deslocam (ficha 11.6).

### First layer speed

O que é: a velocidade da primeira camada. Padrão: 20 mm/s. Quando mexer: nunca suba acima de 30 mm/s sem testar — a primeira camada precisa de tempo para grudar.

### Acceleration — Perimeters / Infill / First layer

O que é: a aceleração em cada tipo de linha. Padrão: 4000 / 4000 / 1000 mm/s². Quando mexer: desça para 2000 mm/s² se as paredes mostram ondulações (ficha 11.14).

### Max volumetric speed

O que é: o fluxo máximo de plástico que o bico derrete por segundo. Padrão: 24 mm³/s (PLA). Quando mexer: suba para 28–30 mm³/s com cuidado, ou desça para 15 mm³/s se a peça subextrui nas partes rápidas (Capítulo 7.6).

## A.6 Multiple extruders — troca de filamento e torre de purga

### Wipe tower

O que é: a torre de purga impressa ao lado da peça para limpar o bico a cada troca. Padrão: marcado (com MMU3). Quando mexer: desmarque só em trocas por camada manuais (Capítulo 10.2).

### Wipe tower width

O que é: a largura da torre de purga. Padrão: 60 mm. Quando mexer: desça para 40 mm quando as cores são parecidas (Capítulo 10.5).

### Purging volumes

O que é: quanto filamento purgar a cada troca de cor. Padrão: automático. Quando mexer: suba o volume quando a cor nova sai misturada com a antiga; desça quando as cores são próximas.

### Purge into infill

O que é: purga o filamento dentro do preenchimento da peça, em vez da torre. Padrão: desmarcado. Quando mexer: marque quando as cores são próximas e você quer economizar filamento (Capítulo 10.5).

### Toolchange G-code

O que é: o G-code executado a cada troca de ferramenta (filamento). Padrão: o do perfil da impressora. Quando mexer: quase nunca — só em impressoras com troca de ferramenta personalizada.

## A.7 Advanced — largura de extrusão, pontes, balanços e fuzzy skin

### Extrusion width — Default

O que é: a largura padrão da linha de extrusão. Padrão: 0,45 mm (bico 0,4 mm). Quando mexer: raramente — só para paredes muito finas ou para compensar um bico gasto.

### Extrusion width — First layer

O que é: a largura da linha na primeira camada. Padrão: 0,5 mm. Quando mexer: raramente — mais larga melhora a aderência.

### Extrusion width — Perimeters / External perimeters

O que é: a largura das paredes interna e externa. Padrão: 0,45 mm. Quando mexer: raramente.

### Extrusion width — Infill / Solid infill / Top solid infill

O que é: a largura das linhas de preenchimento e das camadas sólidas. Padrão: 0,45 mm. Quando mexer: raramente.

### Extrusion width — Support material

O que é: a largura das linhas do suporte. Padrão: 0,45 mm. Quando mexer: raramente.

### Bridge flow ratio

O que é: o fluxo nas pontes (quanto plástico sai no ar). Padrão: 1,0. Quando mexer: desça para 0,9 se as pontes afundam; suba para 1,1 se as pontes saem finas demais.

### Bridge fan speed

O que é: o ventilador durante as pontes. Padrão: 100%. Quando mexer: raramente — ponte precisa de vento máximo.

### Overhangs — Fan speed

O que é: o ventilador em balanços. Padrão: 100%. Quando mexer: raramente.

### Fuzzy skin

O que é: a textura áspera na superfície da peça. Padrão: desmarcado. Quando mexer: marque para cabos e peças de grip (Capítulo 9.4).

### Fuzzy skin thickness / point distance

O que é: a espessura da textura e a distância entre os pontos. Padrão: 0,3 mm / 0,8 mm. Quando mexer: suba a espessura para 0,4 mm para uma textura mais marcada; desça a distância para 0,5 mm para uma textura mais fina.

### Ironing — Enable

O que é: liga o ironing (alisar o topo com o bico quente). Padrão: desmarcado. Quando mexer: marque quando o topo é a cara da peça (Capítulo 9.3).

### Ironing — Flow rate / Spacing / Speed

O que é: quanto plástico sai no ironing, o espaçamento entre passadas e a velocidade. Padrão: 15% / 0,1 mm / 30 mm/s. Quando mexer: suba o fluxo para 20–25% se o topo tem falhas; desça a velocidade para 20 mm/s se o topo precisa de mais lisura.

### Pressure equalizer

O que é: compensa a pressão no bico durante acelerações (o equivalente ao pressure advance). Padrão: desligado (modo Expert). Quando mexer: ative e ajuste (comece em 0,02) quando os cantos incham ou faltam plástico (ficha 11.3).

### G-code — Before layer change / After layer change

O que é: G-code personalizado executado a cada troca de camada. Padrão: vazio. Quando mexer: para inserir pausas, trocas de cor manuais ou comandos personalizados (modo Expert).

## A.8 Filament — os parâmetros do perfil de filamento

### Filament type / Vendor

O que é: o material e o fabricante do rolo. Padrão: PLA / Prusament. Quando mexer: sempre que trocar de rolo — o perfil certo começa aqui.

### Nozzle temperature — First layer / Other layers

O que é: a temperatura do bico na primeira camada e nas demais. Padrão: 230 / 225 °C (Prusament PLA). Quando mexer: com a torre de temperatura (Capítulo 8.7) — 5 °C por vez.

### Bed temperature — First layer / Other layers

O que é: a temperatura da mesa na primeira camada e nas demais. Padrão: 60 / 60 °C (Prusament PLA). Quando mexer: suba 5 °C se a peça descola; desça 5 °C se a base fica mole demais.

### Density / Spool weight / Filament cost

O que é: a densidade, o peso do rolo e o preço — usados no cálculo de peso e custo. Padrão: 1,24 g/cm³ / 1000 g / (preço do rolo). Quando mexer: preencha o preço do rolo para a estimativa de custo aparecer (Capítulo 12.7).

### Diameter

O que é: o diâmetro do filamento. Padrão: 1,75 mm. Quando mexer: meça o rolo com o paquímetro em 5 pontos — se a média for 1,72 mm, coloque 1,72 mm aqui. Filamento fora de medida é uma causa clássica de sub-extrusão.

### Extrusion multiplier

O que é: o multiplicador de fluxo. Padrão: 1,0. Quando mexer: com o teste do cubo (Capítulo 8.7) — em passos de 0,02.

## A.9 Cooling — resfriamento por material

### Fan speed — Min / Max

O que é: a velocidade mínima e máxima do ventilador de peça. Padrão: 35% / 100% (PLA). Quando mexer: suba o mínimo para 60% em peças com muitos balanços; desça o máximo para 70% em ABS/ASA (que não gostam de vento).

### Bridges fan speed

O que é: o ventilador durante as pontes. Padrão: 100%. Quando mexer: raramente.

### Disable fan for first layers

O que é: quantas camadas o ventilador fica desligado no início. Padrão: 3. Quando mexer: suba para 5 se a primeira camada solta; desça para 1 se a peça é pequena e precisa esfriar logo.

### Min print speed / Min layer time

O que é: a velocidade mínima e o tempo mínimo por camada — o bico freia para a camada esfriar. Padrão: 15 mm/s / 10 s. Quando mexer: suba o tempo mínimo para 15 s em torres finas; desça para 5 s se a peça pequena demora demais (Capítulo 8.6).

### Slow down if layer print time is below

O que é: o tempo abaixo do qual o programa freia o bico. Padrão: 10 s. Quando mexer: junto com o tempo mínimo por camada.

### Fan — Keep fan always on

O que é: mantém o ventilador ligado mesmo nas primeiras camadas. Padrão: desmarcado. Quando mexer: marque em peças pequenas que precisam esfriar desde a primeira camada.

## A.10 Printer — os parâmetros da impressora que valem conhecer

### Bed shape / Max print height

O que é: o formato e o tamanho da mesa, e a altura máxima de impressão. Padrão: 250 × 210 mm / 220 mm (MK4S). Quando mexer: só quando o hardware muda — mesa nova, extrusor novo.

### Nozzle diameter

O que é: o diâmetro do bico. Padrão: 0,4 mm. Quando mexer: quando trocar o bico físico — e troque o perfil junto (Capítulo 3.9).

### G-code flavor

O que é: o dialeto de G-code que a impressora fala. Padrão: Marlin 2 (MK4S). Quando mexer: nunca, a menos que o firmware mude — G-code errado pode travar a impressora.

### Retraction — Length / Lift Z / Speed

O que é: a retração do extrusor, o Z-hop e as velocidades. Padrão: 0,8 mm / 0,4 mm / 35 mm/s (MK4S). Quando mexer: com o teste de retração (Capítulo 8.7) — e lembre que Bowden precisa de valores maiores.

### Start G-code / End G-code

O que é: o G-code executado no início e no fim da impressão (aquecimento, purga, desligamento). Padrão: o do perfil da impressora. Quando mexer: quase nunca — só para personalizar a purga inicial ou o desligamento.

### Binary G-code (.bgcode)

O que é: o formato binário de G-code, menor e mais rápido de transferir. Padrão: ligado (MK4S). Quando mexer: desligue se o seu servidor de impressão não aceitar `.bgcode` (Capítulo 2.9).

## A.11 Others — skirt, brim, modo especial e G-code

### Skirt and brim

O que é: a saia, o brim e o raft (Apêndice A.3). Padrão: saia com 2 voltas, brim e raft desligados. Quando mexer: brim de 5 mm para peças que descolam; raft como último recurso.

### Complete individual objects

O que é: imprime um objeto inteiro antes de passar ao próximo (modo sequencial). Padrão: desmarcado. Quando mexer: marque para lotes de peças pequenas (Capítulo 9.6).

### Output filename format

O que é: o formato do nome do arquivo G-code exportado. Padrão: `{input_filename_base}_{layer_height}mm_{filament_type}_{printer_model}.gcode`. Quando mexer: simplifique se o nome ficar longo demais para o visor da impressora.

### Post-processing scripts

O que é: scripts executados sobre o G-code depois de fatiar. Padrão: vazio. Quando mexer: para automações (ex.: inserir comandos personalizados no G-code).

## A.12 Expert mode — os parâmetros escondidos (e quando ligar)

O modo Expert (Configuration → Preferences → Mode) mostra os parâmetros que o modo Advanced esconde — a maioria só faz sentido em casos específicos:

### Pressure equalizer

O que é: a compensação de pressão no bico (ficha 11.3). Quando ligar: quando os cantos incham ou faltam plástico no início das linhas.

### Scarf seam

O que é: a costura em lenço, que sobrepõe o início e o fim da camada. Quando ligar: em peças cilíndricas onde a costura aparece (Capítulo 9.2).

### Wipe tower — Purging volumes (manual)

O que é: os volumes de purga por par de cores, ajustados à mão. Quando ligar: quando a purga automática mistura as cores (Capítulo 10.5).

### G-code — Before/after layer change

O que é: G-code personalizado a cada camada (Apêndice A.7). Quando ligar: para pausas, trocas de cor manuais e automações.

### Filament — Advanced retraction settings

O que é: os ajustes finos de retração (retração mínima por viagem, retração ao trocar de camada). Quando ligar: quando a retração básica não resolve os fios (ficha 11.2).

> **Dica:** o modo Expert não deixa a peça melhor por si só — ele só mostra mais campos. Ligue quando o guia pedir, ajuste o que precisa e volte para o Advanced. Parâmetro que você não entende é parâmetro que você não mexe.

---

## A.13 Output options — nome do arquivo, G-code binário e miniaturas

### Output filename format

O que é: o formato do nome do arquivo G-code exportado. Padrão: `{input_filename_base}_{layer_height}mm_{filament_type}_{printer_model}.gcode`. Quando mexer: simplifique se o nome ficar longo demais para o visor da impressora — nomes longos são cortados no visor e você não sabe qual arquivo é qual.

### Binary G-code (.bgcode)

O que é: o formato binário de G-code, menor e mais rápido de transferir. Padrão: ligado (MK4S). Quando mexer: desligue se o seu servidor de impressão não aceitar `.bgcode` (Capítulo 2.9).

### Thumbnails — Export

O que é: a miniatura da peça embutida no G-code, que aparece no visor da impressora. Padrão: ligado (PNG 220×220). Quando mexer: desligue se o G-code ficar grande demais para o visor — a miniatura aumenta o arquivo em ~30 KB por peça.

### Post-processing scripts

O que é: scripts executados sobre o G-code depois de fatiar. Padrão: vazio. Quando mexer: para automações (ex.: inserir comandos personalizados no G-code, como uma pausa para trocar o filamento num ponto exato).

## A.14 Notes e Dependencies — a documentação do perfil

### Notes (Print / Filament / Printer)

O que é: um campo de texto livre em cada perfil, para anotar o que aquele perfil faz. Padrão: vazio. Quando mexer: sempre — anote o material, a temperatura que funcionou e a data da calibração. O campo Notes é a documentação do perfil: daqui a três meses, ele diz por que aquele perfil existe.

### Dependencies

O que é: a lista de perfis compatíveis — quais impressoras e filamentos aquele perfil de impressão aceita. Padrão: os perfis do assistente. Quando mexer: raramente — só quando um perfil novo não aparece no seletor (o filtro de compatibilidade está escondendo ele).

## A.15 Retração e fluxo: os ajustes finos

### Wipe while retracting

O que é: limpa o bico (desliza um pouco) enquanto retrai, tirando o restinho de plástico que viraria fio. Padrão: marcado. Quando mexer: desmarque se as linhas começarem com falha (o wipe tira plástico demais do início da linha).

### Retraction minimum travel

O que é: a distância mínima de deslocamento para o programa retrair. Padrão: 1 mm. Quando mexer: suba para 2 mm se a peça tem muitos deslocamentos curtos (a retração a cada 1 mm desgasta o filamento); desça para 0,5 mm se os fios aparecem em deslocamentos curtos.

### Deretraction speed

O que é: a velocidade com que o filamento volta depois da retração. Padrão: 35 mm/s. Quando mexer: raramente — desça para 20 mm/s se o início das linhas sai com falha (o filamento volta devagar demais e falta plástico).

### Soluble material

O que é: marca o filamento como solúvel (BVOH, HIPS) — o programa trata ele como suporte, não como peça. Padrão: desmarcado. Quando mexer: marque no perfil do BVOH (Capítulo 10.6).

### Print speed override (Filament Settings → Advanced)

O que é: a velocidade volumétrica máxima daquele filamento — o limite de fluxo que o programa respeita. Padrão: 24 mm³/s (PLA). Quando mexer: com o teste de fluxo (Capítulo 7.6) — suba 2 mm³/s de cada vez, com cuidado.

### Filament — Color

O que é: a cor do filamento no seletor — só visual, não muda nada no G-code. Padrão: a cor do perfil. Quando mexer: para identificar os rolos na mesa (a cor do modelo muda com ela).

---

# Apêndice B — Glossário

**Aceleração (acceleration):** a taxa com que o bico ganha velocidade. Medida em mm/s². Aceleração alta imprime mais rápido, mas vibra mais.

**Adesão (adhesion):** a força com que a primeira camada gruda na mesa. Sem adesão, a peça solta e vira espaguete.

**Altura de camada (layer height):** a espessura de cada camada impressa. Define o detalhe e o tempo de impressão.

**BGCode (.bgcode):** o G-code binário do PrusaSlicer — menor e mais rápido de transferir que o G-code comum.

**Brim:** a aba fina ao redor da base da peça, que aumenta a área de contato com a mesa e evita o descolamento.

**Bridge (ponte):** o trecho de filamento impresso no ar entre dois apoios. Pontes curtas saem bem; pontes longas precisam de suporte.

**Calibração (calibration):** o processo de medir e ajustar os parâmetros de um filamento (temperatura, fluxo, retração) para que ele imprima certo.

**Camada (layer):** cada fatia horizontal do modelo. A altura de camada define o detalhe e o tempo de impressão.

**Configuration Wizard:** o assistente de configuração do PrusaSlicer, que escolhe impressoras e filamentos na primeira execução.

**Costura (seam):** a marca vertical onde cada camada começa e termina. Pode ser escondida num canto ou pintada (Capítulo 9.2).

**Elephant foot (pé de elefante):** a base da peça alargada, porque a primeira camada é esmagada contra a mesa. Corrige-se com Elephant foot compensation.

**Extrusion multiplier:** o multiplicador de extrusão do filamento. 1,0 é o fluxo nominal; menos que isso subextrui, mais que isso sobreextrui.

**Fatiar (slice):** transformar o modelo 3D em camadas e gerar o G-code que a impressora executa.

**Filamento (filament):** o plástico em fio que alimenta a impressora. PLA, PETG, ABS, ASA, TPU e PA são os mais comuns (Capítulo 3.8).

**Flow rate:** o fluxo de plástico que sai do bico, em mm³/s. O limite é a velocidade volumétrica máxima.

**Fuzzy skin:** a textura áspera aplicada na superfície da peça, imitando grip ou lixa.

**G-code:** a linguagem de comandos que a impressora executa (mover, extrudar, aquecer). O fatiador gera o G-code a partir do modelo.

**Input Shaper:** a compensação de vibração do firmware, que permite acelerar forte sem ondular as paredes.

**Ironing:** o alisamento do topo com o bico quente, sem extrudir quase nada.

**MMU3:** o acessório multimaterial da Prusa, que alimenta até 5 filamentos na mesma impressora.

**Perímetro (perimeter):** as paredes da peça — as linhas que formam o contorno de cada camada.

**Plater:** a mesa do PrusaSlicer — a tela onde os modelos são organizados antes de fatiar.

**Preenchimento (infill):** o interior da peça. A densidade e o padrão definem a resistência e o custo.

**Pressure equalizer:** a compensação de pressão no bico durante acelerações (o equivalente ao pressure advance).

**Prusament:** a marca de filamentos da Prusa Research, usada como referência nos perfis do programa.

**Raft:** a base completa impressa sob a peça, para peças que não grudam de jeito nenhum na mesa.

**Retração (retraction):** o recuo do filamento quando o bico viaja sem extrudir, para não deixar fios.

**Skirt (saia):** o contorno impresso ao redor da peça antes de começar, para purgar o bico.

**Stringing:** os fios finos de plástico entre as partes da peça, causados por retração curta ou temperatura alta.

**Suporte (support):** a estrutura que sustenta as partes impressas no ar. Pode ser normal, snug ou orgânico.

**Torre de purga (wipe tower):** a torre impressa ao lado da peça multimaterial, para limpar o bico a cada troca de cor.

**Warping:** o empenamento da peça — os cantos levantam da mesa ao esfriar.

**Z-hop:** o levantamento do bico durante os deslocamentos, para não raspar na peça.

**Z-offset:** a distância entre o bico e a mesa na primeira camada. Afeta a aderência de tudo.

---

**Arachne:** o gerador de perímetros padrão do PrusaSlicer — varia a largura da linha para preencher paredes de espessura irregular (Capítulo 4.8).

**Cold pull:** a limpeza do bico por tração a frio — esquenta, empurra filamento, esfria e puxa, trazendo a sujeira grudada (ficha 11.7).

**Delaminação:** a separação entre camadas — a peça quebra entre duas camadas por temperatura baixa ou velocidade alta (ficha 11.13).

**Encaixe:** a junção de duas peças impressas — com folga calculada para entrar justa, com pressão ou solta (Capítulo 5.14).

**Filamento abrasivo:** filamento com fibra de carbono, fibra de vidro ou pigmento brilhante — desgasta bicos de latão e pede bico de aço (Capítulo 8.16).

**Ghosting:** o mesmo que ringing — ondulações na parede que repetem o desenho da peça (ficha 11.14).

**Loadcell:** o sensor de força do Nextruder da MK4S — mede a pressão na primeira camada e faz o nivelamento automático da mesa.

**Mesh Bed Leveling:** o nivelamento da mesa por malha — a impressora mede a altura da mesa em vários pontos e compensa o desnível (ficha 11.19).

**Nextruder:** o extrusor direct-drive da MK4S, com Loadcell e bico high-flow.

**PEI:** o revestimento da placa de aço da MK4S — a superfície onde a peça gruda. Placa PEI lisa para PLA, texturizada para PETG.

**Scarf seam:** a costura em lenço (modo Expert) — sobrepõe o início e o fim da camada, quase invisível em cilindros (Capítulo 9.2).

**Spiral vase:** o modo vaso em espiral — uma parede contínua, sem costura, topo ou preenchimento (Capítulo 9.7).

**Tolerância:** a diferença aceitável entre o modelo e a peça impressa — e a folga calculada para encaixes (Capítulo 5.14).

**Torre de temperatura:** o modelo de teste com vários andares, cada um impresso a uma temperatura diferente (Capítulo 8.7).

**Volumetric flow:** o fluxo volumétrico — quanto plástico o bico derrete por segundo, em mm³/s (Capítulo 7.6).

**Emboss:** a ferramenta de texto em relevo do PrusaSlicer — grava texto na peça (Capítulo 9.13).

**Filamento translúcido:** filamento que deixa a luz passar — usado em luminárias e peças decorativas (Projeto 12).

**Input Shaper (IS):** a compensação de vibração do firmware (Capítulo 7.14).

**Lote:** um conjunto de peças iguais impressas juntas — o tempo por peça cai, mas o risco sobe (Capítulo 12.13).

**M600:** o comando de troca de filamento — a impressora pausa e espera você trocar o rolo (Capítulo 10.12).

**Modo sequencial:** imprimir um objeto inteiro antes de passar ao próximo (Capítulo 9.6).

**Pintura multimaterial:** pintar as cores direto no modelo, com a ferramenta Paint-on (Capítulo 10.4).

**Placa PEI:** a placa de aço da MK4S — lisa para PLA, texturizada para PETG.

**Torre de purga:** a torre impressa ao lado da peça multimaterial, para limpar o bico a cada troca (Capítulo 10.3).

**Vaso em espiral:** o mesmo que Spiral vase — uma parede contínua, sem costura, topo ou preenchimento (Capítulo 9.7).

# Apêndice C — Menus e atalhos

## Menu File

| Item | O que faz |
|---|---|
| New Project | Novo projeto vazio |
| Open Project | Abrir um projeto .3mf |
| Save Project / Save Project As | Salvar o projeto (.3mf) |
| Import | Importar modelo (STL, OBJ, 3MF, STEP) |
| Export → Export G-code | Exportar o G-code fatiado |
| Export → Export Config Bundle | Exportar todos os perfis (.ini) |
| Export → Export Config | Exportar o perfil atual |
| Recent Projects | Projetos recentes |

## Menu Edit

| Item | O que faz |
|---|---|
| Undo / Redo | Desfazer / refazer a última ação |
| Copy / Paste | Copiar / colar o objeto selecionado |
| Delete | Apagar o objeto selecionado |
| Select all | Selecionar todos os objetos da mesa |
| Variable layer height | Altura de camada variável no objeto |

## Menu Window

| Item | O que faz |
|---|---|
| Plater / Print Settings / Filament Settings / Printer Settings | Trocar de aba |
| 3D / Preview | Alternar entre a mesa e a pré-visualização |

## Menu View

| Item | O que faz |
|---|---|
| Top / Front / Side | Vistas ortográficas da mesa |
| Isometric | Vista isométrica |
| Zoom in / out | Aproximar / afastar a vista |
| Show / hide grid | Mostrar ou esconder a grade da mesa |

## Menu Configuration

| Item | O que faz |
|---|---|
| Configuration Wizard | Assistente de impressoras e filamentos |
| Preferences | Preferências globais (modo, G-code binário) |
| Check for updates | Verificar atualizações de perfis e do programa |

## Atalhos de teclado

| Atalho | O que faz |
|---|---|
| Ctrl+I | Adicionar modelo |
| Ctrl+S | Salvar projeto (.3mf) |
| Ctrl+G | Exportar G-code |
| Ctrl+Z / Ctrl+Shift+Z | Desfazer / refazer |
| Ctrl+C / Ctrl+V | Copiar / colar objeto |
| Delete | Apagar o objeto selecionado |
| M / R / S | Move / Rotate / Scale (gizmos) |
| F | Place on Face |
| C | Cut |
| A | Arrange |
| 0 / 1 / 2 | Vista isométrica / topo / frente |
| Ctrl+P | Preferências |
| Shift+arrastar | Mover a peça no plano da mesa |

## Abas do editor de impressão (Print Settings)

| Categoria | Contém |
|---|---|
| Layers and perimeters | Altura de camada, perímetros, topo e base, costura |
| Infill | Densidade, padrão, camadas sólidas |
| Skirt and brim | Saia, brim e raft |
| Support material | Suportes: tipo, ângulo, contato |
| Speed | Velocidades, aceleração, fluxo volumétrico |
| Multiple extruders | Troca de filamento, torre de purga |
| Advanced | Largura de extrusão, pontes, ironing, fuzzy skin |
| Output options | Nome do arquivo, G-code binário, miniaturas |
| Notes | Anotações livres sobre o perfil |
| Dependencies | Perfis de impressora e filamento compatíveis |

## Abas do editor de filamento (Filament Settings)

| Categoria | Contém |
|---|---|
| Filament | Tipo, fabricante, densidade, preço, temperaturas |
| Cooling | Ventilador, tempo mínimo por camada |
| Advanced | Multiplicador de extrusão, retração, Z-hop |
| Multimaterial | Volumes de purga e torre de purga |
| Notes | Anotações livres sobre o rolo |
| Dependencies | Perfis de impressora dependentes |

## Abas do editor de impressora (Printer Settings)

| Categoria | Contém |
|---|---|
| General | Mesa, altura máxima, bico, firmware, limites |
| Custom G-code | G-code de início, fim, troca de camada e de ferramenta |
| Extruder 1 | Diâmetro do bico, retração, Z-hop, ventoinha |
| Notes | Anotações livres sobre a impressora |
| Dependencies | Perfis de impressão e filamento compatíveis |

## | Item | O que faz |
|---|---|
| PrusaSlicer Help / Manual | Abre o manual online (help.prusa3d.com) |
| Check for updates | Verificar atualizações de perfis e do programa |
| About PrusaSlicer | A versão do programa e os créditos |

## | Item | O que faz |
|---|---|
| Add / Arrange / Delete All | Adicionar, organizar e apagar os objetos da mesa |
| Copy / Paste / Select All | Copiar, colar e selecionar os objetos |
| Add settings / Add modifier | Configurações e modificadores por objeto (Capítulo 5.5) |
| Split / Mirror / Fix model | Dividir, espelhar e reparar o objeto |
| Export as STL | Exportar o objeto de volta como STL |

---

*Grátis — CC BY-NC-SA 4.0 — impressao3dbr.com.br*
