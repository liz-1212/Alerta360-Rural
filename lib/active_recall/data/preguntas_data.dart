import '../models/pregunta.dart';

const List<String> fenomenosRecall = [
  'Riadas',
  'Granizadas',
  'Heladas',
  'Sequías',
  'Vientos fuertes',
  'Lluvias intensas',
];

const List<Pregunta> preguntasRecall = [
  // RIADAS
  Pregunta(id:'r1', tema:'Riadas', enunciado:'¿Qué debes hacer si una riada amenaza tu parcela?', opciones:['Acercarte al río para observar','Alejarte de zonas inundables y buscar un lugar seguro','Cruzar el agua caminando'], respuestaCorrecta:1, explicacion:'Debes alejarte de ríos y quebradas. Nunca intentes cruzar corrientes de agua.'),

  Pregunta(id:'r2', tema:'Riadas', enunciado:'¿Qué puede provocar una riada en los terrenos agrícolas?', opciones:['Acumulación de agua, erosión y pérdida de cultivos','Mayor fertilidad garantizada','Maduración inmediata de los frutos'], respuestaCorrecta:0, explicacion:'La corriente puede arrastrar suelo, plantas, herramientas y afectar las raíces.'),

  Pregunta(id:'r3', tema:'Riadas', enunciado:'¿Qué debes proteger antes de una posible inundación?', opciones:['Solamente las flores','Semillas, herramientas, animales y documentos importantes','Nada, porque el agua baja sola'], respuestaCorrecta:1, explicacion:'Preparar y resguardar los recursos importantes reduce las pérdidas.'),

  Pregunta(id:'r4', tema:'Riadas', enunciado:'¿Qué información conviene registrar después de una riada?', opciones:['Solo el nombre del productor','Fecha, comunidad, cultivos y superficie afectada','Únicamente el color del agua'], respuestaCorrecta:1, explicacion:'Registrar los daños ayuda a evaluar las pérdidas y planificar la recuperación.'),

  // GRANIZADAS
  Pregunta(id:'g1', tema:'Granizadas', enunciado:'¿Qué parte de una planta puede dañar el granizo?', opciones:['Hojas, tallos, flores y frutos','Solamente las raíces','Ninguna parte'], respuestaCorrecta:0, explicacion:'Los impactos del granizo pueden romper tejidos y afectar el desarrollo del cultivo.'),

  Pregunta(id:'g2', tema:'Granizadas', enunciado:'¿Qué medida ayuda a proteger cultivos sensibles?', opciones:['Retirar toda el agua del terreno','Utilizar mallas antigranizo cuando sea viable','Cortar todas las plantas'], respuestaCorrecta:1, explicacion:'Las mallas antigranizo pueden reducir el impacto directo sobre los cultivos.'),

  Pregunta(id:'g3', tema:'Granizadas', enunciado:'¿Qué debes hacer después de una granizada?', opciones:['Evaluar los daños y registrar las parcelas afectadas','Arrancar inmediatamente todo el cultivo','Ignorar las plantas dañadas'], respuestaCorrecta:0, explicacion:'La evaluación permite identificar daños y decidir qué acciones de recuperación convienen.'),

  Pregunta(id:'g4', tema:'Granizadas', enunciado:'¿Por qué es importante revisar las alertas meteorológicas?', opciones:['Para conocer posibles tormentas y prepararse','Para evitar regar durante todo el año','Para saber el precio de las semillas'], respuestaCorrecta:0, explicacion:'Las alertas permiten anticiparse y tomar medidas preventivas.'),

  // HELADAS
  Pregunta(id:'h1', tema:'Heladas', enunciado:'¿Por qué una helada puede dañar las plantas?', opciones:['Porque las temperaturas bajas dañan sus tejidos','Porque aumenta demasiado la luz solar','Porque mejora siempre la floración'], respuestaCorrecta:0, explicacion:'El frío intenso puede congelar agua en los tejidos vegetales y provocar lesiones.'),

  Pregunta(id:'h2', tema:'Heladas', enunciado:'¿Qué práctica puede ayudar a proteger plantas pequeñas?', opciones:['Dejarlas sin protección','Cubrirlas con materiales adecuados antes de la helada','Podarlas todas'], respuestaCorrecta:1, explicacion:'Las cubiertas agrícolas pueden ayudar a reducir la exposición al frío.'),

  Pregunta(id:'h3', tema:'Heladas', enunciado:'¿Qué debes revisar después de una helada?', opciones:['Hojas, flores, brotes y frutos','Solamente los caminos','Únicamente las herramientas'], respuestaCorrecta:0, explicacion:'Revisar distintas partes de la planta permite conocer el nivel de afectación.'),

  Pregunta(id:'h4', tema:'Heladas', enunciado:'¿Qué información ayuda a prevenir futuras pérdidas por heladas?', opciones:['Fechas, temperaturas y cultivos afectados','El color de las herramientas','La cantidad de personas que visitaron la finca'], respuestaCorrecta:0, explicacion:'Los registros ayudan a reconocer épocas de riesgo y planificar medidas preventivas.'),

  // SEQUÍAS
  Pregunta(id:'s1', tema:'Sequías', enunciado:'¿Cuál puede ser una señal de falta de agua en un cultivo?', opciones:['Marchitamiento y hojas amarillentas','Aumento inmediato de frutos','Crecimiento acelerado garantizado'], respuestaCorrecta:0, explicacion:'El marchitamiento y el crecimiento reducido pueden indicar estrés hídrico.'),

  Pregunta(id:'s2', tema:'Sequías', enunciado:'¿Qué práctica ayuda a conservar la humedad del suelo?', opciones:['Dejar el suelo siempre descubierto','Usar cobertura vegetal o mulch','Eliminar toda la materia orgánica'], respuestaCorrecta:1, explicacion:'La cobertura ayuda a disminuir la evaporación y protege el suelo.'),

  Pregunta(id:'s3', tema:'Sequías', enunciado:'¿Qué acción favorece el uso eficiente del agua?', opciones:['Regar sin observar las necesidades','Aplicar riego planificado y evitar desperdicios','Dejar las mangueras abiertas'], respuestaCorrecta:1, explicacion:'El riego planificado permite aprovechar mejor el agua disponible.'),

  Pregunta(id:'s4', tema:'Sequías', enunciado:'¿Qué conviene hacer ante una sequía prolongada?', opciones:['Observar el estado del cultivo y priorizar el agua disponible','Aumentar el desperdicio de agua','Ignorar los cambios del suelo'], respuestaCorrecta:0, explicacion:'Monitorear el cultivo permite priorizar recursos y tomar decisiones oportunas.'),

  // VIENTOS FUERTES
  Pregunta(id:'v1', tema:'Vientos fuertes', enunciado:'¿Cómo pueden afectar los vientos fuertes a los cultivos?', opciones:['Quebrar tallos y desprender frutos','Aumentar siempre la producción','Eliminar todas las plagas'], respuestaCorrecta:0, explicacion:'El viento intenso puede causar daños mecánicos y aumentar la pérdida de humedad.'),

  Pregunta(id:'v2', tema:'Vientos fuertes', enunciado:'¿Qué medida puede reducir el efecto del viento?', opciones:['Instalar cortinas rompevientos adecuadas','Retirar todas las cercas','Dejar herramientas sueltas'], respuestaCorrecta:0, explicacion:'Las barreras vegetales o rompevientos bien planificadas disminuyen la velocidad del viento.'),

  Pregunta(id:'v3', tema:'Vientos fuertes', enunciado:'¿Qué debes asegurar antes de un viento intenso?', opciones:['Techumbres, herramientas y estructuras','Solamente las flores','Nada en la parcela'], respuestaCorrecta:0, explicacion:'Asegurar instalaciones y objetos sueltos ayuda a evitar accidentes y pérdidas.'),

  Pregunta(id:'v4', tema:'Vientos fuertes', enunciado:'¿Qué debes revisar después de un viento fuerte?', opciones:['Plantas quebradas, frutos caídos e instalaciones dañadas','Solo el estado del cielo','Únicamente el color de las hojas'], respuestaCorrecta:0, explicacion:'La inspección permite registrar daños y organizar las reparaciones necesarias.'),

  // LLUVIAS INTENSAS
  Pregunta(id:'l1', tema:'Lluvias intensas', enunciado:'¿Qué problema puede causar el exceso de lluvia?', opciones:['Encharcamiento y erosión del suelo','Desaparición de todas las enfermedades','Aumento garantizado de cosecha'], respuestaCorrecta:0, explicacion:'El exceso de agua puede afectar las raíces, arrastrar nutrientes y erosionar el terreno.'),

  Pregunta(id:'l2', tema:'Lluvias intensas', enunciado:'¿Qué ayuda a reducir el encharcamiento?', opciones:['Mantener drenajes adecuados','Tapar todas las salidas de agua','Compactar todo el terreno'], respuestaCorrecta:0, explicacion:'Los drenajes adecuados facilitan la evacuación del exceso de agua.'),

  Pregunta(id:'l3', tema:'Lluvias intensas', enunciado:'¿Qué debes evitar durante una tormenta intensa?', opciones:['Cruzar quebradas crecidas','Buscar refugio seguro','Seguir las alertas oficiales'], respuestaCorrecta:0, explicacion:'Cruzar quebradas o corrientes crecidas es peligroso incluso cuando parecen poco profundas.'),

  Pregunta(id:'l4', tema:'Lluvias intensas', enunciado:'¿Qué debes registrar después de lluvias intensas?', opciones:['Erosión, encharcamiento y cultivos afectados','Solamente la hora de dormir','Únicamente el color del cielo'], respuestaCorrecta:0, explicacion:'Registrar estos daños ayuda a planificar drenajes y medidas de recuperación.'),
];
