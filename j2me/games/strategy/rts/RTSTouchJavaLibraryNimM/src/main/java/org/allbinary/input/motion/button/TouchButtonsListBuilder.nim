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
import org/allbinary/input/motion/button/BaseTouchInput as BaseTouchInputModule
export BaseTouchInputModule

type
    TouchButtonsListBuilder* = ref object of BaseTouchInput
        baseTouchInputList*: BasicArrayList

proc newTouchButtonsListBuilder*(): TouchButtonsListBuilder
method addList*(this: TouchButtonsListBuilder, list: BasicArrayList) {.base.}
method add*(this: TouchButtonsListBuilder, baseTouchInput: BaseTouchInput) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsTouchButtonsListBuilder(this: TouchButtonsListBuilder) =
    this.baseTouchInputList = newBasicArrayListD()
    discard

proc initTouchButtonsListBuilder*(this: TouchButtonsListBuilder) =
    initBaseTouchInput(this)
    this.initFieldsTouchButtonsListBuilder()

proc newTouchButtonsListBuilder*(): TouchButtonsListBuilder =
    result = jnewNamed(TouchButtonsListBuilder(), "org.allbinary.input.motion.button.TouchButtonsListBuilder")
    initTouchButtonsListBuilder(result)

method addList*(this: TouchButtonsListBuilder, list: BasicArrayList) {.base.} =
        let size: int32 = this.baseTouchInputList.size()
        var baseTouchInput: BaseTouchInput = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                baseTouchInput = BaseTouchInput(JObject(this.baseTouchInputList.get(index)))
                list.addAllList(baseTouchInput.getList())

method add*(this: TouchButtonsListBuilder, baseTouchInput: BaseTouchInput) {.base.} =
        this.baseTouchInputList.add(baseTouchInput)

when declared(newTouchButtonsListBuilderHook0):
    newTouchButtonsListBuilderHook0 = proc (): BaseTouchInput = newTouchButtonsListBuilder()

