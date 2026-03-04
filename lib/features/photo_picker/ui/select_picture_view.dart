import 'package:chat_module/features/photo_picker/photo_picker_controller.dart';
import 'package:chat_module/features/photo_picker/ui/image_item_widget.dart';
import 'package:chat_module/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:photo_manager/photo_manager.dart';

class SelectPictureView extends ConsumerWidget {
  const SelectPictureView({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(photoPickerControllerProvider);
    final notifier = ref.read(photoPickerControllerProvider.notifier);
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: context.screenHeight * 0.45),
      child: (state.entities ?? []).isEmpty
          ? Center(
              child: Text('Không có ảnh nào'),
            )
          : GridView.builder(
              physics: AlwaysScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 1,
                crossAxisSpacing: 1,
              ),
              padding: EdgeInsets.symmetric(horizontal: 4),
              shrinkWrap: true,
              itemCount: state.entities?.length, // total number of items
              itemBuilder: (context, index) {
                return ImageItemWidget(
                  isSelected:
                      state.entitiesSelected.contains(state.entities![index]),
                  key: ValueKey<int>(index),
                  entity: state.entities![index],
                  onTap: () {
                    notifier.onSelected(state.entities![index]);
                  },
                  option:
                      const ThumbnailOption(size: ThumbnailSize.square(200)),
                );
              },
            ),
    );
  }
}
