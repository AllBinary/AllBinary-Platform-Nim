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
import java/lang/Short as ShortModule
export ShortModule
import java/io/File as FileModule
export FileModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import java/awt/EventQueue as EventQueueModule
export EventQueueModule
import java/awt/Frame as FrameModule
export FrameModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/gui/dialog/FileJDialog_Anon_initComponents_1 as FileJDialog_Anon_initComponents_1Module
export FileJDialog_Anon_initComponents_1Module
import org/allbinary/gui/dialog/FileJDialog_Anon_main_1 as FileJDialog_Anon_main_1Module
export FileJDialog_Anon_main_1Module
import org/allbinary/gui/dialog/FileJDialogListenerInterface as FileJDialogListenerInterfaceModule
export FileJDialogListenerInterfaceModule

type
    FileJDialog* = ref object of JDialog
        logUtil*: LogUtil
        finishedListenerInterface*: FileJDialogListenerInterface
        jFileChooser1*: JFileChooser

proc newFileJDialog*(): FileJDialog
proc newFileJDialog*(parent: Frame, modal: bool): FileJDialog
proc initFileJDialog*(this: FileJDialog)
proc initFileJDialog*(this: FileJDialog, parent: Frame, modal: bool)
method addFinishedListener*(this: FileJDialog, finishedListenerInterface: FileJDialogListenerInterface)
method initComponents*(this: FileJDialog)
method jFileChooser1ActionPerformed*(this: FileJDialog, evt: ActionEvent)
proc main*(t: typedesc[FileJDialog], args: JArray[string])
method getJFileChooser1*(this: FileJDialog): JFileChooser {.discardable.}
method setJFileChooser1*(this: FileJDialog, jFileChooser1: JFileChooser)

import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/jdesktop/layout/GroupLayout as GroupLayoutQualifiedModule


# Java field initializers run after the base initializer
proc initFieldsFileJDialog(this: FileJDialog) =
    this.logUtil = LogUtil.getInstance()
    
    
    discard

proc initFileJDialog*(this: FileJDialog) =
        when declared(initJDialog): initJDialog(this)
        this.initFieldsFileJDialog()
        this.initComponents()
        this.getJFileChooser1().setMultiSelectionEnabled(true)

proc newFileJDialog*(): FileJDialog =
    result = jnewNamed(FileJDialog(), "org.allbinary.gui.dialog.FileJDialog")
    initFileJDialog(result)

proc initFileJDialog*(this: FileJDialog, parent: Frame, modal: bool) =
        initJDialog(this, parent, modal)
        this.initFieldsFileJDialog()
        this.initComponents()
        this.getJFileChooser1().setMultiSelectionEnabled(true)

proc newFileJDialog*(parent: Frame, modal: bool): FileJDialog =
    result = jnewNamed(FileJDialog(), "org.allbinary.gui.dialog.FileJDialog")
    initFileJDialog(result, parent, modal)

method addFinishedListener*(this: FileJDialog, finishedListenerInterface: FileJDialogListenerInterface) =
        this.finishedListenerInterface = finishedListenerInterface

method initComponents*(this: FileJDialog) =
        this.jFileChooser1 = newJFileChooser()
        this.setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE)
        this.jFileChooser1.addActionListener(newFileJDialog_Anon_initComponents_1(this))
        var layout: GroupLayout = newGroupLayout(this.getContentPane())
        this.getContentPane().setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(org.jdesktop.layout.GroupLayout.TRAILING, layout.createSequentialGroup().addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(this.jFileChooser1, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap()))
        layout.setVerticalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().addContainerGap().add(this.jFileChooser1, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 357, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
        this.pack()

method jFileChooser1ActionPerformed*(this: FileJDialog, evt: ActionEvent) =
        this.logUtil.putF(jstr("Starting Action Command: ") & jstr(evt.getActionCommand()), this, "ActionPerformed")
        var files: JArray[JFile] = this.getJFileChooser1().getSelectedFiles()
        if evt.getActionCommand() == this.getJFileChooser1().CANCEL_SELECTION:
            this.setVisible(false)
        if evt.getActionCommand() == this.getJFileChooser1().APPROVE_SELECTION:
            if (not jIsNil(files)) and files.length > 0:
                this.finishedListenerInterface.onFiles(files)

proc main*(t: typedesc[FileJDialog], args: JArray[string]) =
        EventQueue.invokeLater(newFileJDialog_Anon_main_1())

method getJFileChooser1*(this: FileJDialog): JFileChooser {.discardable.} =
        return this.jFileChooser1

method setJFileChooser1*(this: FileJDialog, jFileChooser1: JFileChooser) =
        this.jFileChooser1 = jFileChooser1

when defined(jStaticCheck):
    proc jStaticCheckFileJDialog() {.used.} =
        FileJDialog.main(default(JArray[string]))


when declared(newFileJDialogHook0):
    newFileJDialogHook0 = proc (): JDialog = newFileJDialog()

when declared(newFileJDialogHook2):
    newFileJDialogHook2 = proc (parent: Frame, modal: bool): JDialog = newFileJDialog(parent, modal)

