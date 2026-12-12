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
    UpgradeDowngradeTouchButtonsBuilder* = ref object of BaseTouchInput
        logUtil*: LogUtil

proc newUpgradeDowngradeTouchButtonsBuilder*(): UpgradeDowngradeTouchButtonsBuilder
method getList*(this: UpgradeDowngradeTouchButtonsBuilder): BasicArrayList {.discardable.}

import org/allbinary/game/input/resource/TouchButtonDowngradeResource as TouchButtonDowngradeResourceModule
export TouchButtonDowngradeResourceModule
import org/allbinary/game/input/resource/TouchButtonUpgradeResource as TouchButtonUpgradeResourceModule
export TouchButtonUpgradeResourceModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/graphics/CellPositionFactory as CellPositionFactoryModule
export CellPositionFactoryModule
import org/allbinary/input/motion/button/TouchButtonLocationHelper as TouchButtonLocationHelperModule
export TouchButtonLocationHelperModule
import org/allbinary/input/motion/button/BasicTouchButtonCellPositionFactory as BasicTouchButtonCellPositionFactoryModule
export BasicTouchButtonCellPositionFactoryModule
import org/allbinary/input/motion/button/CommonButtons as CommonButtonsModule
export CommonButtonsModule
import org/allbinary/input/motion/button/TouchButton as TouchButtonModule
export TouchButtonModule
import org/allbinary/input/motion/button/BasicTouchInputFactory as BasicTouchInputFactoryModule
export BasicTouchInputFactoryModule


# Java field initializers run after the base initializer
proc initFieldsUpgradeDowngradeTouchButtonsBuilder(this: UpgradeDowngradeTouchButtonsBuilder) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initUpgradeDowngradeTouchButtonsBuilder*(this: UpgradeDowngradeTouchButtonsBuilder) =
    initBaseTouchInput(this)
    this.initFieldsUpgradeDowngradeTouchButtonsBuilder()

proc newUpgradeDowngradeTouchButtonsBuilder*(): UpgradeDowngradeTouchButtonsBuilder =
    result = jnewNamed(UpgradeDowngradeTouchButtonsBuilder(), "org.allbinary.input.motion.button.UpgradeDowngradeTouchButtonsBuilder")
    initUpgradeDowngradeTouchButtonsBuilder(result)

method getList*(this: UpgradeDowngradeTouchButtonsBuilder): BasicArrayList {.discardable.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let list: BasicArrayList = newBasicArrayListD()
            let touchButtonLocationHelper: TouchButtonLocationHelper = newTouchButtonLocationHelper()
            let cellPositionFactory: CellPositionFactory = CellPositionFactory.getInstance()
            let basicTouchButtonCellPositionFactory: BasicTouchButtonCellPositionFactory = newBasicTouchButtonCellPositionFactory()
            if basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT != cellPositionFactory.NONE and basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT != cellPositionFactory.NONE:
                var commonButtons: CommonButtons = CommonButtons.getInstance()
                var UP: TouchButton = TouchButton.createButton(BasicTouchInputFactory.getInstance().SPECIAL_BUTTON_TWO, TouchButtonUpgradeResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
                var DOWN: TouchButton = TouchButton.createButton(BasicTouchInputFactory.getInstance().SPECIAL_BUTTON_ONE, TouchButtonDowngradeResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
                list.add(UP)
                list.add(DOWN)
            return list
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            return BasicArrayListUtil.getInstance().getImmutableInstance()

when declared(newUpgradeDowngradeTouchButtonsBuilderHook0):
    newUpgradeDowngradeTouchButtonsBuilderHook0 = proc (): BaseTouchInput = newUpgradeDowngradeTouchButtonsBuilder()

