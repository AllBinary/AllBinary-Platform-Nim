#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/behavior/GameLayerBehavior as GameLayerBehaviorModule
export GameLayerBehaviorModule
import org/allbinary/game/physics/acceleration/BasicAccelerationProperties as BasicAccelerationPropertiesModule
export BasicAccelerationPropertiesModule
import org/allbinary/game/physics/velocity/VelocityProperties as VelocityPropertiesModule
export VelocityPropertiesModule
import org/allbinary/game/behavior/topview/InitialJumpBehavior as InitialJumpBehaviorModule
export InitialJumpBehaviorModule

type
    TopViewGameLayerBehavior* = ref object of GameLayerBehavior
        maxGravityActionIndex*: int32
        isJumpAction*: bool
        isJumpOver*: bool
        isFallingWithoutJumpAttempt*: bool
        gravityActionIndex*: int32

proc newTopViewGameLayerBehavior*(maxGravityActionIndex: int32): TopViewGameLayerBehavior
proc initTopViewGameLayerBehavior*(this: TopViewGameLayerBehavior, maxGravityActionIndex: int32)
method gravity*(this: TopViewGameLayerBehavior) {.base.}
method land*(this: TopViewGameLayerBehavior, velocityProperties: VelocityProperties) {.base.}
method landReset*(this: TopViewGameLayerBehavior) {.base.}
method up*(this: TopViewGameLayerBehavior, velocityProperties: VelocityProperties, acceleration: BasicAccelerationProperties, jumpBehavior: InitialJumpBehavior, accelerationMultiplier: int32) {.base.}
method inputFrames*(this: TopViewGameLayerBehavior, velocityProperties: VelocityProperties) {.base.}



# Java field initializers run after the base initializer
proc initFieldsTopViewGameLayerBehavior(this: TopViewGameLayerBehavior) =
    
    this.isJumpAction = true
    this.isJumpOver = false
    this.isFallingWithoutJumpAttempt = false
    this.gravityActionIndex = 0
    discard

proc initTopViewGameLayerBehavior*(this: TopViewGameLayerBehavior, maxGravityActionIndex: int32) =
        initGameLayerBehavior(this)
        this.initFieldsTopViewGameLayerBehavior()
        this.maxGravityActionIndex = maxGravityActionIndex

proc newTopViewGameLayerBehavior*(maxGravityActionIndex: int32): TopViewGameLayerBehavior =
    result = jnewNamed(TopViewGameLayerBehavior(), "org.allbinary.game.behavior.topview.TopViewGameLayerBehavior")
    initTopViewGameLayerBehavior(result, maxGravityActionIndex)

method gravity*(this: TopViewGameLayerBehavior) {.base.} =
        if this.gravityActionIndex == 0:
            this.gravityActionIndex = this.gravityActionIndex +% 1
            this.isFallingWithoutJumpAttempt = true

method land*(this: TopViewGameLayerBehavior, velocityProperties: VelocityProperties) {.base.} =
        velocityProperties.getVelocityYBasicDecimalP().setint(0)
        this.landReset()

method landReset*(this: TopViewGameLayerBehavior) {.base.} =
        this.gravityActionIndex = 0
        this.isFallingWithoutJumpAttempt = false
        this.isJumpAction = true
        this.isJumpOver = false

method up*(this: TopViewGameLayerBehavior, velocityProperties: VelocityProperties, acceleration: BasicAccelerationProperties, jumpBehavior: InitialJumpBehavior, accelerationMultiplier: int32) {.base.} =
        if (not this.isJumpOver):
            if this.gravityActionIndex < this.maxGravityActionIndex:
                let acceleration2: int32 = -acceleration.getForward() *% accelerationMultiplier
                velocityProperties.getVelocityYBasicDecimalP().addint(acceleration2)
                velocityProperties.limitXYToForwardAndReverseMaxVelocity()
                this.gravityActionIndex = this.gravityActionIndex +% 1
                discard
            else:
                discard
        else:
            discard
        if this.isJumpAction:
            jumpBehavior.process()
            this.isJumpAction = false

method inputFrames*(this: TopViewGameLayerBehavior, velocityProperties: VelocityProperties) {.base.} =
        if this.gravityActionIndex > 0 and velocityProperties.getVelocityYBasicDecimalP().getUnscaled() > 0'i64:
            this.isJumpOver = true

when declared(newTopViewGameLayerBehaviorHook1):
    newTopViewGameLayerBehaviorHook1 = proc (maxGravityActionIndex: int32): GameLayerBehavior = newTopViewGameLayerBehavior(maxGravityActionIndex)

