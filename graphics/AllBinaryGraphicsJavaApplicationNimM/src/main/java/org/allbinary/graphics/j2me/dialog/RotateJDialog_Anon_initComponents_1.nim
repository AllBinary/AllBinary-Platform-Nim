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
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/graphics/j2me/dialog/RotateJDialog as RotateJDialogModule
export RotateJDialogModule

type
    RotateJDialog_Anon_initComponents_1* = ref object of ActionListener
        jouter*: RotateJDialog

proc newRotateJDialog_Anon_initComponents_1*(jouter: RotateJDialog): RotateJDialog_Anon_initComponents_1
proc initRotateJDialog_Anon_initComponents_1*(this: RotateJDialog_Anon_initComponents_1, jouter: RotateJDialog)
method actionPerformed*(this: RotateJDialog_Anon_initComponents_1, evt: ActionEvent)

import org/allbinary/graphics/j2me/dialog/RotateJDialog as RotateJDialogOuterModule


# Java field initializers run after the base initializer
proc initFieldsRotateJDialog_Anon_initComponents_1(this: RotateJDialog_Anon_initComponents_1) =
    
    discard

proc initRotateJDialog_Anon_initComponents_1*(this: RotateJDialog_Anon_initComponents_1, jouter: RotateJDialog) =
        this.initFieldsRotateJDialog_Anon_initComponents_1()
        this.jouter = jouter

proc newRotateJDialog_Anon_initComponents_1*(jouter: RotateJDialog): RotateJDialog_Anon_initComponents_1 =
    result = jnewNamed(RotateJDialog_Anon_initComponents_1(), "org.allbinary.graphics.j2me.dialog.RotateJDialog_Anon_initComponents_1")
    initRotateJDialog_Anon_initComponents_1(result, jouter)

method actionPerformed*(this: RotateJDialog_Anon_initComponents_1, evt: ActionEvent) =
        this.jouter.jButton1ActionPerformed(evt)

