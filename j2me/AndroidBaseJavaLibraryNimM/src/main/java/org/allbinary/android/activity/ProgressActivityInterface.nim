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
    ProgressActivityInterface* = ref object of JObject

proc newProgressActivityInterface*(): ProgressActivityInterface = ProgressActivityInterface()



method runOnUiThread*(this: ProgressActivityInterface, action: Runnable) {.base.} =
        raise newJException("AbstractMethodError", "runOnUiThread")

method onDismissTitleProgressBar*(this: ProgressActivityInterface) {.base.} =
        raise newJException("AbstractMethodError", "onDismissTitleProgressBar")

method onShowTitleProgressBar*(this: ProgressActivityInterface, value: int32, indeterminate: bool) {.base.} =
        raise newJException("AbstractMethodError", "onShowTitleProgressBar")

method onTitleProgressBarSetProgress*(this: ProgressActivityInterface, value: int32) {.base.} =
        raise newJException("AbstractMethodError", "onTitleProgressBarSetProgress")

