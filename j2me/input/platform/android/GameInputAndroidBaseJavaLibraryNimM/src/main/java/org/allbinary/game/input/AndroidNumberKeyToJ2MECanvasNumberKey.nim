# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AndroidNumberKeyToJ2MECanvasNumberKey* = ref object of JObject

proc newAndroidNumberKeyToJ2MECanvasNumberKey*(): AndroidNumberKeyToJ2MECanvasNumberKey
proc initAndroidNumberKeyToJ2MECanvasNumberKey*(this: AndroidNumberKeyToJ2MECanvasNumberKey)
proc init*(t: typedesc[AndroidNumberKeyToJ2MECanvasNumberKey])
proc getKey*(t: typedesc[AndroidNumberKeyToJ2MECanvasNumberKey], key: int32): int32 {.discardable.}

import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import android/view/KeyEvent as KeyEventModule
export KeyEventModule

var AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMapValue: JArray[int32]
var AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMapSet = false
var AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMapFailed = false
proc androidtoJavaMicroEditionKeyMap*(t: typedesc[AndroidNumberKeyToJ2MECanvasNumberKey]): JArray[int32] =
    if not AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMapSet:
        AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMapSet = true
        try:
            AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMapValue = newJArray[int32](17, default(int32))
        except JException:
            AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMapFailed = true
            raise
    elif AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMapFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AndroidNumberKeyToJ2MECanvasNumberKey")
    AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMapValue


proc init*(t: typedesc[AndroidNumberKeyToJ2MECanvasNumberKey]) =
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_0] = Canvas.KEY_NUM0
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_1] = Canvas.KEY_NUM1
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_2] = Canvas.KEY_NUM2
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_3] = Canvas.KEY_NUM3
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_4] = Canvas.KEY_NUM4
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_5] = Canvas.KEY_NUM5
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_6] = Canvas.KEY_NUM6
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_7] = Canvas.KEY_NUM7
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_8] = Canvas.KEY_NUM8
        AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.KEYCODE_9] = Canvas.KEY_NUM9

proc initAndroidNumberKeyToJ2MECanvasNumberKey*(this: AndroidNumberKeyToJ2MECanvasNumberKey) =
        discard
        discard

proc newAndroidNumberKeyToJ2MECanvasNumberKey*(): AndroidNumberKeyToJ2MECanvasNumberKey =
    result = jnewNamed(AndroidNumberKeyToJ2MECanvasNumberKey(), "org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey")
    initAndroidNumberKeyToJ2MECanvasNumberKey(result)

proc getKey*(t: typedesc[AndroidNumberKeyToJ2MECanvasNumberKey], key: int32): int32 {.discardable.} =
        if key < AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap.length:
            var value: int32 = AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[key]
            if value != 0:
                return value
        return key

when defined(jStaticCheck):
    proc jStaticCheckAndroidNumberKeyToJ2MECanvasNumberKey() {.used.} =
        AndroidNumberKeyToJ2MECanvasNumberKey.init()
        discard AndroidNumberKeyToJ2MECanvasNumberKey.getKey(default(int32))
        discard AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap


when defined(jClinits):
    proc jclinitAndroidNumberKeyToJ2MECanvasNumberKey*() =
        discard AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap


