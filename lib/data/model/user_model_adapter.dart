import 'package:hive_flutter/hive_flutter.dart';
import 'package:soldier_assistant_application/data/model/user_model.dart';

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  UserModel read(BinaryReader reader) {
    return UserModel(
      fullName: reader.readString(),
      enlistmentDate: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      durationMonths: reader.readInt(),
      extraServiceDays: reader.readInt(),
      reductionDays: reader.readInt(),
    );
  }

  @override
  int get typeId => 0;

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer.writeString(obj.fullName);
    writer.writeInt(obj.enlistmentDate.millisecondsSinceEpoch);
    writer.writeInt(obj.durationMonths);
    writer.writeInt(obj.extraServiceDays);
    writer.writeInt(obj.reductionDays);
  }
}
