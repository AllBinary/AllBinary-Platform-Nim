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
import android/view/View as ViewModule
export ViewModule

type
    ViewCompositeInterface* = ref object of JObject

proc newViewCompositeInterface*(): ViewCompositeInterface = ViewCompositeInterface()



method getRootView*(this: ViewCompositeInterface): View {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRootView")

method getView*(this: ViewCompositeInterface): View {.base, discardable.} =
        raise newJException("AbstractMethodError", "getView")

method runOnUiThread*(this: ViewCompositeInterface, action: Runnable) {.base.} =
        raise newJException("AbstractMethodError", "runOnUiThread")

