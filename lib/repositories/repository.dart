import 'package:petshop/models/entidad.dart';

class Repository<T extends Entidad>{

  final List<T>_items=[];
  
  void add(T item){
    _items.add(item);
  }


List<T>getAll(){
  return _items;
  }

  T? findById(int id){
    return _items.where((item)=>item.id==id).firstOrNull;
  }

  T? findById2(int id){
    try{
    return _items.firstWhere((item)=>item.id==id);
  }catch(_){
    return null;
  }
}
}




