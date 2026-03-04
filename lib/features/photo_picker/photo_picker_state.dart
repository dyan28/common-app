import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:photo_manager/photo_manager.dart';

part 'photo_picker_state.freezed.dart';

@freezed
class PhotoPickerState with _$PhotoPickerState {
  factory PhotoPickerState({
    AssetPathEntity? path,
    @Default(0) int page,
    @Default(false) bool isLoading,
    @Default(false) bool showGalleryPhoto,
    @Default(false) bool isLoadingMore,
    List<AssetEntity>? entities,
    @Default([]) List<AssetEntity> entitiesSelected,
    @Default(50) int sizePerPage,
    @Default(0) int totalEntitiesCount,
  }) = _PhotoPickerState;
}
