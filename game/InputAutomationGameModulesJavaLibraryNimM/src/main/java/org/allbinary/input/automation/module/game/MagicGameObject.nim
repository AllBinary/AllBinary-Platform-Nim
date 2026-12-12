#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/input/automation/module/game/MeteredGameObject as MeteredGameObjectModule
export MeteredGameObjectModule
import org/allbinary/input/automation/module/game/MagicGameObjectInterface as MagicGameObjectInterfaceModule
export MagicGameObjectInterfaceModule

type
    MagicGameObject* = ref object of MeteredGameObject
        MP_LABEL*: string

converter jAsMagicGameObjectInterface*(value: MagicGameObject): MagicGameObjectInterface = cast[MagicGameObjectInterface](value)
converter jAsMeteredGameObjectInterface*(value: MagicGameObject): MeteredGameObjectInterface = cast[MeteredGameObjectInterface](value)
proc newMagicGameObject*(bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32): MagicGameObject
proc initMagicGameObject*(this: MagicGameObject, bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32)
method toString*(this: MagicGameObject): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsMagicGameObject(this: MagicGameObject) =
    this.MP_LABEL = "MP:"
    discard

proc initMagicGameObject*(this: MagicGameObject, bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32) =
        initMeteredGameObject(this, bufferedImage, minX, maxX, y)
        this.initFieldsMagicGameObject()

proc newMagicGameObject*(bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32): MagicGameObject =
    result = jnewNamed(MagicGameObject(), "org.allbinary.input.automation.module.game.MagicGameObject")
    initMagicGameObject(result, bufferedImage, minX, maxX, y)

method toString*(this: MagicGameObject): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        stringBuffer.append(this.MP_LABEL)
        stringBuffer.append(procCall(MeteredGameObject(this).toString()))
        return stringBuffer.toString()

when declared(newMagicGameObjectHook4):
    newMagicGameObjectHook4 = proc (bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32): MeteredGameObject = newMagicGameObject(bufferedImage, minX, maxX, y)

