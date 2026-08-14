show dbs;
use CLINICA_NEWAGE;
show collections; //para revisar que esten creadas
/*Implementar las siguientes Colecciones sugeridas*/

db.ChatsConPacientes.insertMany([
    {
        id_chat: 1,
        paciente_id: 1,
        profesional_id: 1,
        fecha: "14/02/2025 23:40",
        mensajes: [
            {
                fecha: "14/02/2025 23:41",
                texto: "Doctor, me está doliendo el pecho.",
                audio: null,
                adjunto: null
            },
            {
                fecha: "14/02/2025 23:42",
                texto: "Estoy muy preocupado.",
                audio: null,
                adjunto: null
            }
        ]
    },
    {
        id_chat: 2,
        paciente_id: 3,
        profesional_id: 2,
        fecha: "15/02/2025 02:10",
        mensajes: [
            {
                fecha: "15/02/2025 02:11",
                texto: null,
                audio: "<audio_base64>",
                adjunto: null
            }
        ]
    },
    {
        id_chat: 3,
        paciente_id: 5,
        profesional_id: 4,
        fecha: "16/02/2025 14:20",
        mensajes: [
            {
                fecha: "16/02/2025 14:21",
                texto: "Buenas tardes, quería consultar sobre mi tratamiento.",
                audio: null,
                adjunto: null
            }
        ]
    }
]);

db.MultimediaConsultas.insertMany([
    {
        id_consulta: 1,
        tipo: "imagen",
        archivo_base64: "<img_base64_consulta1>",
        descripcion: "Foto del área inflamada enviada por el paciente."
    },
    {
        id_consulta: 1,
        tipo: "audio",
        archivo_base64: "<audio_base64_consulta1>",
        descripcion: "Audio donde describe los síntomas."
    },
    {
        id_consulta: 3,
        tipo: "video",
        archivo_base64: "<video_base64_consulta3>",
        descripcion: "Video mostrando ejercicios recomendados."
    },
    {
        id_consulta: 4,
        tipo: "pdf",
        archivo_base64: "<pdf_base64_consulta4>",
        descripcion: "Informe adjunto con diagnóstico previo."
    },
    {
        id_consulta: 5,
        tipo: "imagen",
        archivo_base64: "<img_base64_consulta5>",
        descripcion: "Imagen de seguimiento enviada por el paciente."
    }
]);

db.EncuestasBienestar.insertMany([
    {
        paciente_id: 1,
        fecha: "2025-11-10",
        respuestas: [
            { pregunta: "Nivel de estrés", valor: 8 },
            { pregunta: "Calidad del sueño", valor: 5 },
            { pregunta: "Estado de ánimo", valor: 6 }
        ],
        observaciones: "Paciente reporta estrés laboral alto."
    },
    {
        paciente_id: 3,
        fecha: "2025-11-08",
        respuestas: [
            { pregunta: "Nivel de estrés", valor: 4 },
            { pregunta: "Calidad del sueño", valor: 7 },
            { pregunta: "Estado de ánimo", valor: 8 }
        ],
        observaciones: "Mejoría notable respecto al mes anterior."
    },
    {
        paciente_id: 5,
        fecha: "2025-11-12",
        respuestas: [
            { pregunta: "Nivel de estrés", valor: 2 },
            { pregunta: "Calidad del sueño", valor: 8 },
            { pregunta: "Estado de ánimo", valor: 7 }
        ],
        observaciones: "Estado general estable."
    },
    {
        paciente_id: 2,
        fecha: "2025-10-30",
        respuestas: [
            { pregunta: "Nivel de estrés", valor: 6 },
            { pregunta: "Calidad del sueño", valor: 4 },
            { pregunta: "Estado de ánimo", valor: 5 }
        ],
        observaciones: "Problemas recientes de ansiedad leve."
    }
]);

/*Buscar todos los audios y videos relacionados a una consulta específica. */
db.MultimediaConsultas.find({
    id_consulta: 3,
    tipo: { $in: ["audio", "video"] }
});

/*Extraer chats de pacientes en una franja horaria específica (por ejemplo, urgencias nocturnas).*/
db.ChatsConPacientes.find({
    $expr: {
        $or: [
            // Horas >= 22 (22:00 a 23:59)
            { $gte: [{ $toInt: { $substr: ["$fecha", 11, 2] } }, 22] },

            // Horas <= 06 (00:00 a 06:00)
            { $lte: [{ $toInt: { $substr: ["$fecha", 11, 2] } }, 6] }
        ]
    }
});

/*Promedio de satisfacción de los pacientes según encuestas (por mes)*/
db.EncuestasBienestar.aggregate([
    {
        $unwind: "$respuestas"
    },
    {
        $group: {
            _id: {
                anio: { $substr: ["$fecha", 0, 4] },
                mes:  { $substr: ["$fecha", 5, 2] }
            },
            promedio_satisfaccion: { $avg: "$respuestas.valor" },
            cantidad_respuestas: { $sum: 1 }
        }
    },
    {
        $project: {
            _id: 0,
            anio: "$_id.anio",
            mes: "$_id.mes",
            promedio_satisfaccion: 1,
            cantidad_respuestas: 1
        }
    },
    {
        $sort: { anio: 1, mes: 1 }
    }
]);

/*Consultar por paciente su historial multimedia completo (por tipo y fecha)*/
//preguntar por esta consulta
db.ChatsConPacientes.find(
  {
    paciente_id: 3,
    $or: [
      { "mensajes.audio": { $ne: null } },   // audios
      { "mensajes.adjunto": { $ne: null } }  // videos o adjuntos multimedia
    ]
  },
  {
    _id: 0,
    id_chat: 1,
    mensajes: 1
  }
);








