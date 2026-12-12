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
# package org.allbinary.game.ai.path

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/direction/Direction as DirectionModule
export DirectionModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule

type
    BasicDirectionAIHelper* = ref object of JObject
        name*: string
        angleInfo*: AngleInfo

proc newBasicDirectionAIHelper*(name: string, angleInfo: AngleInfo): BasicDirectionAIHelper
proc initBasicDirectionAIHelper*(this: BasicDirectionAIHelper, name: string, angleInfo: AngleInfo)
method turnAI*(this: BasicDirectionAIHelper, frame: int32): int32 {.base, discardable.}
method getAIKeyPressed*(this: BasicDirectionAIHelper, frame: int32): int32 {.base, discardable.}
method getAIKeyPressedFromDirection*(this: BasicDirectionAIHelper, geographicMapDirectionData: Direction): int32 {.base, discardable.}
method getAngleInfoP*(this: BasicDirectionAIHelper): AngleInfo {.base, discardable.}
method getName*(this: BasicDirectionAIHelper): string {.base, discardable.}

import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import org/allbinary/direction/DirectionFactory as DirectionFactoryModule
export DirectionFactoryModule
import org/allbinary/math/AngleIncrementInfo as AngleIncrementInfoModule
export AngleIncrementInfoModule


# Java field initializers run after the base initializer
proc initFieldsBasicDirectionAIHelper(this: BasicDirectionAIHelper) =
    
    
    discard

proc initBasicDirectionAIHelper*(this: BasicDirectionAIHelper, name: string, angleInfo: AngleInfo) =
        this.initFieldsBasicDirectionAIHelper()
        this.name = name
        this.angleInfo = angleInfo

proc newBasicDirectionAIHelper*(name: string, angleInfo: AngleInfo): BasicDirectionAIHelper =
    result = jnewNamed(BasicDirectionAIHelper(), "org.allbinary.game.ai.path.BasicDirectionAIHelper")
    initBasicDirectionAIHelper(result, name, angleInfo)

method turnAI*(this: BasicDirectionAIHelper, frame: int32): int32 {.base, discardable.} =
        var keyDirection: int32 = -1
        let directionAngle: int32 = this.angleInfo.getAngleIncrementInfo().getFrameAngle(frame)
        let angle: int16 = this.angleInfo.getAngle()
        let degrees: int32 = abs(directionAngle -% int32(angle))
        if degrees < 180:
            if int32(angle) > directionAngle:
                keyDirection = Canvas.LEFT
                discard
            elif int32(angle) < directionAngle:
                keyDirection = Canvas.RIGHT
        else:
            if int32(angle) > directionAngle:
                keyDirection = Canvas.RIGHT
                discard
            elif int32(angle) < directionAngle:
                keyDirection = Canvas.LEFT
        return keyDirection

method getAIKeyPressed*(this: BasicDirectionAIHelper, frame: int32): int32 {.base, discardable.} =
        let angle: int16 = jToInt16(this.angleInfo.getAngleIncrementInfo().getFrameAngle(frame.intValue()))
        if this.angleInfo.getAngle() != angle:
            return this.turnAI(frame.intValue())
        else:
            return Canvas.UP

method getAIKeyPressedFromDirection*(this: BasicDirectionAIHelper, geographicMapDirectionData: Direction): int32 {.base, discardable.} =
        var keyDirection: int32 = -1
        let angleIncrementInfo: AngleIncrementInfo = this.angleInfo.getAngleIncrementInfo()
        let directionFactory: DirectionFactory = DirectionFactory.getInstance()
        if (jSame(geographicMapDirectionData, directionFactory.DOWN)):
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.DOWN_FRAME)
            discard
        elif (jSame(geographicMapDirectionData, directionFactory.UP)):
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.UP_FRAME)
            discard
        elif (jSame(geographicMapDirectionData, directionFactory.LEFT)):
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.LEFT_FRAME)
            discard
        elif (jSame(geographicMapDirectionData, directionFactory.RIGHT)):
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.RIGHT_FRAME)
        return keyDirection

method getAngleInfoP*(this: BasicDirectionAIHelper): AngleInfo {.base, discardable.} =
        return this.angleInfo

method getName*(this: BasicDirectionAIHelper): string {.base, discardable.} =
        return this.name

