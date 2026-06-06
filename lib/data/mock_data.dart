import 'package:flutter/material.dart';
import '../models/models.dart';

class MockData {
  static const UserModel currentUser = UserModel(
    name: 'Lucas Almeida',
    email: 'lucas@email.com',
    location: 'São Paulo, SP',
    notificationsEnabled: true,
    offlineMode: false,
  );

  static const double temperature = 24.0;
  static const int humidity = 80;
  static const double windSpeed = 18.0;
  static const RiskLevel currentRisk = RiskLevel.high;

  static const List<AlertModel> activeAlerts = [
    AlertModel(
      id: 'alert_001',
      type: AlertType.storm,
      risk: RiskLevel.high,
      title: 'Tempestade',
      description: 'Possibilidade de chuva forte nas próximas 3 horas.',
      time: '09:20',
      date: '02/05/2025',
      startDate: '02/05/2025 - 14:00',
      endDate: '02/05/2025 - 18:00',
      affectedAreas: 'Zona Norte, Centro, Leste',
      recommendations: [
        'Evite áreas alagadas',
        'Não se abrigue sob árvores',
        'Mantenha-se em local seguro e elevado',
        'Desligue aparelhos elétricos',
      ],
      isActive: true,
    ),
  ];

  static const List<AlertModel> allAlerts = [
    AlertModel(
      id: 'alert_001',
      type: AlertType.storm,
      risk: RiskLevel.high,
      title: 'Tempestade',
      description: 'Risco alto de chuva intensa na sua região.',
      time: '09:20',
      date: '02/05/2025',
      startDate: '02/05/2025 - 14:00',
      endDate: '02/05/2025 - 18:00',
      affectedAreas: 'Zona Norte, Centro, Leste',
      recommendations: [
        'Evite áreas alagadas',
        'Não se abrigue sob árvores',
        'Mantenha-se em local seguro e elevado',
        'Desligue aparelhos elétricos',
      ],
      isActive: true,
    ),
    AlertModel(
      id: 'alert_002',
      type: AlertType.flood,
      risk: RiskLevel.moderate,
      title: 'Alagamento',
      description: 'Risco de alagamentos em áreas urbanas.',
      time: '08:45',
      date: '02/05/2025',
      startDate: '02/05/2025 - 10:00',
      endDate: '02/05/2025 - 16:00',
      affectedAreas: 'Zona Sul, Centro',
      recommendations: [
        'Evite vias alagadas',
        'Não atravesse córregos com água corrente',
        'Busque locais elevados',
      ],
      isActive: true,
    ),
    AlertModel(
      id: 'alert_003',
      type: AlertType.heatwave,
      risk: RiskLevel.moderate,
      title: 'Onda de Calor',
      description: 'Temperaturas elevadas nos próximos dias.',
      time: 'Ontem',
      date: '01/05/2025',
      startDate: '01/05/2025 - 08:00',
      endDate: '04/05/2025 - 20:00',
      affectedAreas: 'Todo o estado',
      recommendations: [
        'Beba bastante água',
        'Evite exposição solar entre 10h e 16h',
        'Use protetor solar',
      ],
      isActive: true,
    ),
    AlertModel(
      id: 'alert_004',
      type: AlertType.landslide,
      risk: RiskLevel.critical,
      title: 'Deslizamento',
      description: 'Risco de deslizamentos em áreas de encosta.',
      time: '2 dias atrás',
      date: '30/04/2025',
      startDate: '30/04/2025 - 06:00',
      endDate: '03/05/2025 - 23:00',
      affectedAreas: 'Zona Serrana, Serra da Cantareira',
      recommendations: [
        'Abandone imediatamente áreas de encosta',
        'Ligue para a Defesa Civil: 199',
        'Não retorne ao local sem autorização',
      ],
      isActive: false,
    ),
  ];

  static const List<ShelterModel> shelters = [
    ShelterModel(
      id: 'shelter_001',
      name: 'Abrigo Escola Municipal',
      address: 'Rua das Flores, 200',
      distance: 1.2,
      isOpen: true,
      hours: 'Aberto 24h',
      capacity: 200,
      icon: Icons.school_outlined,
    ),
    ShelterModel(
      id: 'shelter_002',
      name: 'Centro Comunitário',
      address: 'Av. Solidariedade, 150',
      distance: 1.8,
      isOpen: true,
      hours: 'Aberto 24h',
      capacity: 150,
      icon: Icons.home_outlined,
    ),
    ShelterModel(
      id: 'shelter_003',
      name: 'Ginásio Poliesportivo',
      address: 'Rua do Esporte, 300',
      distance: 2.6,
      isOpen: true,
      hours: 'Aberto 24h',
      capacity: 500,
      icon: Icons.sports_soccer_outlined,
    ),
    ShelterModel(
      id: 'shelter_004',
      name: 'Igreja Matriz',
      address: 'Praça Central, 45',
      distance: 2.7,
      isOpen: true,
      hours: 'Aberto 24h',
      capacity: 100,
      icon: Icons.church_outlined,
    ),
  ];

  static final SosRequest currentSos = SosRequest(
    protocol: '#ARRK-2025-0502-001',
    location: 'Rua das Palmeiras, 123\nSão Paulo, SP',
    status: SosStatus.teamSent,
    timestamp: DateTime.now(),
  );

  // Operational panel stats
  static const int activeSos = 24;
  static const int peopleAtRisk = 1248;
  static const int incidents = 12;
  static const int teamsInField = 8;
}
