import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/skill_model.dart';

class SkillService {
  static Future<List<Skill>> getSkillsData() async {
    // Return hardcoded skills data to avoid JSON parsing issues
    return [
      // Web / Frontend
      Skill(name: "HTML5", percentage: 92, category: SkillCategory.frontend, icon: "🌐", keywords: ["semantic", "accessibility", "forms"]),
      Skill(name: "CSS / Tailwind CSS", percentage: 88, category: SkillCategory.frontend, icon: "🎨", keywords: ["responsive", "tailwind", "animations"]),
      Skill(name: "JavaScript (ES6+)", percentage: 90, category: SkillCategory.frontend, icon: "⚡", keywords: ["es6", "async", "dom"]),
      Skill(name: "TypeScript", percentage: 70, category: SkillCategory.frontend, icon: "📘", keywords: ["types", "interfaces", "generics"]),
      Skill(name: "React.js", percentage: 90, category: SkillCategory.frontend, icon: "⚛️", keywords: ["hooks", "components", "state"]),
      Skill(name: "UI/UX & Web Design", percentage: 82, category: SkillCategory.frontend, icon: "🎯", keywords: ["figma", "prototyping", "user-experience"]),
      
      // Backend / MERN
      Skill(name: "Node.js", percentage: 80, category: SkillCategory.backend, icon: "🟢", keywords: ["express", "middleware", "api"]),
      Skill(name: "Express.js", percentage: 78, category: SkillCategory.backend, icon: "🚂", keywords: ["routing", "middleware", "rest"]),
      Skill(name: "MongoDB", percentage: 75, category: SkillCategory.backend, icon: "🍃", keywords: ["nosql", "mongoose", "aggregation"]),
      Skill(name: "MERN Stack", percentage: 82, category: SkillCategory.backend, icon: "🔥", keywords: ["fullstack", "react", "node", "express", "mongodb"]),

      // Programming Languages & CS
      Skill(name: "C", percentage: 75, category: SkillCategory.language, icon: "🔧", keywords: ["pointers", "memory", "algorithms"]),
      Skill(name: "C++", percentage: 72, category: SkillCategory.language, icon: "⚙️", keywords: ["oop", "stl", "templates"]),
      Skill(name: "Python", percentage: 70, category: SkillCategory.language, icon: "🐍", keywords: ["django", "data-science", "automation"]),
      Skill(name: "OOP", percentage: 78, category: SkillCategory.language, icon: "🏗️", keywords: ["encapsulation", "inheritance", "polymorphism"]),
      Skill(name: "Data Science (Python)", percentage: 60, category: SkillCategory.language, icon: "📊", keywords: ["pandas", "numpy", "ml", "analysis"]),

      // Tools & Platforms
      Skill(name: "Git & GitHub", percentage: 85, category: SkillCategory.tool, icon: "📚", keywords: ["version-control", "collaboration", "ci-cd"]),
      Skill(name: "Microsoft Office", percentage: 80, category: SkillCategory.tool, icon: "📄", keywords: ["word", "excel", "powerpoint", "teams"]),
      Skill(name: "Excel (Bootcamp)", percentage: 72, category: SkillCategory.tool, icon: "📈", keywords: ["formulas", "pivot-tables", "analysis"]),
      Skill(name: "Canva", percentage: 78, category: SkillCategory.tool, icon: "🎨", keywords: ["design", "templates", "branding"]),
      Skill(name: "Generative AI (L&D)", percentage: 60, category: SkillCategory.tool, icon: "🤖", keywords: ["prompt-engineering", "chatgpt", "automation"]),

      // Soft Skills
      Skill(name: "Team Collaboration", percentage: 90, category: SkillCategory.softSkill, icon: "🤝", keywords: ["communication", "teamwork", "agile"]),
      Skill(name: "Team Leadership", percentage: 85, category: SkillCategory.softSkill, icon: "👥", keywords: ["mentoring", "delegation", "coordination"]),
      Skill(name: "Leading Development Teams", percentage: 80, category: SkillCategory.softSkill, icon: "🚀", keywords: ["technical-leadership", "project-management", "strategy"]),
      Skill(name: "Project Management", percentage: 75, category: SkillCategory.softSkill, icon: "📋", keywords: ["planning", "execution", "deadlines"]),
      Skill(name: "Problem Solving", percentage: 88, category: SkillCategory.softSkill, icon: "💡", keywords: ["critical-thinking", "troubleshooting", "innovation"]),
      Skill(name: "Business Strategy", percentage: 70, category: SkillCategory.softSkill, icon: "📊", keywords: ["market-analysis", "planning", "growth"]),
      Skill(name: "Communication", percentage: 85, category: SkillCategory.softSkill, icon: "💬", keywords: ["presentation", "negotiation", "networking"]),
      Skill(name: "Time Management", percentage: 80, category: SkillCategory.softSkill, icon: "⏰", keywords: ["prioritization", "efficiency", "deadlines"]),
    ];
  }
}
