class Role{
  final String desc;
  const Role(this.desc);

  Role copyWith({
    String? desc,
  }) {
    return Role(
      desc ?? this.desc,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'description': desc,
    };
  }

  factory Role.fromJson(Map<String, dynamic> map) {
    return Role(
      map['description'] as String,
    );
  }

  @override
  String toString() => 'Role(description: $desc)';

}

