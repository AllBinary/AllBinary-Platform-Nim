# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt

{.warning[UnusedImport]: off.}
import allbinary_java

type
    Encoder* = ref object of JObject

proc newEncoder*(): Encoder
proc initEncoder*(this: Encoder)
proc encode*(t: typedesc[Encoder], value: JArray[int8]): string {.discardable.}
proc decode*(t: typedesc[Encoder], value: string): JArray[int8] {.discardable.}



proc initEncoder*(this: Encoder) =
        discard
        discard

proc newEncoder*(): Encoder =
    result = jnewNamed(Encoder(), "org.allbinary.logic.control.crypt.Encoder")
    initEncoder(result)

proc encode*(t: typedesc[Encoder], value: JArray[int8]): string {.discardable.} =
        return ""

proc decode*(t: typedesc[Encoder], value: string): JArray[int8] {.discardable.} =
        return nil

when defined(jStaticCheck):
    proc jStaticCheckEncoder() {.used.} =
        discard Encoder.encode(default(JArray[int8]))
        discard Encoder.decode(default(string))


