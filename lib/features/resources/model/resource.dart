class Resource {
  final int id;
  final String name;
  final String role;
  final List<String> skills;
  final bool availability;
  final int? projectId;

  Resource({
    required this.id,
    required this.name,
    required this.role,
    required this.skills,
    required this.availability,
    this.projectId,
  });

  factory Resource.fromJson(Map<String, dynamic> json) {
    return Resource(
      id: json['id'],
      name: json['name'],
      role: json['role'],
      skills: List<String>.from(json['skills']),
      availability: json['availability'],
      projectId: json['projectId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "role": role,
      "skills": skills,
      "availability": availability,
      "projectId": projectId,
    };
  }
}
