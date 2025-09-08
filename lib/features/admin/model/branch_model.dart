class BranchModel {
  String hotelId;
  String branchName;
  String address;

  BranchModel({
    required this.hotelId,
    required this.branchName,
    required this.address,
  });

  factory BranchModel.fromMap(Map<String, dynamic> map) {
    return BranchModel(
      hotelId: map['hotelId'] ?? '',
      branchName: map['branchName'] ?? '',
      address: map['address'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'hotelId': hotelId, 'branchName': branchName, 'address': address};
  }
}
