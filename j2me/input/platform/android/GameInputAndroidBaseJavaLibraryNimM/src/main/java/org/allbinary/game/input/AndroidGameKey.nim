# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/Input as InputModule
export InputModule

type
    AndroidGameKey* = ref object of Input

proc newAndroidGameKey*(keyCode: int32, name: string): AndroidGameKey
proc initAndroidGameKey*(this: AndroidGameKey, keyCode: int32, name: string)
method toString*(this: AndroidGameKey): string {.discardable.}
proc getString*(t: typedesc[AndroidGameKey], keyCode: int32): string {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/game/input/InputFactory as InputFactoryModule
export InputFactoryModule


proc initAndroidGameKey*(this: AndroidGameKey, keyCode: int32, name: string) =
        initInput(this, keyCode, name)
        let inputFactory: InputFactory = InputFactory.getInstance()
        inputFactory.inputIntegerArray[this.getId()] = this

proc newAndroidGameKey*(keyCode: int32, name: string): AndroidGameKey =
    result = jnewNamed(AndroidGameKey(), "org.allbinary.game.input.AndroidGameKey")
    initAndroidGameKey(result, keyCode, name)

method toString*(this: AndroidGameKey): string {.discardable.} =
        return jstr("AndroidGameKey: ") & jstr(procCall(Input(this).toString()))

proc getString*(t: typedesc[AndroidGameKey], keyCode: int32): string {.discardable.} =
        var input: Input = InputFactory.getInstance().getInstanceById(keyCode)
        if (not jIsNil(input)):
            return input.getName()
        else:
            return StringUtil.getInstance().EMPTY_STRING

when defined(jStaticCheck):
    proc jStaticCheckAndroidGameKey() {.used.} =
        discard AndroidGameKey.getString(default(int32))


when declared(newAndroidGameKeyHook2):
    newAndroidGameKeyHook2 = proc (keyCode: int32, name: string): Input = newAndroidGameKey(keyCode, name)

