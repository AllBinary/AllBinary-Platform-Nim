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
# package org.allbinary.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL as GLModule
export GLModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    ChoiceGroupImageUtil* = ref object of JObject

proc newChoiceGroupImageUtil*(): ChoiceGroupImageUtil
proc getInstance*(t: typedesc[ChoiceGroupImageUtil]): ChoiceGroupImageUtil {.discardable.}
method init*(this: ChoiceGroupImageUtil) {.base.}
method update*(this: ChoiceGroupImageUtil, gl: GL) {.base.}
method update*(this: ChoiceGroupImageUtil, graphics: Graphics) {.base.}

import javax/microedition/lcdui/ChoiceGroupImageFactory as ChoiceGroupImageFactoryModule
export ChoiceGroupImageFactoryModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/opengles/OpenGLFeatureFactory as OpenGLFeatureFactoryModule
export OpenGLFeatureFactoryModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/image/PreResourceImageUtil as PreResourceImageUtilModule
export PreResourceImageUtilModule

var ChoiceGroupImageUtil_instanceValue: ChoiceGroupImageUtil
var ChoiceGroupImageUtil_instanceSet = false
var ChoiceGroupImageUtil_instanceFailed = false
proc instance*(t: typedesc[ChoiceGroupImageUtil]): ChoiceGroupImageUtil =
    if not ChoiceGroupImageUtil_instanceSet:
        ChoiceGroupImageUtil_instanceSet = true
        try:
            ChoiceGroupImageUtil_instanceValue = newChoiceGroupImageUtil()
        except JException:
            ChoiceGroupImageUtil_instanceFailed = true
            raise
    elif ChoiceGroupImageUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ChoiceGroupImageUtil")
    ChoiceGroupImageUtil_instanceValue


proc initChoiceGroupImageUtil*(this: ChoiceGroupImageUtil) =
    discard

proc newChoiceGroupImageUtil*(): ChoiceGroupImageUtil =
    result = jnewNamed(ChoiceGroupImageUtil(), "org.allbinary.image.ChoiceGroupImageUtil")
    initChoiceGroupImageUtil(result)

proc getInstance*(t: typedesc[ChoiceGroupImageUtil]): ChoiceGroupImageUtil {.discardable.} =
        return ChoiceGroupImageUtil.instance

method init*(this: ChoiceGroupImageUtil) {.base.} =
        let features: Features = Features.getInstance()
        let choiceGroupFactory: ChoiceGroupImageFactory = ChoiceGroupImageFactory.getInstance()
        let imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image] = choiceGroupFactory.getImageArray()
        if features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL):
            let preResourceImageUtil: PreResourceImageUtil = PreResourceImageUtil.getInstance()
            let size: int32 = imageArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    imageArray[index] = preResourceImageUtil.encapsulate(imageArray[index])
            choiceGroupFactory.init(imageArray)

method update*(this: ChoiceGroupImageUtil, gl: GL) {.base.} =
        let features: Features = Features.getInstance()
        let choiceGroupFactory: ChoiceGroupImageFactory = ChoiceGroupImageFactory.getInstance()
        let imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image] = choiceGroupFactory.getImageArray()
        if features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL):
            let preResourceImageUtil: PreResourceImageUtil = PreResourceImageUtil.getInstance()
            let size: int32 = imageArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    preResourceImageUtil.updateGL(gl, imageArray[index])
        choiceGroupFactory.init(imageArray)

method update*(this: ChoiceGroupImageUtil, graphics: Graphics) {.base.} =
        let features: Features = Features.getInstance()
        let choiceGroupFactory: ChoiceGroupImageFactory = ChoiceGroupImageFactory.getInstance()
        let imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image] = choiceGroupFactory.getImageArray()
        if features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL):
            let preResourceImageUtil: PreResourceImageUtil = PreResourceImageUtil.getInstance()
            let size: int32 = imageArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    preResourceImageUtil.update(graphics, imageArray[index])
        choiceGroupFactory.init(imageArray)

when defined(jStaticCheck):
    proc jStaticCheckChoiceGroupImageUtil() {.used.} =
        discard ChoiceGroupImageUtil.getInstance()
        discard ChoiceGroupImageUtil.instance


when defined(jClinits):
    proc jclinitChoiceGroupImageUtil*() =
        discard ChoiceGroupImageUtil.instance


