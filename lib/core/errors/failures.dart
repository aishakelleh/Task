import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable{
 const Failure([List properties= const <dynamic>[]]);
}

class ServerFailure {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}
class CachFailure extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();


}