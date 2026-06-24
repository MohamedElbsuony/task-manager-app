String getMimeType(String path) {
  final extension = path.split('.').last.toLowerCase();

  const mimeTypes = {
    // Images
    'jpg': 'image/jpeg',
    'jpeg': 'image/jpeg',
    'png': 'image/png',
    'webp': 'image/webp', 
    'gif': 'image/gif',
    'bmp': 'image/bmp',

    // Documents 
    'pdf': 'application/pdf',
    'txt': 'text/plain',

    // Word
    'doc': 'application/msword',
    'docx':
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',

    // Excel
    'xls': 'application/vnd.ms-excel',
    'xlsx': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',

    // PowerPoint
    'ppt': 'application/vnd.ms-powerpoint',
    'pptx':
        'application/vnd.openxmlformats-officedocument.presentationml.presentation',

    // Video
    'mp4': 'video/mp4',
    'mov': 'video/quicktime',
    'avi': 'video/x-msvideo',

    // Audio 
    'mp3': 'audio/mpeg',
    'wav': 'audio/wav',
  };

  return mimeTypes[extension] ?? 'application/octet-stream';
}
