class Details {
  final String name;
  final String picture;
  final String dob;
  final String location;
  bool favorite;

  Details({
    required this.name,
    required this.picture,
    required this.dob,
    required this.location,
    this.favorite = false,
  });

  factory Details.fromJson(Map<String, dynamic> json) {
    return Details(
      name: json["name"]["first"],
      picture: json["picture"]["large"],
      dob: json["dob"]["age"].toString(),
      location: json["location"]["city"],
      favorite: false,
    );
  }
  Map<String, dynamic> toJson() {
    return {"name": name, "picture": picture, "dob": dob, "location": location};
  }
}
