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
import java/awt/event/WindowAdapter as WindowAdapterModule
export WindowAdapterModule
import java/awt/event/WindowEvent as WindowEventModule
export WindowEventModule
import org/allbinary/graphics/j2me/dialog/NewWorkAreaJDialog as NewWorkAreaJDialogModule
export NewWorkAreaJDialogModule

type
    NewWorkAreaJDialog_Anon_initComponents_1* = ref object of WindowAdapter
        jouter*: NewWorkAreaJDialog

proc newNewWorkAreaJDialog_Anon_initComponents_1*(jouter: NewWorkAreaJDialog): NewWorkAreaJDialog_Anon_initComponents_1
proc initNewWorkAreaJDialog_Anon_initComponents_1*(this: NewWorkAreaJDialog_Anon_initComponents_1, jouter: NewWorkAreaJDialog)
method windowClosing*(this: NewWorkAreaJDialog_Anon_initComponents_1, evt: WindowEvent)

import org/allbinary/graphics/j2me/dialog/NewWorkAreaJDialog as NewWorkAreaJDialogOuterModule


# Java field initializers run after the base initializer
proc initFieldsNewWorkAreaJDialog_Anon_initComponents_1(this: NewWorkAreaJDialog_Anon_initComponents_1) =
    
    discard

proc initNewWorkAreaJDialog_Anon_initComponents_1*(this: NewWorkAreaJDialog_Anon_initComponents_1, jouter: NewWorkAreaJDialog) =
        when declared(initWindowAdapter): initWindowAdapter(this)
        this.initFieldsNewWorkAreaJDialog_Anon_initComponents_1()
        this.jouter = jouter

proc newNewWorkAreaJDialog_Anon_initComponents_1*(jouter: NewWorkAreaJDialog): NewWorkAreaJDialog_Anon_initComponents_1 =
    result = jnewNamed(NewWorkAreaJDialog_Anon_initComponents_1(), "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog_Anon_initComponents_1")
    initNewWorkAreaJDialog_Anon_initComponents_1(result, jouter)

method windowClosing*(this: NewWorkAreaJDialog_Anon_initComponents_1, evt: WindowEvent) =
        this.jouter.closeDialog(evt)

when declared(newNewWorkAreaJDialog_Anon_initComponents_1Hook1):
    newNewWorkAreaJDialog_Anon_initComponents_1Hook1 = proc (jouter: NewWorkAreaJDialog): WindowAdapter = newNewWorkAreaJDialog_Anon_initComponents_1(jouter)

