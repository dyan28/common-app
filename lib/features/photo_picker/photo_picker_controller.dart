import 'package:chat_module/features/photo_picker/photo_picker_state.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'photo_picker_controller.g.dart';

@riverpod
class PhotoPickerController extends _$PhotoPickerController {
  @override
  PhotoPickerState build() {
    return PhotoPickerState();
  }

  static const maxImage = 3;

  Future<void> requestAssets() async {
    final PermissionState per = await PhotoManager.requestPermissionExtend();
    if (!per.hasAccess) {
      return;
    }
    state = state.copyWith(showGalleryPhoto: true);
    // Customize your own filter options.
    final PMFilter filter = FilterOptionGroup(
      imageOption: const FilterOption(
        sizeConstraint: SizeConstraint(ignoreSize: true),
      ),
    );
    // Obtain assets using the path entity.
    final paths = await PhotoManager.getAssetPathList(
      onlyAll: true,
      type: RequestType.image,
      filterOption: filter,
    );

    if (paths.isEmpty) {
      return;
    }
    final path = paths.first;

    final entities = await path.getAssetListPaged(
      page: 0,
      size: 50,
    );

    state = state.copyWith(entities: entities);
  }

  Future<void> onSelected(AssetEntity entity) async {
    if (state.entitiesSelected.contains(entity)) {
      final list = List<AssetEntity>.from(state.entitiesSelected);
      list.remove(entity);
      state = state.copyWith(entitiesSelected: list);
      return;
    }
    if (state.entitiesSelected.length > maxImage) {
      return;
    }
    state =
        state.copyWith(entitiesSelected: [...state.entitiesSelected, entity]);
  }

  void onCloseGalleryPhoto() {
    state = state.copyWith(entitiesSelected: [], showGalleryPhoto: false);
  }
}
