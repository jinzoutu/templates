import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../main.dart';

class Avatar extends StatefulWidget {
  const Avatar({
    super.key,
    this.imageUrl,
    required this.size,
    required this.onUpload,
  });

  final String? imageUrl;
  final double size;
  final void Function(String) onUpload;

  @override
  State<Avatar> createState() => _AvatarState();
}

class _AvatarState extends State<Avatar> {
  bool _isLoading = false;
  String? _imageUrl;

  @override
  void initState() {
    super.initState();
    _imageUrl = widget.imageUrl;
    if (_imageUrl != null && _imageUrl!.isNotEmpty) {
      _downloadImage(_imageUrl!);
    }
  }

  @override
  void didUpdateWidget(Avatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.imageUrl != oldWidget.imageUrl && widget.imageUrl != null) {
      _downloadImage(widget.imageUrl!);
    }
  }

  Future<void> _downloadImage(String path) async {
    try {
      final bytes = await supabase.storage.from('avatars').download(path);
      if (mounted) {
        setState(() {
          _imageUrl = 'data:image/jpeg;base64,$bytes';
        });
      }
    } catch (error) {
      if (mounted) {
        context.showSnackBar('下载头像失败', isError: true);
      }
    }
  }

  Future<void> _upload() async {
    try {
      final picker = ImagePicker();
      final imageFile = await picker.pickImage(source: ImageSource.gallery);
      if (imageFile == null) {
        return;
      }

      setState(() {
        _isLoading = true;
      });

      final bytes = await imageFile.readAsBytes();
      final fileExt = imageFile.path.split('.').last;
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.$fileExt';
      
      await supabase.storage.from('avatars').uploadBinary(fileName, bytes);
      
      if (mounted) {
        widget.onUpload(fileName);
      }
    } catch (error) {
      if (mounted) {
        context.showSnackBar('上传头像失败', isError: true);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: widget.size,
          height: widget.size,
          child: GestureDetector(
            onTap: _upload,
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  ),
                  child: Center(
                    child: _isLoading
                        ? const CircularProgressIndicator()
                        : _imageUrl != null && _imageUrl!.isNotEmpty
                            ? ClipOval(
                                child: Image.network(
                                  _imageUrl!,
                                  width: widget.size,
                                  height: widget.size,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(Icons.person, size: 50);
                                  },
                                ),
                              )
                            : const Icon(Icons.person, size: 50),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      Icons.camera_alt,
                      size: widget.size * 0.15,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '点击更换头像',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
