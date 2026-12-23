import 'dart:convert';
import 'dart:typed_data';
import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/services/file_export_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../data/local/app_database.dart';
import '../providers/student_providers.dart';

class DocumentVaultScreen extends ConsumerStatefulWidget {
  const DocumentVaultScreen({super.key});

  @override
  ConsumerState<DocumentVaultScreen> createState() => _DocumentVaultScreenState();
}

class _DocumentVaultScreenState extends ConsumerState<DocumentVaultScreen> {
  String _selectedType = 'all';

  void _showAddDocumentModal() {
    final titleCtrl = TextEditingController();
    final noteCtrl = TextEditingController();
    String docType = 'id_card';
    String? fileName;
    String? fileBase64;
    String? mimeType;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppModalHeader(
                  title: 'Save Document / Note to Vault',
                  subtitle: 'Student ID, Roll No. Slip, Fee Challan, PDF ya Notes',
                  icon: Icons.folder_special_outlined,
                  iconColor: AppColors.primary(ctx),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    hintText: 'e.g. University ID Card, Fall Roll No. Slip',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: docType,
                  decoration: const InputDecoration(labelText: 'Document Category'),
                  items: const [
                    DropdownMenuItem(value: 'id_card', child: Text('Student ID / CNIC')),
                    DropdownMenuItem(value: 'roll_slip', child: Text('Roll Number / Admit Slip')),
                    DropdownMenuItem(value: 'challan', child: Text('Fee Challan / Voucher')),
                    DropdownMenuItem(value: 'receipt', child: Text('Expense Receipt')),
                    DropdownMenuItem(value: 'notes', child: Text('Quick Lecture Notes / Canteen Menu')),
                    DropdownMenuItem(value: 'other', child: Text('Other Document')),
                  ],
                  onChanged: (v) {
                    if (v != null) setModalState(() => docType = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: noteCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Text Note / Content (Optional)',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    final result = await FilePicker.platform.pickFiles(
                      type: FileType.custom,
                      allowedExtensions: ['jpg', 'jpeg', 'png', 'webp', 'pdf', 'txt'],
                      withData: true,
                    );
                    if (result != null && result.files.isNotEmpty) {
                      final f = result.files.first;
                      if (f.bytes != null) {
                        setModalState(() {
                          fileName = f.name;
                          fileBase64 = base64Encode(f.bytes!);
                          final ext = (f.extension ?? '').toLowerCase();
                          mimeType = ext == 'pdf'
                              ? 'application/pdf'
                              : (ext == 'txt' ? 'text/plain' : 'image/$ext');
                          if (titleCtrl.text.trim().isEmpty) {
                            titleCtrl.text = f.name;
                          }
                        });
                      }
                    }
                  },
                  icon: Icon(
                    fileName != null
                        ? Icons.check_circle_outline_rounded
                        : Icons.upload_file_rounded,
                    size: 18,
                  ),
                  label: Text(
                    fileName != null
                        ? 'Selected: $fileName'
                        : 'Upload Image / PDF File (Optional)',
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final title = titleCtrl.text.trim();
                      if (title.isEmpty) return;

                      await ref.read(databaseProvider).insertStudentDocument(
                            StudentDocumentsCompanion.insert(
                              id: IdGenerator.generate(),
                              title: title,
                              docType: docType,
                              note: Value(noteCtrl.text.trim().isEmpty
                                  ? null
                                  : noteCtrl.text.trim()),
                              fileName: Value(fileName),
                              mimeType: Value(mimeType),
                              fileBytesBase64: Value(fileBase64),
                              createdAt: DateTime.now(),
                            ),
                          );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    child: const Text('Save Offline to Vault'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openDocViewer(StudentDocumentTableData doc) {
    final isImage = doc.fileBytesBase64 != null &&
        (doc.mimeType?.startsWith('image/') ?? false);
    Uint8List? bytes;
    if (doc.fileBytesBase64 != null) {
      try {
        bytes = base64Decode(doc.fileBytesBase64!);
      } catch (_) {}
    }

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(doc.title),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isImage && bytes != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(bytes, fit: BoxFit.contain),
                ),
              if (doc.note != null && doc.note!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(doc.note!, style: const TextStyle(height: 1.45)),
              ],
              if (doc.fileName != null) ...[
                const SizedBox(height: 8),
                Text(
                  'File: ${doc.fileName}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary(ctx),
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          if (bytes != null && doc.fileName != null)
            TextButton.icon(
              onPressed: () async {
                await exportBytesOrFile(
                  filename: doc.fileName!,
                  bytes: bytes!,
                  mimeType: doc.mimeType ?? 'application/octet-stream',
                  shareSubject: doc.title,
                  shareText: doc.title,
                );
              },
              icon: const Icon(Icons.download_rounded, size: 17),
              label: const Text('Export / Download'),
            ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final docs = ref.watch(watchStudentDocumentsProvider).maybeWhen(
          data: (l) => l,
          orElse: () => <StudentDocumentTableData>[],
        );
    final filtered = _selectedType == 'all'
        ? docs
        : docs.where((d) => d.docType == _selectedType).toList();
    final primary = AppColors.primary(context);

    const chips = [
      ('all', 'All'),
      ('id_card', 'ID Cards'),
      ('roll_slip', 'Roll Slips'),
      ('challan', 'Challans'),
      ('receipt', 'Receipts'),
      ('notes', 'Notes'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Docs & Receipts Vault')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDocumentModal,
        icon: const Icon(Icons.add_photo_alternate_outlined),
        label: const Text('Add Document'),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: Row(
              children: chips.map((c) {
                final selected = _selectedType == c.$1;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c.$2),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedType = c.$1),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      AppSurfaceCard(
                        child: AppEmptyState(
                          icon: Icons.lock_outline_rounded,
                          title: 'Your Offline Student Vault is Empty',
                          subtitle: 'Student ID Card, Roll Number Slips, Paid Fee Challans, aur quick Lecture Notes yahan offline safe rakhein.',
                          actionLabel: 'Upload First File / Note',
                          onAction: _showAddDocumentModal,
                        ),
                      ),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                    itemCount: filtered.length,
                    itemBuilder: (context, idx) {
                      final doc = filtered[idx];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: AppSurfaceCard(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          onTap: () => _openDocViewer(doc),
                          child: Row(
                            children: [
                              AppIconBadge(
                                icon: doc.docType == 'notes'
                                    ? Icons.sticky_note_2_outlined
                                    : (doc.mimeType == 'application/pdf'
                                        ? Icons.picture_as_pdf_outlined
                                        : Icons.badge_outlined),
                                color: primary,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      doc.title,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.5,
                                      ),
                                    ),
                                    Text(
                                      '${doc.docType.toUpperCase()} · ${DateFormatters.formatDate(doc.createdAt)}${doc.fileName != null ? " · ${doc.fileName}" : ""}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.textSecondary(context),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                                onPressed: () => ref
                                    .read(databaseProvider)
                                    .deleteStudentDocument(doc.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
