import 'dart:convert';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:edusnap/l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../Models/JournalEntry.dart';
import '../../Utils/DuoLayoutController.dart';
import '../../Utils/app_theme.dart';
import '../../Utils/image_from_path.dart';
import 'AddPageController.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key, this.entry});

  final JournalEntry? entry;

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  late final AddPageController _controller;
  late final TextEditingController _titleController;
  late final TextEditingController _noteController;
  String? _photoPath;

  @override
  void initState() {
    super.initState();
    _controller = AddPageController(existing: widget.entry);
    _titleController = TextEditingController(text: widget.entry?.title ?? '');
    _noteController = TextEditingController(text: widget.entry?.note ?? '');
    _photoPath = widget.entry?.photoPath;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    if (_titleController.text.trim().isEmpty) {
      await showDialog<void>(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          content: Text(l10n.titleMissing),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.ok),
            ),
          ],
        ),
      );
      return;
    }

    final JournalEntry entry = _controller.createEntry(
      title: _titleController.text.trim(),
      note: _noteController.text,
      photoPath: _photoPath,
    );
    if (!mounted) return;
    Navigator.of(context).pop(entry);
  }

  Future<void> _choosePhoto() async {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final ImageSource? source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (BuildContext context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(l10n.gallery),
              onTap: () => Navigator.of(context).pop(ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(l10n.camera),
              onTap: () => Navigator.of(context).pop(ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    await _pickImage(source);
  }

  Future<void> _pickImage(ImageSource source) async {
    if (!kIsWeb) {
      final Permission permission = source == ImageSource.camera
          ? Permission.camera
          : Permission.photos;
      final PermissionStatus status = await permission.request();
      if (!status.isGranted) {
        if (!mounted) return;
        await _showPermissionDialog(source == ImageSource.camera);
        return;
      }
    }

    final XFile? picked = await ImagePicker().pickImage(
      source: source,
      maxWidth: 800,
      imageQuality: 70,
    );
    if (picked == null) return;
    if (!mounted) return;
    if (kIsWeb) {
      // Web 端 blob: 链接刷新后会失效，转成 base64 data URL 持久化。
      final List<int> bytes = await picked.readAsBytes();
      final String base64 = base64Encode(bytes);
      setState(() => _photoPath = 'data:image/jpeg;base64,$base64');
    } else {
      setState(() => _photoPath = picked.path);
    }
  }

  Future<void> _showPermissionDialog(bool camera) async {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(
          camera ? l10n.permissionCameraDenied : l10n.permissionPhotoDenied,
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              openAppSettings();
            },
            child: Text(l10n.openSettings),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoPreview() {
    if (_photoPath == null) return const SizedBox.shrink();
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppTheme.radius),
      child: imageFromPath(
        _photoPath!,
        height: 180,
        width: double.infinity,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final String pageTitle = widget.entry == null ? l10n.addPage : l10n.editPage;
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
        automaticallyImplyLeading: !DuoLayoutController.instance.sideRailActive,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                pageTitle,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 24),
              _buildPhotoPreview(),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _choosePhoto,
                icon: const Icon(Icons.add_a_photo_outlined),
                label: Text(
                  _photoPath == null ? l10n.addPhoto : l10n.changePhoto,
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: l10n.titleLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _noteController,
                minLines: 3,
                maxLines: 6,
                decoration: InputDecoration(
                  labelText: l10n.noteLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: _onSave,
                child: Text(l10n.save),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.back),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
