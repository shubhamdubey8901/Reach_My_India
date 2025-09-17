import 'dart:io';
import 'dart:math';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/database_helper.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/db_helper_constants.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/document_details/model/DDEUploadDocsModel/dde_uploaded_docs_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/document_details/model/fetch_uploaded_docs_api_response/dde_uploaded_docs_api_response.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/truecopy_dde_signing/truecopy_dde_signing_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/viewmodel/party_details_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/signatory_model/signatory_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/viewmodel/signatory_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/stamppaper_details/viewmodel/stamp_paper_viewmodel.dart';
import 'package:reachmyindia_repo/features/digital_signature/tabbars/viewmodels/tabbar_viewmodel.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:pdfrx/pdfrx.dart' as pdfr;
import 'package:path_provider/path_provider.dart';

class DocumentDetailsViewModel extends GetxController {
  final TabbarViewmodel tabbarViewModel = Get.put(TabbarViewmodel());
  final PartyDetailsController partyDetailsController =
      Get.put(PartyDetailsController());
  final StampPaperDetailsViewModel stampPaperDetailsViewModel =
      Get.put(StampPaperDetailsViewModel());

  final SignatoryDetailsViewModel signatoryDetailsViewModel =
      Get.put(SignatoryDetailsViewModel());

  final esignRequired = 0.obs; // 0: Yes, 1: No
  final selectedState = 'Select'.obs;
  final selectedStateCode = ''.obs;
  var fileName = ''.obs;
  var filePath = ''.obs;
  TextEditingController docDetailsController = TextEditingController();
  var docDescription = ''.obs;

  RxInt deletingIndex = 0.obs;

  var fetchedTrueCopyTransNo = ''.obs;
  final eSignRequired = 'Yes'.obs;
  var isFetchingStates = true.obs;
  var isDeletingDocument = false.obs;
  var isGeneratingDDEUniqueId = true.obs;
  var isDocumentUploading = false.obs;
  var isClearingParticipants = false.obs;
  var isFetchingSignatories = false.obs;

  final individualEntity = Labels.individual.obs;
  final stampPaperRequired = HelperKeys.no.obs;
  final fetchedStateFromDB = ''.obs;

  var partyDetails = TrueCopyDDESigningModel().obs;

  var availableStates = <String>['Select'].obs;
  final NetworkApiServices networkApiServices = NetworkApiServices();
  final SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();

  final DatabaseHelper _dbHelper = DatabaseHelper();
  RxList<TrueCopyDDESigningModel> items = <TrueCopyDDESigningModel>[].obs;
  var ddeUploadDocsList = <DDEUploadedDocsModel>[].obs;
  var fetchedAddedSignatories = <SignatoryModel>[].obs;

  var fileForApiF = ''.obs;
  var id = ''.obs;
  var userCode = ''.obs;
  var tpCode = ''.obs;

  RxString docDescriptionError = ''.obs;
  var onContinue = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchStates();
    // stampPaperRequired.value == HelperKeys.no;
    retrieveTrueCopyTransNo();
    fetchAllDataFromDatabase();
  }

  void fetchAllDataFromDatabase() async {
    // var result = await db.queryDbByTableName(tableName: DbTableName.trueCopyDDESigningTable);
    var result = await _dbHelper.queryDbByTableName(
        tableName: DbTableName.trueCopyDDESigningTable);
    items.value =
        result.map((item) => TrueCopyDDESigningModel.fromJson(item)).toList();
    var fetchedData = items.value.isNotEmpty
        ? items.value.first
        : const TrueCopyDDESigningModel();
    if (kDebugMode) {
      debugPrint("***********************");
      debugPrint('fetchedData.State : ${fetchedData.State}');
    }
    if (fetchedData.State != null) {
      selectedState.value = fetchedData.State.toString() == 'KA'
          ? "Karnataka"
          : fetchedData.State.toString() == 'MP'
              ? "Madhya Pradesh"
              : fetchedData.State.toString() == 'MH'
                  ? "Maharashtra"
                  : fetchedData.State.toString() == 'RJ'
                      ? "Rajasthan"
                      : fetchedData.State.toString() == 'WB'
                          ? "West Bengal"
                          : 'Select';

      //docDetailsController.text = fetchedData.DescriptionOfDocument ?? '';

      debugPrint('selectedState.value : ${selectedState.value}');
      individualEntity.value =
          fetchedData.IndividualOrCommercial.toString() == 'IND' ||
                  fetchedData.IndividualOrCommercial.toString().isEmpty
              ? HelperKeys.individual
              : HelperKeys.entity;
      if (individualEntity.value == HelperKeys.individual) {
        signatoryDetailsViewModel.onInit();
      }
      // await handleIndividualEntityTab();
      stampPaperRequired.value = (fetchedData.EStampFlag.toString() == 'Y'
          ? HelperKeys.yes
          : HelperKeys.no);
      tabbarViewModel.updateTabsList(
          entityOrIndividual: individualEntity.value,
          stampPaperRequired: stampPaperRequired.value);
      debugPrint('stampPaperRequired.value : ${stampPaperRequired.value}');
    }
  }

  Future<void> retrieveTrueCopyTransNo() async {
    var trueCopyTransNo =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.trueCopyTranNo)) ??
            '';
    print('Fetched trueCopyTransNo from preferences : $trueCopyTransNo');
    fetchedTrueCopyTransNo.value = trueCopyTransNo;
    if (fetchedTrueCopyTransNo.value.isNotEmpty) {
      await fetchUploadedDocs();
    } else {
      await generateUserCode();
    }
    print('Fetched trueCopyTransNo from preferences : $trueCopyTransNo');
  }

  ///generating device unique id
  generateUserCode() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      id.value = androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      id.value = iosInfo.identifierForVendor.toString();
    }
    if (id != null) {
      String unique6DigitId = _generate6DigitId(id.value);
      userCode.value = 'INMOB$unique6DigitId';
      tpCode.value = 'INMOB$unique6DigitId';
      await generateDDEUniqueId(userCode: userCode.value);
    }
  }

  String _generate6DigitId(String id) {
    final random = Random(id.hashCode);
    return List.generate(6, (_) => random.nextInt(10)).join();
  }

  Future<void> generateDDEUniqueId({required String userCode}) async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.generateDDEUniqueIdUrl, body: {
        ApiBodyKey.userCode: userCode,
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        isGeneratingDDEUniqueId.value = false;

        ///We're getting trueCopyTranNo as UniqueId, so assigning it
        if (responseJson[ApiResponseKeys.responseData]["UniqueId"] != null &&
            responseJson[ApiResponseKeys.responseData]["UniqueId"] != '') {
          sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.trueCopyTranNo,
              value: responseJson[ApiResponseKeys.responseData]["UniqueId"]
                  .toString());
          fetchedTrueCopyTransNo.value =
              responseJson[ApiResponseKeys.responseData]["UniqueId"].toString();
          if (fetchedTrueCopyTransNo.value.isNotEmpty) {
          } else {
            WidgetUtils.showToast(message: 'Please try after sometime');
          }

          if (kDebugMode) {
            print(
                "True copy trans number : ${responseJson[ApiResponseKeys.responseData]["UniqueId"]}");
          }
        }
      } else {
        isGeneratingDDEUniqueId.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isGeneratingDDEUniqueId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isGeneratingDDEUniqueId.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isGeneratingDDEUniqueId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isGeneratingDDEUniqueId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> fetchStates() async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchAvailableStatesApiUrl, body: {
        ApiBodyKey.tranActive: "Y",
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        isFetchingStates.value = false;
        List<dynamic> fetchedData =
            await responseJson[ApiResponseKeys.responseData];
        for (var item in fetchedData) {
          availableStates.value.add(item['StateName'].toString());
        }
        if (kDebugMode) {
          print("$fetchedData");
          print('availableStates $availableStates');
        }
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        ///No data
        isFetchingStates.value = false;
      } else {
        isFetchingStates.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingStates.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingStates.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isFetchingStates.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingStates.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> handleDeletePdf({required String docId}) async {
    try {
      isDeletingDocument.value = true;
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.deleteESignDocumentByDocIdApiUrl, body: {
        ApiBodyKey.docId: docId,
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success

        await fetchUploadedDocs().then((value) {
          if (ddeUploadDocsList.isEmpty) {}
        });
        WidgetUtils.showToast(
            message: responseJson[ApiResponseKeys.reason].toString());
        isDeletingDocument.value = false;
      } else {
        isDeletingDocument.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isDeletingDocument.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isDeletingDocument.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isDeletingDocument.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isDeletingDocument.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }

    //Added by Shubham
    tabbarViewModel.markTabAsIncompleted();
  }

  Future<void> checkPermissionAndPickFile() async {
    await openFilePicker();
/*    if (await Permission.storage.request().isGranted) {
      await openFilePicker();
    }
    else if (await Permission.storage.isDenied) {
      if (await Permission.storage.request().isGranted) {
        await openFilePicker();
      } else {
        if (await Permission.storage.request().isPermanentlyDenied ||
            await Permission.storage.request().isDenied) {
          WidgetUtils.showToast(
              message:
                  'Please allow access to view your required file to upload');

        openAppSettings();
        }
      }
    }*/
  }

  openFilePicker() async {
    // Request file picker to select a PDF file
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      //allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null) {
      PlatformFile file = result.files.first;
      // Check file size (between 50 KB and 1024 KB)
      if ((file.size.isGreaterThan(50 * 1024) &&
          file.size.isLowerThan(1024 * 1024))) {
/*        fileName.value = file.name;
        filePath.value = file.path.toString();
        fileForApiF.value = result.files.single.path!;
        debugPrint('Picked file : ${fileForApiF}');
        debugPrint(fetchedTrueCopyTransNo.value);
        if (kDebugMode) {
          print('Selected file: ${file.path}');
        }*/

        if (result != null && result.files.single.path != null) {
          fileName.value = file.name;
          filePath.value = file.path.toString();
          debugPrint(fetchedTrueCopyTransNo.value);
          if (kDebugMode) {
            print('Selected file: ${file.path}');
          }
          String extension = filePath.value.split('.').last.toLowerCase();

          if (extension == 'doc' || extension == 'docx') {
            ///Conversion of word to pdf, will use Api for that
            // await convertWordToPdf(wordFile: File(filePath.value));
            WidgetUtils.showToast(
                message: 'Currently, we are not accepting Word (.docx) files. '
                    'To ensure proper formatting and compatibility, '
                    'please convert your Word document to PDF before uploading.');
          } else {
            fileForApiF.value = result.files.single.path!;
            debugPrint('Picked file : ${fileForApiF}');
          }
        }
      } else {
        WidgetUtils.showToast(
            message:
                'File size is out of the allowed range.i.e,${(file.size / 1024).toStringAsFixed(2)} KB');
      }
    } else {
      if (kDebugMode) {
        print('File selection cancelled.');
      }
    }
  }

  Future<void> convertWordToPdf({required File wordFile}) async {
    try {
      Directory directory;
      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
      } else {
        directory = await getApplicationDocumentsDirectory();
      }
      final pdfPath =
          '${directory.path}/${'${StringHelper.extractFileNameWithoutExtension(fullPath: wordFile.toString())}0'}.pdf';
      if (kDebugMode) {
        print('pdfPath :$pdfPath');
      }
      File(pdfPath).writeAsStringSync('PDF content from ${wordFile.path}');
      fileForApiF.value = pdfPath;
      filePath.value = pdfPath;
      OpenFile.open(filePath.value);
    } catch (e) {
      Get.snackbar('Conversion Error', 'Failed to convert Word to PDF: $e');
    } finally {
      // isLoading.value = false;
    }
  }

  handleUploadButton(BuildContext context) async {
    await initiateUploadESignDocument(file: File(fileForApiF.value), fields: {
      ApiBodyKey.trueCopyTranNo: fetchedTrueCopyTransNo.value,
      ApiBodyKey.documentDescription: docDescription.value,
    }).then((success) async {
      docDetailsController.clear();
      FocusScope.of(context).unfocus();
      docDescription.value = '';
      await sharedPreferencesService.saveStrValueInSharedPreferences(
          key: SharedPreferenceKeys.agreementDocPdfPath, value: filePath.value);
    });
  }

  void showPDFDialog(
      {required String filePath, required BuildContext context}) async {
    //File file = new File.fromUri(Uri.parse(fullPath));
    // PDFDocument document = await PDFDocument.fromFile(file);
    PDFDocument doc = await PDFDocument.fromFile(File(filePath));
    Get.dialog(
      barrierDismissible: true,
      barrierColor: RmiColors.transparent,
      Align(
        alignment: Alignment.center,
        child: WidgetUtils.rmiContainer(
            height: Dimensions.screenHeight(context) * 0.6,
            width: Dimensions.screenWidth(context) * 0.9,
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.arrow_back,
                          color: RmiColors.primaryColor,
                          size: 20,
                        ),
                        WidgetUtils.horizontalSpacing(10),
                        WidgetUtils.text(
                            title: 'Back',
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(color: RmiColors.primaryColor)),
                      ],
                    )),
                Expanded(
                  child: Container(
                      height: 300,
                      width: Dimensions.screenWidth(context),
                      child: PDFViewer(
                        showNavigation: false,
                        enableSwipeNavigation: true,
                        showIndicator: false,
                        document: doc,
                        showPicker: false,
                      )),
                ),
              ],
            )),
      ),
    );
  }

  void showUrlPDFDialog(
      {required String filePath, required BuildContext context}) async {
    //File file = new File.fromUri(Uri.parse(fullPath));
    // PDFDocument document = await PDFDocument.fromFile(file);
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              InkWell(
                onTap: () => Get.back(),
                child: WidgetUtils.svgAssetImage(
                    imagePath: SvgImagePath.close, height: 40, width: 40),
              ),
              WidgetUtils.verticalSpacing(10),
              //                                                       ///Show pdf
              //                                                       NetworkImagePath
              //                                                           .noImageFound2
              //                                                       :

              filePath.isEmpty || filePath == null
                  ? WidgetUtils.networkImage(
                      imagePath: NetworkImagePath.noImageFound,
                      height: Dimensions.screenHeight(context) * 0.4,
                      width: Dimensions.screenWidth(context) * 0.8,
                    )
                  : SizedBox(
                      height: Dimensions.screenHeight(context) * 0.5,
                      width: Dimensions.screenWidth(context) * 0.85,
                      child: pdfr.PdfViewer.uri(Uri.parse(
                          StringHelper.replaceDoubleSlash(filePath)))),
              WidgetUtils.verticalSpacing(10),
            ],
          ),
        ),
      ),
    );
  }

  updateDdeUploadDocsList(List<DDEUploadedDocsModel> data) {
    ddeUploadDocsList.value
        .assignAll(data); // Assign all items to the observable list
  }

  Future<void> fetchUploadedDocs() async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.fetchESignDocumentApiUrl,
          body: {
            ApiBodyKey.uniqueID: fetchedTrueCopyTransNo.value,
            "SupDocCode": "DDESUPPORTDOC"
          });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        DDEUploadedDocsApiResponseModel ddeUploadedDocsApiResponseModel =
            DDEUploadedDocsApiResponseModel.fromJson(responseJson);
        ddeUploadDocsList
            .assignAll(ddeUploadedDocsApiResponseModel.ResponseData);
        print("Data successfully updated to observable list.");
        print(ddeUploadDocsList.value);
        print("******************************");
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        ///Api failure
        ddeUploadDocsList.assignAll([]);
        print("No data found.");
        print(ddeUploadDocsList.value);
        print("******************************");
      } else {
        isFetchingStates.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isGeneratingDDEUniqueId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isGeneratingDDEUniqueId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isGeneratingDDEUniqueId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isGeneratingDDEUniqueId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> initiateUploadESignDocument(
      {required File file, required Map<String, String>? fields}) async {
    try {
      isDocumentUploading.value = true;
      var responseJson = await networkApiServices.postMultipartApi(
          url: ApiUrls.uploadESignDocumentApiUrl, file: file, fields: fields);
      if (responseJson[ApiResponseKeys.status] == ApiResponse.successS) {
        ///Api success
        WidgetUtils.showSnackbar(
            description:
                responseJson[ApiResponseKeys.statusMessage].toString());
        isDocumentUploading.value = false;
        fileName.value = '';
        await sharedPreferencesService.saveStrValueInSharedPreferences(
            key: SharedPreferenceKeys.uploadSuccess,
            value: responseJson[ApiResponseKeys.statusMessage].toString());
        await fetchUploadedDocs();
      } else {
        isDocumentUploading.value = false;
        await sharedPreferencesService.saveStrValueInSharedPreferences(
            key: SharedPreferenceKeys.uploadSuccess,
            value: responseJson[ApiResponseKeys.statusMessage].toString());
        WidgetUtils.showSnackbar(
            description:
                responseJson[ApiResponseKeys.statusMessage].toString());
      }
    } on NoInternetException catch (e) {
      isDocumentUploading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isDocumentUploading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isDocumentUploading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isDocumentUploading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> clearAllParticipantsTransactionId() async {
    try {
      isClearingParticipants.value = true;
      var responseJson = await networkApiServices
          .postApi(url: ApiUrls.deleteSignatoriesByUniqueIdApi, body: {
        ApiBodyKey.uniqueID: fetchedTrueCopyTransNo.value,
      });
      if (responseJson[ApiResponseKeys.status] == ApiResponse.successS) {
        signatoryDetailsViewModel.onInit();
      } else {
        isDocumentUploading.value = false;
      }
    } on NoInternetException catch (e) {
      isClearingParticipants.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isClearingParticipants.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isClearingParticipants.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isClearingParticipants.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> checkParticipantsAndClearAll() async {
    try {
      print('checkParticipantsAndClearAll called');
      isFetchingSignatories.value = true;
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchAddedSignatoryDetailsApiUrl, body: {
        ApiBodyKey.uniqueID: fetchedTrueCopyTransNo.value,
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        List<dynamic> fetchedData =
            await responseJson[ApiResponseKeys.responseData];
        debugPrint("$fetchedData");
        SignatoryApiResponseData responseData =
            SignatoryApiResponseData.fromJson(responseJson);
        fetchedAddedSignatories.assignAll(responseData.signatories);
        if (fetchedAddedSignatories.isNotEmpty) {
          await clearAllParticipantsTransactionId();
        }
        signatoryDetailsViewModel.onInit();
        debugPrint('${fetchedAddedSignatories.value}');
        isFetchingSignatories.value = false;
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        ///Api success
        fetchedAddedSignatories.value = [];
        debugPrint('${fetchedAddedSignatories.value}');
        isFetchingSignatories.value = false;
        signatoryDetailsViewModel.onInit();
      } else {
        fetchedAddedSignatories.value = [];
        isFetchingSignatories.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      fetchedAddedSignatories.value = [];
      isFetchingSignatories.value = false;
      //WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isFetchingSignatories.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isFetchingSignatories.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingSignatories.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  handleContinue() async {
    String? pdfUploadSuccess =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
            key: SharedPreferenceKeys.uploadSuccess);
    if (pdfUploadSuccess != null && pdfUploadSuccess.isNotEmpty) {
      if (pdfUploadSuccess != "Uploaded Successfully") {
        WidgetUtils.showToast(
            message: '$pdfUploadSuccess,Please rename the file');
      } else {
        try {
          TrueCopyDDESigningModel existingRecords =
              await _dbHelper.queryAllDataFromTrueCopyDDESigning();
          print('existingRecords doc details : $existingRecords');

          ///Fresh Records
          if (existingRecords.ESignFlag.isEmpty) {
            print('Esign flag is empty or new user: ******************');
            print(
                'Save model : ${TrueCopyDDESigningModel(EStampFlag: stampPaperRequired.value == HelperKeys.yes ? 'Y' : 'N', ESignFlag: '1', IndividualOrCommercial: individualEntity.value == HelperKeys.individual ? 'IND' : 'ENT', State: selectedState.value == "Karnataka" ? 'KA' : selectedState.value == "Madhya Pradesh" ? 'MP' : selectedState.value == "Maharashtra" ? 'MH' : selectedState.value == "Rajasthan" ? 'RJ' : selectedState.value == "Uttar Pradesh" ? 'UP' : selectedState.value == "West Bengal" ? 'WB' : '', trueCopyTranNo: fetchedTrueCopyTransNo.value.isNotEmpty ? fetchedTrueCopyTransNo.value : '', DescriptionOfDocument: docDetailsController.text)}');
            await _dbHelper
                .insertOrUpdateTrueCopyDDESigningData(
                    trueCopyDDESigningModel: TrueCopyDDESigningModel(
                        EStampFlag: stampPaperRequired.value == HelperKeys.yes
                            ? 'Y'
                            : 'N',
                        ESignFlag: '1',
                        IndividualOrCommercial:
                            individualEntity.value == HelperKeys.individual
                                ? 'IND'
                                : 'ENT',
                        State: selectedState.value == "Karnataka"
                            ? 'KA'
                            : selectedState.value == "Madhya Pradesh"
                                ? 'MP'
                                : selectedState.value == "Maharashtra"
                                    ? 'MH'
                                    : selectedState.value == "Rajasthan"
                                        ? 'RJ'
                                        : selectedState.value == "Uttar Pradesh"
                                            ? 'UP'
                                            : selectedState.value ==
                                                    "West Bengal"
                                                ? 'WB'
                                                : '',
                        trueCopyTranNo: fetchedTrueCopyTransNo.value.isNotEmpty
                            ? fetchedTrueCopyTransNo.value
                            : '',
                        DescriptionOfDocument: docDetailsController.text))
                .then((success) {});

            debugPrint(
                '***********Successfully Saved DATA IN db*****************');
            TrueCopyDDESigningModel existingRecords2 =
                await _dbHelper.queryAllDataFromTrueCopyDDESigning();

            print('existingRecords2:  $existingRecords2');
            if (existingRecords2!.EStampFlag == "N") {
              print('Executed N Stamp paper');
              stampPaperDetailsViewModel.onInit();
            } else {
              partyDetailsController.onInit();
              partyDetailsController.loadDetails();
            }
            if (existingRecords2.IndividualOrCommercial != "" ||
                individualEntity.value != '') {
              await signatoryDetailsViewModel
                  .fetchPartyTypesByType(
                      individualOrEntity:
                          existingRecords2.IndividualOrCommercial)
                  .then((success) {
                signatoryDetailsViewModel
                    .fetchLegalConstitutionOfThePartyByType(
                        individualOrEntity:
                            existingRecords2.IndividualOrCommercial);
                signatoryDetailsViewModel.updateMinimumSignatoryRequired();
              });
            }
            tabbarViewModel.markTabAsCompleted(1);
            tabbarViewModel.nextTab();
          }

          ///If already records are existing
          else {
            print('Already filled user: ****************');
            fetchedStateFromDB.value = existingRecords.State.toString();
            print(
                'Fetched existingRecords FromDB : ${fetchedStateFromDB.value}');

            TrueCopyDDESigningModel updatedModel = existingRecords.copyWith(
              EStampFlag:
                  stampPaperRequired.value == HelperKeys.yes ? 'Y' : 'N',
              ESignFlag: '1',
              IndividualOrCommercial:
                  individualEntity.value == HelperKeys.individual
                      ? 'IND'
                      : 'ENT',
              State: selectedState.value == "Karnataka"
                  ? 'KA'
                  : selectedState.value == "Madhya Pradesh"
                      ? 'MP'
                      : selectedState.value == "Maharashtra"
                          ? 'MH'
                          : selectedState.value == "Rajasthan"
                              ? 'RJ'
                              : selectedState.value == "Uttar Pradesh"
                                  ? 'UP'
                                  : selectedState.value == "West Bengal"
                                      ? 'WB'
                                      : '',
              trueCopyTranNo: fetchedTrueCopyTransNo.value.isNotEmpty
                  ? fetchedTrueCopyTransNo.value
                  : '',
            );
            print('Updated model : ************************');
            print('Updated model : $updatedModel');
            TrueCopyDDESigningModel newModel = TrueCopyDDESigningModel(
              EStampFlag:
                  stampPaperRequired.value == HelperKeys.yes ? 'Y' : 'N',
              ESignFlag: '1',
              IndividualOrCommercial:
                  individualEntity.value == HelperKeys.individual
                      ? 'IND'
                      : 'ENT',
              State: selectedState.value == "Karnataka"
                  ? 'KA'
                  : selectedState.value == "Madhya Pradesh"
                      ? 'MP'
                      : selectedState.value == "Maharashtra"
                          ? 'MH'
                          : selectedState.value == "Rajasthan"
                              ? 'RJ'
                              : selectedState.value == "Uttar Pradesh"
                                  ? 'UP'
                                  : selectedState.value == "West Bengal"
                                      ? 'WB'
                                      : '',
              trueCopyTranNo: fetchedTrueCopyTransNo.value.isNotEmpty
                  ? fetchedTrueCopyTransNo.value
                  : '',
            );
            print('newModel: ************************');
            print('newModel : $newModel');

            ///Code snipp : If there is no change in state selection
            if ((fetchedStateFromDB.value == "KA" &&
                    selectedState.value == "Karnataka") ||
                (fetchedStateFromDB.value == "MP" &&
                    selectedState.value == "Madhya Pradesh") ||
                (fetchedStateFromDB.value == "MH" &&
                    selectedState.value == "Maharashtra") ||
                (fetchedStateFromDB.value == "RJ" &&
                    selectedState.value == "Rajasthan") ||
                (fetchedStateFromDB.value == "UP" &&
                    selectedState.value == "Uttar Pradesh") ||
                (fetchedStateFromDB.value == "WB" &&
                    selectedState.value == "West Bengal")) {
              print('updatedModel :$updatedModel');
              await _dbHelper
                  .insertOrUpdateTrueCopyDDESigningData(
                      trueCopyDDESigningModel: updatedModel)
                  .then((success) {
                debugPrint("Updated Document details");
                if (existingRecords.EStampFlag == "N") {
                  stampPaperDetailsViewModel.onInit();
                } else {
                  partyDetailsController.onInit();
                  partyDetailsController.loadDetails();
                }
                print(
                    'existingRecords.IndividualOrCommercial : ${existingRecords.IndividualOrCommercial}');
                if (existingRecords.IndividualOrCommercial == "IND" ||
                    existingRecords.IndividualOrCommercial ==
                        HelperKeys.individual) {
                  signatoryDetailsViewModel
                      .fetchPartyTypesByType(
                          individualOrEntity:
                              existingRecords.IndividualOrCommercial)
                      .then((success) {
                    signatoryDetailsViewModel
                        .fetchLegalConstitutionOfThePartyByType(
                            individualOrEntity:
                                existingRecords.IndividualOrCommercial);
                  });
                }
                tabbarViewModel.markTabAsCompleted(1);
                tabbarViewModel.nextTab();
              });
            } else {
              await _dbHelper
                  .insertOrUpdateTrueCopyDDESigningData(
                      trueCopyDDESigningModel: newModel)
                  .then((success) {
                TrueCopyDDESigningModel newRecords =
                    _dbHelper.queryAllDataFromTrueCopyDDESigning()
                        as TrueCopyDDESigningModel;
                print('newRecords doc details : $newRecords');
                debugPrint("State Changed and cleared party details in table");
                onInit();
                if (newRecords.EStampFlag == "N") {
                  partyDetailsController.loadDetails();
                  stampPaperDetailsViewModel.onInit();
                } else {
                  partyDetailsController.onInit();
                  partyDetailsController.loadDetails();
                }
                tabbarViewModel.markTabAsCompleted(1);
                tabbarViewModel.nextTab();
              });
            }

            ///Handling stamp paper needed switch

            ///Code snipp end
            debugPrint(fetchedTrueCopyTransNo.value);
          }
          print('individualEntity.value : ${individualEntity.value}');
          await stampPaperDetailsViewModel.fetchStateFromDocumentDetailsDB();
          if (individualEntity.value != "IND" ||
              individualEntity.value != HelperKeys.individual) {
            partyDetailsController.onInit();
          } else {
            await signatoryDetailsViewModel.fetchPartyTypesByType(
                individualOrEntity: individualEntity.value);
            await signatoryDetailsViewModel.updateMinimumSignatoryRequired();
          }
          signatoryDetailsViewModel.onInit();
        } catch (e) {
          debugPrint("Error saving details: $e");
        }
      }
    } else {
      WidgetUtils.showToast(message: 'Please upload document to continue');
    }
  }

/*
  Future<void> handleIndividualEntityTab() async {
    debugPrint('Querying data for handle tab');
    TrueCopyDDESigningModel existingRecords =
        await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    if (existingRecords.IndividualOrCommercial == HelperKeys.individualApiKey) {
      await tabbarViewModel.updateTabsList(
          entityOrIndividual: Labels.individual,
          stampPaperRequired: stampPaperRequired.value);
      await _dbHelper.clearAllDataByTableName(
          tableName: DbTableName.trueCopyDDESigningTable);
      tabbarViewModel.onInit();
    } else if (existingRecords.IndividualOrCommercial ==
        HelperKeys.entityApiKey) {
      await tabbarViewModel.updateTabsList(
          entityOrIndividual: Labels.entity,
          stampPaperRequired: stampPaperRequired.value);
      await _dbHelper.clearAllDataByTableName(
          tableName: DbTableName.trueCopyDDESigningTable);
      tabbarViewModel.onInit();
    } else {
      tabbarViewModel.updateTabsList(
          entityOrIndividual: Labels.individual,
          stampPaperRequired: stampPaperRequired.value);
    }
    signatoryDetailsViewModel.onInit();
    debugPrint('Success querying data for handle tab');
  }
*/

  Future<void> handleStateChange() async {
    try {
      TrueCopyDDESigningModel existingRecords =
          await _dbHelper.queryAllDataFromTrueCopyDDESigning();
      if (existingRecords.FirstPartyName.isNotEmpty) {
        TrueCopyDDESigningModel ltsTrueCopyDDESigningModel =
            TrueCopyDDESigningModel(
                EStampFlag:
                    stampPaperRequired.value == HelperKeys.yes ? 'Y' : 'N',
                ESignFlag: '1',
                IndividualOrCommercial:
                    individualEntity.value == HelperKeys.individual
                        ? 'IND'
                        : 'ENT',
                State: selectedState.value == "Karnataka"
                    ? 'KA'
                    : selectedState.value == "Madhya Pradesh"
                        ? 'MP'
                        : selectedState.value == "Maharashtra"
                            ? 'MH'
                            : selectedState.value == "Rajasthan"
                                ? 'RJ'
                                : selectedState.value == "West Bengal"
                                    ? 'WB'
                                    : '');
        debugPrint(
            '*******************Latest model ************ $ltsTrueCopyDDESigningModel');
        await _dbHelper
            .removeExistingAndInsertLatestTrueCopyDDESigningData(
                trueCopyDDESigningModel: ltsTrueCopyDDESigningModel)
            .then((success) {
          debugPrint("State updated successfully.");
          partyDetailsController.onInit();
          tabbarViewModel.onInit();
          tabbarViewModel.completedTabs.value[2] = false;
        });
      } else {
        debugPrint('Fresh user will update on continue');
      }
    } catch (e) {
      debugPrint("Error saving details: $e");
    }
  }

  Future<void> handleStampPaperNo() async {
    TrueCopyDDESigningModel fetchedRecordsForStampPaper =
        await _dbHelper.queryAllDataFromTrueCopyDDESigning();

    TrueCopyDDESigningModel updated1Model =
        fetchedRecordsForStampPaper.copyWith(
            EStampFlag: 'N',
            ArticleCode: '',
            ConsiderationPrice: '',
            DescriptionOfDocument: '',
            PurposeOfAffidavit: '',
            StampDutyPaidBy: '',
            StampDutyAmount: '',
            FPOfficiallyValidDocumentType: '',
            FPOfficiallyValidDocumentIDValue: '',
            FirstPartyName: '',
            FirstPartyPincode: '',
            SPOfficiallyValidDocumentIDValue: '',
            SPOfficiallyValidDocumentType: '',
            SecondPartyName: '',
            SecondPartyPincode: '');

    await _dbHelper
        .insertOrUpdateTrueCopyDDESigningData(
            trueCopyDDESigningModel: updated1Model)
        .then((success) async {
      var newRecords = _dbHelper.queryAllDataFromTrueCopyDDESigning();
      debugPrint("Cleared Stamp paper details from DB");
      debugPrint("$newRecords");
      await checkParticipantsAndClearAll();
      signatoryDetailsViewModel.onInit();
    });
  }

  clearDB() async {
    await _dbHelper
        .clearAllDataByTableName(tableName: DbTableName.trueCopyDDESigningTable)
        .then((success) async {
      tabbarViewModel.completedTabs.assignAll(List.generate(
          tabbarViewModel.tabsData.value.length, (index) => false));
      // dashboardController.onInit();
      await _dbHelper.queryAllDataFromTrueCopyDDESigning();
      stampPaperDetailsViewModel.resetAlFields();
      partyDetailsController.resetFirstPartyFields();
      partyDetailsController.secondPartyResetFields();
      if (selectedState.value == 'Select') {
        tabbarViewModel.markTabAsIncompleted();
      }
      signatoryDetailsViewModel.resetAllFields();
      signatoryDetailsViewModel.onInit();
    });
  }

  void validateDescriptionField() {
    final description = docDescription.value;

    if (description.isEmpty) {
      docDescriptionError.value = 'Description is required';
    } else if (!RegExp(r'^[a-zA-Z0-9{100} ]+$').hasMatch(description)) {
      docDescriptionError.value =
          'Description can only contain letters, numbers, and spaces';
    } else if (description.length < 3 || description.length > 100) {
      docDescriptionError.value = 'Enter a valid Description';
    } else {
      docDescriptionError.value = '';
    }
  }
}
