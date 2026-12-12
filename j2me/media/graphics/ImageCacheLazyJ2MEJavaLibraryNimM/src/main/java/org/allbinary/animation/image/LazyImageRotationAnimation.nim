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
import javax/microedition/khronos/opengles/GL as GLModule
export GLModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/animation/AnimationBehavior as AnimationBehaviorModule
export AnimationBehaviorModule
import org/allbinary/animation/IndexedAnimation as IndexedAnimationModule
export IndexedAnimationModule
import org/allbinary/animation/RotationAnimation as RotationAnimationModule
export RotationAnimationModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/ScaleProperties as ScalePropertiesModule
export ScalePropertiesModule
import org/allbinary/animation/image/ActualRotationAnimation as ActualRotationAnimationModule
export ActualRotationAnimationModule
import org/allbinary/animation/image/BaseImageAnimationFactory as BaseImageAnimationFactoryModule
export BaseImageAnimationFactoryModule

type
    LazyImageRotationAnimation* = ref object of RotationAnimation
        logUtilOfLazyImageRotationAnimation*: LogUtil
        layoutIndex*: int32
        instanceId*: int32
        animationInterfaceFactoryInterface*: BaseImageAnimationFactory
        NULL_INDEX_ANIMATION*: IndexedAnimation
        animation*: IndexedAnimation
        scaleProperties*: ScaleProperties

proc newLazyImageRotationAnimation*(layoutIndex: int32, instanceId: int32, scaleProperties: ScaleProperties, animationInterfaceFactoryInterface: BaseImageAnimationFactory, animationBehavior: AnimationBehavior): LazyImageRotationAnimation
proc initLazyImageRotationAnimation*(this: LazyImageRotationAnimation, layoutIndex: int32, instanceId: int32, scaleProperties: ScaleProperties, animationInterfaceFactoryInterface: BaseImageAnimationFactory, animationBehavior: AnimationBehavior)
method setRealAnimation*(this: LazyImageRotationAnimation) {.base.}
method setScale*(this: LazyImageRotationAnimation, scaleX: float32, scaleY: float32)
method getAnimationBehavior*(this: LazyImageRotationAnimation): AnimationBehavior {.discardable.}
method set*(this: LazyImageRotationAnimation, gl: GL)
method setAlpha*(this: LazyImageRotationAnimation, alpha: int32)
method setDx*(this: LazyImageRotationAnimation, dx: int32)
method setDy*(this: LazyImageRotationAnimation, dy: int32)
method setMaxScale*(this: LazyImageRotationAnimation, maxScaleX: float32, maxScaleY: float32)
method nextRotation*(this: LazyImageRotationAnimation)
method previousRotation*(this: LazyImageRotationAnimation)
method nextRotationX*(this: LazyImageRotationAnimation)
method previousRotationX*(this: LazyImageRotationAnimation)
method nextRotationZ*(this: LazyImageRotationAnimation)
method previousRotationZ*(this: LazyImageRotationAnimation)
method changeBasicColor*(this: LazyImageRotationAnimation, basicColor: BasicColor)
method getBasicColorP*(this: LazyImageRotationAnimation): BasicColor {.discardable.}
method getChangeBasicColor*(this: LazyImageRotationAnimation): BasicColor {.discardable.}
method getChangeColor*(this: LazyImageRotationAnimation): int32 {.discardable.}
method getColor*(this: LazyImageRotationAnimation): int32 {.discardable.}
method getDx*(this: LazyImageRotationAnimation): int32 {.discardable.}
method getDy*(this: LazyImageRotationAnimation): int32 {.discardable.}
method isThreed*(this: LazyImageRotationAnimation): bool {.discardable.}
method nextFrame*(this: LazyImageRotationAnimation)
method reset*(this: LazyImageRotationAnimation)
method setFrame*(this: LazyImageRotationAnimation, index: int32)
method getFrame*(this: LazyImageRotationAnimation): int32 {.discardable.}
method getAnimationSize*(this: LazyImageRotationAnimation): int32 {.discardable.}
method getSize*(this: LazyImageRotationAnimation): int32 {.discardable.}
method previousFrame*(this: LazyImageRotationAnimation)
method isLastFrame*(this: LazyImageRotationAnimation): bool {.discardable.}
method setSequence*(this: LazyImageRotationAnimation, sequence: JArray[int32])
method getSequence*(this: LazyImageRotationAnimation): JArray[int32] {.discardable.}
method getWidth*(this: LazyImageRotationAnimation): int32 {.discardable.}
method paintXY*(this: LazyImageRotationAnimation, graphics: Graphics, x: int32, y: int32)
method paintThreedXYZ*(this: LazyImageRotationAnimation, graphics: Graphics, x: int32, y: int32, z: int32)
method toString*(this: LazyImageRotationAnimation): string {.discardable.}

var LazyImageRotationAnimation_SET_REAL_ANIMATIONValue: string
var LazyImageRotationAnimation_SET_REAL_ANIMATIONSet = false
var LazyImageRotationAnimation_SET_REAL_ANIMATIONFailed = false
proc SET_REAL_ANIMATION*(t: typedesc[LazyImageRotationAnimation]): string =
    if not LazyImageRotationAnimation_SET_REAL_ANIMATIONSet:
        LazyImageRotationAnimation_SET_REAL_ANIMATIONSet = true
        try:
            LazyImageRotationAnimation_SET_REAL_ANIMATIONValue = "setRealAnimation"
        except JException:
            LazyImageRotationAnimation_SET_REAL_ANIMATIONFailed = true
            raise
    elif LazyImageRotationAnimation_SET_REAL_ANIMATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LazyImageRotationAnimation")
    LazyImageRotationAnimation_SET_REAL_ANIMATIONValue

import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/animation/NullRotationAnimationFactory as NullRotationAnimationFactoryModule
export NullRotationAnimationFactoryModule
import org/allbinary/image/ImageCache as ImageCacheModule
export ImageCacheModule
import org/allbinary/image/ImageCacheFactory as ImageCacheFactoryModule
export ImageCacheFactoryModule
import org/allbinary/math/AngleFactory as AngleFactoryModule
export AngleFactoryModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/util/CircularIndexUtil as CircularIndexUtilModule
export CircularIndexUtilModule


# Java field initializers run after the base initializer
proc initFieldsLazyImageRotationAnimation(this: LazyImageRotationAnimation) =
    this.logUtilOfLazyImageRotationAnimation = LogUtil.getInstance()
    
    
    
    
    
    this.scaleProperties = ScaleProperties.instance
    discard

proc initLazyImageRotationAnimation*(this: LazyImageRotationAnimation, layoutIndex: int32, instanceId: int32, scaleProperties: ScaleProperties, animationInterfaceFactoryInterface: BaseImageAnimationFactory, animationBehavior: AnimationBehavior) =
        initRotationAnimation(this, AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior)
        this.initFieldsLazyImageRotationAnimation()
        this.layoutIndex = layoutIndex
        this.instanceId = instanceId
        this.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface
        let imageCache: ImageCache = ImageCacheFactory.getInstance()
        imageCache.add(this)
        this.scaleProperties = scaleProperties
        this.NULL_INDEX_ANIMATION = IndexedAnimation(JObject(NullRotationAnimationFactory.getFactoryInstance().getInstance(0)))
        this.animation = newActualRotationAnimation(this, this, animationBehavior)

proc newLazyImageRotationAnimation*(layoutIndex: int32, instanceId: int32, scaleProperties: ScaleProperties, animationInterfaceFactoryInterface: BaseImageAnimationFactory, animationBehavior: AnimationBehavior): LazyImageRotationAnimation =
    result = jnewNamed(LazyImageRotationAnimation(), "org.allbinary.animation.image.LazyImageRotationAnimation")
    initLazyImageRotationAnimation(result, layoutIndex, instanceId, scaleProperties, animationInterfaceFactoryInterface, animationBehavior)

method setRealAnimation*(this: LazyImageRotationAnimation) {.base.} =
        try:
            let animation: IndexedAnimation = this.animation
            this.animationInterfaceFactoryInterface.setInitialScale(this.scaleProperties)
            this.animation = IndexedAnimation(JObject(this.animationInterfaceFactoryInterface.getInstance(this.instanceId)))
            this.animation.setState(animation)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfLazyImageRotationAnimation.put(this.commonStrings.EXCEPTION, this, LazyImageRotationAnimation.SET_REAL_ANIMATION, e)

method setScale*(this: LazyImageRotationAnimation, scaleX: float32, scaleY: float32) =
        this.animation.setScale(scaleX, scaleY)

method getAnimationBehavior*(this: LazyImageRotationAnimation): AnimationBehavior {.discardable.} =
        return this.animation.getAnimationBehavior()

method set*(this: LazyImageRotationAnimation, gl: GL) =
        this.animation.set(gl)

method setAlpha*(this: LazyImageRotationAnimation, alpha: int32) =
        this.animation.setAlpha(alpha)

method setDx*(this: LazyImageRotationAnimation, dx: int32) =
        this.animation.setDx(dx)

method setDy*(this: LazyImageRotationAnimation, dy: int32) =
        this.animation.setDy(dy)

method setMaxScale*(this: LazyImageRotationAnimation, maxScaleX: float32, maxScaleY: float32) =
        this.animation.setMaxScale(maxScaleX, maxScaleY)

method nextRotation*(this: LazyImageRotationAnimation) =
        let rotationAnimation: RotationAnimation = (RotationAnimation(JObject(this.animation)))
        rotationAnimation.nextRotation()

method previousRotation*(this: LazyImageRotationAnimation) =
        let rotationAnimation: RotationAnimation = (RotationAnimation(JObject(this.animation)))
        rotationAnimation.previousRotation()

method nextRotationX*(this: LazyImageRotationAnimation) =
        let rotationAnimation: RotationAnimation = (RotationAnimation(JObject(this.animation)))
        rotationAnimation.nextRotationX()

method previousRotationX*(this: LazyImageRotationAnimation) =
        let rotationAnimation: RotationAnimation = (RotationAnimation(JObject(this.animation)))
        rotationAnimation.previousRotationX()

method nextRotationZ*(this: LazyImageRotationAnimation) =
        let rotationAnimation: RotationAnimation = (RotationAnimation(JObject(this.animation)))
        rotationAnimation.nextRotationZ()

method previousRotationZ*(this: LazyImageRotationAnimation) =
        let rotationAnimation: RotationAnimation = (RotationAnimation(JObject(this.animation)))
        rotationAnimation.previousRotationZ()

method changeBasicColor*(this: LazyImageRotationAnimation, basicColor: BasicColor) =
        this.animation.changeBasicColor(basicColor)

method getBasicColorP*(this: LazyImageRotationAnimation): BasicColor {.discardable.} =
        return this.animation.getBasicColorP()

method getChangeBasicColor*(this: LazyImageRotationAnimation): BasicColor {.discardable.} =
        return this.animation.getChangeBasicColor()

method getChangeColor*(this: LazyImageRotationAnimation): int32 {.discardable.} =
        return this.animation.getChangeColor()

method getColor*(this: LazyImageRotationAnimation): int32 {.discardable.} =
        return this.animation.getColor()

method getDx*(this: LazyImageRotationAnimation): int32 {.discardable.} =
        return this.animation.getDx()

method getDy*(this: LazyImageRotationAnimation): int32 {.discardable.} =
        return this.animation.getDy()

method isThreed*(this: LazyImageRotationAnimation): bool {.discardable.} =
        return this.animation.isThreed()

method nextFrame*(this: LazyImageRotationAnimation) =
        this.animation.nextFrame()

method reset*(this: LazyImageRotationAnimation) =
        this.animation.reset()

method setFrame*(this: LazyImageRotationAnimation, index: int32) =
        this.animation.setFrame(index)

method getFrame*(this: LazyImageRotationAnimation): int32 {.discardable.} =
        return this.animation.getFrame()

method getAnimationSize*(this: LazyImageRotationAnimation): int32 {.discardable.} =
        return this.animation.getAnimationSize()

method getSize*(this: LazyImageRotationAnimation): int32 {.discardable.} =
        return this.animation.getSize()

method previousFrame*(this: LazyImageRotationAnimation) =
        this.animation.previousFrame()

method isLastFrame*(this: LazyImageRotationAnimation): bool {.discardable.} =
        return this.animation.isLastFrame()

method setSequence*(this: LazyImageRotationAnimation, sequence: JArray[int32]) =
        this.animation.setSequence(sequence)

method getSequence*(this: LazyImageRotationAnimation): JArray[int32] {.discardable.} =
        return this.animation.getSequence()

method getWidth*(this: LazyImageRotationAnimation): int32 {.discardable.} =
        return this.animation.getWidth()

method paintXY*(this: LazyImageRotationAnimation, graphics: Graphics, x: int32, y: int32) =
        try:
            this.animation.paintXY(graphics, x, y)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfLazyImageRotationAnimation.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)

method paintThreedXYZ*(this: LazyImageRotationAnimation, graphics: Graphics, x: int32, y: int32, z: int32) =
        try:
            this.animation.paintThreedXYZ(graphics, x, y, z)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfLazyImageRotationAnimation.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)

method toString*(this: LazyImageRotationAnimation): string {.discardable.} =
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = this.animationInterfaceFactoryInterface.getImage()
        return newStringMaker().append(procCall(RotationAnimation(this).toString())).append(commonSeps.SPACE).append(image.getName()).append(commonSeps.SPACE).appendint(int32(image.getWidth())).append(commonSeps.SPACE).appendint(image.getHeight()).toString()

when declared(newLazyImageRotationAnimationHook5):
    newLazyImageRotationAnimationHook5 = proc (layoutIndex: int32, instanceId: int32, scaleProperties: ScaleProperties, animationInterfaceFactoryInterface: BaseImageAnimationFactory, animationBehavior: AnimationBehavior): RotationAnimation = newLazyImageRotationAnimation(layoutIndex, instanceId, scaleProperties, animationInterfaceFactoryInterface, animationBehavior)

