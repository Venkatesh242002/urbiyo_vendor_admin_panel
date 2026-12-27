import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

class AadhaarImageUploadCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final PlatformFile? file;
  final String? error;
  final VoidCallback onPick;
  final VoidCallback onRemove;

  const AadhaarImageUploadCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.file,
    required this.error,
    required this.onPick,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final bool isUploaded = file != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF7F0),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: error != null
                  ? Colors.red
                  : isUploaded
                      ? const Color(0xFFC2410C)
                      : const Color(0xFFF2D5C1),
            ),
          ),
          child: Row(
            children: [
              // Image preview
              Container(
                width: 65,
                height: 55,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(
                    color: const Color(0xFFE5E7EB),
                  ),
                ),
                child: isUploaded && file!.bytes != null
                    ? Image.memory(
                        file!.bytes!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return const Icon(
                            Icons.image_outlined,
                            color: Color(0xFFC2410C),
                            size: 30,
                          );
                        },
                      )
                    : const Icon(
                        Icons.add_photo_alternate_outlined,
                        color: Color(0xFFC2410C),
                        size: 30,
                      ),
              ),

              const SizedBox(width: 12),

              // File details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isUploaded ? file!.name : title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isUploaded
                          ? '${(file!.size / 1024).toStringAsFixed(1)} KB'
                          : subtitle,
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Upload / Change
              OutlinedButton.icon(
                onPressed: onPick,
                icon: Icon(
                  isUploaded
                      ? Icons.edit_outlined
                      : Icons.cloud_upload_outlined,
                  size: 17,
                ),
                label: Text(
                  isUploaded ? 'Change' : 'Choose',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFC2410C),
                  minimumSize: const Size(0, 40),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                  ),
                  side: const BorderSide(
                    color: Color(0xFFC2410C),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
              ),
            ],
          ),
        ),

        // File type and size
        const SizedBox(height: 6),

        if (error != null)
          Text(
            error!,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
          )
        else
          const Text(
            'JPG, PNG (Max 5 MB)',
            style: TextStyle(
              fontSize: 11,
              color: Color(0xFF64748B),
            ),
          ),

        if (isUploaded)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: onRemove,
              icon: const Icon(Icons.delete_outline, size: 16),
              label: const Text('Remove'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
                visualDensity: VisualDensity.compact,
              ),
            ),
          ),
      ],
    );
  }
}
