<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest"><img src="cover-266kb.webp" alt="Splitcast. Share the sound. Not the earbud. Seulement 266 Ko."></a>
</p>

<p align="center">
  <b>Écoutez le son de votre PC sur huit casques à la fois, avec une appli plus légère que votre selfie.</b>
</p>

<p align="center">
  <a href="https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe"><b>⬇ Télécharger pour Windows (266 Ko)</b></a>
</p>

<p align="center"><sub><a href="../README.md">English</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português</a> · <b>Français</b> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.hi.md">हिन्दी</a> · <a href="README.bn.md">বাংলা</a> · <a href="README.tr.md">Türkçe</a> · <a href="README.vi.md">Tiếng&nbsp;Việt</a> · <a href="README.id.md">Bahasa&nbsp;Indonesia</a> · <a href="README.ru.md">Русский</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a></sub></p>

## 266 Ko. C'est tout.

<img src="size.svg" width="640" alt="Taille du téléchargement : Splitcast 266 KB, Voicemeeter 44 MB, WaveSync 51 MB">

Un seul fichier. Pas d'installateur, pas de pilote, pas de redémarrage, pas de compte.

## Soirée film, sans partager un écouteur

Un ordinateur portable, deux personnes et deux casques. Windows n'envoie le son qu'à un seul. Splitcast l'envoie aux deux,
ou aux huit.

- 🎧 **Tous les casques.** Bluetooth, filaire ou USB, de n'importe quelle marque.
- 🎚️ **Chacun son volume.** Fort pour vous, doux pour les autres.
- ⏱️ **Tous ensemble.** Personne n'entend la chute avant les autres.
- 🌙 **Pièce silencieuse.** Coupez le son du PC, les autres continuent d'écouter.
- 🔒 **Privé.** Gratuit, sans compte, et fonctionne hors ligne.
- ⌨️ **Pour tout le monde.** S'utilise au clavier et parle aux lecteurs d'écran.

## Installation

Choisissez la méthode qui vous convient. L'application est la même, et aucune ne demande de droits d'administrateur.

### winget

```powershell
winget install Splitcast.Splitcast
```

Ouvrez ensuite un nouveau terminal et tapez `splitcast`.

### Téléchargement direct

**[Téléchargez Splitcast](https://github.com/23f3003492/splitcast/releases/latest/download/splitcast.exe)** et ouvrez-le. Il n'y a rien à installer.

> [!TIP]
> Windows peut dire qu'il ne reconnaît pas l'application. Il l'affiche pour tout nouveau programme sans certificat payant ;
> cela ne veut pas dire qu'un problème a été trouvé. Choisissez **Informations complémentaires**, puis **Exécuter quand même**.

### Avec un raccourci dans le menu Démarrer

Collez ceci dans PowerShell :

```powershell
irm https://raw.githubusercontent.com/23f3003492/splitcast/main/install.ps1 | iex
```

### Mettre à jour · Désinstaller

| | Mettre à jour | Désinstaller |
|---|---|---|
| **winget** | `winget upgrade Splitcast.Splitcast` | `winget uninstall Splitcast.Splitcast` |

## Trois étapes pour commencer

1. **Ouvrez** Splitcast.
2. **Cochez** toutes les personnes qui écoutent.
3. Appuyez sur **Share**.

## Compatible avec

Si Windows peut lire du son sur un appareil, Splitcast peut le partager avec lui : casques Bluetooth, filaires et USB,
enceintes, et téléviseurs ou écrans en HDMI ou DisplayPort.

**Windows 11, et Windows 10 à partir de la version 1607**, en 64 bits. Nous l'avons testé sous Windows 11 avec des écouteurs
Bluetooth, des haut-parleurs intégrés et FxSound. Vous avez autre chose ?
**[Dites-nous comment ça marche](https://github.com/23f3003492/splitcast/issues/new?template=device.yml)**.

## Quelque chose ne va pas ?

- **Le son est en retard sur l'image :** choisissez un des casques comme sortie de Windows, et partagez avec les autres.
- **L'un entend avant l'autre :** appuyez sur **Sync** sur sa ligne et déplacez le curseur jusqu'à ce que ça coïncide.
- **On dirait un appel téléphonique :** une appli utilise le micro du casque. Dans **Paramètres → Système → Son → Entrée**, choisissez le
  micro du PC.
- **Le casque n'est pas dans la liste :** vérifiez qu'il est connecté à Windows, et non à votre téléphone.

Pour plus d'aide, consultez le [guide complet](troubleshooting.md) (en anglais) ou [signalez un problème](https://github.com/23f3003492/splitcast/issues/new/choose). Vous pouvez
écrire en français.

Si Splitcast a sauvé votre soirée film, une ⭐ aide les autres à le trouver.

<sub>[Licence MIT](../LICENSE). Une erreur de traduction ? Dites-le-nous.</sub>
