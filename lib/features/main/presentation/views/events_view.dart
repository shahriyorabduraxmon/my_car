import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_car/assets/colors/colors.dart';
import 'package:my_car/features/common/utils/space.dart';
import 'package:my_car/features/main/presentation/controller/bloc/main_bloc.dart';
import 'package:my_car/features/main/presentation/widgets/event_card.dart';

class EventsView extends StatelessWidget {
  const EventsView({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<MainBloc>().add(GetEvent());
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Hodisalar",
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            color: white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: BlocBuilder<MainBloc, MainState>(
        builder: (context, state){
          return ListView.separated(
            padding: EdgeInsets.all(16),
            itemCount: state.events.length,
            separatorBuilder: (context, index){
              return verticalSpace(16);
            },
            itemBuilder: (context, index){
              return EventCard(event: state.events[index]);
            },
          );
        },
      ),
    );
  }
}
