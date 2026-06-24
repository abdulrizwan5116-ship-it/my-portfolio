// widgets/project_card.dart
//
// A reusable card widget that displays one project in the Projects grid.
// It receives a Project object and renders:
//   • A coloured image placeholder rectangle
//   • The project title
//   • A short description
//   • Technology chip badges

import 'package:flutter/material.dart';
import '../models/portfolio_data.dart';

class ProjectCard extends StatelessWidget {
  final Project project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    // Card adds a white background with a subtle shadow (elevation).
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          // crossAxisAlignment.start aligns all children to the left edge.
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image Placeholder ────────────────────────────────────────
            // In a real app this would be an Image.network() or Image.asset().
            Container(
              height: 180,
              width: double.infinity, // Fill the full card width
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade700, Colors.blue.shade500],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: 16,
                    top: 16,
                    child: Opacity(
                      opacity: 0.18,
                      child: Icon(
                        _projectIcon(project.title),
                        size: 88,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    bottom: 20,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _projectIcon(project.title),
                          size: 40,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          project.imageLabel,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Text content area ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Project title
                  Text(
                    project.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Project description
                  Text(
                    project.description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      height: 1.5, // Line height for readability
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ── Technology chips ─────────────────────────────────────
                  // Wrap lays out children left-to-right, wrapping to the next
                  // line when there's no more horizontal space.
                  Wrap(
                    spacing: 6,  // Horizontal gap between chips
                    runSpacing: 6, // Vertical gap between chip rows
                    children: project.technologies.map((tech) {
                      // Chip is a Material Design label badge.
                      return Chip(
                        label: Text(
                          tech,
                          style: const TextStyle(fontSize: 12, color: Colors.blue),
                        ),
                        backgroundColor: Colors.blue.shade100,
                        padding: EdgeInsets.zero,
                        materialTapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  IconData _projectIcon(String title) {
    final lower = title.toLowerCase();
    if (lower.contains('python')) {
      return Icons.code;
    }
    if (lower.contains('flutter')) {
      return Icons.phone_android;
    }
    if (lower.contains('aiml') || lower.contains('ml')) {
      return Icons.smart_toy;
    }
    return Icons.work_outline;
  }}
