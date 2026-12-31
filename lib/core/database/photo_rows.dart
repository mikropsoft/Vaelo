import 'package:drift/drift.dart';

import '../domain/photo.dart';
import 'app_database.dart';

/// Pictures live inside the encrypted database like everything else, in one
/// table for every kind of thing that can hold them.
class PhotoRows {
  PhotoRows(this._db, this._table, {required this._owner});

  final AppDatabase _db;
  final TableInfo<Table, dynamic> _table;
  final String _owner;

  String get _name => _table.actualTableName;

  /// Everything about the pictures but what they show, for all owners or the
  /// one with the id [of], in order.
  Future<List<T>> list<T extends Photo>(
    T Function({
      required int id,
      required int owner,
      required int width,
      required int height,
      required int sortOrder,
    })
    make, {
    int? of,
  }) async {
    final rows = await _db
        .customSelect(
          'SELECT id, "$_owner" AS owner, width, height, sort_order FROM "$_name" '
          '${of == null ? '' : 'WHERE "$_owner" = ?1 '}ORDER BY sort_order, id',
          variables: [if (of != null) Variable(of)],
        )
        .get();
    return [
      for (final row in rows)
        make(
          id: row.read('id'),
          owner: row.read('owner'),
          width: row.read('width'),
          height: row.read('height'),
          sortOrder: row.read('sort_order'),
        ),
    ];
  }

  /// Returns the id and the place of the new picture.
  Future<({int id, int sortOrder})> add(int owner, PhotoDraft photo, DateTime now) async {
    final order = photo.sortOrder ?? await _nextOrder(owner);
    final id = await _db.customInsert(
      'INSERT INTO "$_name" ("$_owner", content, width, height, sort_order, created_at) '
      'VALUES (?1, ?2, ?3, ?4, ?5, ?6)',
      variables: [
        Variable(owner),
        Variable(photo.content),
        Variable(photo.width),
        Variable(photo.height),
        Variable(order),
        Variable(now),
      ],
      updates: {_table},
    );
    return (id: id, sortOrder: order);
  }

  Future<int> _nextOrder(int owner) async {
    final row = await _db
        .customSelect(
          'SELECT coalesce(max(sort_order), -1) + 1 AS next FROM "$_name" WHERE "$_owner" = ?1',
          variables: [Variable(owner)],
        )
        .getSingle();
    return row.read('next');
  }

  /// What a picture shows, or null if it is gone.
  Future<Uint8List?> content(int id) async {
    final row = await _db
        .customSelect('SELECT content FROM "$_name" WHERE id = ?1', variables: [Variable(id)])
        .getSingleOrNull();
    return row?.read<Uint8List>('content');
  }

  /// Takes a picture out and returns whose it was and what it takes to put it
  /// back.
  Future<({int owner, PhotoDraft photo})?> remove(int id) async {
    final row = await _db
        .customSelect('SELECT * FROM "$_name" WHERE id = ?1', variables: [Variable(id)])
        .getSingleOrNull();
    if (row == null) return null;
    await _db.customUpdate(
      'DELETE FROM "$_name" WHERE id = ?1',
      variables: [Variable(id)],
      updates: {_table},
      updateKind: UpdateKind.delete,
    );
    return (
      owner: row.read<int>(_owner),
      photo: PhotoDraft(
        content: row.read('content'),
        width: row.read('width'),
        height: row.read('height'),
        sortOrder: row.read('sort_order'),
      ),
    );
  }
}
