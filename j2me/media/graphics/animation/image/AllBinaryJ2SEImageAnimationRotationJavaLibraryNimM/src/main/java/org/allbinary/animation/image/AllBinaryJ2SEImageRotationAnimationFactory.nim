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
    AllBinaryJ2SEImageRotationAnimationFactory* = ref object of BaseImageAnimationFactory
        angleIncrementP*: int16
        resizeCanvasForRotation*: bool

proc newAllBinaryJ2SEImageRotationAnimationFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryJ2SEImageRotationAnimationFactory
proc initAllBinaryJ2SEImageRotationAnimationFactory*(this: AllBinaryJ2SEImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool)
proc createDXY*(t: typedesc[AllBinaryJ2SEImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, dx: int32, dy: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryJ2SEImageRotationAnimationFactory {.discardable.}
method getCanvasImage*(this: AllBinaryJ2SEImageRotationAnimationFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method getInstance*(this: AllBinaryJ2SEImageRotationAnimationFactory, instanceId: int32): Animation {.discardable.}
method getAngleIncrement*(this: AllBinaryJ2SEImageRotationAnimationFactory): int16 {.base, discardable.}

import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/graphics/opengles/OpenGLFeatureFactory as OpenGLFeatureFactoryModule
export OpenGLFeatureFactoryModule
import org/allbinary/graphics/opengles/OpenGLUtil as OpenGLUtilModule
export OpenGLUtilModule
import org/allbinary/logic/math/PrimitiveIntUtil as PrimitiveIntUtilModule
export PrimitiveIntUtilModule
import org/allbinary/math/AngleFactory as AngleFactoryModule
export AngleFactoryModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/media/image/ImageCopyUtil as ImageCopyUtilModule
export ImageCopyUtilModule
import org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimation as AllBinaryJ2SEImageRotationAnimationModule
export AllBinaryJ2SEImageRotationAnimationModule
import org/allbinary/animation/image/AllBinaryAdjustedJ2SEImageRotationAnimation as AllBinaryAdjustedJ2SEImageRotationAnimationModule
export AllBinaryAdjustedJ2SEImageRotationAnimationModule


# Java field initializers run after the base initializer
proc initFieldsAllBinaryJ2SEImageRotationAnimationFactory(this: AllBinaryJ2SEImageRotationAnimationFactory) =
    
    
    discard

proc createDXY*(t: typedesc[AllBinaryJ2SEImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, dx: int32, dy: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryJ2SEImageRotationAnimationFactory {.discardable.} =
        let imageRotationAnimationFactory: AllBinaryJ2SEImageRotationAnimationFactory = newAllBinaryJ2SEImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.dx = dx
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.dy = dy
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDx = dx
        imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDy = dy
        return imageRotationAnimationFactory

proc initAllBinaryJ2SEImageRotationAnimationFactory*(this: AllBinaryJ2SEImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool) =
        initBaseImageAnimationFactory(this, image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
        this.initFieldsAllBinaryJ2SEImageRotationAnimationFactory()
        this.angleIncrementP = angleIncrement
        this.resizeCanvasForRotation = resizeCanvasForRotation

proc newAllBinaryJ2SEImageRotationAnimationFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryJ2SEImageRotationAnimationFactory =
    result = jnewNamed(AllBinaryJ2SEImageRotationAnimationFactory(), "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory")
    initAllBinaryJ2SEImageRotationAnimationFactory(result, image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)

method getCanvasImage*(this: AllBinaryJ2SEImageRotationAnimationFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let features: Features = Features.getInstance()
        if this.resizeCanvasForRotation and (not features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)):
            return ImageCopyUtil.getInstance().createImageScale(this.getImage(), 1.44'f32, false)
        else:
            return this.getImage()

method getInstance*(this: AllBinaryJ2SEImageRotationAnimationFactory, instanceId: int32): Animation {.discardable.} =
        let imageCopyUtil: ImageCopyUtil = ImageCopyUtil.getInstance()
        let canvasImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.getCanvasImage()
        var scaledImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.animationFactoryImageScaleUtil.createImage(canvasImage, this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        let openGLUtil: OpenGLUtil = OpenGLUtil.getInstance()
        scaledImage = openGLUtil.addImage(scaledImage)
        let copyOfScaledImage: JQ_javax_microedition_lcdui_ImageModule.Image = imageCopyUtil.createImageForRotation(scaledImage)
        if this.animationFactoryInitializationVisitor.dx != 0 or this.animationFactoryInitializationVisitor.dy != 0:
            this.animationFactoryImageScaleUtil.processAdjust(this)
            return newAllBinaryAdjustedJ2SEImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.angleIncrementP), AngleFactory.getInstance().TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance())
        else:
            return newAllBinaryJ2SEImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.angleIncrementP), AngleFactory.getInstance().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance())

method getAngleIncrement*(this: AllBinaryJ2SEImageRotationAnimationFactory): int16 {.base, discardable.} =
        return this.angleIncrementP

when defined(jStaticCheck):
    proc jStaticCheckAllBinaryJ2SEImageRotationAnimationFactory() {.used.} =
        discard AllBinaryJ2SEImageRotationAnimationFactory.createDXY(default(JQ_javax_microedition_lcdui_ImageModule.Image), default(int32), default(int32), default(int32), default(int32), default(int16), default(AnimationBehaviorFactory), default(bool))


when declared(newAllBinaryJ2SEImageRotationAnimationFactoryHook6):
    newAllBinaryJ2SEImageRotationAnimationFactoryHook6 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): BaseImageAnimationFactory = newAllBinaryJ2SEImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)

