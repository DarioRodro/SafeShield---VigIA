# language: es
@EP07
Característica: Calidad del servicio de VigIA (requisitos no funcionales)
  Como adulto mayor
  Quiero que VigIA sea rápida, proteja mis datos y funcione en mi celular
  Para confiar en ella cuando recibo una amenaza

  @US23
  Esquema del escenario: Rendimiento del análisis de amenazas
    Dado que VigIA está instalada en un Android de gama media
    Y se dispone de <cantidad> <tipo> simulados
    Cuando VigIA analiza cada uno
    Entonces el análisis demora menos de <tiempo> segundos en al menos el <porcentaje>% de los casos

    Ejemplos:
      | tipo     | cantidad | tiempo | porcentaje |
      | SMS      | 100      | 1.5    | 95         |
      | llamadas | 50       | 3      | 95         |

  @US24
  Escenario: Cifrar los datos al transmitirlos y almacenarlos
    Dado que VigIA procesa mensajes, números y datos de contacto
    Cuando los transmite por internet
    Entonces la conexión usa TLS 1.2 o superior
    Y los datos guardados en el celular están cifrados

  @US24
  Escenario: No guardar el contenido de los mensajes
    Dado que VigIA analizó un SMS
    Cuando registra el evento de alerta
    Entonces el registro contiene solo el remitente, el nivel de riesgo y la hora
    Y el registro no contiene el texto del mensaje

  @US24
  Escenario: Pedir consentimiento antes de usar los datos
    Dado que el usuario inicia la configuración de VigIA
    Cuando VigIA solicita permiso para procesar sus datos
    Entonces se muestra para qué se usarán los datos
    Y el uso de los datos solo empieza cuando el usuario presiona "Acepto"

  @US24
  Escenario: Eliminar los datos personales del usuario (Ley N.° 29733)
    Dado que el usuario solicitó la eliminación de sus datos personales
    Cuando VigIA procesa la solicitud
    Entonces VigIA borra sus mensajes, números y contactos guardados
    Y VigIA confirma al usuario que sus datos fueron eliminados

  @US25
  Escenario: Advertir sin conexión a internet
    Dado que el celular no tiene conexión a internet
    Cuando llega un SMS de un número no agendado con riesgo "Alto"
    Entonces VigIA muestra la advertencia usando las reglas guardadas en el celular

  @US25
  Escenario: Enviar los avisos pendientes al recuperar la conexión
    Dado que el usuario presionó "Verificar antes de actuar" sin conexión a internet
    Y VigIA mostró "Sin conexión: avisaremos a tu familiar cuando haya internet"
    Cuando el celular recupera la conexión a internet
    Entonces VigIA envía el aviso pendiente al familiar

  @US26
  Esquema del escenario: Consumo de batería en segundo plano
    Dado que VigIA funciona en segundo plano
    Cuando transcurren <horas> horas de uso normal
    Entonces el consumo de batería de VigIA en los ajustes de Android es de máximo <consumo>%

    Ejemplos:
      | horas | consumo |
      | 24    | 5       |

  @US26
  Esquema del escenario: Compatibilidad con versiones de Android
    Dado un celular con Android "<version>"
    Cuando se instala y se abre VigIA
    Entonces VigIA muestra la pantalla principal sin cerrarse

    Ejemplos:
      | version |
      | 8.0     |
      | 11      |
      | 14      |
