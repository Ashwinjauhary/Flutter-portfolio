import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/project_model.dart';

class ProjectService {
  static Future<List<Project>> getProjectsData() async {
    // Return hardcoded projects data to avoid JSON parsing issues
    return [
      Project(
        id: "1",
        title: "Full-Stack Todo App",
        description: "A comprehensive todo application built with MERN stack featuring user authentication, data persistence, and responsive design.",
        image: "assets/images/project1.jpg",
        techStack: ["React", "Node.js", "Express", "MongoDB", "JWT"],
        githubUrl: "https://github.com/Ashwinjauhary/todo-app",
        liveUrl: "#",
        status: ProjectStatus.completed,
        category: "Full Stack",
        features: ["Authentication", "Data Persistence", "Responsive Design"],
      ),
      Project(
        id: "2",
        title: "Portfolio Website (This one)",
        description: "A modern, responsive portfolio website built with Flutter featuring dark mode, smooth animations, and resume download functionality.",
        image: "assets/images/project2.jpg",
        techStack: ["Flutter", "Dart", "Animations", "Provider"],
        githubUrl: "https://github.com/Ashwinjauhary/portfolio",
        liveUrl: "#",
        status: ProjectStatus.inProgress,
        category: "Mobile",
        features: ["Dark Mode", "Responsive", "Resume Download", "Smooth Scroll"],
      ),
      Project(
        id: "3",
        title: "Temple Run – AI Video Project",
        description: "A 5-minute hyperrealistic story video based on Temple Run game lore, created using AI video generation and script writing.",
        image: "assets/images/project3.jpg",
        techStack: ["AI Video Generation", "Script Writing", "VFX Concepts"],
        githubUrl: "https://github.com/Ashwinjauhary/temple-run-ai",
        liveUrl: "#",
        status: ProjectStatus.planned,
        category: "Creative",
        features: ["AI Video Generation", "Script Writing", "VFX Concepts"],
      ),
    ];
  }
}
