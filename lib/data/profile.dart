import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/profile_model.dart';

class ProfileService {
  static Future<Profile> getProfileData() async {
    // Return hardcoded profile data to avoid JSON parsing issues
    return Profile(
      name: "Ashwin Jauhary",
      title: "BCA Student | Web Developer | Tech Enthusiast",
      tagline: "Exploring technology, building projects, and aiming for a future in business & investments.",
      photo: "assets/images/profile.jpg",
      resume: "https://www.linkedin.com/in/ashwin-jauhary/",
      location: "Kanpur, Uttar Pradesh, India",
      email: "ashwin2431333@gmail.com",
      phone: "+91-95556 81211",
      github: "https://github.com/Ashwinjauhary",
      linkedin: "https://www.linkedin.com/in/ashwin-jauhary/",
      about: "Hi, I'm Ashwin Jauhary, a 2nd-year BCA student at PSIT Kanpur. I love building modern, responsive, and interactive web applications. My long-term goal is to achieve academic excellence, secure a good placement, start my own business, and grow in the stock & investment world.",
      education: [
        Education(
          degree: "Bachelor of Computer Applications",
          institution: "PSIT Kanpur",
          period: "2024 - 2027",
          description: "2nd-year BCA student with focus on web development and business applications.",
        ),
      ],
      hobbies: ["Gym", "Tech Projects", "Leadership Activities", "Stock Market Research", "AI Learning"],
      businessGoals: ["Start my own business", "Achieve academic excellence", "Secure good placement", "Build tech startup"],
      investmentGoals: ["Grow in stock & investment world", "Financial independence", "Invest in emerging technologies", "Build diverse investment portfolio"],
    );
  }
}
