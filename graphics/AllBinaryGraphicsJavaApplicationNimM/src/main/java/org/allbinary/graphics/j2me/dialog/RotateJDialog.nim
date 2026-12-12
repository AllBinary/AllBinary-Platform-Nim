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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Short as ShortModule
export ShortModule
import java/util/HashMap as HashMapModule
export HashMapModule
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
import java/awt/event/WindowAdapter as WindowAdapterModule
export WindowAdapterModule
import java/awt/event/WindowEvent as WindowEventModule
export WindowEventModule
import org/allbinary/graphics/j2me/dialog/RotateJDialog_Anon_initComponents_1 as RotateJDialog_Anon_initComponents_1Module
export RotateJDialog_Anon_initComponents_1Module
import org/allbinary/graphics/j2me/dialog/RotateJDialog_Anon_main_1 as RotateJDialog_Anon_main_1Module
export RotateJDialog_Anon_main_1Module
import org/allbinary/graphics/j2me/dialog/RotateJDialog_Anon_main_1_Anon_run_1 as RotateJDialog_Anon_main_1_Anon_run_1Module
export RotateJDialog_Anon_main_1_Anon_run_1Module

type
    RotateJDialog* = ref object of JDialog
        logUtil*: LogUtil
        hashMap*: HashMap
        angleIncrementJTextField*: JTextField
        jButton1*: JButton
        jLabel1*: JLabel
        jLabel2*: JLabel
        jPanel1*: JPanel
        totalRotationJTextField*: JTextField

proc newRotateJDialog*(parent: Frame, modal: bool): RotateJDialog
proc initRotateJDialog*(this: RotateJDialog, parent: Frame, modal: bool)
method initComponents*(this: RotateJDialog)
method jButton1ActionPerformed*(this: RotateJDialog, evt: ActionEvent)
proc main*(t: typedesc[RotateJDialog], args: JArray[string])

import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/gui/dialog/HashMapJDialogListenerInterface as HashMapJDialogListenerInterfaceModule
export HashMapJDialogListenerInterfaceModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsRotateJDialog(this: RotateJDialog) =
    this.logUtil = LogUtil.getInstance()
    this.hashMap = StdUtil.getInstance().createHashMap()
    
    
    
    
    
    
    discard

proc initRotateJDialog*(this: RotateJDialog, parent: Frame, modal: bool) =
        initJDialog(this, parent, modal)
        this.initFieldsRotateJDialog()
        this.initComponents()

proc newRotateJDialog*(parent: Frame, modal: bool): RotateJDialog =
    result = jnewNamed(RotateJDialog(), "org.allbinary.graphics.j2me.dialog.RotateJDialog")
    initRotateJDialog(result, parent, modal)

method initComponents*(this: RotateJDialog) =
        this.angleIncrementJTextField = newJTextField()
        this.jLabel1 = newJLabel()
        this.totalRotationJTextField = newJTextField()
        this.jLabel2 = newJLabel()
        this.jPanel1 = newJPanel()
        this.jButton1 = newJButton()
        this.setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE)
        this.angleIncrementJTextField.setText("36")
        this.jLabel1.setText("Angle Increment:")
        this.totalRotationJTextField.setText("360")
        this.jLabel2.setText("Total Angular Rotation:")
        this.jButton1.setText("OK")
        this.jButton1.addActionListener(newRotateJDialog_Anon_initComponents_1(this))
        var jPanel1Layout: GroupLayout = newGroupLayout(this.jPanel1)
        this.jPanel1.setLayout(jPanel1Layout)
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addGap(62, 62, 62).addComponent(this.jButton1).addContainerGap(62, Short.MAX_VALUE)))
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jButton1))
        var layout: GroupLayout = newGroupLayout(this.getContentPane())
        this.getContentPane().setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.jLabel1).addComponent(this.jLabel2)).addPreferredGap(LayoutStyle.ComponentPlacement.UNRELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.totalRotationJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 31, Short.MAX_VALUE).addComponent(this.angleIncrementJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 31, GroupLayout.PREFERRED_SIZE)).addContainerGap()).addComponent(this.jPanel1, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.angleIncrementJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel1)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.totalRotationJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel2)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 16, Short.MAX_VALUE).addComponent(this.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addContainerGap()))
        this.pack()

method jButton1ActionPerformed*(this: RotateJDialog, evt: ActionEvent) =
        try:
            this.hashMap.put(jValueOfInt(0), jValueOfInt(this.angleIncrementJTextField.getText()))
            this.hashMap.put(jValueOfInt(1), jValueOfInt(this.totalRotationJTextField.getText()))
            (HashMapJDialogListenerInterface(JObject(this.getParent()))).onHashMap(this.hashMap)
            this.setVisible(false)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(commonStrings.EXCEPTION, this, "jButton1ActionPerformed")

proc main*(t: typedesc[RotateJDialog], args: JArray[string]) =
        EventQueue.invokeLater(newRotateJDialog_Anon_main_1())

when defined(jStaticCheck):
    proc jStaticCheckRotateJDialog() {.used.} =
        RotateJDialog.main(default(JArray[string]))


when declared(newRotateJDialogHook2):
    newRotateJDialogHook2 = proc (parent: Frame, modal: bool): JDialog = newRotateJDialog(parent, modal)

