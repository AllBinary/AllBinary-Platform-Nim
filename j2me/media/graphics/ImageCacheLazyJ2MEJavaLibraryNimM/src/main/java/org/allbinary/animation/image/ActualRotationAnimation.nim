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
# package org.allbinary.animation.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/animation/AnimationBehavior as AnimationBehaviorModule
export AnimationBehaviorModule
import org/allbinary/animation/RotationAnimation as RotationAnimationModule
export RotationAnimationModule
import org/allbinary/animation/image/LazyImageRotationAnimation as LazyImageRotationAnimationModule
export LazyImageRotationAnimationModule
import org/allbinary/animation/image/LazyImageRotationAnimation as LazyImageRotationAnimationModule

type
    ActualRotationAnimation* = ref object of RotationAnimation
        jouter*: LazyImageRotationAnimation
        animationBehavior*: AnimationBehavior
        lazyImageRotationAnimation*: LazyImageRotationAnimation
        index*: int32

proc newActualRotationAnimation*(jouter: LazyImageRotationAnimation, lazyImageRotationAnimation: LazyImageRotationAnimation, animationBehavior: AnimationBehavior): ActualRotationAnimation
proc initActualRotationAnimation*(this: ActualRotationAnimation, jouter: LazyImageRotationAnimation, lazyImageRotationAnimation: LazyImageRotationAnimation, animationBehavior: AnimationBehavior)
method setFrame*(this: ActualRotationAnimation, index: int32)
method getFrame*(this: ActualRotationAnimation): int32 {.discardable.}
method paintXY*(this: ActualRotationAnimation, graphics: Graphics, x: int32, y: int32)
method paintThreedXYZ*(this: ActualRotationAnimation, graphics: Graphics, x: int32, y: int32, z: int32)

import org/allbinary/image/ImageCacheFactory as ImageCacheFactoryModule
export ImageCacheFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/math/AngleFactory as AngleFactoryModule
export AngleFactoryModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/util/CircularIndexUtil as CircularIndexUtilModule
export CircularIndexUtilModule
import org/allbinary/animation/image/LazyImageRotationAnimation as LazyImageRotationAnimationOuterModule


# Java field initializers run after the base initializer
proc initFieldsActualRotationAnimation(this: ActualRotationAnimation) =
    
    
    this.index = 0
    discard

proc initActualRotationAnimation*(this: ActualRotationAnimation, jouter: LazyImageRotationAnimation, lazyImageRotationAnimation: LazyImageRotationAnimation, animationBehavior: AnimationBehavior) =
        this.jouter = jouter
        initRotationAnimation(this, AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior)
        this.initFieldsActualRotationAnimation()
        this.animationBehavior = animationBehavior
        this.lazyImageRotationAnimation = lazyImageRotationAnimation

proc newActualRotationAnimation*(jouter: LazyImageRotationAnimation, lazyImageRotationAnimation: LazyImageRotationAnimation, animationBehavior: AnimationBehavior): ActualRotationAnimation =
    result = jnewNamed(ActualRotationAnimation(), "org.allbinary.animation.image.ActualRotationAnimation")
    initActualRotationAnimation(result, jouter, lazyImageRotationAnimation, animationBehavior)

method setFrame*(this: ActualRotationAnimation, index: int32) =
        this.index = index

method getFrame*(this: ActualRotationAnimation): int32 {.discardable.} =
        return this.index

method paintXY*(this: ActualRotationAnimation, graphics: Graphics, x: int32, y: int32) =
        try:
            ImageCacheFactory.getInstance().insertFirst(this.jouter)
            this.lazyImageRotationAnimation.animation = this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let logUtil: LogUtil = LogUtil.getInstance()
            logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)

method paintThreedXYZ*(this: ActualRotationAnimation, graphics: Graphics, x: int32, y: int32, z: int32) =
        try:
            ImageCacheFactory.getInstance().insertFirst(this.jouter)
            this.lazyImageRotationAnimation.animation = this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let logUtil: LogUtil = LogUtil.getInstance()
            logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)

