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
# package org.allbinary.gui.dialog

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import org/allbinary/gui/dialog/CloseJDialogListenerInterface as CloseJDialogListenerInterfaceModule
export CloseJDialogListenerInterfaceModule

type
    ExitCloseListener* = ref object of CloseJDialogListenerInterface

proc newExitCloseListener*(): ExitCloseListener
proc initExitCloseListener*(this: ExitCloseListener)
method onClose*(this: ExitCloseListener)



proc initExitCloseListener*(this: ExitCloseListener) =
        discard
        discard

proc newExitCloseListener*(): ExitCloseListener =
    result = jnewNamed(ExitCloseListener(), "org.allbinary.gui.dialog.ExitCloseListener")
    initExitCloseListener(result)

method onClose*(this: ExitCloseListener) =
        System.exit(-1)

