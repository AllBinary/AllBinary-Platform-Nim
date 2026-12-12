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
var SuperCrypt_KEYMAXFailed = false
proc KEYMAX*(t: typedesc[SuperCrypt]): int32 =
    if not SuperCrypt_KEYMAXSet:
        SuperCrypt_KEYMAXSet = true
        try:
            SuperCrypt_KEYMAXValue = 0
        except JException:
            SuperCrypt_KEYMAXFailed = true
            raise
    elif SuperCrypt_KEYMAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SuperCrypt")
    SuperCrypt_KEYMAXValue
proc `KEYMAX=`*(t: typedesc[SuperCrypt], value: int32) =
    SuperCrypt_KEYMAXSet = true
    SuperCrypt_KEYMAXValue = value



proc initSuperCrypt*(this: SuperCrypt, key: int32) =
        discard
        discard

proc newSuperCrypt*(key: int32): SuperCrypt =
    result = jnewNamed(SuperCrypt(), "org.allbinary.logic.control.crypt.SuperCrypt")
    initSuperCrypt(result, key)

method encrypt*(this: SuperCrypt, value: string): string {.base, discardable.} =
        return ""

method decrypt*(this: SuperCrypt, value: string): string {.base, discardable.} =
        return ""

