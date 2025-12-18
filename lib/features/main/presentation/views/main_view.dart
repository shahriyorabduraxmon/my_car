import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_car/assets/colors/colors.dart';
import 'package:my_car/assets/constants/icons.dart';
import 'package:my_car/features/common/navigation/routs_contact.dart';
import 'package:my_car/features/common/utils/space.dart';
import 'package:my_car/features/common/widgets/custom_drop_down.dart';
import 'package:my_car/features/common/widgets/custom_text_field.dart';
import 'package:my_car/features/common/widgets/w_button.dart';
import 'package:my_car/features/main/domain/entity/event_data_entity.dart';
import 'package:my_car/features/main/domain/entity/event_entity.dart';
import 'package:my_car/features/main/presentation/controller/bloc/main_bloc.dart';
import 'package:my_car/features/main/presentation/controller/main_controller.dart';
import 'package:my_car/features/main/presentation/widgets/upload_image.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  MainController controller = MainController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          GestureDetector(
            onTap: (){
              context.pushNamed(RoutsContact.events);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Eventlar",
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    color: white,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                horizontalSpace(4),
                AppIcons.document.svg(),
              ],
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 24
        ),
        child: Column(
          children: [
            verticalSpace(24),
            CustomDropDown(hintText: 'Hodisa turi',
                selectItemCtr: controller.selectEventCtr,
                items: controller.events,
                itemToString: (event) => event.name),
            verticalSpace(16),
            CustomTextField(
              controller: controller.commitCtr,
              maxLines: 8,
              hint: "Izoh",
            ),
            verticalSpace(16),
            UploadImage(imageCtr: controller.imageCtr,),
            verticalSpace(16),
            WButton(
              onTap: () {
                if(controller.selectEventCtr.value != null || controller.commitCtr.text.isNotEmpty || controller.imageCtr.value != null){
                  context.read<MainBloc>().add(CreateEvent(event: EventDataEntity(
                      event: controller.selectEventCtr.value ?? EventEntity(),
                      commit: controller.commitCtr.text,
                      image: controller.imageCtr.value ?? ''
                  ), onError: (){}, onSuccess: (){
                    controller.selectEventCtr.value = null;
                    controller.commitCtr.clear();
                    controller.imageCtr.value = null;
                  }));
                }
              },
              text: "Saqlash",
            )
          ],
        ),
      ),
    );
  }
}
