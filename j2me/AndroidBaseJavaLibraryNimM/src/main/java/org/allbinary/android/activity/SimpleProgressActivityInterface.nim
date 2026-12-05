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
# package org.allbinary.android.activity

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Runnable as RunnableModule
export RunnableModule

type
    SimpleProgressActivityInterface* = ref object of JObject

proc newSimpleProgressActivityInterface*(): SimpleProgressActivityInterface = SimpleProgressActivityInterface()



method runOnUiThread*(this: SimpleProgressActivityInterface, action: Runnable) {.base.} =
        raise newJException("AbstractMethodError", "runOnUiThread")

method onSetProgress*(this: SimpleProgressActivityInterface, value: int32, text: string) {.base.} =
        raise newJException("AbstractMethodError", "onSetProgress")

method onDismissProgress*(this: SimpleProgressActivityInterface, animationSequence: JArray[int32]) {.base.} =
        raise newJException("AbstractMethodError", "onDismissProgress")

method onShowProgress*(this: SimpleProgressActivityInterface, indeterminate: bool, animationSequence: JArray[int32]) {.base.} =
        raise newJException("AbstractMethodError", "onShowProgress")

