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
import java/awt/EventQueue as EventQueueModule
export EventQueueModule
import java/awt/Frame as FrameModule
export FrameModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/gui/dialog/BasicTextJDialog_Anon_initComponents_1 as BasicTextJDialog_Anon_initComponents_1Module
export BasicTextJDialog_Anon_initComponents_1Module
import org/allbinary/gui/dialog/BasicTextJDialog_Anon_main_1 as BasicTextJDialog_Anon_main_1Module
export BasicTextJDialog_Anon_main_1Module
import org/allbinary/gui/dialog/CloseJDialogListenerInterface as CloseJDialogListenerInterfaceModule
export CloseJDialogListenerInterfaceModule

type
    BasicTextJDialog* = ref object of JDialog
        closeListenerInterface*: CloseJDialogListenerInterface
        jButton1*: JButton
        textJLabel*: JLabel

proc newBasicTextJDialog*(parent: Frame, modal: bool, text: string): BasicTextJDialog
proc newBasicTextJDialog*(text: string): BasicTextJDialog
proc initBasicTextJDialog*(this: BasicTextJDialog, parent: Frame, modal: bool, text: string)
proc initBasicTextJDialog*(this: BasicTextJDialog, text: string)
method setText*(this: BasicTextJDialog, text: string)
method addCloseListener*(this: BasicTextJDialog, closeListenerInterface: CloseJDialogListenerInterface)
method initComponents*(this: BasicTextJDialog)
method jButton1ActionPerformed*(this: BasicTextJDialog, evt: ActionEvent)
proc main*(t: typedesc[BasicTextJDialog], args: JArray[string])

import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule


# Java field initializers run after the base initializer
proc initFieldsBasicTextJDialog(this: BasicTextJDialog) =
    
    
    
    discard

proc initBasicTextJDialog*(this: BasicTextJDialog, parent: Frame, modal: bool, text: string) =
        initJDialog(this, parent, modal)
        this.initFieldsBasicTextJDialog()
        this.initComponents()
        this.setText(text)

proc newBasicTextJDialog*(parent: Frame, modal: bool, text: string): BasicTextJDialog =
    result = jnewNamed(BasicTextJDialog(), "org.allbinary.gui.dialog.BasicTextJDialog")
    initBasicTextJDialog(result, parent, modal, text)

method setText*(this: BasicTextJDialog, text: string) =
        this.textJLabel.setText(text)

method addCloseListener*(this: BasicTextJDialog, closeListenerInterface: CloseJDialogListenerInterface) =
        this.closeListenerInterface = closeListenerInterface

proc initBasicTextJDialog*(this: BasicTextJDialog, text: string) =
        when declared(initJDialog): initJDialog(this)
        this.initFieldsBasicTextJDialog()
        this.initComponents()
        this.textJLabel.setText(text)

proc newBasicTextJDialog*(text: string): BasicTextJDialog =
    result = jnewNamed(BasicTextJDialog(), "org.allbinary.gui.dialog.BasicTextJDialog")
    initBasicTextJDialog(result, text)

method initComponents*(this: BasicTextJDialog) =
        this.jButton1 = newJButton()
        this.textJLabel = newJLabel()
        this.setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE)
        this.jButton1.setText("OK")
        this.jButton1.addActionListener(newBasicTextJDialog_Anon_initComponents_1(this))
        this.textJLabel.setText("No Text Set")
        var layout: GroupLayout = newGroupLayout(this.getContentPane())
        this.getContentPane().setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGap(80, 80, 80).addComponent(this.jButton1)).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.textJLabel, GroupLayout.DEFAULT_SIZE, 184, Short.MAX_VALUE))).addContainerGap()))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGap(20, 20, 20).addComponent(this.textJLabel, GroupLayout.PREFERRED_SIZE, 20, GroupLayout.PREFERRED_SIZE).addGap(30, 30, 30).addComponent(this.jButton1)))
        this.pack()

method jButton1ActionPerformed*(this: BasicTextJDialog, evt: ActionEvent) =
        this.setVisible(false)
        if (not jIsNil(this.closeListenerInterface)):
            this.closeListenerInterface.onClose()

proc main*(t: typedesc[BasicTextJDialog], args: JArray[string]) =
        EventQueue.invokeLater(newBasicTextJDialog_Anon_main_1())

when defined(jStaticCheck):
    proc jStaticCheckBasicTextJDialog() {.used.} =
        BasicTextJDialog.main(default(JArray[string]))


when declared(newBasicTextJDialogHook3):
    newBasicTextJDialogHook3 = proc (parent: Frame, modal: bool, text: string): JDialog = newBasicTextJDialog(parent, modal, text)

when declared(newBasicTextJDialogHook1):
    newBasicTextJDialogHook1 = proc (text: string): JDialog = newBasicTextJDialog(text)

