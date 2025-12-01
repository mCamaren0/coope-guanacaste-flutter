const String baseURL =
    'https://us-central1-trifasic-backend-4dc04.cloudfunctions.net/api';

const String collectionPath = 'mantenimientos';

enum Prioridades { alta, media, baja }

const List<String> kTipos = ['Preventivo', 'Correctivo'];

const List<String> kFallas = [
  "Ruido",
  "Vibración",
  "Sobrecalentamiento",
  "Fugas",
  "Desgaste",
  "Corrosión",
];

const List<String> kEstados = ["Pendiente", "En Progreso", "Completado"];
