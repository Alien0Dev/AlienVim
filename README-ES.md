# AlienVim

AlienVim es una configuración personalizada para Neovim, basada en NvChad como framework principal.

Este repositorio utiliza NvChad como base e importa sus módulos para extender su funcionalidad sin modificar el núcleo.

---

## Base del proyecto

Este proyecto se apoya en:

- NvChad como base principal de configuración
- Importación directa de sus módulos:
    - `require "nvchad.options"`
    - `require "nvchad.mappings"`
- Arquitectura modular para mantener la configuración organizada y extensible

---

## Instalación

### Instalación automática (recomendada)

```
curl -L https://raw.githubusercontent.com/Alien0Dev/AlienVim/main/install.sh | bash
```

---

### Instalación manual

```
git clone https://github.com/Alien0Dev/AlienVim ~/.config/nvimnvim
```

---

## Nota sobre Git

Si clonas el repositorio manualmente, puedes eliminar el historial de Git local si solo deseas usarlo como configuración:

```
rm -rf ~/.config/nvim/.git
```

Esto convierte la configuración en un entorno local independiente.

---

## Estructura basada en NvChad

AlienVim no reemplaza NvChad, sino que lo extiende.

Permite seguir utilizando la estructura estándar de NvChad mientras se añaden configuraciones personalizadas.

---

## Objetivo

- Mantener una configuración limpia y mantenible
- Reducir el tiempo de instalación en nuevas máquinas
- Facilitar la portabilidad entre sistemas
- Aprovechar NvChad sin modificar su núcleo
