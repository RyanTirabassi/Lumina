// lib/screens/Psicologo/Diary/agenda_model.dart — V1
// Modelos e dados da agenda do psicólogo

enum StatusConsulta { confirmado, pendente, cancelado }

class Consulta {
  final String paciente;
  final String horario;
  final int    duracao;
  final String canal;
  final StatusConsulta status;

  const Consulta({
    required this.paciente,
    required this.horario,
    required this.duracao,
    required this.canal,
    required this.status,
  });
}

final Map<int, List<Consulta>> consultasPorDia = {
  0: [
    const Consulta(paciente: 'Felipe Emanuel', horario: '09:00', duracao: 60, canal: 'Videochamada', status: StatusConsulta.confirmado),
    const Consulta(paciente: 'Ana Paula',       horario: '11:00', duracao: 45, canal: 'Presencial',   status: StatusConsulta.pendente),
    const Consulta(paciente: 'Carlos Souza',    horario: '14:30', duracao: 60, canal: 'Videochamada', status: StatusConsulta.confirmado),
  ],
  1: [
    const Consulta(paciente: 'Maria Oliveira', horario: '10:00', duracao: 45, canal: 'Videochamada', status: StatusConsulta.confirmado),
    const Consulta(paciente: 'João Pedro',      horario: '15:00', duracao: 60, canal: 'Presencial',   status: StatusConsulta.cancelado),
  ],
  2: [
    const Consulta(paciente: 'Beatriz Lima',   horario: '08:30', duracao: 60, canal: 'Videochamada', status: StatusConsulta.confirmado),
    const Consulta(paciente: 'Rafael Torres',  horario: '13:00', duracao: 45, canal: 'Videochamada', status: StatusConsulta.pendente),
    const Consulta(paciente: 'Camila Ramos',   horario: '16:00', duracao: 60, canal: 'Presencial',   status: StatusConsulta.confirmado),
  ],
  3: [],
  4: [
    const Consulta(paciente: 'Lucas Mendes',   horario: '09:30', duracao: 60, canal: 'Videochamada', status: StatusConsulta.confirmado),
    const Consulta(paciente: 'Fernanda Costa', horario: '11:30', duracao: 45, canal: 'Videochamada', status: StatusConsulta.pendente),
  ],
};