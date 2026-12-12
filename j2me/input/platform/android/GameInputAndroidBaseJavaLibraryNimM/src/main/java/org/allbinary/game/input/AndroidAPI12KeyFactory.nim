# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/AndroidAPI9KeyFactory as AndroidAPI9KeyFactoryModule
export AndroidAPI9KeyFactoryModule

type
    AndroidAPI12KeyFactory* = ref object of AndroidAPI9KeyFactory

proc newAndroidAPI12KeyFactory*(): AndroidAPI12KeyFactory
proc initAndroidAPI12KeyFactory*(this: AndroidAPI12KeyFactory)
proc getAPI12Instance*(t: typedesc[AndroidAPI12KeyFactory]): AndroidAPI12KeyFactory {.discardable.}

import android/view/KeyEvent as KeyEventModule
export KeyEventModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/game/input/AndroidGameKey as AndroidGameKeyModule
export AndroidGameKeyModule

var AndroidAPI12KeyFactory_instance12Value: JObject
var AndroidAPI12KeyFactory_instance12Set = false
var AndroidAPI12KeyFactory_instance12Failed = false
proc instance12*(t: typedesc[AndroidAPI12KeyFactory]): JObject =
    if not AndroidAPI12KeyFactory_instance12Set:
        AndroidAPI12KeyFactory_instance12Set = true
        try:
            AndroidAPI12KeyFactory_instance12Value = NullUtil.getInstance().NULL_OBJECT
        except JException:
            AndroidAPI12KeyFactory_instance12Failed = true
            raise
    elif AndroidAPI12KeyFactory_instance12Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidAPI12KeyFactory")
    AndroidAPI12KeyFactory_instance12Value
proc `instance12=`*(t: typedesc[AndroidAPI12KeyFactory], value: JObject) =
    AndroidAPI12KeyFactory_instance12Set = true
    AndroidAPI12KeyFactory_instance12Value = value


proc getAPI12Instance*(t: typedesc[AndroidAPI12KeyFactory]): AndroidAPI12KeyFactory {.discardable.} =
        if AndroidAPI12KeyFactory.instance12 == NullUtil.getInstance().NULL_OBJECT:
            AndroidAPI12KeyFactory.instance12 = newAndroidAPI12KeyFactory()
        return AndroidAPI12KeyFactory(JObject(AndroidAPI12KeyFactory.instance12))

proc initAndroidAPI12KeyFactory*(this: AndroidAPI12KeyFactory) =
        initAndroidAPI9KeyFactory(this)
        this.KEYCODE_BUTTON_1 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_1, "BUTTON 1")
        this.KEYCODE_BUTTON_10 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_10, "BUTTON 10")
        this.KEYCODE_BUTTON_11 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_11, "BUTTON 11")
        this.KEYCODE_BUTTON_12 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_12, "BUTTON 12")
        this.KEYCODE_BUTTON_13 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_13, "BUTTON 13")
        this.KEYCODE_BUTTON_14 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_14, "BUTTON 14")
        this.KEYCODE_BUTTON_15 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_15, "BUTTON 15")
        this.KEYCODE_BUTTON_16 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_16, "BUTTON 16")
        this.KEYCODE_BUTTON_2 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_2, "BUTTON 2")
        this.KEYCODE_BUTTON_3 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_3, "BUTTON 3")
        this.KEYCODE_BUTTON_4 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_4, "BUTTON 4")
        this.KEYCODE_BUTTON_5 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_5, "BUTTON 5")
        this.KEYCODE_BUTTON_6 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_6, "BUTTON 6")
        this.KEYCODE_BUTTON_7 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_7, "BUTTON 7")
        this.KEYCODE_BUTTON_8 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_8, "BUTTON 8")
        this.KEYCODE_BUTTON_9 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_9, "BUTTON 9")

proc newAndroidAPI12KeyFactory*(): AndroidAPI12KeyFactory =
    result = jnewNamed(AndroidAPI12KeyFactory(), "org.allbinary.game.input.AndroidAPI12KeyFactory")
    initAndroidAPI12KeyFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckAndroidAPI12KeyFactory() {.used.} =
        discard AndroidAPI12KeyFactory.getAPI12Instance()
        discard AndroidAPI12KeyFactory.instance12


when defined(jClinits):
    proc jclinitAndroidAPI12KeyFactory*() =
        discard AndroidAPI12KeyFactory.instance12


when declared(newAndroidAPI12KeyFactoryHook0):
    newAndroidAPI12KeyFactoryHook0 = proc (): AndroidAPI9KeyFactory = newAndroidAPI12KeyFactory()

