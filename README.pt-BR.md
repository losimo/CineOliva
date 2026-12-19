# CineOliva · Baixador de vídeos para Windows e macOS

[![Última versão](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![Licença: GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](#baixar) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](#baixar) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

Um aplicativo de desktop para baixar vários vídeos de uma vez, do YouTube e de mais de 1.800 outros sites. Cole os links, marque vídeo ou áudio e clique em **Baixar**. Nada para configurar e nada de linha de comando: na primeira vez que você o abre, ele instala sozinho o que precisa.

Ele usa o [yoinks](https://github.com/pablostanley/yoinks) e o motor dele, [yt-dlp](https://github.com/yt-dlp/yt-dlp) + [FFmpeg](https://ffmpeg.org).

![O aplicativo no macOS, em português](docs/captures/pt.png)

## O que ele faz

- Um link por linha. A primeira coluna mostra o **título** de cada vídeo, para você ver o que já adicionou e o que falta.
- Em cada linha, marque **Vídeo** (sempre na melhor qualidade disponível, MP4) e/ou **Áudio** (MP3).
- Marque ou desmarque uma coluna inteira de uma vez.
- Escolha uma **pasta** para cada linha, ou uma para todas. Se ficar vazia, os arquivos vão para **Downloads**.
- Os links do YouTube são limpos automaticamente: `…watch?v=XXXX&list=…&index=3` vira `…watch?v=XXXX`.
- **Links copiados entram sozinhos.** Enquanto o aplicativo estiver aberto, cada link de vídeo que você copiar do YouTube, Vimeo, TikTok, Instagram, X e outros sites conhecidos vai direto para a lista. Os outros links não entram sozinhos, para a lista não ficar bagunçada, mas você continua podendo colá-los manualmente. Dá para desativar na caixa **Adicionar links copiados**.
- **Avisa quando há uma nova versão.** Ao abrir, o aplicativo consulta o GitHub; se houver uma versão mais nova, aparece um link no rodapé da janela. Ele não baixa nem altera nada sozinho.
- O mesmo aplicativo, com o mesmo funcionamento, no Windows 11 e no macOS (Apple Silicon e Intel).

## Baixar

Acesse **[Releases](https://github.com/losimo/CineOliva/releases/latest)** e baixe:

| Sistema | Arquivo |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13 ou posterior | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## Na primeira vez

O aplicativo ainda não tem assinatura digital, por isso o sistema mostra um aviso na primeira vez que você o abre.

**Windows:** clique com o botão direito em `DescarregadorVideos.exe` → **Propriedades** → marque **Desbloquear** → **OK**. Se aparecer "O Windows protegeu o computador": **Mais informações → Executar assim mesmo**.

**macOS:**
1. Descompacte o arquivo e arraste o aplicativo para **Aplicativos**.
2. Abra-o. O macOS diz que não consegue verificar o desenvolvedor.
3. Vá em **Ajustes do Sistema → Privacidade e Segurança** e, lá embaixo, clique em **Abrir Mesmo Assim**.

Ou, pelo Terminal: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Depois, o aplicativo prepara as dependências sozinho. Você acompanha tudo no registro na parte de baixo da janela:

| | Windows | macOS |
|---|---|---|
| Node.js 18 ou posterior | `winget` ou o instalador oficial (pede permissão de administrador) | Baixado em `~/Library/Application Support/CineOliva` (sem senha) |
| yoinks | `npm install -g yoinks` | `npm install -g yoinks` (ou na pasta do aplicativo, se a global não for sua) |
| yt-dlp | `%USERPROFILE%\.yoinks\bin` | `~/.yoinks/bin` (as mesmas pastas que o yoinks usa) |
| FFmpeg | Vem com o yoinks (`ffmpeg-static`) | Vem com o yoinks (`ffmpeg-static`) |

Tudo é baixado da fonte oficial. O yt-dlp se atualiza toda vez que você abre o aplicativo, e é isso que mantém o YouTube funcionando.

## Como usar

| Para... | Faça assim |
|---|---|
| Adicionar links | Copie-os (um por linha) e clique em **Enganxar URL** (colar), ou pressione Ctrl+V (Windows) / ⌘V na lista (Mac). Você também pode digitá-los. |
| Escolher vídeo ou áudio | Marque as caixas de cada linha. Clique no cabeçalho **Vídeo** ou **Àudio** para mudar a coluna inteira. |
| Escolher a pasta | Um nome (`Shows`) cria `Downloads/Shows`. Um caminho completo (`D:\Vídeos`, `/Volumes/Disco/Vídeos`) é usado do jeito que está. |
| Baixar | **Descarregar** (baixar). A coluna **Estat** (status) mostra a porcentagem, a velocidade e o resultado. |

> No Mac, o aplicativo usa o idioma do sistema. No Windows, por enquanto, ele está em catalão (as traduções chegam em uma versão futura), por isso os nomes dos botões nesta tabela são os catalães.

> **Vídeos 4K no Mac:** a melhor qualidade do YouTube costuma ser AV1 ou VP9, que o QuickTime nem sempre consegue abrir. Use o [IINA](https://iina.io) ou o [VLC](https://www.videolan.org).

## Idiomas

O aplicativo (no Mac) e esta página estão disponíveis em 18 idiomas. Eles foram traduzidos para alcançar mais gente e facilitar o uso, não como um trabalho acabado: sugestões e correções são muito bem-vindas, assim como falantes nativos que queiram cuidar de um idioma. Veja [Contributing](CONTRIBUTING.md#translations).

## Problemas comuns

- **"A execução de scripts foi desabilitada neste sistema"** (npm no Windows): o aplicativo não depende disso e, além do mais, corrige o problema para o seu usuário.
- **`EACCES` ao instalar com o npm** (Mac): o aplicativo instala o yoinks na própria pasta dele.
- **Um download do YouTube falha:** quase sempre é porque o yt-dlp está desatualizado. Feche o aplicativo e abra de novo para ele se atualizar.
- **O antivírus apaga o `yt-dlp.exe`:** é um falso positivo comum. Adicione uma exceção para `%USERPROFILE%\.yoinks\bin`.
- **Registro para diagnóstico:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

Se ainda não funcionar, [abra uma issue](https://github.com/losimo/CineOliva/issues/new/choose) e anexe o registro.

## Por que não rodar o `yoinks` diretamente?

O yoinks (v0.3.1) é interativo: você escolhe o formato pelo teclado, e ele ainda não tem opções para automatizar isso (`--best`, `--mp3` e `-o pasta` estão no roteiro dele). Por isso o aplicativo o instala e usa diretamente o motor dele (yt-dlp + FFmpeg), com as opções de melhor qualidade e de pasta.

## Compilar você mesmo

**Windows** (`windows/`): clique duas vezes em `Compilar-EXE.bat`, que usa o compilador C# que vem com o Windows. Ou, com o .NET SDK em qualquer sistema:

```
dotnet build windows/exe/Descarregador.csproj -c Release -o windows/bin-build
```

**macOS** (`macos/`): basta ter o Xcode ou as Command Line Tools (`xcode-select --install`):

```
./macos/build-app.sh        # cria macos/dist/Descarregador de vídeos.app e o .zip
```

## Use de forma legal

Respeite os direitos autorais e os termos de uso de cada plataforma. Baixe apenas conteúdo que você tem o direito de guardar: seus próprios vídeos, conteúdo com licença livre ou conteúdo cujo dono permita. O aplicativo não burla DRM nem qualquer outra proteção contra cópia.

## Contribuir

Relatos de bugs, traduções e correções são bem-vindos. Leia o [guia de contribuição](CONTRIBUTING.md) e o [código de conduta](CODE_OF_CONDUCT.md) (em inglês). Para relatar uma vulnerabilidade, consulte a [política de segurança](SECURITY.md) em vez de abrir uma issue pública.

## Licença

- Código: [GNU General Public License v3.0 ou posterior](LICENSE). Você pode usar, estudar, compartilhar e modificar. Se distribuir uma versão modificada, ela deve continuar com a mesma licença e acompanhada do código-fonte.
- Documentação e ícone do aplicativo: [CC BY-SA 4.0](LICENSE-DOCS).

## Marcas

YouTube é uma marca da Google LLC. O CineOliva é um projeto independente, sem vínculo com o Google, o YouTube ou os autores do yoinks, do yt-dlp ou do FFmpeg, nem endossado por eles. Os nomes deles são usados apenas para dizer com o que o aplicativo funciona.

## Créditos

O aplicativo não inclui nenhum destes programas: ele os baixa das fontes oficiais na primeira vez que você o abre.

- [yoinks](https://github.com/pablostanley/yoinks), de Pablo Stanley (MIT)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense)
- [FFmpeg](https://ffmpeg.org), por meio do [ffmpeg-static](https://github.com/eugeneware/ffmpeg-static) (LGPL/GPL)
- [Node.js](https://nodejs.org) (MIT)

## Apoio

Se o aplicativo for útil para você, pode me [pagar um café ☕](https://buymeacoffee.com/albertsimo).
