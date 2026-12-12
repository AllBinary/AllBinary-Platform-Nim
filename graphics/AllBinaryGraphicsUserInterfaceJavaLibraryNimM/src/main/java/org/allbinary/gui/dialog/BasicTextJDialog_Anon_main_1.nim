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
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule

type
    BasicTextJDialog_Anon_main_1* = ref object of ARunnable

proc newBasicTextJDialog_Anon_main_1*(): BasicTextJDialog_Anon_main_1
proc initBasicTextJDialog_Anon_main_1*(this: BasicTextJDialog_Anon_main_1)
method run*(this: BasicTextJDialog_Anon_main_1)

import org/allbinary/gui/dialog/BasicTextJDialog as BasicTextJDialogOuterModule
import org/allbinary/gui/dialog/BasicTextJDialog as BasicTextJDialogModule
export BasicTextJDialogModule


proc initBasicTextJDialog_Anon_main_1*(this: BasicTextJDialog_Anon_main_1) =
        initARunnable(this)

proc newBasicTextJDialog_Anon_main_1*(): BasicTextJDialog_Anon_main_1 =
    result = jnewNamed(BasicTextJDialog_Anon_main_1(), "org.allbinary.gui.dialog.BasicTextJDialog_Anon_main_1")
    initBasicTextJDialog_Anon_main_1(result)

method run*(this: BasicTextJDialog_Anon_main_1) =
        newBasicTextJDialog(newJFrame(), true, "Test").setVisible(true)

when declared(newBasicTextJDialog_Anon_main_1Hook0):
    newBasicTextJDialog_Anon_main_1Hook0 = proc (): ARunnable = newBasicTextJDialog_Anon_main_1()

