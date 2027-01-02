<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Só 266 KB."></a>
</p>

<p align="center">
  <b>Ouça o som do seu PC em até oito fones ao mesmo tempo, com um app menor que a sua selfie.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Baixar para Windows (266 KB)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <b>Português</b> · <a href="README.fr.md">Français</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 KB. É só isso.

<img src="size.svg" width="640" alt="Tamanho do download: Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Um único arquivo. Sem instalador, sem drivers, sem reiniciar e sem conta.

## Noite de filme, sem dividir o fone

Um notebook, duas pessoas e dois fones. O Windows só envia o som para um deles. O Splitcast envia para os dois, ou para
os oito.

- 🎧 **Qualquer fone.** Bluetooth, com fio ou USB, de qualquer marca.
- 🎚️ **Cada um com seu volume.** Alto para você, baixo para os outros.
- ⏱️ **Todos juntos.** Ninguém ouve a piada antes da hora.
- 🌙 **Quarto em silêncio.** Deixe o PC mudo e os outros continuam ouvindo.
- 🔒 **Privado.** Grátis, sem conta e funciona offline.
- ⌨️ **Para todos.** Funciona pelo teclado e fala com leitores de tela.

## Instalação

Escolha a opção que preferir. O app é o mesmo, e nenhuma precisa de permissão de administrador.

### winget

```powershell
winget install Splitcast.Splitcast
```

Depois abra um novo terminal e digite `splitcast`.

### Download direto

**[Baixe o Splitcast](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** e abra. Não é preciso instalar nada.

> [!TIP]
> O Windows pode dizer que não reconhece o app. Isso aparece em qualquer programa novo sem um certificado pago; não quer
> dizer que algo foi encontrado. Escolha **Mais informações** e depois **Executar assim mesmo**.

### Com atalho no menu Iniciar

Cole isto no PowerShell:

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Atualizar · Desinstalar

| | Atualizar | Desinstalar |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## Comece em três passos

1. **Abra** o Splitcast.
2. **Marque** todos que vão ouvir.
3. Clique em **Share**.

## Funciona com

Se o Windows consegue tocar som em um aparelho, o Splitcast consegue compartilhar com ele: fones Bluetooth, com fio e
USB, caixas de som, e TVs e monitores por HDMI ou DisplayPort.

**Windows 11, e Windows 10 a partir da versão 1607**, de 64 bits. Testamos no Windows 11 com fones Bluetooth, alto-falantes
embutidos e FxSound. Usa outra coisa?
**[Conte como funcionou](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## Algo não está certo?

- **O som está atrasado em relação à imagem:** defina um dos fones como saída do Windows e compartilhe com os outros.
- **Um ouve antes do outro:** clique em **Sync** na linha dele e mova o controle até ficarem iguais.
- **Parece uma ligação telefônica:** um app está usando o microfone do fone. Em **Configurações → Sistema → Som → Entrada**, escolha o
  microfone do PC.
- **O fone não aparece na lista:** veja se ele está conectado ao Windows, e não ao seu celular.

Para mais ajuda, veja o [guia completo](troubleshooting.md) (em inglês) ou [relate um problema](https://github.com/23f3003492/splitcast/issues/new/choose). Você pode escrever
em português.

Se o Splitcast salvou sua noite de filme, uma ⭐ ajuda outras pessoas a encontrá-lo.

<sub>[Licença MIT](../LICENSE). Achou um erro na tradução? Avise a gente.</sub>
