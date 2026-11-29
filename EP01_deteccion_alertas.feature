# language: es
@EP01
Característica: Detección semántica y alertas preventivas de amenazas
  Como adulto mayor
  Quiero que VigIA detecte SMS y llamadas sospechosas y me advierta a tiempo
  Para frenar mi impulso antes de caer en una estafa

  @US01
  Esquema del escenario: Clasificar un SMS de un número no agendado según su riesgo
    Dado que VigIA tiene habilitado el permiso de lectura de SMS
    Cuando llega un SMS de un número no agendado con el texto "<mensaje>"
    Entonces el motor semántico lo clasifica con riesgo "<riesgo>"
    Y el resultado se muestra en menos de 1.5 segundos

    Ejemplos:
      | mensaje                                                       | riesgo |
      | Su cuenta será bloqueada hoy, ingrese aquí para evitarlo      | Alto   |
      | Ganaste un premio, confirma tus datos en este enlace          | Alto   |
      | Hola, soy tu sobrino, ¿me haces un depósito urgente?          | Medio  |
      | Tu paquete llegó, revisa el estado de tu pedido               | Bajo   |

  @US01
  Escenario: Reconocer expresiones del español peruano usadas en estafas
    Dado que VigIA tiene habilitado el permiso de lectura de SMS
    Cuando llega un SMS de un número no agendado con una frase propia del español peruano usada en estafas
    Entonces el motor semántico lo clasifica con riesgo "Medio" o "Alto"

  @US02
  Escenario: Evaluar el número de una llamada entrante
    Dado que VigIA tiene habilitados los permisos de llamadas
    Cuando entra una llamada de un número no agendado con reportes previos de estafa
    Entonces VigIA asigna un nivel de riesgo antes de que el usuario conteste
    Y no graba ni analiza el audio de la llamada

  @US03
  Escenario: Mostrar contención activa ante un SMS de alto riesgo
    Dado que un SMS fue clasificado con riesgo "Alto"
    Cuando el SMS llega al celular
    Entonces se muestra una pantalla de advertencia a pantalla completa
    Y la pantalla muestra el texto "Detente: Este mensaje muestra señales de estafa"
    Y la pantalla muestra los botones "Cerrar" y "Verificar antes de actuar"
    Y el mensaje se muestra sin enlaces activos

  @US04
  Escenario: Mostrar advertencia ante una llamada de alto riesgo
    Dado que una llamada entrante fue clasificada con riesgo "Alto"
    Cuando el celular empieza a sonar
    Entonces se muestra una advertencia con los botones "Colgar" y "Verificar antes de actuar" en menos de 3 segundos

  @US04
  Escenario: Permitir contestar pese a la advertencia
    Dado que se muestra la advertencia de una llamada de riesgo "Alto"
    Cuando el usuario presiona "Contestar de todos modos"
    Entonces la llamada se contesta

  @US05
  Esquema del escenario: Explicar el motivo de la alerta en palabras simples
    Dado que VigIA muestra una alerta de riesgo "<riesgo>"
    Cuando el usuario ve la pantalla de la alerta
    Entonces aparece debajo de "¿Por qué?" la frase "<motivo>"
    Y la frase tiene como máximo 12 palabras
    Y la frase no contiene ningún término de la lista "phishing, malware, spoofing, URL, algoritmo"

    Ejemplos:
      | riesgo | motivo                                  |
      | Alto   | Dice que su cuenta será bloqueada       |
      | Alto   | Este número fue reportado por estafa    |
      | Medio  | Contiene un enlace que no conocemos     |
