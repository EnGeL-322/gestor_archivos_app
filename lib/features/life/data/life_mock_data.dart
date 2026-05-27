import 'package:flutter/material.dart';

import '../domain/habit.dart';
import '../domain/journal_entry.dart';
import '../domain/life_area.dart';
import '../domain/life_goal.dart';

class LifeMockData {
  const LifeMockData._();

  static const areas = [
    LifeArea(
      name: 'Salud',
      score: 8.2,
      color: Color(0xFF2E7D32),
      icon: Icons.favorite,
      focus: 'Dormir mejor y entrenar 4 veces.',
    ),
    LifeArea(
      name: 'Carrera',
      score: 7.4,
      color: Color(0xFF1565C0),
      icon: Icons.work,
      focus: 'Publicar un proyecto visible.',
    ),
    LifeArea(
      name: 'Finanzas',
      score: 6.1,
      color: Color(0xFFE9A23B),
      icon: Icons.account_balance_wallet,
      focus: 'Reducir gastos variables.',
    ),
    LifeArea(
      name: 'Relaciones',
      score: 7.8,
      color: Color(0xFFC2185B),
      icon: Icons.groups,
      focus: 'Agendar dos encuentros importantes.',
    ),
    LifeArea(
      name: 'Aprendizaje',
      score: 8.8,
      color: Color(0xFF6A4C93),
      icon: Icons.psychology,
      focus: 'Terminar el curso actual.',
    ),
    LifeArea(
      name: 'Bienestar',
      score: 5.9,
      color: Color(0xFF00897B),
      icon: Icons.self_improvement,
      focus: 'Crear rutina de desconexion.',
    ),
  ];

  static const goals = [
    LifeGoal(
      title: 'Completar plan de condicion fisica',
      area: 'Salud',
      progress: 0.72,
      nextAction: 'Registrar entrenamiento de hoy',
      dueLabel: 'Esta semana',
    ),
    LifeGoal(
      title: 'Lanzar portfolio profesional',
      area: 'Carrera',
      progress: 0.46,
      nextAction: 'Escribir caso de estudio principal',
      dueLabel: '12 dias',
    ),
    LifeGoal(
      title: 'Fondo de emergencia inicial',
      area: 'Finanzas',
      progress: 0.38,
      nextAction: 'Mover ahorro automatico',
      dueLabel: 'Este mes',
    ),
  ];

  static const habits = [
    Habit(name: 'Agua 2L', area: 'Salud', streak: 12, completedToday: true),
    Habit(name: 'Lectura 20 min', area: 'Aprendizaje', streak: 8, completedToday: true),
    Habit(name: 'Presupuesto rapido', area: 'Finanzas', streak: 3, completedToday: false),
    Habit(name: 'Meditacion', area: 'Bienestar', streak: 5, completedToday: false),
  ];

  static const journal = [
    JournalEntry(
      title: 'Buena energia por la manana',
      mood: 'Enfocado',
      note: 'El bloque sin distracciones funciono mejor de lo esperado.',
      dateLabel: 'Hoy',
    ),
    JournalEntry(
      title: 'Necesito bajar ruido mental',
      mood: 'Cansado',
      note: 'Cerrar pendientes pequenos antes de iniciar trabajo profundo.',
      dateLabel: 'Ayer',
    ),
  ];
}
