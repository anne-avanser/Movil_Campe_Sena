// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'documento_local.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DocumentoLocalAdapter extends TypeAdapter<DocumentoLocal> {
  @override
  final int typeId = 2;

  @override
  DocumentoLocal read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DocumentoLocal(
      id: fields[0] as String,
      solicitudId: fields[1] as String,
      categoria: fields[2] as String,
      nombre: fields[3] as String,
      path: fields[4] as String,
      mime: fields[5] as String,
      sizeBytes: fields[6] as int,
      pendingSync: fields[7] as bool,
      createdAt: fields[8] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, DocumentoLocal obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.solicitudId)
      ..writeByte(2)
      ..write(obj.categoria)
      ..writeByte(3)
      ..write(obj.nombre)
      ..writeByte(4)
      ..write(obj.path)
      ..writeByte(5)
      ..write(obj.mime)
      ..writeByte(6)
      ..write(obj.sizeBytes)
      ..writeByte(7)
      ..write(obj.pendingSync)
      ..writeByte(8)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentoLocalAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
