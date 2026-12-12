# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    ContextConfigurationPathUtil* = ref object of JObject

proc newContextConfigurationPathUtil*(): ContextConfigurationPathUtil
proc getAbFile*(t: typedesc[ContextConfigurationPathUtil], contextName: string): AbFile {.discardable.}
proc getAbPath*(t: typedesc[ContextConfigurationPathUtil], contextName: string): AbPath {.discardable.}
proc getPath*(t: typedesc[ContextConfigurationPathUtil]): string {.discardable.}
proc getFileName*(t: typedesc[ContextConfigurationPathUtil], contextName: string): string {.discardable.}



proc initContextConfigurationPathUtil*(this: ContextConfigurationPathUtil) =
    discard

proc newContextConfigurationPathUtil*(): ContextConfigurationPathUtil =
    result = jnewNamed(ContextConfigurationPathUtil(), "org.allbinary.business.context.configuration.ContextConfigurationPathUtil")
    initContextConfigurationPathUtil(result)

proc getAbFile*(t: typedesc[ContextConfigurationPathUtil], contextName: string): AbFile {.discardable.} =
        return nil

proc getAbPath*(t: typedesc[ContextConfigurationPathUtil], contextName: string): AbPath {.discardable.} =
        return nil

proc getPath*(t: typedesc[ContextConfigurationPathUtil]): string {.discardable.} =
        return ""

proc getFileName*(t: typedesc[ContextConfigurationPathUtil], contextName: string): string {.discardable.} =
        return ""

when defined(jStaticCheck):
    proc jStaticCheckContextConfigurationPathUtil() {.used.} =
        discard ContextConfigurationPathUtil.getAbFile(default(string))
        discard ContextConfigurationPathUtil.getAbPath(default(string))
        discard ContextConfigurationPathUtil.getPath()
        discard ContextConfigurationPathUtil.getFileName(default(string))


