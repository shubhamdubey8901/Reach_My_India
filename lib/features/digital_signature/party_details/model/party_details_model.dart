

class PartyDetailsModel {
  String name;
  String idProofNumber;
  int mobileNumber;
  int pinCode;
  String selectedProof;

  PartyDetailsModel({
    required this.name,
    required this.idProofNumber,
    required this.mobileNumber,
    required this.pinCode,
    required this.selectedProof,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'idProofNumber': idProofNumber,
      'mobileNumber': mobileNumber,
      'pinCode': pinCode,
      'selectedProof': selectedProof,
    };
  }

  factory PartyDetailsModel.fromMap(Map<String, dynamic> map) {
    return PartyDetailsModel(
      name: map['name'],
      idProofNumber: map['idProofNumber'],
      mobileNumber: map['mobileNumber'],
      pinCode: map['pinCode'],
      selectedProof: map['selectedProof'],
    );
  }
}
