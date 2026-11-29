# language: es
@EP02
Característica: Verificación y validación con el familiar de confianza
  Como adulto mayor
  Quiero pedir ayuda a mi familiar antes de actuar ante una posible estafa
  Para decidir con tranquilidad

  @US06
  Escenario: Pedir verificación desde la alerta
    Dado que el usuario tiene un familiar vinculado
    Y el usuario ve una alerta de riesgo en pantalla
    Cuando presiona "Verificar antes de actuar"
    Entonces VigIA envía al familiar una notificación Push prioritaria con el resumen de la amenaza en menos de 3 segundos
    Y VigIA muestra en la pantalla del usuario el mensaje "Esperando a tu familiar"

  @US06
  Escenario: Enviar un SMS de respaldo si falla la notificación Push
    Dado que el usuario presionó "Verificar antes de actuar"
    Y la notificación Push al familiar no se pudo enviar
    Cuando VigIA detecta el fallo
    Entonces VigIA envía un SMS con el resumen de la amenaza al celular del familiar

  @US07
  Escenario: Revisar los detalles de la alerta
    Dado que el familiar recibió la notificación de esta alerta:
      | remitente       | tipo de amenaza    | nivel de riesgo | hora  |
      | +51 987 654 321 | Llamada sospechosa | Alto            | 10:32 |
    Cuando abre la notificación
    Entonces ve el remitente "+51 987 654 321", el tipo de amenaza "Llamada sospechosa", el nivel de riesgo "Alto" y la hora "10:32"
    Y ve el botón para llamar al adulto mayor

  @US08
  Escenario: Validar la alerta como Segura
    Dado que el familiar está viendo una alerta pendiente
    Cuando presiona "Marcar como Segura"
    Entonces el celular del adulto mayor muestra en verde "Validado Seguro" en menos de 90 segundos
    Y la alerta queda registrada como "Segura" en el historial

  @US09
  Escenario: Validar la alerta como Peligrosa
    Dado que el familiar está viendo una alerta pendiente
    Cuando presiona "Marcar como Peligro / Bloquear"
    Entonces el celular del adulto mayor muestra en rojo "Peligro: Cuelga / Elimina" en menos de 90 segundos
    Y VigIA sugiere bloquear el número
    Y la alerta queda registrada como "Peligrosa" en el historial

  @US10
  Escenario: Vincular a un familiar de confianza
    Dado que el usuario está en la configuración de VigIA
    Cuando ingresa el nombre y el celular de un familiar
    Entonces VigIA envía una invitación al familiar
    Y el vínculo se activa solo cuando el familiar acepta la invitación

  @US10
  Escenario: Permitir agregar un familiar cuando hay menos de 3 vinculados
    Dado que el usuario tiene vinculados a estos familiares:
      | nombre | parentesco |
      | Ana    | Hija       |
      | Carlos | Hijo       |
    Cuando intenta agregar a "Rosa" como familiar
    Entonces VigIA envía la invitación a "Rosa"

  @US10
  Escenario: No permitir más de 3 familiares vinculados
    Dado que el usuario tiene vinculados a estos familiares:
      | nombre | parentesco |
      | Ana    | Hija       |
      | Carlos | Hijo       |
      | Rosa   | Nieta      |
    Cuando intenta agregar a "Luis" como un cuarto familiar
    Entonces VigIA no permite el registro
    Y muestra el mensaje "El máximo es 3"

  @US10
  Escenario: Eliminar un familiar vinculado
    Dado que el usuario tiene un familiar vinculado
    Cuando elige eliminar a ese familiar
    Entonces el vínculo queda desactivado
    Y el familiar deja de recibir las alertas del usuario
