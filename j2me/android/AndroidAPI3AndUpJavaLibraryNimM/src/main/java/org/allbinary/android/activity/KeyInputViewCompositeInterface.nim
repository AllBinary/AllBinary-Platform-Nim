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
import android/view/View as ViewModule
export ViewModule
import org/allbinary/android/activity/ViewCompositeInterface as ViewCompositeInterfaceModule
export ViewCompositeInterfaceModule

type
    KeyInputViewCompositeInterface* = ref object of ViewCompositeInterface

proc newKeyInputViewCompositeInterface*(): KeyInputViewCompositeInterface = KeyInputViewCompositeInterface()



method setKeyInputView*(this: KeyInputViewCompositeInterface, keyInputView: View) {.base.} =
        raise newJException("AbstractMethodError", "setKeyInputView")

