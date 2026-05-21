class Stethoscope {
  final int? id;
  final String brand;
  final int price;
  Stethoscope({this.id,required this.brand,required this.price});
  Map<String,Object?> toMap(){
    return {
      'id':id,'brand':brand,'price':price
    };
  }

  @override
  String toString() {
    // TODO: implement toString
    return "id $id brand $brand price $price";
  }
}