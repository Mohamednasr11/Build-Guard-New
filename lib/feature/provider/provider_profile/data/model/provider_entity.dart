import 'dart:convert';

class ProviderEntity {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String? password;
  final String? bio;
  final String? image;
  final List<String>? skills;
  final String? about;
  final String? profession;
  final List<String>? previousWork;

  ProviderEntity({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.password,
    this.bio,
    this.image,
    this.skills,
    this.about,
    this.profession,
    this.previousWork,
  });

  // تحويل من Map لـ Entity
  factory ProviderEntity.fromMap(Map<String, dynamic> map) {
    return ProviderEntity(
      id: map['id'] as int?,
      name: map['name'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String,
      password: map['password'] as String?,
      bio: map['bio'] as String?,
      image: map['image'] as String?,
      skills: map['skills'] != null
          ? List<String>.from(json.decode(map['skills'] as String))
          : null,
      about: map['about'] as String?,
      profession: map['profession'] as String?,
      previousWork: map['previous_work'] != null
          ? List<String>.from(json.decode(map['previous_work'] as String))
          : null,
    );
  }

  // تحويل من Entity لـ Map
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      if (password != null) 'password': password,
      if (bio != null) 'bio': bio,
      if (image != null) 'image': image,
      if (skills != null) 'skills': json.encode(skills),
      if (about != null) 'about': about,
      if (profession != null) 'profession': profession,
      if (previousWork != null) 'previous_work': json.encode(previousWork),
    };
  }

  // نسخة من الكائن مع تعديل بعض الحقول
  ProviderEntity copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? password,
    String? bio,
    String? image,
    List<String>? skills,
    String? about,
    String? profession,
    List<String>? previousWork,
  }) {
    return ProviderEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      bio: bio ?? this.bio,
      image: image ?? this.image,
      skills: skills ?? this.skills,
      about: about ?? this.about,
      profession: profession ?? this.profession,
      previousWork: previousWork ?? this.previousWork,
    );
  }
}
