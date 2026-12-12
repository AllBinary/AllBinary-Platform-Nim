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
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/gui/dialog/BasicTextJDialog as BasicTextJDialogModule
export BasicTextJDialogModule

type
    BasicTextJDialog_Anon_initComponents_1* = ref object of ActionListener
        jouter*: BasicTextJDialog

proc newBasicTextJDialog_Anon_initComponents_1*(jouter: BasicTextJDialog): BasicTextJDialog_Anon_initComponents_1
proc initBasicTextJDialog_Anon_initComponents_1*(this: BasicTextJDialog_Anon_initComponents_1, jouter: BasicTextJDialog)
method actionPerformed*(this: BasicTextJDialog_Anon_initComponents_1, evt: ActionEvent)

import org/allbinary/gui/dialog/BasicTextJDialog as BasicTextJDialogOuterModule


# Java field initializers run after the base initializer
proc initFieldsBasicTextJDialog_Anon_initComponents_1(this: BasicTextJDialog_Anon_initComponents_1) =
    
    discard

proc initBasicTextJDialog_Anon_initComponents_1*(this: BasicTextJDialog_Anon_initComponents_1, jouter: BasicTextJDialog) =
        this.initFieldsBasicTextJDialog_Anon_initComponents_1()
        this.jouter = jouter

proc newBasicTextJDialog_Anon_initComponents_1*(jouter: BasicTextJDialog): BasicTextJDialog_Anon_initComponents_1 =
    result = jnewNamed(BasicTextJDialog_Anon_initComponents_1(), "org.allbinary.gui.dialog.BasicTextJDialog_Anon_initComponents_1")
    initBasicTextJDialog_Anon_initComponents_1(result, jouter)

method actionPerformed*(this: BasicTextJDialog_Anon_initComponents_1, evt: ActionEvent) =
        this.jouter.jButton1ActionPerformed(evt)

