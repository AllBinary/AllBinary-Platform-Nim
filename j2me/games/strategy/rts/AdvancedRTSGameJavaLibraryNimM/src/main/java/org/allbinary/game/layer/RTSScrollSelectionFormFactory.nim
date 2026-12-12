#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
import org/allbinary/graphics/form/ScrollSelectionForm as ScrollSelectionFormModule
export ScrollSelectionFormModule

type
    RTSScrollSelectionFormFactory* = ref object of JObject

proc newRTSScrollSelectionFormFactory*(): RTSScrollSelectionFormFactory
proc getInstance*(t: typedesc[RTSScrollSelectionFormFactory], formLabel: string, items: JArray[ABCustomItem]): ScrollSelectionForm {.discardable.}

import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/graphics/form/FormTypeFactory as FormTypeFactoryModule
export FormTypeFactoryModule
import org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm as MultipleScrollSelectionHorizontalFormModule
export MultipleScrollSelectionHorizontalFormModule
import org/allbinary/input/motion/button/CommonButtons as CommonButtonsModule
export CommonButtonsModule
import org/allbinary/input/motion/button/TouchButtonLocationHelper as TouchButtonLocationHelperModule
export TouchButtonLocationHelperModule


proc initRTSScrollSelectionFormFactory*(this: RTSScrollSelectionFormFactory) =
    discard

proc newRTSScrollSelectionFormFactory*(): RTSScrollSelectionFormFactory =
    result = jnewNamed(RTSScrollSelectionFormFactory(), "org.allbinary.game.layer.RTSScrollSelectionFormFactory")
    initRTSScrollSelectionFormFactory(result)

proc getInstance*(t: typedesc[RTSScrollSelectionFormFactory], formLabel: string, items: JArray[ABCustomItem]): ScrollSelectionForm {.discardable.} =
        let basicColorFactory: BasicColorFactory = BasicColorFactory.getInstance()
        let touchButtonLocationHelper: TouchButtonLocationHelper = newTouchButtonLocationHelper()
        let displayInfo: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
        let menuX: int32 = CommonButtons.getInstance().STANDARD_BUTTON_SIZE +% touchButtonLocationHelper.getColumnsRemainderHalf()
        let width: int32 = displayInfo.getLastWidth() -% (menuX *% 2)
        let menuRectangle: Rectangle = newRectangle(PointFactory.getInstance().createXY(menuX, 16), width, CommonButtons.getInstance().STANDARD_BUTTON_SIZE)
        return MultipleScrollSelectionHorizontalForm.createForm(formLabel, items, menuRectangle, FormTypeFactory.getInstance().HORIZONTAL_FORM, 0, basicColorFactory.BLACK, basicColorFactory.WHITE)

when defined(jStaticCheck):
    proc jStaticCheckRTSScrollSelectionFormFactory() {.used.} =
        discard RTSScrollSelectionFormFactory.getInstance(default(string), default(JArray[ABCustomItem]))


