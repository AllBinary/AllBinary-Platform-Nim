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
import org/allbinary/input/automation/module/game/HitPointGameObjectInterface as HitPointGameObjectInterfaceModule
export HitPointGameObjectInterfaceModule

type
    HitPointGameObject* = ref object of MeteredGameObject
        damaged*: bool
        closeDeath*: bool
        HP_LABEL*: string
        IS_DAMAGED_LABEL*: string
        IS_CLOSE_DEATH_LABEL*: string

converter jAsHitPointGameObjectInterface*(value: HitPointGameObject): HitPointGameObjectInterface = cast[HitPointGameObjectInterface](value)
converter jAsMeteredGameObjectInterface*(value: HitPointGameObject): MeteredGameObjectInterface = cast[MeteredGameObjectInterface](value)
proc newHitPointGameObject*(bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32): HitPointGameObject
proc initHitPointGameObject*(this: HitPointGameObject, bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32)
method isMoreThan*(this: HitPointGameObject, aFloat: float32): bool {.base, discardable.}
method isCloseDeath*(this: HitPointGameObject): bool {.base, discardable.}
method setCloseDeath*(this: HitPointGameObject, closeDeath: bool) {.base.}
method isDamaged*(this: HitPointGameObject): bool {.base, discardable.}
method setDamaged*(this: HitPointGameObject, damaged: bool) {.base.}
method toString*(this: HitPointGameObject): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsHitPointGameObject(this: HitPointGameObject) =
    this.damaged = false
    this.closeDeath = false
    this.HP_LABEL = "HP: "
    this.IS_DAMAGED_LABEL = "isDamaged: "
    this.IS_CLOSE_DEATH_LABEL = "isCloseDeath: "
    discard

proc initHitPointGameObject*(this: HitPointGameObject, bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32) =
        initMeteredGameObject(this, bufferedImage, minX, maxX, y)
        this.initFieldsHitPointGameObject()
        if float32(this.getRatios()[bufferedImage.length -% 1].doubleValue()) < 1.0'f32:
            this.setDamaged(true)
            discard
        else:
            this.setDamaged(false)
        if float32(this.getRatios()[bufferedImage.length -% 1].doubleValue()) > 0.25'f32:
            this.closeDeath = false
            discard
        else:
            this.closeDeath = true

proc newHitPointGameObject*(bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32): HitPointGameObject =
    result = jnewNamed(HitPointGameObject(), "org.allbinary.input.automation.module.game.HitPointGameObject")
    initHitPointGameObject(result, bufferedImage, minX, maxX, y)

method isMoreThan*(this: HitPointGameObject, aFloat: float32): bool {.base, discardable.} =
        if float32(this.getRatios()[this.getRatios().length -% 1].doubleValue()) > aFloat:
            return true
        else:
            return false

method isCloseDeath*(this: HitPointGameObject): bool {.base, discardable.} =
        return this.closeDeath

method setCloseDeath*(this: HitPointGameObject, closeDeath: bool) {.base.} =
        this.closeDeath = closeDeath

method isDamaged*(this: HitPointGameObject): bool {.base, discardable.} =
        return this.damaged

method setDamaged*(this: HitPointGameObject, damaged: bool) {.base.} =
        this.damaged = damaged

method toString*(this: HitPointGameObject): string {.discardable.} =
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.HP_LABEL)
        stringBuffer.append(procCall(MeteredGameObject(this).toString()))
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(this.IS_DAMAGED_LABEL)
        stringBuffer.appendboolean(this.isDamaged())
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(this.IS_CLOSE_DEATH_LABEL)
        stringBuffer.appendboolean(this.isCloseDeath())
        return stringBuffer.toString()

when declared(newHitPointGameObjectHook4):
    newHitPointGameObjectHook4 = proc (bufferedImage: JArray[BufferedImage], minX: int32, maxX: int32, y: int32): MeteredGameObject = newHitPointGameObject(bufferedImage, minX, maxX, y)

