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
import org/allbinary/gui/dialog/FileJDialog as FileJDialogModule
export FileJDialogModule

type
    FileJDialog_Anon_initComponents_1* = ref object of ActionListener
        jouter*: FileJDialog

proc newFileJDialog_Anon_initComponents_1*(jouter: FileJDialog): FileJDialog_Anon_initComponents_1
proc initFileJDialog_Anon_initComponents_1*(this: FileJDialog_Anon_initComponents_1, jouter: FileJDialog)
method actionPerformed*(this: FileJDialog_Anon_initComponents_1, evt: ActionEvent)

import org/allbinary/gui/dialog/FileJDialog as FileJDialogOuterModule


# Java field initializers run after the base initializer
proc initFieldsFileJDialog_Anon_initComponents_1(this: FileJDialog_Anon_initComponents_1) =
    
    discard

proc initFileJDialog_Anon_initComponents_1*(this: FileJDialog_Anon_initComponents_1, jouter: FileJDialog) =
        this.initFieldsFileJDialog_Anon_initComponents_1()
        this.jouter = jouter

proc newFileJDialog_Anon_initComponents_1*(jouter: FileJDialog): FileJDialog_Anon_initComponents_1 =
    result = jnewNamed(FileJDialog_Anon_initComponents_1(), "org.allbinary.gui.dialog.FileJDialog_Anon_initComponents_1")
    initFileJDialog_Anon_initComponents_1(result, jouter)

method actionPerformed*(this: FileJDialog_Anon_initComponents_1, evt: ActionEvent) =
        this.jouter.jFileChooser1ActionPerformed(evt)

