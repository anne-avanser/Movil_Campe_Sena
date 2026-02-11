// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'solicitud_local.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SolicitudLocalAdapter extends TypeAdapter<SolicitudLocal> {
  @override
  final int typeId = 1;

  @override
  SolicitudLocal read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SolicitudLocal(
      id: fields[0] as String,
      tipoSolicitud: fields[1] as String,
      estado: fields[2] as String,
      pendingSync: fields[3] as bool,
      data: (fields[4] as Map).cast<String, dynamic>(),
      createdAt: fields[5] as DateTime,
      updatedAt: fields[6] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, SolicitudLocal obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.tipoSolicitud)
      ..writeByte(2)
      ..write(obj.estado)
      ..writeByte(3)
      ..write(obj.pendingSync)
      ..writeByte(4)
      ..write(obj.data)
      ..writeByte(5)
      ..write(obj.createdAt)
      ..writeByte(6)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SolicitudLocalAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
