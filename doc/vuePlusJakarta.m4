m4_dnl vim:spell spelllang=de,en syntax=off

m4_changequote(`[[', `]]')
m4_define(M4_SRC_DIR,../src)

m4_ifelse([[Init Parameter aus https://mermaid-js.github.io/mermaid/#/./Setup]])
m4_define(M4_MERMAID,
m4_ifdef([[M4_GITHUB]],```mermaid,```{.mermaid format=svg loc=bilder filename="$1"})
$2```)

m4_define(M4_BILD,
![$1][[(]]m4_ifdef([[M4_GITHUB]],doc/bilder/$2[[[[)]]]],bilder/$2[[[[)]]]]{.zoomable width=600px})
)


m4_ifdef([[M4_GITHUB]],,
---
title: Tutorial Vue und Jakarta EE
author:  Bernhard Donaubauer 
date: 
---
)

Die Quellen und die Doku sind auf [https://github.com/dumischbaenger/vuePlusJakarta](https://github.com/dumischbaenger/vuePlusJakarta) zu finden.

# Vorwort

In diesem Repository ist meine Version des Tutorials _Full-Stack Web Development with Jakarta EE and Vue.js_.

# Vue

## Vorbereitungen

Um mit _Vue_ beginnen zu können, brauchen wir zuerst _node_, _npm_, _Vue CLI_ und _VS Code_.

### _node_ und _npm_ installieren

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


### _Vue CLI_ installieren

```
npm install -g @vue/cli
vue --version
3.7.0
```

### _Visual Studio Code_ installieren

Das RPM Paket kann von https://code.visualstudio.com/ kopiert werden.


```
dnf install code-1.107.0-1765353617.el8.x86_64.rpm
```

# Vue

# Vue Projekt 

## Vue Projekt erzeugen

Der Assistent zum Anlegen eines neuen Projekts kann so aufgerufen werden:

```
vue ui
```

## Vue Projekt kompilieren

### Dependencies nachladen

Damit die Dependencies installiert werden wechselt man in das
Projektverzeichnis und ruft `npm install` auf.

Dabei kam es bei mir zu Dependency Conflicts wie:

```
npm install
npm error code ERESOLVE
npm error ERESOLVE could not resolve
npm error
npm error While resolving: @vue/eslint-config-standard@6.1.0
npm error Found: eslint-plugin-vue@8.7.1
npm error node_modules/eslint-plugin-vue
npm error   dev eslint-plugin-vue@"^8.0.3" from the root project
npm error   peer eslint-plugin-vue@"^8.0.1" from @vue/eslint-config-typescript@9.1.0
npm error   node_modules/@vue/eslint-config-typescript
npm error     dev @vue/eslint-config-typescript@"^9.1.0" from the root project
npm error
npm error Could not resolve dependency:
npm error peer eslint-plugin-vue@"^7.0.0" from @vue/eslint-config-standard@6.1.0
npm error node_modules/@vue/eslint-config-standard
npm error   dev @vue/eslint-config-standard@"^6.1.0" from the root project
npm error
npm error Conflicting peer dependency: eslint-plugin-vue@7.20.0
npm error node_modules/eslint-plugin-vue
npm error   peer eslint-plugin-vue@"^7.0.0" from @vue/eslint-config-standard@6.1.0
npm error   node_modules/@vue/eslint-config-standard
npm error     dev @vue/eslint-config-standard@"^6.1.0" from the root project
npm error
npm error Fix the upstream dependency conflict, or retry
npm error this command with --force or --legacy-peer-deps
npm error to accept an incorrect (and potentially broken) dependency resolution.
npm error
npm error
npm error For a full report see:
npm error /home/bdonauba/.npm/_logs/2025-12-13T16_57_51_001Z-eresolve-report.txt
npm error A complete log of this run can be found in: /home/bdonauba/.npm/_logs/2025-12-13T16_57_51_001Z-debug-0.log
```

Hier werden Lösungen erwähnt:

* https://github.com/vuejs/eslint-plugin-vue/issues/1931
* https://stackoverflow.com/questions/76139924/eslint-dependency-conflicts-in-vuejs3-app
* https://stackoverflow.com/questions/74075945/conflicting-peer-dependancy-eslint-plugin-vue7-20-0
* https://github.com/vuejs/eslint-config-standard/issues/24
* https://github.com/vuejs/vue-cli/issues/7274

# Änderungen 

## Doku

m4_esyscmd([[git log --pretty='format:~~~%n%as %an %s%n%n%b%n~~~%n' vuePlusJakarta.m4 | sed -e '/^ *$/d']])


m4_ifelse([[

## Docker

m4_esyscmd([[git log --pretty='format:~~~%n%as %an %s%n%n%b%n~~~%n' ../docker | sed -e '/^ *$/d']])

## Maschinenscripte

m4_esyscmd([[git log --pretty='format:~~~%n%as %an %s%n%n%b%n~~~%n' ../maschinenscripte | sed -e '/^ *$/d']])

]])

