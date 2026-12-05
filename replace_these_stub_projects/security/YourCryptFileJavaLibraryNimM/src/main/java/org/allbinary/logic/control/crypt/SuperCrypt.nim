# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt

{.warning[UnusedImport]: off.}
import allbinary_java

type
    SuperCrypt* = ref object of JObject

proc newSuperCrypt*(key: int32): SuperCrypt
proc initSuperCrypt*(this: SuperCrypt, key: int32)
method encrypt*(this: SuperCrypt, value: string): string {.base, discardable.}
method decrypt*(this: SuperCrypt, value: string): string {.base, discardable.}

var SuperCrypt_KEYMAXValue: int32
var SuperCrypt_KEYMAXSet = false
proc KEYMAX*(t: typedesc[SuperCrypt]): int32 =
    if not SuperCrypt_KEYMAXSet:
        SuperCrypt_KEYMAXSet = true
        SuperCrypt_KEYMAXValue = 0
    SuperCrypt_KEYMAXValue
proc `KEYMAX=`*(t: typedesc[SuperCrypt], value: int32) =
    SuperCrypt_KEYMAXSet = true
    SuperCrypt_KEYMAXValue = value



proc initSuperCrypt*(this: SuperCrypt, key: int32) =
        discard
        discard

proc newSuperCrypt*(key: int32): SuperCrypt =
    result = SuperCrypt()
    initSuperCrypt(result, key)

method encrypt*(this: SuperCrypt, value: string): string {.base, discardable.} =
        return ""

method decrypt*(this: SuperCrypt, value: string): string {.base, discardable.} =
        return ""

