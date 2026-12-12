# Generated Code Do Not Modify
# package org.allbinary

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/testgamedemo/R as RModule
export RModule

type
    AndroidResources* = ref object of JObject
        drawable*: drawable
        id*: id
        layout*: layout
        raw*: raw
        string*: string

proc newAndroidResources*(): AndroidResources
proc getInstance*(t: typedesc[AndroidResources]): AndroidResources {.discardable.}


var AndroidResources_instanceValue: AndroidResources
var AndroidResources_instanceSet = false
var AndroidResources_instanceFailed = false
proc instance*(t: typedesc[AndroidResources]): AndroidResources =
    if not AndroidResources_instanceSet:
        AndroidResources_instanceSet = true
        try:
            AndroidResources_instanceValue = newAndroidResources()
        except JException:
            AndroidResources_instanceFailed = true
            raise
    elif AndroidResources_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidResources")
    AndroidResources_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAndroidResources(this: AndroidResources) =
    this.drawable = newdrawable()
    this.id = newid()
    this.layout = newlayout()
    this.raw = newraw()
    this.string = newstring()
    discard

proc initAndroidResources*(this: AndroidResources) =
    this.initFieldsAndroidResources()

proc newAndroidResources*(): AndroidResources =
    result = jnewNamed(AndroidResources(), "org.allbinary.AndroidResources")
    initAndroidResources(result)

proc getInstance*(t: typedesc[AndroidResources]): AndroidResources {.discardable.} =
        return AndroidResources.instance

when defined(jStaticCheck):
    proc jStaticCheckAndroidResources() {.used.} =
        discard AndroidResources.getInstance()
        discard AndroidResources.instance


when defined(jClinits):
    proc jclinitAndroidResources*() =
        discard AndroidResources.instance


