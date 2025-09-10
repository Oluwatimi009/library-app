import 'package:appwrite/appwrite.dart';

class AppwriteConfig {
  static const String appwriteProjectId = '68a2ffeb002f8af92e66';
  static const String appwriteProjectName = 'librar';
  static const String endPoint = "https://fra.cloud.appwrite.io/v1";
  static const String userCollection = "68a312b3001ee9031220";
  static const String userId = "68a312b3001ee9031220";
  static const String databaseId = "68a31288002778627159";
  static const String bucketId = "68bec4ab002c6da02659";
  static const String bookId = "book";
  static final Client _client = Client(
    endPoint: endPoint,
  ).setProject(appwriteProjectId);

  Client get client => _client;
  static final acoount = Account(_client);

  // static final Databases databases = Databases(_client);
  static final TablesDB tablesDB = TablesDB(_client);

  static final Storage storage = Storage(_client);

  static String getFileUrl({required String bucketId, required String fileId}) {
    var url =
    "${endPoint}/storage/buckets/$bucketId/files/$fileId/view?project=$appwriteProjectId";
    return url;
  }
}
