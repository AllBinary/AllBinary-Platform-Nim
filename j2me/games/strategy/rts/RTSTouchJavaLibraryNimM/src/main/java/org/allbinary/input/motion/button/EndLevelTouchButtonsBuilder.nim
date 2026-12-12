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
import org/allbinary/input/motion/button/TouchButtonsListBuilder as TouchButtonsListBuilderModule
export TouchButtonsListBuilderModule

type
    EndLevelTouchButtonsBuilder* = ref object of TouchButtonsListBuilder
        logUtil*: LogUtil

proc newEndLevelTouchButtonsBuilder*(): EndLevelTouchButtonsBuilder
method getList*(this: EndLevelTouchButtonsBuilder): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/input/motion/button/BasicTouchButtonsBuilder as BasicTouchButtonsBuilderModule
export BasicTouchButtonsBuilderModule
import org/allbinary/input/motion/button/BuildingScrollTouchButtonsBuilder as BuildingScrollTouchButtonsBuilderModule
export BuildingScrollTouchButtonsBuilderModule
import org/allbinary/input/motion/button/UpgradeDowngradeTouchButtonsBuilder as UpgradeDowngradeTouchButtonsBuilderModule
export UpgradeDowngradeTouchButtonsBuilderModule


# Java field initializers run after the base initializer
proc initFieldsEndLevelTouchButtonsBuilder(this: EndLevelTouchButtonsBuilder) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initEndLevelTouchButtonsBuilder*(this: EndLevelTouchButtonsBuilder) =
    initTouchButtonsListBuilder(this)
    this.initFieldsEndLevelTouchButtonsBuilder()

proc newEndLevelTouchButtonsBuilder*(): EndLevelTouchButtonsBuilder =
    result = jnewNamed(EndLevelTouchButtonsBuilder(), "org.allbinary.input.motion.button.EndLevelTouchButtonsBuilder")
    initEndLevelTouchButtonsBuilder(result)

method getList*(this: EndLevelTouchButtonsBuilder): BasicArrayList {.discardable.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let list: BasicArrayList = newBasicArrayListD()
            list.addAllList(newBasicTouchButtonsBuilder().getList())
            list.addAllList(newBuildingScrollTouchButtonsBuilder().getList())
            list.addAllList(newUpgradeDowngradeTouchButtonsBuilder().getList())
            this.addList(list)
            return list
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            return BasicArrayListUtil.getInstance().getImmutableInstance()

when declared(newEndLevelTouchButtonsBuilderHook0):
    newEndLevelTouchButtonsBuilderHook0 = proc (): TouchButtonsListBuilder = newEndLevelTouchButtonsBuilder()

