import 'package:flutter/material.dart';

/// Interactive Screen demonstrating Android / Native System Capabilities, Intents,
/// Permission Dialogs, Photo Picker, Storage Access Framework (SAF), System Share Sheet,
/// Open With (Intent Chooser), Phone Dialer, and System Settings.
class SystemCapabilitiesScreen extends StatefulWidget {
  const SystemCapabilitiesScreen({super.key});

  @override
  State<SystemCapabilitiesScreen> createState() => _SystemCapabilitiesScreenState();
}

class _SystemCapabilitiesScreenState extends State<SystemCapabilitiesScreen> {
  String _lastActionStatus = '点击下方任意功能调起对应 Android 原生系统弹窗/面板';
  String _cameraPermissionState = '未申请';
  String _locationPermissionState = '未申请';
  String _mediaPermissionState = '未申请';
  String _notificationPermissionState = '未申请';

  void _updateStatus(String text) {
    setState(() {
      _lastActionStatus = text;
    });
  }

  // 1. Android 13+ Photo Picker Modal Sheet
  void _showPhotoPickerSheet({required bool isMulti}) {
    final selectedIndices = <int>{0};
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setSheetState) {
          final theme = Theme.of(context);
          final colorScheme = theme.colorScheme;
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Material(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(28.0),
              clipBehavior: Clip.antiAlias,
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: Column(
                  children: [
                    // Drag handle & Header
                    Container(
                      margin: const EdgeInsets.only(top: 10, bottom: 6),
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: colorScheme.onSurfaceVariant.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isMulti ? '选择照片 (已选 ${selectedIndices.length}/10)' : '选择 1 张照片',
                                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'Android 13+ 原生 Photo Picker (ACTION_PICK_IMAGES)',
                                  style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(ctx),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),

                    // Photo Grid
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.all(12.0),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8.0,
                          mainAxisSpacing: 8.0,
                        ),
                        itemCount: 15,
                        itemBuilder: (context, index) {
                          final isSelected = selectedIndices.contains(index);
                          final colors = [
                            Colors.teal, Colors.indigo, Colors.orange, Colors.purple,
                            Colors.blue, Colors.amber, Colors.pink, Colors.cyan,
                            Colors.deepOrange, Colors.lightGreen, Colors.deepPurple, Colors.lime
                          ];
                          final tileColor = colors[index % colors.length];

                          return InkWell(
                            onTap: () {
                              setSheetState(() {
                                if (isMulti) {
                                  if (isSelected) {
                                    selectedIndices.remove(index);
                                  } else if (selectedIndices.length < 10) {
                                    selectedIndices.add(index);
                                  }
                                } else {
                                  selectedIndices.clear();
                                  selectedIndices.add(index);
                                }
                              });
                            },
                            borderRadius: BorderRadius.circular(12.0),
                            child: Stack(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: tileColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12.0),
                                    border: Border.all(
                                      color: isSelected ? colorScheme.primary : Colors.transparent,
                                      width: 2.5,
                                    ),
                                  ),
                                  child: Center(
                                    child: Icon(Icons.image, size: 40, color: tileColor),
                                  ),
                                ),
                                Positioned(
                                  top: 6,
                                  right: 6,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isSelected ? colorScheme.primary : Colors.black38,
                                    ),
                                    child: Icon(
                                      isSelected ? Icons.check : Icons.circle_outlined,
                                      size: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    // Bottom Action Bar
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('取消'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              onPressed: () {
                                Navigator.pop(ctx);
                                _updateStatus('已成功选择 ${selectedIndices.length} 张照片 (Photo Picker)');
                              },
                              child: Text('添加 (${selectedIndices.length})'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // 2. Camera Viewfinder Simulator Overlay
  void _showCameraViewfinder() {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: const EdgeInsets.all(16.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
        child: Container(
          height: 480,
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('系统相机 (ACTION_IMAGE_CAPTURE)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 12.0),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.camera_alt, size: 64, color: Colors.white54),
                        SizedBox(height: 12),
                        Text('Camera Viewfinder Preview', style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: const Icon(Icons.flip_camera_android, color: Colors.white),
                    onPressed: () {},
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.pop(ctx);
                      _updateStatus('拍照成功！已保存照片至系统相册 (Camera Captured)');
                    },
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                        color: Colors.redAccent,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.flash_on, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 3. Android SAF File Manager Chooser Sheet
  void _showSafDocumentPicker({required String title, required String mode}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        return Padding(
          padding: const EdgeInsets.all(12.0),
          child: Material(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(28.0),
            clipBehavior: Clip.antiAlias,
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.65,
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 10, bottom: 6),
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: colorScheme.onSurfaceVariant.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                              Text('Storage Access Framework (SAF)', style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                            ],
                          ),
                        ),
                        IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(ctx)),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: ListView(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.folder, color: Colors.amber),
                          title: const Text('Download / 下载目录'),
                          subtitle: const Text('12 个文件'),
                          onTap: () {
                            Navigator.pop(ctx);
                            _updateStatus('已通过 SAF 选中下载目录: /storage/emulated/0/Download');
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
                          title: const Text('Material3_Specification_2026.pdf'),
                          subtitle: const Text('2.4 MB · 今天 14:20'),
                          onTap: () {
                            Navigator.pop(ctx);
                            _updateStatus('已选择文件: Material3_Specification_2026.pdf');
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.description, color: Colors.blue),
                          title: const Text('Project_Design_Draft.docx'),
                          subtitle: const Text('850 KB · 昨天 09:15'),
                          onTap: () {
                            Navigator.pop(ctx);
                            _updateStatus('已选择文件: Project_Design_Draft.docx');
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.archive, color: Colors.orange),
                          title: const Text('android_sdk_tools.zip'),
                          subtitle: const Text('15.8 MB · 2026-07-20'),
                          onTap: () {
                            Navigator.pop(ctx);
                            _updateStatus('已选择文件: android_sdk_tools.zip');
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // 4. Android System Share Sheet (`ACTION_SEND`)
  void _showSystemShareSheet({required String shareType, required String content}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        return Padding(
          padding: const EdgeInsets.all(12.0),
          child: Material(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(28.0),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 6),
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colorScheme.onSurfaceVariant.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                  child: Row(
                    children: [
                      Icon(Icons.share, color: colorScheme.primary),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('系统分享面板 (Intent.ACTION_SEND)', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                          Text(content, style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Wrap(
                    spacing: 24.0,
                    runSpacing: 16.0,
                    alignment: WrapAlignment.start,
                    children: [
                      _buildShareAppTile(Icons.chat_bubble, '微信消息', Colors.green, () {
                        Navigator.pop(ctx);
                        _updateStatus('已调起微信分享 $shareType');
                      }),
                      _buildShareAppTile(Icons.camera_alt, '朋友圈', Colors.lightGreen, () {
                        Navigator.pop(ctx);
                        _updateStatus('已调起微信朋友圈分享');
                      }),
                      _buildShareAppTile(Icons.send, 'QQ 好友', Colors.blue, () {
                        Navigator.pop(ctx);
                        _updateStatus('已调起 QQ 分享');
                      }),
                      _buildShareAppTile(Icons.email, '电子邮件', Colors.redAccent, () {
                        Navigator.pop(ctx);
                        _updateStatus('已调起邮件分享');
                      }),
                      _buildShareAppTile(Icons.bluetooth, '蓝牙传输', Colors.indigo, () {
                        Navigator.pop(ctx);
                        _updateStatus('已调起蓝牙文件传输');
                      }),
                      _buildShareAppTile(Icons.copy, '复制链接', Colors.grey, () {
                        Navigator.pop(ctx);
                        _updateStatus('已成功复制内容至剪贴板');
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildShareAppTile(IconData icon, String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.0),
      child: SizedBox(
        width: 72,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(14.0),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 12.0), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  // 5. Open With App Chooser Sheet ("使用以下方式打开")
  void _showOpenWithChooser() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        return Padding(
          padding: const EdgeInsets.all(12.0),
          child: Material(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(28.0),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 6),
                  alignment: Alignment.center,
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: colorScheme.onSurfaceVariant.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 12.0),
                  child: Text('使用以下方式打开 (Intent.createChooser)', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
                  title: const Text('WPS Office 预览'),
                  subtitle: const Text('默认应用'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _updateStatus('已使用 WPS Office 打开 PDF');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.chrome_reader_mode, color: Colors.blue),
                  title: const Text('Chrome PDF 阅读器'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _updateStatus('已使用 Chrome 打开文件');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.cloud_download, color: Colors.green),
                  title: const Text('Google 云端硬盘'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _updateStatus('已调起 Google Drive 打开');
                  },
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }

  // 6. System Phone Dialer Sheet
  void _showPhoneDialer() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        String number = '10086';

        return StatefulBuilder(
          builder: (context, setDialerState) {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: Material(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(28.0),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 10, bottom: 6),
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: colorScheme.onSurfaceVariant.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Text('系统拨号盘 (ACTION_DIAL)', style: theme.textTheme.titleSmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                    const SizedBox(height: 8),
                    Text(number, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, letterSpacing: 2.0)),
                    const SizedBox(height: 12),
                    const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton.filled(
                            onPressed: () {
                              Navigator.pop(ctx);
                              _updateStatus('已调起系统拨号盘拨打 $number');
                            },
                            iconSize: 32,
                            style: IconButton.styleFrom(backgroundColor: Colors.green),
                            icon: const Icon(Icons.phone, color: Colors.white),
                          ),
                          IconButton.outlined(
                            onPressed: () => Navigator.pop(ctx),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // 7. System Quick Settings (Wi-Fi / Bluetooth / App Settings) Sheet
  void _showSystemSettingsSheet({required String settingTitle, required IconData icon, required List<String> items}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        return Padding(
          padding: const EdgeInsets.all(12.0),
          child: Material(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(28.0),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 6),
                  alignment: Alignment.center,
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: colorScheme.onSurfaceVariant.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                  child: Row(
                    children: [
                      Icon(icon, color: colorScheme.primary),
                      const SizedBox(width: 10),
                      Text(settingTitle, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const Divider(height: 1),
                ...items.map((item) => ListTile(
                      leading: const Icon(Icons.check_circle_outline, color: Colors.teal),
                      title: Text(item),
                      onTap: () {
                        Navigator.pop(ctx);
                        _updateStatus('系统设置操作: $item');
                      },
                    )),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSimulatedPermissionDialog({
    required String title,
    required String message,
    required IconData icon,
    required ValueChanged<String> onResult,
  }) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.0)),
        icon: Icon(icon, size: 36.0, color: Theme.of(context).colorScheme.primary),
        title: Text(title, textAlign: TextAlign.center),
        content: Text(message, textAlign: TextAlign.center),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              onResult('拒绝 (Denied)');
            },
            child: const Text('拒绝'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              onResult('仅在使用中允许 (Granted)');
            },
            child: const Text('允许'),
          ),
        ],
      ),
    );
  }

  void _showSimulatedBiometricDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.0)),
        icon: Icon(Icons.fingerprint, size: 48.0, color: Theme.of(context).colorScheme.primary),
        title: const Text('指纹识别 / 生物识别认证', textAlign: TextAlign.center),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Touch the fingerprint sensor (BiometricPrompt)', textAlign: TextAlign.center),
            SizedBox(height: 16),
            CircularProgressIndicator(),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _updateStatus('取消生物识别');
            },
            child: const Text('取消'),
          ),
          FilledButton.tonal(
            onPressed: () {
              Navigator.pop(ctx);
              _updateStatus('指纹认证成功！');
            },
            child: const Text('验证成功'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text('原生系统能力 (Native System Capabilities)', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8.0),
          Text(
            '全面覆盖 Android 原生 Intent、照片选择器 (Photo Picker)、文件管理 (Storage Access Framework)、系统分享面板 (Share Sheet)、“打开方式”应用选择器 (Intent Chooser)、运行时权限弹窗与系统设置跳转。点击任意按钮均可弹出对应交互系统视图！',
            style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),

          const SizedBox(height: 16.0),

          // Status Badge
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer.withOpacity(0.4),
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: colorScheme.primary),
                const SizedBox(width: 8.0),
                Expanded(
                  child: Text(
                    '最近系统响应: $_lastActionStatus',
                    style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold, color: colorScheme.onPrimaryContainer),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24.0),

          // 1. 照片选择器与相机 (Photo Picker & Camera)
          _buildCard(
            context,
            title: '1. 照片选择器与相机 (Photo Picker & Camera)',
            subtitle: 'Android 13+ 原生 Photo Picker (ACTION_PICK_IMAGES) 与系统相机拍照 Intent。调起选图与拍照交互面板。',
            codeSnippet: '// Android 13+ 原生 Photo Picker Intent\n'
                'val intent = Intent(MediaStore.ACTION_PICK_IMAGES).apply {\n'
                '    type = "image/*"\n'
                '    putExtra(MediaStore.EXTRA_PICK_IMAGES_MAX, 10)\n'
                '}\n'
                'startActivityForResult(intent, REQUEST_CODE)',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _showPhotoPickerSheet(isMulti: false),
                  icon: const Icon(Icons.photo_library),
                  label: const Text('单选照片 (Photo Picker)'),
                ),
                ElevatedButton.icon(
                  onPressed: () => _showPhotoPickerSheet(isMulti: true),
                  icon: const Icon(Icons.photo_album),
                  label: const Text('多选照片 (Max 10)'),
                ),
                OutlinedButton.icon(
                  onPressed: _showCameraViewfinder,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('系统相机拍照 (Camera)'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24.0),

          // 2. 文件管理与文档选择 (Storage Access Framework / SAF)
          _buildCard(
            context,
            title: '2. 文件管理与文档选择器 (Storage Access Framework)',
            subtitle: '调用 Android SAF 存储访问框架选择文档、新建/保存文件或授权选择系统文件夹目录。',
            codeSnippet: '// 选择文档 (ACTION_OPEN_DOCUMENT)\n'
                'val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {\n'
                '    addCategory(Intent.CATEGORY_OPENABLE)\n'
                '    type = "*/*"\n'
                '}',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _showSafDocumentPicker(title: '选择文档文件 (ACTION_OPEN_DOCUMENT)', mode: 'open'),
                  icon: const Icon(Icons.insert_drive_file),
                  label: const Text('选择文档文件 (Pick File)'),
                ),
                ElevatedButton.icon(
                  onPressed: () => _showSafDocumentPicker(title: '保存文件至系统 (ACTION_CREATE_DOCUMENT)', mode: 'save'),
                  icon: const Icon(Icons.note_add),
                  label: const Text('新建保存文件 (Save File)'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _showSafDocumentPicker(title: '选择文件夹授权 (ACTION_OPEN_DOCUMENT_TREE)', mode: 'tree'),
                  icon: const Icon(Icons.folder_open),
                  label: const Text('选择文件夹目录 (Directory)'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24.0),

          // 3. 系统分享面板 (System Share Sheet)
          _buildCard(
            context,
            title: '3. 系统原生分享面板 (System Share Sheet)',
            subtitle: '通过 Intent.ACTION_SEND 调起 Android 系统原生底部分享对话框，支持文本、图片或多文件分享。',
            codeSnippet: '// 调起系统分享选择器\n'
                'val sendIntent = Intent().apply {\n'
                '    action = Intent.ACTION_SEND\n'
                '    putExtra(Intent.EXTRA_TEXT, "分享文本内容...")\n'
                '    type = "text/plain"\n'
                '}\n'
                'startActivity(Intent.createChooser(sendIntent, "分享至"))',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _showSystemShareSheet(shareType: '文本', content: 'https://material.io/components/pickers'),
                  icon: const Icon(Icons.share),
                  label: const Text('分享文本与链接 (Share Text)'),
                ),
                ElevatedButton.icon(
                  onPressed: () => _showSystemShareSheet(shareType: '图片', content: 'photo_2026_07.jpg (1.8 MB)'),
                  icon: const Icon(Icons.image),
                  label: const Text('分享单张图片 (Share Image)'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _showSystemShareSheet(shareType: '多文件', content: '共 3 个附件 (Document.pdf, Image.png)'),
                  icon: const Icon(Icons.collections),
                  label: const Text('多文件分享 (Share Multiple)'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24.0),

          // 4. 打开方式与应用选择器 (Open With / Intent Chooser)
          _buildCard(
            context,
            title: '4. “打开方式”与隐式应用选择器 (Open With / Chooser)',
            subtitle: '调用 Intent.createChooser 触发系统“使用以下方式打开”对话框、浏览器网页、拨号或短信。',
            codeSnippet: '// 系统“打开方式”应用选择器\n'
                'val viewIntent = Intent(Intent.ACTION_VIEW).apply {\n'
                '    setDataAndType(Uri.parse(fileUri), "application/pdf")\n'
                '}\n'
                'startActivity(Intent.createChooser(viewIntent, "选择打开方式"))',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                ElevatedButton.icon(
                  onPressed: _showOpenWithChooser,
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('打开方式对话框 (Open With)'),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    _showSystemSettingsSheet(
                      settingTitle: '浏览器打开网页 (ACTION_VIEW)',
                      icon: Icons.language,
                      items: ['前往 https://m3.material.io', '前往 Flutter Dev 官网', '前往 Android Developer 规范文档'],
                    );
                  },
                  icon: const Icon(Icons.language),
                  label: const Text('浏览器打开网页 (Open URL)'),
                ),
                OutlinedButton.icon(
                  onPressed: _showPhoneDialer,
                  icon: const Icon(Icons.phone),
                  label: const Text('调起系统拨号盘 (Dial)'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24.0),

          // 5. 运行时权限申请弹框 (Runtime Permissions)
          _buildCard(
            context,
            title: '5. 原生运行时权限申请弹框 (Runtime Permissions)',
            subtitle: '模拟触发相机、精细定位、媒体读取与通知权限的原生弹窗，以及跳转系统设置管理授权。',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        _showSimulatedPermissionDialog(
                          title: '允许“M3 Demo”使用相机？',
                          message: '用于拍照上传头像、扫码及实时拍照功能。',
                          icon: Icons.camera_alt,
                          onResult: (res) {
                            setState(() => _cameraPermissionState = res);
                            _updateStatus('相机权限响应: $res');
                          },
                        );
                      },
                      icon: const Icon(Icons.camera),
                      label: Text('申请相机权限 ($_cameraPermissionState)'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        _showSimulatedPermissionDialog(
                          title: '允许“M3 Demo”获取此设备的位置信息？',
                          message: '用于地图定位、发现附近设备及精准城市服务。',
                          icon: Icons.location_on,
                          onResult: (res) {
                            setState(() => _locationPermissionState = res);
                            _updateStatus('定位权限响应: $res');
                          },
                        );
                      },
                      icon: const Icon(Icons.my_location),
                      label: Text('申请定位权限 ($_locationPermissionState)'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        _showSimulatedPermissionDialog(
                          title: '允许“M3 Demo”访问设备上的照片和视频？',
                          message: '用于读取本地相册图片与选择文件上传。',
                          icon: Icons.photo_library,
                          onResult: (res) {
                            setState(() => _mediaPermissionState = res);
                            _updateStatus('媒体权限响应: $res');
                          },
                        );
                      },
                      icon: const Icon(Icons.perm_media),
                      label: Text('申请媒体权限 ($_mediaPermissionState)'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        _showSimulatedPermissionDialog(
                          title: '允许“M3 Demo”发送通知？',
                          message: '包含日程提醒、消息推送与系统通知。',
                          icon: Icons.notifications_active,
                          onResult: (res) {
                            setState(() => _notificationPermissionState = res);
                            _updateStatus('通知权限响应: $res');
                          },
                        );
                      },
                      icon: const Icon(Icons.notifications),
                      label: Text('申请通知权限 ($_notificationPermissionState)'),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                const Divider(),
                const SizedBox(height: 8.0),
                ElevatedButton.icon(
                  onPressed: () {
                    _showSystemSettingsSheet(
                      settingTitle: '系统应用设置 (ACTION_APPLICATION_DETAILS_SETTINGS)',
                      icon: Icons.settings,
                      items: ['权限管理 (Permissions)', '存储空间与缓存 (Storage)', '通知开关 (Notifications)', '默认应用设置'],
                    );
                  },
                  icon: const Icon(Icons.settings),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.secondaryContainer,
                    foregroundColor: colorScheme.onSecondaryContainer,
                  ),
                  label: const Text('跳转应用系统权限设置页面 (App Settings)'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24.0),

          // 6. 系统设置与生物识别 (Settings & Biometrics)
          _buildCard(
            context,
            title: '6. 系统常用设置与生物识别 (Settings & Biometrics)',
            subtitle: '快捷打开 Wi-Fi、蓝牙、辅助功能设置界面及调起指纹/人脸识别弹窗 (BiometricPrompt)。',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                ElevatedButton.icon(
                  onPressed: _showSimulatedBiometricDialog,
                  icon: const Icon(Icons.fingerprint),
                  label: const Text('指纹/人脸识别 (BiometricPrompt)'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    _showSystemSettingsSheet(
                      settingTitle: 'Wi-Fi 快捷设置 (ACTION_WIFI_SETTINGS)',
                      icon: Icons.wifi,
                      items: ['连接 Android_5G_Home', '连接 Office_Guest_WiFi', '刷新 Wi-Fi 列表'],
                    );
                  },
                  icon: const Icon(Icons.wifi),
                  label: const Text('Wi-Fi 设置 (Wi-Fi)'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    _showSystemSettingsSheet(
                      settingTitle: '蓝牙快捷设置 (ACTION_BLUETOOTH_SETTINGS)',
                      icon: Icons.bluetooth,
                      items: ['已配对: Pixel Buds Pro', '已配对: Mechanical Keyboard', '搜索新蓝牙设备'],
                    );
                  },
                  icon: const Icon(Icons.bluetooth),
                  label: const Text('蓝牙设置 (Bluetooth)'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40.0),
        ],
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    String? codeSnippet,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 0,
      color: colorScheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
        side: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4.0),
            Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
            if (codeSnippet != null) ...[
              const SizedBox(height: 12.0),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Text(
                  codeSnippet,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontFamily: 'monospace',
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16.0),
            child,
          ],
        ),
      ),
    );
  }
}
