import asyncdispatch, httpclient, json, strutils
const api = "https://api.ilovetempmail.com/v2"
var headers = newHttpHeaders({
    "Connection": "keep-alive",
    "user-agent":"Dalvik/2.1.0 (Linux; U; Android 11; Haier Android TV DVB Build/RTM7.230903.069)",
    "Host": "api.ilovetempmail.com",
    "Content-Type": "application/json",
    "accept": "application/json"
  })

var token = ""

proc random_email*(): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let payload = %* {"requireToken":true}
    let response = await client.post(api & "/anonymous/mailbox",body= $payload )
    let body = await response.body
    let json = parseJson(body)
    token = json["token"].getStr()
    client.headers["x-mailbox-token"] = $token
    result = json
  finally:
    client.close()

proc delete_email*(email_token:string=""): Future[JsonNode] {.async.} =
  if email_token!= "": token = email_token
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let response = await client.delete(api & "/anonymous/mailbox/" & $token)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc read_message*(email_token:string="",message_id: string): Future[JsonNode] {.async.} =
  if email_token!= "": token = email_token
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let response = await client.get(api & "/anonymous/mailbox/" & $token & "/messages/" & $message_id)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_messages*(email_token:string="",limit: int,skip: int): Future[JsonNode] {.async.} =
  if email_token!= "": token = email_token
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let response = await client.get(api & "/anonymous/mailbox/" & $token & "/messages?limit=" & $limit & "&skip=" & $skip)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()
