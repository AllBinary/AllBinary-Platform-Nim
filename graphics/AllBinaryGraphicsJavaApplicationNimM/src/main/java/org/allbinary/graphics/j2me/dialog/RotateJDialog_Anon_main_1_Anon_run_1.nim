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
import java/awt/event/WindowAdapter as WindowAdapterModule
export WindowAdapterModule
import java/awt/event/WindowEvent as WindowEventModule
export WindowEventModule

type
    RotateJDialog_Anon_main_1_Anon_run_1* = ref object of WindowAdapter

proc newRotateJDialog_Anon_main_1_Anon_run_1*(): RotateJDialog_Anon_main_1_Anon_run_1
proc initRotateJDialog_Anon_main_1_Anon_run_1*(this: RotateJDialog_Anon_main_1_Anon_run_1)
method windowClosing*(this: RotateJDialog_Anon_main_1_Anon_run_1, e: WindowEvent)



proc initRotateJDialog_Anon_main_1_Anon_run_1*(this: RotateJDialog_Anon_main_1_Anon_run_1) =
        when declared(initWindowAdapter): initWindowAdapter(this)

proc newRotateJDialog_Anon_main_1_Anon_run_1*(): RotateJDialog_Anon_main_1_Anon_run_1 =
    result = jnewNamed(RotateJDialog_Anon_main_1_Anon_run_1(), "org.allbinary.graphics.j2me.dialog.RotateJDialog_Anon_main_1_Anon_run_1")
    initRotateJDialog_Anon_main_1_Anon_run_1(result)

method windowClosing*(this: RotateJDialog_Anon_main_1_Anon_run_1, e: WindowEvent) =
        System.exit(0)

when declared(newRotateJDialog_Anon_main_1_Anon_run_1Hook0):
    newRotateJDialog_Anon_main_1_Anon_run_1Hook0 = proc (): WindowAdapter = newRotateJDialog_Anon_main_1_Anon_run_1()

