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
    AllBinaryAndroidImageRotationAnimationFactory* = ref object of BaseImageAnimationFactory
        angleIncrement*: int16
        resizeCanvasForRotation*: bool

proc newAllBinaryAndroidImageRotationAnimationFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryAndroidImageRotationAnimationFactory
proc initAllBinaryAndroidImageRotationAnimationFactory*(this: AllBinaryAndroidImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool)
proc createFactory*(t: typedesc[AllBinaryAndroidImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryAndroidImageRotationAnimationFactory {.discardable.}
proc createFactoryA*(t: typedesc[AllBinaryAndroidImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryAndroidImageRotationAnimationFactory {.discardable.}
proc createFactoryU*(t: typedesc[AllBinaryAndroidImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryAndroidImageRotationAnimationFactory {.discardable.}
proc createFactoryDXYU*(t: typedesc[AllBinaryAndroidImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, dx: int32, dy: int32, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryAndroidImageRotationAnimationFactory {.discardable.}
proc createFactoryADXY*(t: typedesc[AllBinaryAndroidImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, dx: int32, dy: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryAndroidImageRotationAnimationFactory {.discardable.}
method init*(this: AllBinaryAndroidImageRotationAnimationFactory, dx: int32, dy: int32) {.base.}
method getCanvasImage*(this: AllBinaryAndroidImageRotationAnimationFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method getInstance*(this: AllBinaryAndroidImageRotationAnimationFactory, instanceId: int32): Animation {.discardable.}

import org/allbinary/game/configuration/GameConfigurationCentral as GameConfigurationCentralModule
export GameConfigurationCentralModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/graphics/opengles/OpenGLFeatureFactory as OpenGLFeatureFactoryModule
export OpenGLFeatureFactoryModule
import org/allbinary/logic/math/PrimitiveIntUtil as PrimitiveIntUtilModule
export PrimitiveIntUtilModule
import org/allbinary/media/image/ImageCopyUtil as ImageCopyUtilModule
export ImageCopyUtilModule
import org/allbinary/math/AngleFactory as AngleFactoryModule
export AngleFactoryModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/animation/image/AllBinaryFlickerAndroidImageRotationAnimation as AllBinaryFlickerAndroidImageRotationAnimationModule
export AllBinaryFlickerAndroidImageRotationAnimationModule
import org/allbinary/animation/image/AllBinaryAdjustedAndroidImageRotationAnimation as AllBinaryAdjustedAndroidImageRotationAnimationModule
export AllBinaryAdjustedAndroidImageRotationAnimationModule


# Java field initializers run after the base initializer
proc initFieldsAllBinaryAndroidImageRotationAnimationFactory(this: AllBinaryAndroidImageRotationAnimationFactory) =
    
    
    discard

proc createFactory*(t: typedesc[AllBinaryAndroidImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryAndroidImageRotationAnimationFactory {.discardable.} =
        return newAllBinaryAndroidImageRotationAnimationFactory(image, width, height, jToInt16((int32(AngleFactory.getInstance().TOTAL_ANGLE) div GameConfigurationCentral.getInstance().getGameControlFidelity())), animationBehaviorFactory, false)

proc createFactoryA*(t: typedesc[AllBinaryAndroidImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryAndroidImageRotationAnimationFactory {.discardable.} =
        return newAllBinaryAndroidImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory, false)

proc createFactoryU*(t: typedesc[AllBinaryAndroidImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryAndroidImageRotationAnimationFactory {.discardable.} =
        let androidImageRotationAnimationFactory: AllBinaryAndroidImageRotationAnimationFactory = newAllBinaryAndroidImageRotationAnimationFactory(image, image.getWidth(), image.getHeight(), jToInt16((int32(AngleFactory.getInstance().TOTAL_ANGLE) div GameConfigurationCentral.getInstance().getGameControlFidelity())), animationBehaviorFactory, false)
        androidImageRotationAnimationFactory.init(-(ashr(image.getWidth(), 2)), -(ashr(image.getHeight(), 2)))
        return androidImageRotationAnimationFactory

proc createFactoryDXYU*(t: typedesc[AllBinaryAndroidImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, dx: int32, dy: int32, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryAndroidImageRotationAnimationFactory {.discardable.} =
        let androidImageRotationAnimationFactory: AllBinaryAndroidImageRotationAnimationFactory = newAllBinaryAndroidImageRotationAnimationFactory(image, image.getWidth(), image.getHeight(), jToInt16((int32(AngleFactory.getInstance().TOTAL_ANGLE) div GameConfigurationCentral.getInstance().getGameControlFidelity())), animationBehaviorFactory, false)
        androidImageRotationAnimationFactory.init(dx, dy)
        return androidImageRotationAnimationFactory

proc createFactoryADXY*(t: typedesc[AllBinaryAndroidImageRotationAnimationFactory], image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, dx: int32, dy: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryAndroidImageRotationAnimationFactory {.discardable.} =
        let androidImageRotationAnimationFactory: AllBinaryAndroidImageRotationAnimationFactory = newAllBinaryAndroidImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)
        androidImageRotationAnimationFactory.init(dx, dy)
        return androidImageRotationAnimationFactory

method init*(this: AllBinaryAndroidImageRotationAnimationFactory, dx: int32, dy: int32) {.base.} =
        this.animationFactoryInitializationVisitor.dx = dx
        this.animationFactoryInitializationVisitor.dy = dy
        this.animationFactoryInitializationVisitor.originalDx = dx
        this.animationFactoryInitializationVisitor.originalDy = dy

proc initAllBinaryAndroidImageRotationAnimationFactory*(this: AllBinaryAndroidImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool) =
        initBaseImageAnimationFactory(this, image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
        this.initFieldsAllBinaryAndroidImageRotationAnimationFactory()
        this.angleIncrement = angleIncrement
        this.resizeCanvasForRotation = resizeCanvasForRotation

proc newAllBinaryAndroidImageRotationAnimationFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryAndroidImageRotationAnimationFactory =
    result = jnewNamed(AllBinaryAndroidImageRotationAnimationFactory(), "org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory")
    initAllBinaryAndroidImageRotationAnimationFactory(result, image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)

method getCanvasImage*(this: AllBinaryAndroidImageRotationAnimationFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let features: Features = Features.getInstance()
        if this.resizeCanvasForRotation and (not features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)):
            return ImageCopyUtil.getInstance().createImageScale(this.getImage(), 1.44'f32, false)
        else:
            return this.getImage()

method getInstance*(this: AllBinaryAndroidImageRotationAnimationFactory, instanceId: int32): Animation {.discardable.} =
        let canvasImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.getCanvasImage()
        let scaledImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.animationFactoryImageScaleUtil.createImage(canvasImage, this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        let copyOfScaledImage: JQ_javax_microedition_lcdui_ImageModule.Image = ImageCopyUtil.getInstance().createImage(scaledImage)
        if this.animationFactoryInitializationVisitor.dx != 0 or this.animationFactoryInitializationVisitor.dy != 0:
            this.animationFactoryImageScaleUtil.processAdjust(this)
            return newAllBinaryAdjustedAndroidImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance())
        else:
            return newAllBinaryFlickerAndroidImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo.getInstance(this.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance())

when defined(jStaticCheck):
    proc jStaticCheckAllBinaryAndroidImageRotationAnimationFactory() {.used.} =
        discard AllBinaryAndroidImageRotationAnimationFactory.createFactory(default(JQ_javax_microedition_lcdui_ImageModule.Image), default(int32), default(int32), default(AnimationBehaviorFactory))
        discard AllBinaryAndroidImageRotationAnimationFactory.createFactoryA(default(JQ_javax_microedition_lcdui_ImageModule.Image), default(int32), default(int32), default(int16), default(AnimationBehaviorFactory))
        discard AllBinaryAndroidImageRotationAnimationFactory.createFactoryU(default(JQ_javax_microedition_lcdui_ImageModule.Image), default(AnimationBehaviorFactory))
        discard AllBinaryAndroidImageRotationAnimationFactory.createFactoryDXYU(default(JQ_javax_microedition_lcdui_ImageModule.Image), default(int32), default(int32), default(AnimationBehaviorFactory))
        discard AllBinaryAndroidImageRotationAnimationFactory.createFactoryADXY(default(JQ_javax_microedition_lcdui_ImageModule.Image), default(int32), default(int32), default(int32), default(int32), default(int16), default(AnimationBehaviorFactory), default(bool))


when declared(newAllBinaryAndroidImageRotationAnimationFactoryHook6):
    newAllBinaryAndroidImageRotationAnimationFactoryHook6 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): BaseImageAnimationFactory = newAllBinaryAndroidImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)

