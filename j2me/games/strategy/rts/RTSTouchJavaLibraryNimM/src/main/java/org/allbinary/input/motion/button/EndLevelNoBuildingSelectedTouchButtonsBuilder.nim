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
    EndLevelNoBuildingSelectedTouchButtonsBuilder* = ref object of TouchButtonsListBuilder
        logUtil*: LogUtil

proc newEndLevelNoBuildingSelectedTouchButtonsBuilder*(): EndLevelNoBuildingSelectedTouchButtonsBuilder
method getList*(this: EndLevelNoBuildingSelectedTouchButtonsBuilder): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/input/motion/button/BasicTouchButtonsBuilder as BasicTouchButtonsBuilderModule
export BasicTouchButtonsBuilderModule
import org/allbinary/input/motion/button/BuildingScrollTouchButtonsBuilder as BuildingScrollTouchButtonsBuilderModule
export BuildingScrollTouchButtonsBuilderModule


# Java field initializers run after the base initializer
proc initFieldsEndLevelNoBuildingSelectedTouchButtonsBuilder(this: EndLevelNoBuildingSelectedTouchButtonsBuilder) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initEndLevelNoBuildingSelectedTouchButtonsBuilder*(this: EndLevelNoBuildingSelectedTouchButtonsBuilder) =
    initTouchButtonsListBuilder(this)
    this.initFieldsEndLevelNoBuildingSelectedTouchButtonsBuilder()

proc newEndLevelNoBuildingSelectedTouchButtonsBuilder*(): EndLevelNoBuildingSelectedTouchButtonsBuilder =
    result = jnewNamed(EndLevelNoBuildingSelectedTouchButtonsBuilder(), "org.allbinary.input.motion.button.EndLevelNoBuildingSelectedTouchButtonsBuilder")
    initEndLevelNoBuildingSelectedTouchButtonsBuilder(result)

method getList*(this: EndLevelNoBuildingSelectedTouchButtonsBuilder): BasicArrayList {.discardable.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let list: BasicArrayList = newBasicArrayListD()
            list.addAllList(newBasicTouchButtonsBuilder().getList())
            list.addAllList(newBuildingScrollTouchButtonsBuilder().getList())
            this.addList(list)
            return list
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            return BasicArrayListUtil.getInstance().getImmutableInstance()

when declared(newEndLevelNoBuildingSelectedTouchButtonsBuilderHook0):
    newEndLevelNoBuildingSelectedTouchButtonsBuilderHook0 = proc (): TouchButtonsListBuilder = newEndLevelNoBuildingSelectedTouchButtonsBuilder()

