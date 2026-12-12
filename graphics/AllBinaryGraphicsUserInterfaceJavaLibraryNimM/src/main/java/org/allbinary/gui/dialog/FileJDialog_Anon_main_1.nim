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
    FileJDialog_Anon_main_1* = ref object of ARunnable

proc newFileJDialog_Anon_main_1*(): FileJDialog_Anon_main_1
proc initFileJDialog_Anon_main_1*(this: FileJDialog_Anon_main_1)
method run*(this: FileJDialog_Anon_main_1)

import org/allbinary/gui/dialog/FileJDialog as FileJDialogOuterModule
import org/allbinary/gui/dialog/FileJDialog as FileJDialogModule
export FileJDialogModule


proc initFileJDialog_Anon_main_1*(this: FileJDialog_Anon_main_1) =
        initARunnable(this)

proc newFileJDialog_Anon_main_1*(): FileJDialog_Anon_main_1 =
    result = jnewNamed(FileJDialog_Anon_main_1(), "org.allbinary.gui.dialog.FileJDialog_Anon_main_1")
    initFileJDialog_Anon_main_1(result)

method run*(this: FileJDialog_Anon_main_1) =
        newFileJDialog(newJFrame(), true).setVisible(true)

when declared(newFileJDialog_Anon_main_1Hook0):
    newFileJDialog_Anon_main_1Hook0 = proc (): ARunnable = newFileJDialog_Anon_main_1()

