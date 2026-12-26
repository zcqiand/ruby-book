# Ruby de cero a la práctica de proyectos - Listados de código

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [Deutsch](README.de.md) | Español

## Sobre este libro

Este es un libro introductorio y práctico de Ruby y Rails dirigido a lectores sin conocimientos de programación. Adopta la estructura en dos etapas «fundamentos del lenguaje + proyectos progresivos», ya probada en *Python Crash Course*, y lleva el subtítulo «Fundamentos del lenguaje × 7 proyectos progresivos». Te acompaña desde la primera línea de código hasta crear por tu cuenta herramientas de línea de comandos, scripts de gestión de datos y aplicaciones web utilizables, con un portafolio que puedes incluir directamente en tu currículum.

El libro se basa en la línea de versiones Ruby 3.3+ / Ruby 4.0 y sigue la dirección promovida oficialmente por Ruby. La primera parte (capítulos 1-20) explica de forma sistemática los fundamentos del lenguaje: preparación del entorno de desarrollo, variables y constantes, cadenas, arrays y hashes, flujo de control, métodos y cierres, expresiones regulares, operaciones de archivos e IO, manejo de errores, clases y objetos, módulos y Mixin, metaprogramación, pruebas unitarias y gestión de Gem. La segunda parte (capítulos 21-40) se materializa en siete proyectos completos de complejidad progresiva: Todo CLI → juego de adivinar números → gestión de contactos → blog con Sinatra → aplicación social con Rails → API de comercio electrónico → despliegue en Alibaba Cloud, cubriendo toda la cadena desde herramientas de línea de comandos hasta aplicaciones web y el despliegue en la nube.

Este libro es adecuado para principiantes sin base de programación que quieran hacer de Ruby su primer lenguaje; desarrolladores con experiencia en Python, JavaScript, Java u otros lenguajes que quieran ponerse al día con Ruby/Rails rápidamente; personas que quieren pasarse al desarrollo web pero no saben por dónde empezar; y aficionados interesados en la sintaxis concisa y la metaprogramación de Ruby.

## Características del libro

**Primera, versiones actuales y un sistema completo.** El libro se fija en la línea Ruby 3.3+ / Ruby 4.0 y cubre el mapa completo de conocimientos desde la sintaxis básica hasta el desarrollo web y la metaprogramación; no se queda en versiones obsoletas.

**Segunda, impulsado por proyectos progresivos.** Los siete proyectos progresivos avanzan desde herramientas de línea de comandos hasta aplicaciones web y el despliegue en la nube; la dificultad sube paso a paso y la sensación de logro se renueva de forma constante. Al terminar te llevas un portafolio que puedes incluir directamente en tu currículum: adiós al «aprender y olvidar».

**Tercera, impulsado por un marco de decisiones.** Symbol vs String, include vs extend, bloques y Proc: el libro no solo explica sintaxis, sino también la razón de ingeniería detrás de cada elección, para que el lector tome decisiones razonables en proyectos reales.

**Cuarta, el código es documentación.** Cada archivo de código corresponde a un "代码清单 N-M" (Listado N-M) numerado explícitamente en el libro; el nombre del archivo incluye el número de capítulo y un resumen del contenido, de modo que puedes volver directamente al contexto en el capítulo correspondiente. La legibilidad prima sobre lo efectista.

## Repositorios de ejemplo

| Repositorio | Descripción |
| :--- | :--- |
| [ruby-book](https://github.com/zcqiand/ruby-book) @ v1.0.0-20261002 | Repositorio con los listados de código de todo el libro basado en Ruby 3.3+ / Ruby 4.0; cubre los fundamentos del lenguaje y los siete proyectos progresivos (Todo CLI → juego de adivinar números → gestión de contactos → blog con Sinatra → aplicación social con Rails → API de comercio electrónico → despliegue en Alibaba Cloud), y cada listado es un script ejecutable de forma independiente |

> El repositorio de código adjunto sigue la convención de nombres "代码清单 N-M" (Listado N-M), tiene la etiqueta congelada y, tras clonarlo, permite ejecutar y verificar cada listado uno a uno.

## Sobre los listados de código

Todos los listados de código del libro se recogen en este directorio y corresponden a los bloques de título "代码清单 N-M" (Listado N-M) del manuscrito.

### Entorno de ejecución

```bash
# Requisitos de entorno: Ruby 3.3+ (línea de versiones del libro: Ruby 3.3+ / Ruby 4.0)
ruby --version
# Ejecutar un único archivo de listado: cada listado es un script Ruby independiente y puede ejecutarse directamente tras clonar este repositorio
ruby src/代码清单2-1_*.rb
# Los capítulos de práctica de proyectos (capítulos 21-40) dependen de Gem de terceros; entra en el directorio del proyecto correspondiente e instala primero las dependencias
bundle install
```

### Estructura de directorios

```
src/
├── 代码清单1-* … 代码清单40-*   # Capítulos 1-40, 496 archivos de listados en total (con nombre «代码清单N-M_ 描述.扩展名», es decir, ListingN-M_description.ext)
└── extracted_code_manifest.json   # Índice de todos los listados (title/lang/chapter_file/line/extracted_file/source)
```
