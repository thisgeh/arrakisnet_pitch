import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ── Risk Level ──────────────────────────────────────────────────────────────
enum RiskLevel { low, moderate, high, critical }

extension RiskLevelExt on RiskLevel {
  String get label {
    switch (this) {
      case RiskLevel.low: return 'BAIXO';
      case RiskLevel.moderate: return 'MODERADO';
      case RiskLevel.high: return 'ALTO';
      case RiskLevel.critical: return 'MUITO ALTO';
    }
  }

  Color get color {
    switch (this) {
      case RiskLevel.low: return AppColors.riskLow;
      case RiskLevel.moderate: return AppColors.riskModerate;
      case RiskLevel.high: return AppColors.riskHigh;
      case RiskLevel.critical: return AppColors.riskCritical;
    }
  }

  IconData get icon {
    switch (this) {
      case RiskLevel.low: return Icons.check_circle_outline;
      case RiskLevel.moderate: return Icons.info_outline;
      case RiskLevel.high: return Icons.warning_amber_outlined;
      case RiskLevel.critical: return Icons.dangerous_outlined;
    }
  }
}

// ── Alert Model ──────────────────────────────────────────────────────────────
enum AlertType { storm, flood, heatwave, landslide }

extension AlertTypeExt on AlertType {
  String get label {
    switch (this) {
      case AlertType.storm: return 'Tempestade';
      case AlertType.flood: return 'Alagamento';
      case AlertType.heatwave: return 'Onda de Calor';
      case AlertType.landslide: return 'Deslizamento';
    }
  }

  IconData get icon {
    switch (this) {
      case AlertType.storm: return Icons.thunderstorm_outlined;
      case AlertType.flood: return Icons.water_outlined;
      case AlertType.heatwave: return Icons.wb_sunny_outlined;
      case AlertType.landslide: return Icons.landscape_outlined;
    }
  }

  Color get color {
    switch (this) {
      case AlertType.storm: return AppColors.riskHigh;
      case AlertType.flood: return AppColors.info;
      case AlertType.heatwave: return AppColors.warning;
      case AlertType.landslide: return AppColors.riskCritical;
    }
  }
}

class AlertModel {
  final String id;
  final AlertType type;
  final RiskLevel risk;
  final String title;
  final String description;
  final String time;
  final String date;
  final String startDate;
  final String endDate;
  final String affectedAreas;
  final List<String> recommendations;
  final bool isActive;

  const AlertModel({
    required this.id,
    required this.type,
    required this.risk,
    required this.title,
    required this.description,
    required this.time,
    required this.date,
    required this.startDate,
    required this.endDate,
    required this.affectedAreas,
    required this.recommendations,
    this.isActive = true,
  });
}

// ── Shelter Model ────────────────────────────────────────────────────────────
class ShelterModel {
  final String id;
  final String name;
  final String address;
  final double distance;
  final bool isOpen;
  final String hours;
  final int capacity;
  final IconData icon;

  const ShelterModel({
    required this.id,
    required this.name,
    required this.address,
    required this.distance,
    required this.isOpen,
    required this.hours,
    required this.capacity,
    required this.icon,
  });
}

// ── SOS Status ───────────────────────────────────────────────────────────────
enum SosStatus { received, analyzing, teamSent, completed }

extension SosStatusExt on SosStatus {
  String get label {
    switch (this) {
      case SosStatus.received: return 'Recebido';
      case SosStatus.analyzing: return 'Em análise';
      case SosStatus.teamSent: return 'Equipe enviada';
      case SosStatus.completed: return 'Atendimento concluído';
    }
  }
}

class SosRequest {
  final String protocol;
  final String location;
  final SosStatus status;
  final DateTime timestamp;

  const SosRequest({
    required this.protocol,
    required this.location,
    required this.status,
    required this.timestamp,
  });
}

// ── User Model ───────────────────────────────────────────────────────────────
class UserModel {
  final String name;
  final String email;
  final String location;
  final bool notificationsEnabled;
  final bool offlineMode;

  const UserModel({
    required this.name,
    required this.email,
    required this.location,
    this.notificationsEnabled = true,
    this.offlineMode = false,
  });
}
