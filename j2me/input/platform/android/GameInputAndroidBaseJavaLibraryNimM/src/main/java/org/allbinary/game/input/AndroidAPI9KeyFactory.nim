# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/AndroidKeyFactory as AndroidKeyFactoryModule
export AndroidKeyFactoryModule

type
    AndroidAPI9KeyFactory* = ref object of AndroidKeyFactory

proc newAndroidAPI9KeyFactory*(): AndroidAPI9KeyFactory
proc initAndroidAPI9KeyFactory*(this: AndroidAPI9KeyFactory)
proc getInstance*(t: typedesc[AndroidAPI9KeyFactory]): AndroidAPI9KeyFactory {.discardable.}

import android/view/KeyEvent as KeyEventModule
export KeyEventModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/game/input/AndroidGameKey as AndroidGameKeyModule
export AndroidGameKeyModule

var AndroidAPI9KeyFactory_instanceValue: JObject
var AndroidAPI9KeyFactory_instanceSet = false
var AndroidAPI9KeyFactory_instanceFailed = false
proc instance*(t: typedesc[AndroidAPI9KeyFactory]): JObject =
    if not AndroidAPI9KeyFactory_instanceSet:
        AndroidAPI9KeyFactory_instanceSet = true
        try:
            AndroidAPI9KeyFactory_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            AndroidAPI9KeyFactory_instanceFailed = true
            raise
    elif AndroidAPI9KeyFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidAPI9KeyFactory")
    AndroidAPI9KeyFactory_instanceValue
proc `instance=`*(t: typedesc[AndroidAPI9KeyFactory], value: JObject) =
    AndroidAPI9KeyFactory_instanceSet = true
    AndroidAPI9KeyFactory_instanceValue = value


proc getInstance*(t: typedesc[AndroidAPI9KeyFactory]): AndroidAPI9KeyFactory {.discardable.} =
        if AndroidAPI9KeyFactory.instance == NullUtil.getInstance().NULL_OBJECT:
            AndroidAPI9KeyFactory.instance = newAndroidAPI9KeyFactory()
        return AndroidAPI9KeyFactory(JObject(AndroidAPI9KeyFactory.instance))

proc initAndroidAPI9KeyFactory*(this: AndroidAPI9KeyFactory) =
        initAndroidKeyFactory(this)
        this.KEYCODE_BUTTON_L1 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_L1, "BUTTON L1")
        this.KEYCODE_BUTTON_R1 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_R1, "BUTTON R1")
        this.KEYCODE_BUTTON_THUMBR = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_THUMBR, "BUTTON THUMBR")
        this.KEYCODE_BUTTON_THUMBL = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_THUMBL, "BUTTON THUMBL")
        this.KEYCODE_BUTTON_START = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_START, "BUTTON START")
        this.KEYCODE_BUTTON_MODE = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_MODE, "BUTTON MODE")
        this.KEYCODE_BUTTON_B = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_B, "BUTTON B")
        this.KEYCODE_BUTTON_A = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_A, "BUTTON A")
        this.KEYCODE_BUTTON_X = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_X, "BUTTON X")
        this.KEYCODE_BUTTON_Y = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_Y, "BUTTON Y")
        this.KEYCODE_BUTTON_L2 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_L2, "BUTTON L2")
        this.KEYCODE_BUTTON_R2 = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_R2, "BUTTON R2")
        this.KEYCODE_BUTTON_SELECT = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_SELECT, "BUTTON SELECT")
        this.KEYCODE_BUTTON_C = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_C, "BUTTON C")
        this.KEYCODE_BUTTON_Z = newAndroidGameKey(KeyEvent.KEYCODE_BUTTON_Z, "BUTTON Z")

proc newAndroidAPI9KeyFactory*(): AndroidAPI9KeyFactory =
    result = jnewNamed(AndroidAPI9KeyFactory(), "org.allbinary.game.input.AndroidAPI9KeyFactory")
    initAndroidAPI9KeyFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckAndroidAPI9KeyFactory() {.used.} =
        discard AndroidAPI9KeyFactory.getInstance()
        discard AndroidAPI9KeyFactory.instance


when defined(jClinits):
    proc jclinitAndroidAPI9KeyFactory*() =
        discard AndroidAPI9KeyFactory.instance


when declared(newAndroidAPI9KeyFactoryHook0):
    newAndroidAPI9KeyFactoryHook0 = proc (): AndroidKeyFactory = newAndroidAPI9KeyFactory()

