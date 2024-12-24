class CheckInFileModel{

  int id;
  int verNum;

  CheckInFileModel({required this.id,required this.verNum});

  factory CheckInFileModel.fromMap(Map<String, dynamic> map) {
    return CheckInFileModel(
      id: map['id'] as int,
      verNum: map['ver_num'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "ver_num": verNum,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CheckInFileModel) return false;
    return id == other.id && verNum == other.verNum;
  }

  @override
  int get hashCode => Object.hash(id, verNum);

}


