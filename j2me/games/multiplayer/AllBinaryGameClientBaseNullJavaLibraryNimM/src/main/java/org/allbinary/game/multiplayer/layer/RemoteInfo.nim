#[
  
  To change this license header, choose License Headers in Project Properties. 
  To change this template file, choose Tools | Templates 
  and open the template in the editor.  
]#
# Generated Code Do Not Modify
# package org.allbinary.game.multiplayer.layer

{.warning[UnusedImport]: off.}
import allbinary_java

type
    RemoteInfo* = ref object of JObject

proc newRemoteInfo*(username: string, actorSessionId: int32, playerInputId: int32, id: int32): RemoteInfo
proc initRemoteInfo*(this: RemoteInfo, username: string, actorSessionId: int32, playerInputId: int32, id: int32)

var RemoteInfo_NEW_PLAYER_IDValue: int32
var RemoteInfo_NEW_PLAYER_IDSet = false
var RemoteInfo_NEW_PLAYER_IDFailed = false
proc NEW_PLAYER_ID*(t: typedesc[RemoteInfo]): int32 =
    if not RemoteInfo_NEW_PLAYER_IDSet:
        RemoteInfo_NEW_PLAYER_IDSet = true
        try:
            RemoteInfo_NEW_PLAYER_IDValue = 0
        except JException:
            RemoteInfo_NEW_PLAYER_IDFailed = true
            raise
    elif RemoteInfo_NEW_PLAYER_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RemoteInfo")
    RemoteInfo_NEW_PLAYER_IDValue

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var RemoteInfo_REMOTE_INFOStaticValue: RemoteInfo
var RemoteInfo_REMOTE_INFOStaticSet = false
var RemoteInfo_REMOTE_INFOStaticFailed = false
proc REMOTE_INFOStatic*(t: typedesc[RemoteInfo]): RemoteInfo =
    if not RemoteInfo_REMOTE_INFOStaticSet:
        RemoteInfo_REMOTE_INFOStaticSet = true
        try:
            RemoteInfo_REMOTE_INFOStaticValue = newRemoteInfo(StringUtil.getInstance().EMPTY_STRING, -1, -1, RemoteInfo.NEW_PLAYER_ID)
        except JException:
            RemoteInfo_REMOTE_INFOStaticFailed = true
            raise
    elif RemoteInfo_REMOTE_INFOStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RemoteInfo")
    RemoteInfo_REMOTE_INFOStaticValue


proc initRemoteInfo*(this: RemoteInfo, username: string, actorSessionId: int32, playerInputId: int32, id: int32) =
        discard
        discard

proc newRemoteInfo*(username: string, actorSessionId: int32, playerInputId: int32, id: int32): RemoteInfo =
    result = jnewNamed(RemoteInfo(), "org.allbinary.game.multiplayer.layer.RemoteInfo")
    initRemoteInfo(result, username, actorSessionId, playerInputId, id)

when defined(jStaticCheck):
    proc jStaticCheckRemoteInfo() {.used.} =
        discard RemoteInfo.REMOTE_INFOStatic


when defined(jClinits):
    proc jclinitRemoteInfo*() =
        discard RemoteInfo.REMOTE_INFOStatic


