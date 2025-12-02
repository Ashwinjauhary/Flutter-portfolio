import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/certificate_model.dart';

class CertificateService {
  static Future<List<Certificate>> getCertificatesData() async {
    // Return hardcoded certificates data to avoid JSON parsing issues
    return [
      Certificate(
        id: "1",
        title: "React Developer Certification",
        issuer: "Some Platform",
        date: "2025",
        image: "assets/certs/certificate1.jpg",
        credentialUrl: "https://example.com/react-cert",
        skills: ["React", "JavaScript", "Frontend"],
        description: "Comprehensive React development certification covering components, hooks, state management, and best practices.",
      ),
      Certificate(
        id: "2",
        title: "JavaScript (Advanced)",
        issuer: "Some Platform",
        date: "2025",
        image: "assets/certs/certificate2.jpg",
        credentialUrl: "https://example.com/js-advanced",
        skills: ["JavaScript", "ES6+", "Async Programming"],
        description: "Advanced JavaScript certification covering modern ES6+ features, async programming, and performance optimization.",
      ),
      Certificate(
        id: "3",
        title: "Full Stack Web Development",
        issuer: "Tech Academy",
        date: "2024",
        image: "assets/certs/certificate3.jpg",
        credentialUrl: "https://example.com/fullstack",
        skills: ["Node.js", "Express", "MongoDB", "React"],
        description: "Complete full stack web development program covering both frontend and backend technologies.",
      ),
      Certificate(
        id: "4",
        title: "Excel Bootcamp",
        issuer: "Business Institute",
        date: "2024",
        image: "assets/certs/certificate4.jpg",
        credentialUrl: "https://example.com/excel-bootcamp",
        skills: ["Excel", "Data Analysis", "Formulas", "Pivot Tables"],
        description: "Intensive Excel bootcamp covering advanced formulas, data analysis, pivot tables, and business applications.",
      ),
    ];
  }
}
