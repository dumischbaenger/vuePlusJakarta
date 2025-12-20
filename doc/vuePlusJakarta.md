









---
title: Tutorial Vue und Jakarta EE
author:  Bernhard Donaubauer 
date: 
---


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





