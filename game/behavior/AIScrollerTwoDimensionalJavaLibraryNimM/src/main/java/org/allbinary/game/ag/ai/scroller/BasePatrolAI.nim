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
# package org.allbinary.game.ag.ai.scroller

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/game/ai/BasicAI as BasicAIModule
export BasicAIModule
import org/allbinary/game/input/GameInput as GameInputModule
export GameInputModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule

type
    BasePatrolAI* = ref object of BasicAI
        maxDistance*: int32
        currentDistance*: int32
        xTotalDistance*: int32
        lastKeyDirection*: int32
        keyDirection*: int32

proc newBasePatrolAI*(hashtable: ABHashtable, ownerLayerInterface: AllBinaryLayer, gameInput: GameInput): BasePatrolAI
proc initBasePatrolAI*(this: BasePatrolAI, hashtable: ABHashtable, ownerLayerInterface: AllBinaryLayer, gameInput: GameInput)
method update*(this: BasePatrolAI) {.base.}
method updateTotalDistance*(this: BasePatrolAI) {.base.}
method changeDirectionIfReachedPacingAreaMax*(this: BasePatrolAI) {.base.}
method nextDirection*(this: BasePatrolAI) {.base.}
method disable*(this: BasePatrolAI) {.base.}

import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import org/allbinary/game/physics/velocity/BasicVelocityProperties as BasicVelocityPropertiesModule
export BasicVelocityPropertiesModule
import org/allbinary/game/physics/velocity/VelocityInterfaceCompositeInterface as VelocityInterfaceCompositeInterfaceModule
export VelocityInterfaceCompositeInterfaceModule
import org/allbinary/logic/math/MathUtil as MathUtilModule
export MathUtilModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule

var BasePatrolAI_MAX_DISTANCEValue: int32
var BasePatrolAI_MAX_DISTANCESet = false
var BasePatrolAI_MAX_DISTANCEFailed = false
proc MAX_DISTANCE*(t: typedesc[BasePatrolAI]): int32 =
    if not BasePatrolAI_MAX_DISTANCESet:
        BasePatrolAI_MAX_DISTANCESet = true
        try:
            BasePatrolAI_MAX_DISTANCEValue = SmallIntegerSingletonFactory.getInstance().getAt(2)
        except JException:
            BasePatrolAI_MAX_DISTANCEFailed = true
            raise
    elif BasePatrolAI_MAX_DISTANCEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasePatrolAI")
    BasePatrolAI_MAX_DISTANCEValue

var BasePatrolAI_DIRECTION_ARRAYValue: int32
var BasePatrolAI_DIRECTION_ARRAYSet = false
var BasePatrolAI_DIRECTION_ARRAYFailed = false
proc DIRECTION_ARRAY*(t: typedesc[BasePatrolAI]): int32 =
    if not BasePatrolAI_DIRECTION_ARRAYSet:
        BasePatrolAI_DIRECTION_ARRAYSet = true
        try:
            BasePatrolAI_DIRECTION_ARRAYValue = SmallIntegerSingletonFactory.getInstance().getAt(3)
        except JException:
            BasePatrolAI_DIRECTION_ARRAYFailed = true
            raise
    elif BasePatrolAI_DIRECTION_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasePatrolAI")
    BasePatrolAI_DIRECTION_ARRAYValue

var BasePatrolAI_FIRING_DISTANCEValue: int32
var BasePatrolAI_FIRING_DISTANCESet = false
var BasePatrolAI_FIRING_DISTANCEFailed = false
proc FIRING_DISTANCE*(t: typedesc[BasePatrolAI]): int32 =
    if not BasePatrolAI_FIRING_DISTANCESet:
        BasePatrolAI_FIRING_DISTANCESet = true
        try:
            BasePatrolAI_FIRING_DISTANCEValue = SmallIntegerSingletonFactory.getInstance().getAt(4)
        except JException:
            BasePatrolAI_FIRING_DISTANCEFailed = true
            raise
    elif BasePatrolAI_FIRING_DISTANCEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasePatrolAI")
    BasePatrolAI_FIRING_DISTANCEValue

var BasePatrolAI_SPEEDValue: int32
var BasePatrolAI_SPEEDSet = false
var BasePatrolAI_SPEEDFailed = false
proc SPEED*(t: typedesc[BasePatrolAI]): int32 =
    if not BasePatrolAI_SPEEDSet:
        BasePatrolAI_SPEEDSet = true
        try:
            BasePatrolAI_SPEEDValue = SmallIntegerSingletonFactory.getInstance().getAt(5)
        except JException:
            BasePatrolAI_SPEEDFailed = true
            raise
    elif BasePatrolAI_SPEEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasePatrolAI")
    BasePatrolAI_SPEEDValue
proc `SPEED=`*(t: typedesc[BasePatrolAI], value: int32) =
    BasePatrolAI_SPEEDSet = true
    BasePatrolAI_SPEEDValue = value


# Java field initializers run after the base initializer
proc initFieldsBasePatrolAI(this: BasePatrolAI) =
    
    
    this.xTotalDistance = 0
    this.lastKeyDirection = Canvas.RIGHT
    this.keyDirection = Canvas.RIGHT
    discard

proc initBasePatrolAI*(this: BasePatrolAI, hashtable: ABHashtable, ownerLayerInterface: AllBinaryLayer, gameInput: GameInput) =
        initBasicAI(this, ownerLayerInterface, gameInput)
        this.initFieldsBasePatrolAI()
        this.maxDistance = jUnboxInteger(hashtable.get(BasePatrolAI.MAX_DISTANCE))
        this.currentDistance = this.maxDistance.intValue()

proc newBasePatrolAI*(hashtable: ABHashtable, ownerLayerInterface: AllBinaryLayer, gameInput: GameInput): BasePatrolAI =
    result = jnewNamed(BasePatrolAI(), "org.allbinary.game.ag.ai.scroller.BasePatrolAI")
    initBasePatrolAI(result, hashtable, ownerLayerInterface, gameInput)

method update*(this: BasePatrolAI) {.base.} =
        this.updateTotalDistance()
        this.changeDirectionIfReachedPacingAreaMax()

method updateTotalDistance*(this: BasePatrolAI) {.base.} =
        let velocityInterfaceCompositeInterface: VelocityInterfaceCompositeInterface = VelocityInterfaceCompositeInterface(JObject(this.getOwnerLayerInterface()))
        let velocityProperties: BasicVelocityProperties = velocityInterfaceCompositeInterface.getVelocityProperties()
        this.xTotalDistance = this.xTotalDistance +% velocityProperties.getVelocityXBasicDecimalP().getScaled()

method changeDirectionIfReachedPacingAreaMax*(this: BasePatrolAI) {.base.} =
        let mathUtil: MathUtil = MathUtil.getInstance()
        let totalDistance: int32 = mathUtil.abs(this.xTotalDistance)
        if totalDistance > this.currentDistance:
            this.nextDirection()

method nextDirection*(this: BasePatrolAI) {.base.} =
        if this.lastKeyDirection == Canvas.LEFT:
            this.keyDirection = Canvas.RIGHT
            this.lastKeyDirection = this.keyDirection
            this.xTotalDistance = 0
            discard
        elif this.lastKeyDirection == Canvas.RIGHT:
            this.keyDirection = Canvas.LEFT
            this.lastKeyDirection = this.keyDirection
            this.xTotalDistance = 0

method disable*(this: BasePatrolAI) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckBasePatrolAI() {.used.} =
        discard BasePatrolAI.MAX_DISTANCE
        discard BasePatrolAI.DIRECTION_ARRAY
        discard BasePatrolAI.FIRING_DISTANCE
        discard BasePatrolAI.SPEED


when defined(jClinits):
    proc jclinitBasePatrolAI*() =
        discard BasePatrolAI.MAX_DISTANCE
        discard BasePatrolAI.DIRECTION_ARRAY
        discard BasePatrolAI.FIRING_DISTANCE
        discard BasePatrolAI.SPEED


when declared(newBasePatrolAIHook3):
    newBasePatrolAIHook3 = proc (hashtable: ABHashtable, ownerLayerInterface: AllBinaryLayer, gameInput: GameInput): BasicAI = newBasePatrolAI(hashtable, ownerLayerInterface, gameInput)

