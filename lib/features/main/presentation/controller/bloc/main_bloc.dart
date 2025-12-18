import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_car/core/usecases/usecase.dart';
import 'package:my_car/features/main/domain/entity/event_data_entity.dart';
import 'package:my_car/features/main/domain/usecase/create_event_usecase.dart';
import 'package:my_car/features/main/domain/usecase/get_event_usecase.dart';

part 'main_event.dart';
part 'main_state.dart';

class MainBloc extends Bloc<MainEvent, MainState> {
  final CreateEventUseCase createEvent = CreateEventUseCase();
  final GetEventUseCase getEvent = GetEventUseCase();
  MainBloc() : super(const MainState()) {

    on<CreateEvent>((event, emit) async {
      var result = await createEvent.call(event.event);

      if (result.isRight) {
        event.onSuccess();
        emit(state.copyWith(isUpdate: !state.isUpdate));
      }else if(result.isLeft){
        event.onError();
        emit(state.copyWith(isUpdate: !state.isUpdate));
      }
    });

    on<GetEvent>((event, emit) async {
      var result = await getEvent.call(NoParams());

      if (result.isRight) {
        emit(state.copyWith(events: result.right));
      }else if(result.isLeft){
      }
    });
  }
}
