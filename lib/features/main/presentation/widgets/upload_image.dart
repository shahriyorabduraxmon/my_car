import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:my_car/assets/colors/colors.dart';
import 'package:my_car/assets/constants/icons.dart';
import 'package:my_car/core/exceptions/for_context.dart';
import 'package:my_car/features/common/utils/my_function.dart';
import 'package:my_car/features/common/utils/space.dart';

class UploadImage extends StatelessWidget {
  const UploadImage({super.key, required this.imageCtr});

  final ValueNotifier<String?> imageCtr;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(16)
      ),
      child: Padding(
        padding: EdgeInsets.all(10),
        child: GestureDetector(
          onTap: () {
            MyFunctions.selectGalleyImage(context, imageCtr)
                .then((value) {
            });
          },
          child: ValueListenableBuilder(
              valueListenable: imageCtr,
              builder: (context, path, _) {
                return path != null
                    ? _buildImagePreview(context, path)
                    : _buildEmptyImageBox(
                    context, "Rasmni yuklang");
              }),
        ),
      ),
    );
  }

  Widget _buildImagePreview(BuildContext context, String path) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          height: 208,
          width: double.infinity,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: path.startsWith('http://') || path.startsWith('https://')
                ? Image.network(
              path,
              fit: BoxFit.cover,
            )
                : Image.file(
              File(path),
              fit: BoxFit.cover,
            ),
          ),
        ),
        ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                child: Container(
                  height: 106,
                  width: (context.w - 50) * 0.5,
                  decoration: BoxDecoration(
                      color: green.withOpacity(.5),
                      border: Border.all(color: green),
                      borderRadius: BorderRadius.circular(10)),
                ))),
        AppIcons.addPhoto.svg(height: 44)
      ],
    );
  }

  Widget _buildEmptyImageBox(BuildContext context, String text) {
    return SizedBox(
      height: 208,
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: gray,
          borderRadius: BorderRadius.circular(10)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                color: black,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
            verticalSpace(10),
            AppIcons.addPhoto.svg(
              height: 44,
              width: 44,
            )
          ],
        ),
      ),
    );
  }
}
