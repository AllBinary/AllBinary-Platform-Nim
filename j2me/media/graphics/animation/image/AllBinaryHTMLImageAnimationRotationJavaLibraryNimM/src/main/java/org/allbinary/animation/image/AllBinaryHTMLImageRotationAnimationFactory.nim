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
# package org.allbinary.animation.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/animation/AnimationBehaviorFactory as AnimationBehaviorFactoryModule
export AnimationBehaviorFactoryModule
import org/allbinary/animation/image/BaseImageAnimationFactory as BaseImageAnimationFactoryModule
export BaseImageAnimationFactoryModule

type
    AllBinaryHTMLImageRotationAnimationFactory* = ref object of BaseImageAnimationFactory
        angleIncrement*: int16

proc newAllBinaryHTMLImageRotationAnimationFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryHTMLImageRotationAnimationFactory
proc initAllBinaryHTMLImageRotationAnimationFactory*(this: AllBinaryHTMLImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory)
proc createFactoryADXY*(t: typedesc[AllBinaryHTMLImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, dx: int32, dy: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryHTMLImageRotationAnimationFactory {.discardable.}
method init*(this: AllBinaryHTMLImageRotationAnimationFactory, dx: int32, dy: int32) {.base.}
method getInstance*(this: AllBinaryHTMLImageRotationAnimationFactory, instanceId: int32): Animation {.discardable.}
method getAngleIncrement*(this: AllBinaryHTMLImageRotationAnimationFactory): int16 {.base, discardable.}

import org/allbinary/logic/math/PrimitiveIntUtil as PrimitiveIntUtilModule
export PrimitiveIntUtilModule
import org/allbinary/media/image/ImageCopyUtil as ImageCopyUtilModule
export ImageCopyUtilModule
import org/allbinary/math/AngleFactory as AngleFactoryModule
export AngleFactoryModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/animation/image/AllBinaryHTMLImageRotationAnimation as AllBinaryHTMLImageRotationAnimationModule
export AllBinaryHTMLImageRotationAnimationModule
import org/allbinary/animation/image/AllBinaryAdjustedHTMLImageRotationAnimation as AllBinaryAdjustedHTMLImageRotationAnimationModule
export AllBinaryAdjustedHTMLImageRotationAnimationModule


# Java field initializers run after the base initializer
proc initFieldsAllBinaryHTMLImageRotationAnimationFactory(this: AllBinaryHTMLImageRotationAnimationFactory) =
    
    discard

proc createFactoryADXY*(t: typedesc[AllBinaryHTMLImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, dx: int32, dy: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryHTMLImageRotationAnimationFactory {.discardable.} =
        let htmlImageRotationAnimationFactory: AllBinaryHTMLImageRotationAnimationFactory = newAllBinaryHTMLImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory)
        htmlImageRotationAnimationFactory.init(dx, dy)
        return htmlImageRotationAnimationFactory

proc initAllBinaryHTMLImageRotationAnimationFactory*(this: AllBinaryHTMLImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory) =
        initBaseImageAnimationFactory(this, image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
        this.initFieldsAllBinaryHTMLImageRotationAnimationFactory()
        this.angleIncrement = angleIncrement

proc newAllBinaryHTMLImageRotationAnimationFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryHTMLImageRotationAnimationFactory =
    result = jnewNamed(AllBinaryHTMLImageRotationAnimationFactory(), "org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimationFactory")
    initAllBinaryHTMLImageRotationAnimationFactory(result, image, width, height, angleIncrement, animationBehaviorFactory)

method init*(this: AllBinaryHTMLImageRotationAnimationFactory, dx: int32, dy: int32) {.base.} =
        this.animationFactoryInitializationVisitor.dx = dx
        this.animationFactoryInitializationVisitor.dy = dy
        this.animationFactoryInitializationVisitor.originalDx = dx
        this.animationFactoryInitializationVisitor.originalDy = dy

method getInstance*(this: AllBinaryHTMLImageRotationAnimationFactory, instanceId: int32): Animation {.discardable.} =
        let scaledImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.animationFactoryImageScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        let copyOfScaledImage: JQ_javax_microedition_lcdui_ImageModule.Image = ImageCopyUtil.getInstance().createImage(scaledImage)
        if this.animationFactoryInitializationVisitor.dx != 0 or this.animationFactoryInitializationVisitor.dy != 0:
            this.animationFactoryImageScaleUtil.processAdjust(this)
            return newAllBinaryAdjustedHTMLImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.getAngleIncrement()), AngleFactory.getInstance().TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance())
        else:
            return newAllBinaryHTMLImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance())

method getAngleIncrement*(this: AllBinaryHTMLImageRotationAnimationFactory): int16 {.base, discardable.} =
        return this.angleIncrement

when defined(jStaticCheck):
    proc jStaticCheckAllBinaryHTMLImageRotationAnimationFactory() {.used.} =
        discard AllBinaryHTMLImageRotationAnimationFactory.createFactoryADXY(default(JQ_javax_microedition_lcdui_ImageModule.Image), default(int32), default(int32), default(int32), default(int32), default(int16), default(AnimationBehaviorFactory))


when declared(newAllBinaryHTMLImageRotationAnimationFactoryHook5):
    newAllBinaryHTMLImageRotationAnimationFactoryHook5 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory): BaseImageAnimationFactory = newAllBinaryHTMLImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory)

