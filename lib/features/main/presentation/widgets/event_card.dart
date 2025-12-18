import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:my_car/assets/colors/colors.dart';
import 'package:my_car/features/common/utils/log_service.dart';
import 'package:my_car/features/common/utils/space.dart';
import 'package:my_car/features/main/domain/entity/event_data_entity.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event});

  final EventDataEntity event;

  @override
  Widget build(BuildContext context) {
    Log.e(event.event.toString());
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: white
      ),
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(8),
            child: Image.file(
              File(event.image),
              fit: BoxFit.cover,
            ),
          ),
          horizontalSpace(8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                event.event.name,
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  color: black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.start,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
              verticalSpace(4),
              Text(
                event.commit,
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  color: gray,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.start,
                overflow: TextOverflow.ellipsis,
                maxLines: 4,
              ),
            ],
          )
        ],
      ),
    );
  }
}
