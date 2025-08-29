import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';
import 'package:vshop/features/app/data/models/version_update_model.dart';
import 'package:vshop/features/app/domain/entities/errors.dart';
import 'package:vshop/features/app/domain/entities/metadata.dart';
import 'package:vshop/features/app/domain/entities/version_update.dart';

class Mapper {
  static Errors errorFromModel(ErrorsModel errorsModel) {
    return Errors(message: errorsModel.message);
  }

  static Metadata metadataFromModel(MetadataModel metadataModel) {
    return Metadata(
        totalItems: metadataModel.totalItems,
        totalPages: metadataModel.totalPages,
        currentPage: metadataModel.currentPage);
  }

  static VersionUpdate versionFromModel(
      AppDataModel appDataModel, bool showDialog) {
    return VersionUpdate(
        showDialog: showDialog,
        isForcedUpdate: appDataModel.isForcedUpdate,
        versionName: appDataModel.versionName,
        appName: appDataModel.appName,
        buildNumber: appDataModel.buildNumber,
        directLink: appDataModel.downloadLink?.directLink,
        storeLink: appDataModel.downloadLink?.store!,
        changeLog: appDataModel.changeLog);
  }
}
