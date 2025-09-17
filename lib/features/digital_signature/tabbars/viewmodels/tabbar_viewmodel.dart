import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/viewmodel/party_details_controller.dart';
import 'package:reachmyindia_repo/utils/constants.dart';

class TabbarViewmodel extends GetxController with GetTickerProviderStateMixin {
  var currentTabIndex = 0.obs;
  var selectedValue = 0.obs;
  var entityType = 0.obs;
  var tabsData = [
    {'title': 'DOCUMENT', 'subtitle': 'DETAILS'},
    {'title': 'PARTY', 'subtitle': 'DETAILS'},
    {'title': 'STAMP', 'subtitle': 'PAPER DETAILS'},
    {
      'title':
      //'PARTICIPANT'
      'SIGNATORY'
      ,
      'subtitle': 'DETAILS'
    },
  ].obs;

  late TabController tabController;
  var tabIndex = 0.obs;
  var completedTabs = <bool>[].obs;

  var isTabsRestricted = true.obs;
  var highestReachedTab = 0.obs;

  @override
  void onInit() {
    super.onInit();
    //Shubham's modification
    // updateController();
    initializeTabController();
  }

  void updateController() {
    tabController = TabController(length: tabsData.value.length, vsync: this);
    completedTabs
        .assignAll(List.generate(tabsData.value.length, (index) => false));
    tabController.addListener(() {
      print('tabController.index : ${tabController.index}');
      print('currentTabIndex.value : ${currentTabIndex.value}');
      if (isTabsRestricted.value &&
          tabController.index != currentTabIndex.value) {
        tabController.index =
            currentTabIndex.value; // Prevent switching when restricted
      }
    });
  }

  void updateSelectedValue(int value) {
    selectedValue.value = value;
  }

  void updateEntityType(int value) {
    entityType.value = value;
  }

  void initializeTabController() {
    tabController = TabController(
      length: tabsData.value.length,
      vsync: this,
      initialIndex: currentTabIndex.value,
    );

    completedTabs
        .assignAll(List.generate(tabsData.value.length, (index) => false));
    highestReachedTab.value = 0;

    tabController.addListener(() {
      if (!isTabsRestricted.value) {
        currentTabIndex.value = tabController.index;
        return;
      }

      if (tabController.index != currentTabIndex.value) {
        if (tabController.index < currentTabIndex.value) {
          currentTabIndex.value = tabController.index;
        } else if (tabController.index <= highestReachedTab.value) {
          currentTabIndex.value = tabController.index;
        } else {
          tabController.animateTo(currentTabIndex.value);
        }
      }
    });
  }

  void markTabAsCompleted(int index) {
    if (index >= 0 && index < completedTabs.length) {
      completedTabs[index - 1] = true;
    }
  }

  bool canNavigateTo(int targetIndex) {
    if (!isTabsRestricted.value) return true;

    if (targetIndex < currentTabIndex.value) {
      return true;
    }

    if (targetIndex <= highestReachedTab.value) {
      return true;
    }

    if (targetIndex == currentTabIndex.value + 1 &&
        (currentTabIndex.value == 0 ||
            completedTabs[currentTabIndex.value - 1])) {
      return true;
    }

    return false;
  }

  void nextTab() {
    print('**************${currentTabIndex.value}');
    final nextIndex = currentTabIndex.value + 1;
    print('***nextIndex***********${nextIndex}');
    if (nextIndex < tabController.length && canNavigateTo(nextIndex)) {
      currentTabIndex.value = nextIndex;
      if (nextIndex > highestReachedTab.value) {
        highestReachedTab.value = nextIndex;
      }
      tabController.animateTo(nextIndex);
      markTabAsCompleted(currentTabIndex.value - 1);
      print('Marktab as completed : ${currentTabIndex.value - 1}');
    }
  }

  updateTabsList(
      {required String entityOrIndividual,
        required String stampPaperRequired}) {
    print(stampPaperRequired);
    if (entityOrIndividual == Labels.entity) {
      if (stampPaperRequired == Labels.no) {
        tabsData.value = [
          {'title': 'DOCUMENT', 'subtitle': 'DETAILS'},
          {
            'title':
            //'PARTICIPANT'
            'SIGNATORY'
            ,
            'subtitle': 'DETAILS'
          },
          {'title': 'ENTITY', 'subtitle': 'DETAILS'}
        ];
      } else {
        tabsData.value = [
          {'title': 'DOCUMENT', 'subtitle': 'DETAILS'},
          {'title': 'PARTY', 'subtitle': 'DETAILS'},
          {'title': 'STAMP', 'subtitle': 'PAPER DETAILS'},
          {
            'title':
            //'PARTICIPANT'
            'SIGNATORY'
            ,
            'subtitle': 'DETAILS'
          },
          {'title': 'ENTITY', 'subtitle': 'DETAILS'}
        ];
      }
    } else {
      if (stampPaperRequired == Labels.no) {
        tabsData.value = [
          {'title': 'DOCUMENT', 'subtitle': 'DETAILS'},
          {
            'title':
            //'PARTICIPANT'
            'SIGNATORY'
            ,
            'subtitle': 'DETAILS'
          },
        ];
      } else {
        tabsData.value = [
          {'title': 'DOCUMENT', 'subtitle': 'DETAILS'},
          {'title': 'PARTY', 'subtitle': 'DETAILS'},
          {'title': 'STAMP', 'subtitle': 'PAPER DETAILS'},
          {
            'title':
            //'PARTICIPANT'
            'SIGNATORY'
            ,
            'subtitle': 'DETAILS'
          },
        ];
      }
    }

    final newIndex = currentTabIndex.value < tabsData.value.length
        ? currentTabIndex.value
        : 0;
    currentTabIndex.value = newIndex;
    highestReachedTab.value = highestReachedTab.value < tabsData.value.length
        ? highestReachedTab.value
        : tabsData.value.length - 1;

    // tabController.dispose();
    initializeTabController();
    tabController.index = newIndex;
  }

  @override
  void onClose() {
    // tabController.dispose();
    super.onClose();
  }

  //Added by Shubham
  void markTabAsIncompleted() {
    final currentIndex = currentTabIndex.value;

    if (currentIndex >= 0 && currentIndex < completedTabs.length) {
      completedTabs[currentIndex] = false;

      if (highestReachedTab.value > currentIndex) {
        highestReachedTab.value = currentIndex;
      }

      if (tabController.index > currentIndex) {
        tabController.animateTo(currentIndex);
      }
    }
  }
}
