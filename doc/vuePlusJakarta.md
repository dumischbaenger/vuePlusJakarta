









---
title: Tutorial Vue und Jakarta EE
author:  Bernhard Donaubauer 
date: 
---


Die Quellen und die Doku sind auf [https://github.com/dumischbaenger/vuePlusJakarta](https://github.com/dumischbaenger/vuePlusJakarta) zu finden.

# Vorwort

In diesem Repository ist meine Version des Tutorials _Full-Stack Web Development with Jakarta EE and Vue.js_.

# Vorbereitungen


Um mit _Vue_ beginnen zu können, brauchen wir zuerst _node_, _npm_, _Vue CLI_ und _VS Code_.

## _node_ und _npm_ installieren

Für eine einfache und flexible Bereitstellung von _node_ benutzt man am einfachsten
_nvm_.


```
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash

nvm --version
0.40.3

nvm install 11.3
nvm use 11.3
node --version
v11.3.0

npm --version
6.4.1
```

Um sich anzuzeigen welche node - Versionen installiert sind kann man diesen Befehl nutzen:

```
nvm list
       v24.11.1
->       system
default -> 11.3.0 (-> N/A)
iojs -> N/A (default)
unstable -> N/A (default)
node -> stable (-> v24.11.1) (default)
stable -> 24.11 (-> v24.11.1) (default)
lts/* -> lts/krypton (-> N/A)
lts/argon -> v4.9.1 (-> N/A)
lts/boron -> v6.17.1 (-> N/A)
lts/carbon -> v8.17.0 (-> N/A)
lts/dubnium -> v10.24.1 (-> N/A)
lts/erbium -> v12.22.12 (-> N/A)
lts/fermium -> v14.21.3 (-> N/A)
lts/gallium -> v16.20.2 (-> N/A)
lts/hydrogen -> v18.20.8 (-> N/A)
lts/iron -> v20.19.6 (-> N/A)
lts/jod -> v22.21.1 (-> N/A)
lts/krypton -> v24.12.0 (-> N/A)
```

Um eine andere Version von node zu nützen kann man diesen Befehl nutzen:

```
nvm use node
Now using node v24.11.1 (npm v11.6.2)
```

Mit dem obrigen Befehl wird die Standard node - Version, in diesem Fall v24.11.1, gewählt.



## _Visual Studio Code_ installieren

Das RPM Paket kann von https://code.visualstudio.com/ kopiert werden.


```
dnf install code-1.107.0-1765353617.el8.x86_64.rpm
```

Neben VS Code sind noch einige Plugins sinnvoll:

* Vue (Official)
* Debugger for Firefox

# Vue

## Vue Projekt erzeugen

### Stubs generieren

Laut der [Vue Website](https://vuejs.org/guide/scaling-up/tooling.html) 
hat _vite_ das vue-cli Package abgelöst.

Ein neues Projekt kann man so erzeugen:

```
npm create vue@latest
```

Was dieser Befehl genau macht kann man [hier](https://stackoverflow.com/questions/57133219/what-is-the-npm-create-command)
sehen.

Neben den _vue_ und _ts_ Dateien wird die Datei _package.json_ erzeugt. Die Datei enthält
diverse Metainfos zum Projekt, die benötigten Module und in der Sektion _scripts_
die Befehle, die durch _npm run_ ausgeführt werden. In meinem Fall sieht die Datei so aus:

```{.json .numberLines}
{
  "name": "vue-project",
  "version": "0.0.0",
  "private": true,
  "type": "module",
  "engines": {
    "node": "^20.19.0 || >=22.12.0"
  },
  "scripts": {
    "dev": "vite",
    "build": "run-p type-check \"build-only {@}\" --",
    "preview": "vite preview",
    "build-only": "vite build",
    "type-check": "vue-tsc --build",
    "lint": "eslint . --fix --cache"
  },
  "dependencies": {
    "vue": "^3.5.25",
    "vue-facing-decorator": "^4.0.1",
    "vue-router": "^4.6.3",
    "vuex": "^4.1.0"
  },
  "devDependencies": {
    "@tsconfig/node24": "^24.0.3",
    "@types/node": "^24.10.1",
    "@vitejs/plugin-vue": "^6.0.2",
    "@vue/eslint-config-typescript": "^14.6.0",
    "@vue/tsconfig": "^0.8.1",
    "eslint": "^9.39.1",
    "eslint-plugin-vue": "~10.5.1",
    "jiti": "^2.6.1",
    "npm-run-all2": "^8.0.4",
    "typescript": "~5.9.0",
    "vite": "^7.3.0",
    "vite-plugin-vue-devtools": "^8.0.5",
    "vue-tsc": "^3.1.5"
  }
}

```


### Dependencies installieren

```
npm install
```

### weitere Dependencies installieren

```
npm install vuex --save
```

### Projekt compilieren und Typescript Fehler finden

Um in einem _vite_ Projekt die Typescript Anteile zu kompilieren
und Fehler anzuzeigen gibt es das Tool _vue-tsc_ aus dem Paket _vite-plugin-checker_.

Um es für ein Projekt zu starten gibt man folgenden Befehl ein:

```{.bash}
npx vue-tsc --noEmit # Achtung liefert keine Fehler!
```

Da bei _vite_-Projekten die Datei _tsconfig.json_ keine Code Check
Regeln enthält, sondern die Datei _tsconfig.app.json_ sie
enthält, muss man _vue-tsc_ so aufrufen:


```{.bash}
npx vue-tsc -p tsconfig.app.json --noEmit
```

Um den Befehl nicht immer vollständig eingeben zu müssen, kann man in
der _scripts_-Sektion von _package.json_ einen Eintrag hinzufügen:

```{.json}
"scripts": {
  "check": "vue-tsc -p tsconfig.app.json --noEmit",
}
```



### Anwendung in der Entwicklungsumgebung ausführen

```
npm run dev

> vue-project@0.0.0 dev
> vite


  VITE v7.3.0  ready in 1278 ms

  ➜  Local:   http://localhost:5173/
  ➜  Network: use --host to expose
  ➜  Vue DevTools: Open http://localhost:5173/__devtools__/ as a separate window
  ➜  Vue DevTools: Press Alt(⌥)+Shift(⇧)+D in App to toggle the Vue DevTools
  ➜  press h + enter to show help
```

### Anwendung bauen und ausführen

#### Build

Was _bpm_ bei diesem Befehl genauh macht kann man in _package.json_ in der Sektion
_scripts_ sehen.

```
npm run build

> vue-project@0.0.0 build
> run-p type-check "build-only {@}" --


> vue-project@0.0.0 build-only
> vite build


> vue-project@0.0.0 type-check
> vue-tsc --build

vite v7.3.0 building client environment for production...
✓ 47 modules transformed.
dist/index.html                      0.43 kB │ gzip:  0.29 kB
dist/assets/AboutView-DhlS7raN.css   0.08 kB │ gzip:  0.10 kB
dist/assets/index-DVB8kM4A.css       4.20 kB │ gzip:  1.29 kB
dist/assets/AboutView-VS4_JuQW.js    0.24 kB │ gzip:  0.21 kB
dist/assets/index-CiFAB84R.js       98.46 kB │ gzip: 38.22 kB
✓ built in 1.84s
```

#### Run Build lokal

Nach dem Build steht das _dist_ Verzeichnis mit der Anwendung zu Verfügung. 
Entrypoint ist dort _index.html_. 
[Hier](https://stackoverflow.com/questions/69317858/vuejs3-vite-how-to-run-production-build) nachzulesen.

```
npm run preview
```

## Debugger einrichten

Um mit _vscode_ das vue - Projekt zu debuggen, muss man das Chrome bzw Firefox Dev Plugin 
installiert haben und dann im Projekt im Menü den Punkt _Run_, _Start Debugging_ wählen.

Macht man das das erste mal für ein Projekt werden durch einen Assistenten ein paar
Auswahlmöglichkeiten gegeben und zum Schluß die Datei _launch.json_ erzeugt.

Diese Datei hat im einfachsten Fall folgenden Inhalt:

```{.json}
{
    // Use IntelliSense to learn about possible attributes.
    // Hover to view descriptions of existing attributes.
    // For more information, visit: https://go.microsoft.com/fwlink/?linkid=830387
    "version": "0.2.0",
    "configurations": [
        {
            "type": "chrome",
            "request": "launch",
            "name": "Launch Chrome against localhost",
            "url": "http://localhost:5173",
            "webRoot": "${workspaceFolder}"
        }
    ]
}
```

Hier wird _vscode_ angewiesen zum Debuggen den Browser Chrom zu starten und
die Anwendung auf dem Localhost Port 5173 zu öffnen. Damit das funktioniert
muss die Anwendung natürlich vorher auf der Kommandozeile gestartet werden.

Der Aufruf erfolgt im _vue_ Projektverzeichnis und sieht so aus:

```console
npm run dev
```

# Vite

## Vite CLI installieren

```
npm install -D vite
```

# Änderungen 

## Doku

~~~
2026-02-26 Bernhard Donaubauer Hinweise zu vite-plugin-checker
~~~
~~~
2026-02-19 Bernhard Donaubauer Typo Chrome als Debugger
~~~
~~~
2026-01-29 Bernhard Donaubauer Hinweise zur package.json Datei
~~~
~~~
2026-01-28 Bernhard Donaubauer Hinweise zu VSCode und Debugger
~~~
~~~
2026-01-20 Bernhard Donaubauer VSCode Plugins hinzu
~~~
~~~
2026-01-15 Bernhard Donaubauer Gliederung der Doku anders
~~~
~~~
2026-01-13 Bernhard Donaubauer npm/vite dev build and preview
~~~
~~~
2025-12-20 Bernhard Donaubauer vue-Projekt mit vite erzeugt und gestartet
~~~
~~~
2025-12-20 Bernhard Donaubauer Hinweise zur Wahl einer node Version
~~~
~~~
2025-12-20 Bernhard Donaubauer vue-cli ist deprecated
vue-cli ist deprecated und durch Vite ersetzt worden.
~~~
~~~
2025-12-10 Bernhard Donaubauer Doku VS Code installation
~~~
~~~
2025-12-10 Bernhard Donaubauer Doku Installation von Node und Vue
~~~
~~~
2025-12-10 Bernhard Donaubauer Rumpf fuer Doku hinzu
~~~


## Code

~~~
2026-02-19 Bernhard Donaubauer add launch.json to repository
~~~
~~~
2026-02-19 Bernhard Donaubauer launch.json mit Chrome als Debugger konfiguriert
~~~
~~~
2026-01-28 Bernhard Donaubauer Buch Seite 62 - VSCode und Debugger funktionieren
~~~
~~~
2026-01-19 Bernhard Donaubauer leeres Projekt
~~~




