import 'package:flutter/cupertino.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/db_helper_constants.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/truecopy_dde_signing/truecopy_dde_signing_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:async';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper.internal();
  factory DatabaseHelper() => _instance;

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  DatabaseHelper.internal();

  initDb() async {
    String path = join(await getDatabasesPath(), 'reachmyindia.db');
    var db = await openDatabase(path, version: 1, onCreate: _onCreate);
    return db;
  }

  void _onCreate(Database db, int newVersion) async {
    await db.execute('''
    CREATE TABLE truecopydde_table (
        ESignFlag TEXT,
        EStampFlag TEXT,
        IndividualOrCommercial TEXT,
        State TEXT,
        FirstPartyName TEXT,
        SecondPartyName TEXT,
        StampDutyAmount TEXT,
        ConsiderationPrice TEXT,
        DescriptionOfDocument TEXT,
        StampDutyPaidBy TEXT,
        ArticleCode TEXT,
        FirstPartyPincode TEXT,
        SecondPartyPincode TEXT,
        FPOfficiallyValidDocumentType TEXT,
        FPOfficiallyValidDocumentIDValue TEXT,
        SPOfficiallyValidDocumentType TEXT,
        SPOfficiallyValidDocumentIDValue TEXT,
        EntityName TEXT,
        EntityPANNumber TEXT,
        EntityLegalConstitution TEXT,
        DateOfIncorporation TEXT,
        EntityEmailId TEXT,
        EntityContactNo TEXT,
        RegisteredOfficeAddress TEXT,
        RegisteredOfficeAddressPinCode TEXT,
        CommunicationAddress TEXT,
        CommunicationAddressPinCode TEXT,
        ServiceCode TEXT,
        UserCode TEXT,
        TPUser TEXT,
        PartyName TEXT,
        RelationshipWithParty TEXT,
        PartyPrimaryEmailId TEXT,
        PartyPrimaryMobileNo TEXT,
        OfficialValidDocType TEXT,
        OfficialValidDocIDValue TEXT,
        PartyPermAddress TEXT,
        PartyPermPincode TEXT,
        SignatoryDOB TEXT,
        PartyLegalConstitution TEXT,
        PartyType TEXT,
        PartyCIN TEXT,
        SignatoryGender TEXT,
        CKYC TEXT,
        SignatoryType TEXT,
        Amount TEXT,
        PurposeOfAffidavit TEXT,
        trueCopyTranNo TEXT
    )
    ''');
  }



  Future<int> insertTrueCopyDDESigningModel(
      {required TrueCopyDDESigningModel model}) async {
    var dbClient = await db;
    return await dbClient.insert(
      DbTableName.trueCopyDDESigningTable,
      model.toJson(),
      //conflictAlgorithm: ConflictAlgorithm.,
    );
  }

  Future<List<Map<String, dynamic>>> queryDbByTableName(
      {required String tableName}) async {
    var dbClient = await db;
    return await dbClient.query(tableName);
  }

   clearAllDataByTableName({required String tableName}) async {
    var dbClient = await db;
     await dbClient.delete(tableName);
    debugPrint('***********Successfully cleared DATA IN db*****************');
/*    var result = await dbClient.query(DbTableName.trueCopyDDESigningTable,limit: 1);
    if (result.isNotEmpty) {
      print('Latest query TrueCopyDDESigningModel from delete');
      print(TrueCopyDDESigningModel.fromJson(result.first));
      print('---------------------------------');
      // return TrueCopyDDESigningModel.fromJson(result.first);
    } else {
      // return const TrueCopyDDESigningModel();
    }*/
  }

  Future<dynamic> insertOrUpdateTrueCopyDDESigningData(
      {required TrueCopyDDESigningModel trueCopyDDESigningModel}) async {
    try{
      var dbClient = await db;

      final result = await dbClient.query(DbTableName.trueCopyDDESigningTable);

      if (result.isEmpty) {
        debugPrint(' No record exists, insert the new record');
        return await dbClient.insert(
          DbTableName.trueCopyDDESigningTable,
          trueCopyDDESigningModel.toJson(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      } else {
        debugPrint('Record exists, update the record');
        return await dbClient.update(
          DbTableName.trueCopyDDESigningTable,
          trueCopyDDESigningModel.toJson(),
          where: '1 = 1',
        );
      }
    }catch(e){
      debugPrint('$e');
    }
  }

  Future<dynamic> removeExistingAndInsertLatestTrueCopyDDESigningData(
      {required TrueCopyDDESigningModel trueCopyDDESigningModel}) async {
    try{
      var dbClient = await db;
      return await dbClient.insert(
        DbTableName.trueCopyDDESigningTable,
        trueCopyDDESigningModel.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

    }catch(e){
      debugPrint('$e');
    }
  }

  updateTrueCopyDDESigningData({
    String? ESignFlag,
    String? EStampFlag,
    String? IndividualOrCommercial,
    String? State,
    String? FirstPartyName,
    String? SecondPartyName,
    String? StampDutyAmount,
    String? ConsiderationPrice,
    String? DescriptionOfDocument,
    String? StampDutyPaidBy,
    String? ArticleCode,
    String? FirstPartyPincode,
    String? SecondPartyPincode,
    String? FPOfficiallyValidDocumentType,
    String? FPOfficiallyValidDocumentIDValue,
    String? SPOfficiallyValidDocumentType,
    String? SPOfficiallyValidDocumentIDValue,
    String? EntityName,
    String? EntityPANNumber,
    String? EntityLegalConstitution,
    String? DateOfIncorporation,
    String? EntityEmailId,
    String? EntityContactNo,
    String? RegisteredOfficeAddress,
    String? RegisteredOfficeAddressPinCode,
    String? CommunicationAddress,
    String? CommunicationAddressPinCode,
    String? ServiceCode,
    String? UserCode,
    String? TPUser,
    // String? PartyName,
    // String? RelationshipWithParty,
    // String? PartyPrimaryEmailId,
    // String? PartyPrimaryMobileNo,
    // String? OfficialValidDocType,
    // String? OfficialValidDocIDValue,
    // String? PartyPermAddress,
    // String? PartyPermPincode,
    // String? SignatoryDOB,
    // String? PartyLegalConstitution,
    // String? PartyType,
    // String? PartyCIN,
    // String? SignatoryGender,
    // String? CKYC,
    // String? SignatoryType,
    String? Amount,
    String? PurposeOfAffidavit,
    String? trueCopyTranNo,
  }) async {
    var dbClient = await db;
    var existingRecords =
        await dbClient.query(DbTableName.trueCopyDDESigningTable);

    TrueCopyDDESigningModel newValues = TrueCopyDDESigningModel(
      ESignFlag: ESignFlag!.isNotEmpty
          ? ESignFlag
          : existingRecords!.first['ESignFlag'].toString().isNotEmpty
              ? existingRecords!.first[''].toString()
              : '',
      EStampFlag: EStampFlag ?? '',
      IndividualOrCommercial: IndividualOrCommercial ?? '',
      State: State ?? '',
      FirstPartyName: FirstPartyName ?? '',
      SecondPartyName: SecondPartyName ?? '',
      StampDutyAmount: StampDutyAmount! ?? '',
      ConsiderationPrice: ConsiderationPrice! ?? '',
      DescriptionOfDocument: DescriptionOfDocument ?? '',
      StampDutyPaidBy: StampDutyPaidBy ?? '',
      ArticleCode: ArticleCode ?? '',
      FirstPartyPincode: FirstPartyPincode ?? '',
      SecondPartyPincode: SecondPartyPincode ?? '',
      FPOfficiallyValidDocumentType: FPOfficiallyValidDocumentType ?? '',
      FPOfficiallyValidDocumentIDValue: FPOfficiallyValidDocumentIDValue ?? '',
      SPOfficiallyValidDocumentType: SPOfficiallyValidDocumentType ?? '',
      SPOfficiallyValidDocumentIDValue: SPOfficiallyValidDocumentIDValue ?? '',
      EntityName: EntityName ?? '',
      EntityPANNumber: EntityPANNumber ?? '',
      EntityLegalConstitution: EntityLegalConstitution ?? '',
      DateOfIncorporation: DateOfIncorporation ?? '',
      EntityEmailId: EntityEmailId ?? '',
      EntityContactNo: EntityContactNo ?? '',
      RegisteredOfficeAddress: RegisteredOfficeAddress ?? '',
      RegisteredOfficeAddressPinCode: RegisteredOfficeAddressPinCode ?? '',
      CommunicationAddress: CommunicationAddress ?? '',
      CommunicationAddressPinCode: CommunicationAddressPinCode ?? '',
      ServiceCode: ServiceCode ?? '',
      UserCode: UserCode ?? '',
      TPUser: TPUser ?? '',
      // PartyName: PartyName ?? '',
      // RelationshipWithParty: RelationshipWithParty ?? '',
      // PartyPrimaryEmailId: PartyPrimaryEmailId ?? '',
      // PartyPrimaryMobileNo: PartyPrimaryMobileNo ?? '',
      // OfficialValidDocType: OfficialValidDocType ?? '',
      // OfficialValidDocIDValue: OfficialValidDocIDValue ?? '',
      // PartyPermAddress: PartyPermAddress ?? '',
      // PartyPermPincode: PartyPermPincode ?? '',
      // SignatoryDOB: SignatoryDOB ?? '',
      // PartyLegalConstitution: PartyLegalConstitution ?? '',
      // PartyType: PartyType ?? '',
      // PartyCIN: PartyCIN ?? '',
      // SignatoryGender: SignatoryGender ?? '',
      // CKYC: CKYC ?? '',
      // SignatoryType: SignatoryType ?? '',
      Amount: Amount! ?? '',
      PurposeOfAffidavit: PurposeOfAffidavit ?? '',
      trueCopyTranNo: trueCopyTranNo ?? '',
    );

    Map<String, dynamic> newValuesMap = newValues.toJson();
    if (existingRecords.isEmpty) {
      return await dbClient.insert(
          DbTableName.trueCopyDDESigningTable, newValuesMap);
    } else {
      debugPrint('Data found in DB');
      var currentData = existingRecords.first;
      print('******************');
      print(newValues);
      print('currentData: $currentData');
      print('******************');
      newValuesMap.forEach((key, value) {
        print('$key : $value');
        currentData[key] = value;
      });

      String whereClause =
          currentData.keys.map((key) => "$key = ?").join(" AND ");
      List<dynamic> whereArgs = currentData.values.toList();
      debugPrint('Code workking till 268');
      await dbClient.update(
        DbTableName.trueCopyDDESigningTable,
        currentData,
        where: whereClause,
        whereArgs: whereArgs,
      );
      debugPrint('Code workking till 275');
    }
  }

  Future<TrueCopyDDESigningModel> queryAllDataFromTrueCopyDDESigning() async {
    var dbClient = await db;
    var result = await dbClient.query(DbTableName.trueCopyDDESigningTable);
    if (result.isNotEmpty) {
      print('Latest query TrueCopyDDESigningModel');
      print(TrueCopyDDESigningModel.fromJson(result.first));
      print('---------------------------------');
      return TrueCopyDDESigningModel.fromJson(result.first);
    } else {
      return const TrueCopyDDESigningModel();
    }
  }

  Future<TrueCopyDDESigningModel?> fetchDataByPartyName(String PartyName) async {
    var dbClient = await db;
    try {
      var result = await dbClient.query(
        DbTableName.trueCopyDDESigningTable,
        where: 'PartyName = ?',
        whereArgs: [PartyName],
      );

      if (result.isNotEmpty) {
        print("Fetched data: ${result.first}");
        return TrueCopyDDESigningModel.fromJson(result.first);
      } else {
        print("No data found for PartyName: $PartyName");
        return null;
      }
    } catch (e) {
      print("Error fetching data by PartyName: $e");
      rethrow;
    }
  }
}
