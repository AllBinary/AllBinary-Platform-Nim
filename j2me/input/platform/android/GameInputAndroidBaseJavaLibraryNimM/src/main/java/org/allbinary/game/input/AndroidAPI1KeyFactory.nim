# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/AndroidKeyFactory as AndroidKeyFactoryModule
export AndroidKeyFactoryModule

type
    AndroidAPI1KeyFactory* = ref object of AndroidKeyFactory

proc newAndroidAPI1KeyFactory*(): AndroidAPI1KeyFactory
proc initAndroidAPI1KeyFactory*(this: AndroidAPI1KeyFactory)
proc getInstance*(t: typedesc[AndroidAPI1KeyFactory]): AndroidAPI1KeyFactory {.discardable.}

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule

var AndroidAPI1KeyFactory_instanceValue: JObject
var AndroidAPI1KeyFactory_instanceSet = false
var AndroidAPI1KeyFactory_instanceFailed = false
proc instance*(t: typedesc[AndroidAPI1KeyFactory]): JObject =
    if not AndroidAPI1KeyFactory_instanceSet:
        AndroidAPI1KeyFactory_instanceSet = true
        try:
            AndroidAPI1KeyFactory_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            AndroidAPI1KeyFactory_instanceFailed = true
            raise
    elif AndroidAPI1KeyFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidAPI1KeyFactory")
    AndroidAPI1KeyFactory_instanceValue
proc `instance=`*(t: typedesc[AndroidAPI1KeyFactory], value: JObject) =
    AndroidAPI1KeyFactory_instanceSet = true
    AndroidAPI1KeyFactory_instanceValue = value


proc getInstance*(t: typedesc[AndroidAPI1KeyFactory]): AndroidAPI1KeyFactory {.discardable.} =
        if AndroidAPI1KeyFactory.instance == NullUtil.getInstance().NULL_OBJECT:
            AndroidAPI1KeyFactory.instance = newAndroidAPI1KeyFactory()
        return AndroidAPI1KeyFactory(JObject(AndroidAPI1KeyFactory.instance))

proc initAndroidAPI1KeyFactory*(this: AndroidAPI1KeyFactory) =
        initAndroidKeyFactory(this)
        discard
        discard

proc newAndroidAPI1KeyFactory*(): AndroidAPI1KeyFactory =
    result = jnewNamed(AndroidAPI1KeyFactory(), "org.allbinary.game.input.AndroidAPI1KeyFactory")
    initAndroidAPI1KeyFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckAndroidAPI1KeyFactory() {.used.} =
        discard AndroidAPI1KeyFactory.getInstance()
        discard AndroidAPI1KeyFactory.instance


when defined(jClinits):
    proc jclinitAndroidAPI1KeyFactory*() =
        discard AndroidAPI1KeyFactory.instance


when declared(newAndroidAPI1KeyFactoryHook0):
    newAndroidAPI1KeyFactoryHook0 = proc (): AndroidKeyFactory = newAndroidAPI1KeyFactory()

