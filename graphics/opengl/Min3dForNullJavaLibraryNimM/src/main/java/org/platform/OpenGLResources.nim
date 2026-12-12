# Generated Code Do Not Modify
# package org.platform

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/InputStream as InputStreamModule
export InputStreamModule

type
    OpenGLResources* = ref object of JObject

proc newOpenGLResources*(): OpenGLResources
proc getInstance*(t: typedesc[OpenGLResources]): OpenGLResources {.discardable.}
method init*(this: OpenGLResources) {.base.}
method isExcluded*(this: OpenGLResources, name: string): bool {.base, discardable.}
method getIdentifier*(this: OpenGLResources, name: string, defType: string, defPackage: string): int32 {.base, discardable.}
method openRawResource*(this: OpenGLResources, id: int32): InputStream {.base, discardable.}
method openRawResourceFromName*(this: OpenGLResources, resourceName: string): InputStream {.base, discardable.}
method getResourceAsStream*(this: OpenGLResources, resourceName: string): InputStream {.base, discardable.}
method getPackageName*(this: OpenGLResources): string {.base, discardable.}


var OpenGLResources_instanceValue: OpenGLResources
var OpenGLResources_instanceSet = false
var OpenGLResources_instanceFailed = false
proc instance*(t: typedesc[OpenGLResources]): OpenGLResources =
    if not OpenGLResources_instanceSet:
        OpenGLResources_instanceSet = true
        try:
            OpenGLResources_instanceValue = newOpenGLResources()
        except JException:
            OpenGLResources_instanceFailed = true
            raise
    elif OpenGLResources_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLResources")
    OpenGLResources_instanceValue


proc initOpenGLResources*(this: OpenGLResources) =
    discard

proc newOpenGLResources*(): OpenGLResources =
    result = jnewNamed(OpenGLResources(), "org.platform.OpenGLResources")
    initOpenGLResources(result)

proc getInstance*(t: typedesc[OpenGLResources]): OpenGLResources {.discardable.} =
        return OpenGLResources.instance

method init*(this: OpenGLResources) {.base.} =
        discard

method isExcluded*(this: OpenGLResources, name: string): bool {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getIdentifier*(this: OpenGLResources, name: string, defType: string, defPackage: string): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

method openRawResource*(this: OpenGLResources, id: int32): InputStream {.base, discardable.} =
        raise newJException("RuntimeException", "")

method openRawResourceFromName*(this: OpenGLResources, resourceName: string): InputStream {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getResourceAsStream*(this: OpenGLResources, resourceName: string): InputStream {.base, discardable.} =
        raise newJException("RuntimeException", "")

method getPackageName*(this: OpenGLResources): string {.base, discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckOpenGLResources() {.used.} =
        discard OpenGLResources.getInstance()
        discard OpenGLResources.instance


when defined(jClinits):
    proc jclinitOpenGLResources*() =
        discard OpenGLResources.instance


