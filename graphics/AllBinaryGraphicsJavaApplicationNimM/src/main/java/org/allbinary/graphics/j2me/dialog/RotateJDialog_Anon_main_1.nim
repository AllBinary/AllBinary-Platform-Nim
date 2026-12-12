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
# package org.allbinary.graphics.j2me.dialog

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import java/awt/event/WindowAdapter as WindowAdapterModule
export WindowAdapterModule
import java/awt/event/WindowEvent as WindowEventModule
export WindowEventModule
import org/allbinary/graphics/j2me/dialog/RotateJDialog_Anon_main_1_Anon_run_1 as RotateJDialog_Anon_main_1_Anon_run_1Module
export RotateJDialog_Anon_main_1_Anon_run_1Module

type
    RotateJDialog_Anon_main_1* = ref object of ARunnable

proc newRotateJDialog_Anon_main_1*(): RotateJDialog_Anon_main_1
proc initRotateJDialog_Anon_main_1*(this: RotateJDialog_Anon_main_1)
method run*(this: RotateJDialog_Anon_main_1)

import org/allbinary/graphics/j2me/dialog/RotateJDialog as RotateJDialogOuterModule
import org/allbinary/graphics/j2me/dialog/RotateJDialog as RotateJDialogModule
export RotateJDialogModule


proc initRotateJDialog_Anon_main_1*(this: RotateJDialog_Anon_main_1) =
        initARunnable(this)

proc newRotateJDialog_Anon_main_1*(): RotateJDialog_Anon_main_1 =
    result = jnewNamed(RotateJDialog_Anon_main_1(), "org.allbinary.graphics.j2me.dialog.RotateJDialog_Anon_main_1")
    initRotateJDialog_Anon_main_1(result)

method run*(this: RotateJDialog_Anon_main_1) =
        var dialog: RotateJDialog = newRotateJDialog(newJFrame(), true)
        dialog.addWindowListener(newRotateJDialog_Anon_main_1_Anon_run_1())
        dialog.setVisible(true)

when declared(newRotateJDialog_Anon_main_1Hook0):
    newRotateJDialog_Anon_main_1Hook0 = proc (): ARunnable = newRotateJDialog_Anon_main_1()

