import asyncdispatch, httpclient, json, strutils
const api = "https://api.expressmail.app"
var headers = newHttpHeaders({
    "Connection": "keep-alive",
    "user-agent":"Dalvik/2.1.0 (Linux; U; Android 11; Haier Android TV DVB Build/RTM7.230903.069)",
    "Host": "api.expressmail.app",
    "Content-Type": "application/json",
    "accept": "application/json"
  })

var token = ""

proc random_email*(): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let response = await client.post(api & "/v2/mailbox/random",body="")
    let body = await response.body
    let json = parseJson(body)
    token = json["data"]["token"].getStr()
    result = json
  finally:
    client.close()

proc read_email*(email_token:string=""): Future[JsonNode] {.async.} =
  if email_token!= "": token = email_token
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let json  = %* {"tokens":[token]}
    let response = await client.post(api & "/v3/emails",body= $json )
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()
