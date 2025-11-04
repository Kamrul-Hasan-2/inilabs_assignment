abstract class BaseService {
  Future<dynamic> getGetResponse(String url, {Map<String, String>? parameters});
  
  Future<dynamic> getGetResponseWithData(String url, dynamic data);
  
  Future<dynamic> getPostResponse(String url, dynamic data);
  
  Future<dynamic> getDeleteResponse(String url, {dynamic payloadData});
  
  Future<dynamic> getPutResponse(String url, dynamic data);
}
