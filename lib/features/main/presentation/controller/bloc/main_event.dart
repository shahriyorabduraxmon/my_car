part of 'main_bloc.dart';

abstract class MainEvent{
  const MainEvent();
}

class CreateEvent extends MainEvent {
  final EventDataEntity event;
  final Function() onSuccess;
  final Function() onError;
  const CreateEvent({required this.event, required this.onSuccess, required this.onError});
}

class GetEvent extends MainEvent {
  const GetEvent();
}
