abstract class MyRepository<T>{
  Future<List<T>> readAll();
  Future<T> read(dynamic id);
  Future<void> insert(T object);
  Future<void> delete(dynamic id);
  Future<T> update(dynamic id,T object);
}

//CONTINUE CREATE MODEL REPOSITORY, CREATE TWO, ONE FOR FIREBASE and ONE FOR SQLITE