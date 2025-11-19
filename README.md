# Compilador para el lenguaje cES

Este proyecto implementa las fases de análisis léxico y sintáctico de un compilador para el lenguaje cES, una variante educativa de C con palabras reservadas en español. Desarrollado como parte de la asignatura Procesadores del Lenguaje I (UNED, curso 2021-2022).

## 🛠️ Características principales

- Analizador Léxico: Desarrollado con JFlex, reconoce tokens, comentarios anidados y gestiona errores léxicos.

- Analizador Sintáctico: Implementado con CUP, define la gramática LALR del lenguaje y reporta errores sintácticos.

- Lenguaje cES: Soporte para declaraciones de constantes, variables, funciones, vectores y estructuras de control (si, mientras, alternativas).

## 📁 Estructura del proyecto
El proyecto sigue la arquitectura especificada por la asignatura:

/src - Código fuente del compilador (scanner, parser)

/doc/specs - Especificaciones JFlex (scanner.flex) y CUP (parser.cup)

## 🚀 Uso
El compilador procesa archivos fuente .ces, detectando y reportando errores léxicos y sintácticos. Para programas válidos, confirma la ausencia de errores.
