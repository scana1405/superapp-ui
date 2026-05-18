import 'package:flutter/material.dart';

class AppColors {
  // ── Canvas & Surfaces ────────────────────────────────────────────────────
  static const Color background = Color(0xFFF9F9FB);
  static const Color surface = Color(0xFFFFFFFF);

  // ── Text Hierarchy ────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF1A1C1D);    // on-surface
  static const Color secondary = Color(0xFF444748);  // on-surface-variant
  static const Color textMuted = Color(0xFF747878);  // outline

  // ── Brand Accents ──────────────────────────────────────────────────────────
  static const Color burgundy = Color(0xFF800020);
  static const Color burgundyLight = Color(0xFFAF2B3E);

  // ── Badges / Elements ─────────────────────────────────────────────────────
  static const Color darkBadge = Color(0xFF2F3132);
  static const Color badgeText = Color(0xFFFFFFFF);

  // ── Borders ───────────────────────────────────────────────────────────────
  static const Color borderInner = Color(0x80FFFFFF);

  // ── Sub-App Color Identities (soft pastel backgrounds + vivid icon tones) ─
  // Akıllı Randevu — Indigo/Blue
  static const Color appRandevuBg   = Color(0xFFEEF2FF); // indigo-50
  static const Color appRandevuIcon = Color(0xFF4F46E5); // indigo-600
  static const Color appRandevuAccent = Color(0xFF818CF8); // indigo-400

  // Yoklama — Emerald/Green
  static const Color appYoklamaBg   = Color(0xFFECFDF5); // emerald-50
  static const Color appYoklamaIcon = Color(0xFF059669); // emerald-600
  static const Color appYoklamaAccent = Color(0xFF34D399); // emerald-400

  // Toplantı Özeti — Amber/Orange
  static const Color appToplantiBg   = Color(0xFFFFFBEB); // amber-50
  static const Color appTopantiIcon  = Color(0xFFD97706); // amber-600
  static const Color appTopantiAccent = Color(0xFFFBBF24); // amber-400

  // Admin Paneli — Burgundy/Rose
  static const Color appAdminBg   = Color(0xFFFFF1F2); // rose-50
  static const Color appAdminIcon = Color(0xFF9F1239); // rose-800
  static const Color appAdminAccent = Color(0xFFFB7185); // rose-400

  // ── Bottom Nav ────────────────────────────────────────────────────────────
  static const Color navActive   = Color(0xFF1A1C1D);
  static const Color navInactive = Color(0xFFB0B3B4);
}
