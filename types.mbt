///|
#derive(Eq, Debug, ToJson)
pub(all) enum Auth {
  NoAuth
  ApiKey(String)
  BearerToken(String)
  Basic(String, String)
}

///|
pub extend Auth with Eq::{not_equal, equal}

///|
pub extend Auth with @debug.Debug::{to_repr}

///|
pub extend Auth with ToJson::{to_json}

///|
pub fn Auth::api_key(id~ : String, api_key~ : String) -> Auth {
  let raw = "\{id}:\{api_key}"
  ApiKey(@base64.encode(@utf8.encode(raw)))
}

///|
pub fn Auth::basic(username~ : String, password~ : String) -> Auth {
  Basic(username, password)
}

///|
#derive(Eq, Debug, ToJson)
pub(all) enum ApiCompatibility {
  Default
  CompatibleWith8
}

///|
#derive(Eq, Debug, ToJson)
pub(all) enum HttpMethod {
  Get
  Head
  Post
  Put
  Delete
  Patch
}

///|
#derive(Eq, Debug, ToJson)
pub(all) enum RequestBody {
  NoBody
  JsonBody(Json)
  TextBody(String)
  BinaryBody(Bytes)
  Ndjson(Array[Json])
}

///|
#derive(Eq, Debug, ToJson)
pub(all) struct ClientConfig {
  base_url : String
  auth : Auth
  compatibility : ApiCompatibility
  default_headers : Map[String, String]
}

///|
pub fn ClientConfig::new(
  base_url : String,
  auth~ : Auth = NoAuth,
  compatibility~ : ApiCompatibility = Default,
  headers~ : Map[String, String] = Map([]),
) -> ClientConfig {
  { base_url, auth, compatibility, default_headers: headers, }
}

///|
pub struct Client {
  config : ClientConfig
  mut inner : @http.ClientConnection?
}

///|
#derive(Eq, Debug, ToJson)
pub(all) struct EsRequest {
  meth : HttpMethod
  path : String
  query : Array[(String, String)]
  headers : Map[String, String]
  body : RequestBody
}

///|
pub fn EsRequest::new(
  meth : HttpMethod,
  path : String,
  query~ : Array[(String, String)] = [],
  headers~ : Map[String, String] = Map([]),
  body~ : RequestBody = NoBody,
) -> EsRequest {
  { meth, path, query, headers, body, }
}

///|
#derive(Eq, Debug, ToJson)
pub(all) struct EsResponse[T] {
  status : Int32
  headers : Map[String, String]
  body : T
}

///|
#derive(Debug, ToJson)
pub(all) suberror EsError {
  ClosedClient
  Request(String)
  Decode(String)
  Http(status~ : Int32, reason~ : String, body~ : Json)
}

///|
#derive(Eq, Debug, ToJson)
pub(all) struct PathVariant {
  template : String
  required : Array[String]
}

///|
pub fn PathVariant::new(
  template : String,
  required : Array[String],
) -> PathVariant {
  { template, required, }
}

///|
pub extend ApiCompatibility with Eq::{not_equal, equal}

///|
pub extend ApiCompatibility with @debug.Debug::{to_repr}

///|
pub extend ApiCompatibility with ToJson::{to_json}

///|
pub extend HttpMethod with Eq::{not_equal, equal}

///|
pub extend HttpMethod with @debug.Debug::{to_repr}

///|
pub extend HttpMethod with ToJson::{to_json}

///|
pub extend RequestBody with Eq::{not_equal, equal}

///|
pub extend RequestBody with @debug.Debug::{to_repr}

///|
pub extend RequestBody with ToJson::{to_json}

///|
pub extend ClientConfig with Eq::{not_equal, equal}

///|
pub extend ClientConfig with @debug.Debug::{to_repr}

///|
pub extend ClientConfig with ToJson::{to_json}

///|
pub extend EsRequest with Eq::{not_equal, equal}

///|
pub extend EsRequest with @debug.Debug::{to_repr}

///|
pub extend EsRequest with ToJson::{to_json}

///|
pub extend EsResponse with Eq::{not_equal, equal}

///|
pub extend EsResponse with @debug.Debug::{to_repr}

///|
pub extend EsResponse with ToJson::{to_json}

///|
pub extend EsError with @debug.Debug::{to_repr}

///|
pub extend EsError with ToJson::{to_json}

///|
pub extend PathVariant with Eq::{not_equal, equal}

///|
pub extend PathVariant with @debug.Debug::{to_repr}

///|
pub extend PathVariant with ToJson::{to_json}
