import 'package:chat_module/constants/app_common_style.dart';
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

class ImageItemWidget extends StatelessWidget {
  const ImageItemWidget({
    super.key,
    this.onTap,
    this.isSelected = false,
    required this.entity,
    required this.option,
  });

  final AssetEntity entity;
  final ThumbnailOption option;
  final GestureTapCallback? onTap;
  final bool isSelected;

  Widget buildContent(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: _buildImageWidget(context, entity, option, isSelected: isSelected),
    );
  }

  Widget _buildImageWidget(
    BuildContext context,
    AssetEntity entity,
    ThumbnailOption option, {
    bool isSelected = false,
  }) {
    return Stack(
      children: <Widget>[
        Positioned.fill(
          child: AssetEntityImage(
            entity,
            isOriginal: false,
            thumbnailSize: option.size,
            thumbnailFormat: option.format,
            fit: BoxFit.cover,
          ),
        ),
        PositionedDirectional(
          top: 5,
          end: 5,
          child: Container(
            height: 18,
            width: 18,
            padding: EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: AppCommonStyle.green4CBA5B)
                  : null,
            ),
            child: isSelected
                ? Container(
                    decoration: BoxDecoration(
                      color: AppCommonStyle.green4CBA5B,
                      shape: BoxShape.circle,
                    ),
                  )
                : SizedBox.shrink(),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: buildContent(context),
    );
  }
}
