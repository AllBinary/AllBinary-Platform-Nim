#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2007 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/input/motion/button/BaseTouchInput as BaseTouchInputModule
export BaseTouchInputModule

type
    PreGameScrollSelectionTouchButtonsBuilder* = ref object of BaseTouchInput
        logUtil*: LogUtil

proc newPreGameScrollSelectionTouchButtonsBuilder*(): PreGameScrollSelectionTouchButtonsBuilder
method getList*(this: PreGameScrollSelectionTouchButtonsBuilder): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/input/motion/button/TouchButtonLocationHelper as TouchButtonLocationHelperModule
export TouchButtonLocationHelperModule
import org/allbinary/input/motion/button/CommonButtons as CommonButtonsModule
export CommonButtonsModule
import org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory as BasicTouchButtonCellPositionFactoryModule
export BasicTouchButtonCellPositionFactoryModule
import org/allbinary/input/motion/button/TouchButton as TouchButtonModule
export TouchButtonModule
import org/allbinary/input/motion/button/BasicTouchInputFactory as BasicTouchInputFactoryModule
export BasicTouchInputFactoryModule
import org/allbinary/input/motion/button/TouchButtonStrafeLeftResource as TouchButtonStrafeLeftResourceModule
export TouchButtonStrafeLeftResourceModule
import org/allbinary/input/motion/button/TouchButtonStrafeRightResource as TouchButtonStrafeRightResourceModule
export TouchButtonStrafeRightResourceModule
import org/allbinary/input/motion/button/TouchButtonStartResource as TouchButtonStartResourceModule
export TouchButtonStartResourceModule


# Java field initializers run after the base initializer
proc initFieldsPreGameScrollSelectionTouchButtonsBuilder(this: PreGameScrollSelectionTouchButtonsBuilder) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initPreGameScrollSelectionTouchButtonsBuilder*(this: PreGameScrollSelectionTouchButtonsBuilder) =
    initBaseTouchInput(this)
    this.initFieldsPreGameScrollSelectionTouchButtonsBuilder()

proc newPreGameScrollSelectionTouchButtonsBuilder*(): PreGameScrollSelectionTouchButtonsBuilder =
    result = jnewNamed(PreGameScrollSelectionTouchButtonsBuilder(), "org.allbinary.input.motion.button.PreGameScrollSelectionTouchButtonsBuilder")
    initPreGameScrollSelectionTouchButtonsBuilder(result)

method getList*(this: PreGameScrollSelectionTouchButtonsBuilder): BasicArrayList {.discardable.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_LIST)
            let list: BasicArrayList = newBasicArrayListD()
            let touchButtonLocationHelper: TouchButtonLocationHelper = newTouchButtonLocationHelper()
            let commonButtons: CommonButtons = CommonButtons.getInstance()
            let basicTouchButtonCellPositionFactory: BasicTouchButtonCellPositionFactory = newBasicTouchButtonCellPositionFactory()
            var LEFT: TouchButton = TouchButton.createButton(BasicTouchInputFactory.getInstance().LEFT, TouchButtonStrafeLeftResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var RIGHT: TouchButton = TouchButton.createButton(BasicTouchInputFactory.getInstance().RIGHT, TouchButtonStrafeRightResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var START: TouchButton = TouchButton.createButton(BasicTouchInputFactory.getInstance().SPECIAL_BUTTON_FIVE, TouchButtonStartResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            list.add(LEFT)
            list.add(RIGHT)
            list.add(START)
            return list
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e)
            return BasicArrayListUtil.getInstance().getImmutableInstance()

when declared(newPreGameScrollSelectionTouchButtonsBuilderHook0):
    newPreGameScrollSelectionTouchButtonsBuilderHook0 = proc (): BaseTouchInput = newPreGameScrollSelectionTouchButtonsBuilder()

