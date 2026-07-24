import 'dart:convert';
import 'package:flutter/material.dart';
import '../utils/storage_helper.dart';

class TabClassification {
  final String label;
  String batch; // '第一批', '第二批', '第三批'
  String type;  // '控件', '模式'

  TabClassification({
    required this.label,
    required this.batch,
    required this.type,
  });

  Map<String, dynamic> toJson() => {
    'label': label,
    'batch': batch,
    'type': type,
  };

  factory TabClassification.fromJson(Map<String, dynamic> json) => TabClassification(
    label: json['label'] as String,
    batch: json['batch'] as String,
    type: json['type'] as String,
  );
}

class TabClassificationsManager {
  static const String _storageKey = 'tab_classifications_v1';

  static final Map<String, TabClassification> _defaultClassifications = {
    '标题栏 (App Bars)': TabClassification(label: '标题栏 (App Bars)', batch: '第一批', type: '控件'),
    '按钮 (Buttons)': TabClassification(label: '按钮 (Buttons)', batch: '第一批', type: '控件'),
    '弹框 (Dialogs)': TabClassification(label: '弹框 (Dialogs)', batch: '第一批', type: '控件'),
    '列表 (Lists)': TabClassification(label: '列表 (Lists)', batch: '第一批', type: '控件'),
    '菜单 (Menus)': TabClassification(label: '菜单 (Menus)', batch: '第一批', type: '控件'),
    '开关、单选、多选': TabClassification(label: '开关、单选、多选', batch: '第一批', type: '控件'),
    '搜索 (Search)': TabClassification(label: '搜索 (Search)', batch: '第一批', type: '控件'),
    '面板（Sheets）': TabClassification(label: '面板（Sheets）', batch: '第一批', type: '控件'),
    '布局 (Layouts)': TabClassification(label: '布局 (Layouts)', batch: '第二批', type: '控件'),
    '小标题 (Subtitles)': TabClassification(label: '小标题 (Subtitles)', batch: '第二批', type: '控件'),
    '输入框 (Inputs)': TabClassification(label: '输入框 (Inputs)', batch: '第二批', type: '控件'),
    '选择器 (Pickers)': TabClassification(label: '选择器 (Pickers)', batch: '第二批', type: '控件'),
    '编辑模式 (Edit Mode)': TabClassification(label: '编辑模式 (Edit Mode)', batch: '第二批', type: '模式'),
    '空状态 (Empty State)': TabClassification(label: '空状态 (Empty State)', batch: '第二批', type: '模式'),
    '滑动条 (Sliders)': TabClassification(label: '滑动条 (Sliders)', batch: '第二批', type: '控件'),
    '工具栏 (Toolbars)': TabClassification(label: '工具栏 (Toolbars)', batch: '第二批', type: '控件'),
    '页签 (Tabs)': TabClassification(label: '页签 (Tabs)', batch: '第二批', type: '控件'),
    'Snackbars': TabClassification(label: 'Snackbars', batch: '第二批', type: '控件'),
    '滚动条 (Scrollbars)': TabClassification(label: '滚动条 (Scrollbars)', batch: '第二批', type: '控件'),
    '气泡提示 (Tooltips)': TabClassification(label: '气泡提示 (Tooltips)', batch: '第二批', type: '控件'),
    '分割线 (Dividers)': TabClassification(label: '分割线 (Dividers)', batch: '第三批', type: '控件'),
    '索引条 (Index Bar)': TabClassification(label: '索引条 (Index Bar)', batch: '第三批', type: '控件'),
    '页面指示器 (Page Indicator)': TabClassification(label: '页面指示器 (Page Indicator)', batch: '第三批', type: '控件'),
    '角标 (Badges)': TabClassification(label: '角标 (Badges)', batch: '第三批', type: '控件'),
    '进度条 (Progress)': TabClassification(label: '进度条 (Progress)', batch: '第三批', type: '控件'),
    'Figma MCP 工具集': TabClassification(label: 'Figma MCP 工具集', batch: '第三批', type: '模式'),
    'px vs dp 实验室': TabClassification(label: 'px vs dp 实验室', batch: '第三批', type: '模式'),
    '设计系统 (Tokens Audit)': TabClassification(label: '设计系统 (Tokens Audit)', batch: '第三批', type: '模式'),
    '安卓原生能力': TabClassification(label: '安卓原生能力', batch: '第三批', type: '模式'),
    '规范与支持状态': TabClassification(label: '规范与支持状态', batch: '第三批', type: '模式'),
    '其他（Others）': TabClassification(label: '其他（Others）', batch: '其他', type: '其他'),
  };

  static Map<String, TabClassification> _classifications = {};

  static Map<String, TabClassification> get classifications {
    if (_classifications.isEmpty) {
      load();
    }
    return _classifications;
  }

  static void load() {
    _classifications = {};
    _defaultClassifications.forEach((key, val) {
      _classifications[key] = TabClassification(
        label: val.label,
        batch: val.batch,
        type: val.type,
      );
    });

    try {
      final savedData = getFromLocalStorage(_storageKey);
      if (savedData != null && savedData.isNotEmpty) {
        final decoded = json.decode(savedData) as Map<String, dynamic>;
        decoded.forEach((key, val) {
          if (_classifications.containsKey(key)) {
            final map = val as Map<String, dynamic>;
            _classifications[key]!.batch = map['batch'] as String;
            _classifications[key]!.type = map['type'] as String;
          }
        });
      }
    } catch (e) {
      debugPrint('Error loading classifications: $e');
    }
  }

  static void save(Map<String, TabClassification> newClassifications) {
    _classifications = newClassifications;
    try {
      final mapToSave = _classifications.map((k, v) => MapEntry(k, v.toJson()));
      final jsonString = json.encode(mapToSave);
      saveToLocalStorage(_storageKey, jsonString);
      print('TAB_CLASSIFICATIONS_SAVED: $jsonString');
    } catch (e) {
      debugPrint('Error saving classifications: $e');
    }
  }
}
