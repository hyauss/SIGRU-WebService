class HospitalModel {
    final String id;
    final String nome;

    HospitalModel({
        required this.id,
        required this.nome,
    });

    factory HospitalModel.fromJson(Map<String, dynamic> json) {
        return HospitalModel(
            id: json['id'].toString(),
            nome: json['nome'].toString(),
        );
    }
}