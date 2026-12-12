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
# package org.allbinary.input.automation.actions.script.condition

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Short as ShortModule
export ShortModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 as TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1Module
export TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1Module
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 as TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2Module
export TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2Module
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptConditionInterface as TimeIntervalActionScriptConditionInterfaceModule
export TimeIntervalActionScriptConditionInterfaceModule

type
    TimeIntervalActionScriptConditionJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        timeIntervalActionScriptConditionInterface*: TimeIntervalActionScriptConditionInterface
        jLabel1*: JLabel
        jLabel2*: JLabel
        okJButton*: JButton
        timeIntervalActionJButton*: JButton
        timeIntervalActionJDialog*: JDialog
        timeIntervalJTextField*: JTextField
        titleJLabel*: JLabel

proc newTimeIntervalActionScriptConditionJPanel*(timeIntervalActionScriptConditionInterface: TimeIntervalActionScriptConditionInterface): TimeIntervalActionScriptConditionJPanel
proc initTimeIntervalActionScriptConditionJPanel*(this: TimeIntervalActionScriptConditionJPanel, timeIntervalActionScriptConditionInterface: TimeIntervalActionScriptConditionInterface)
method set*(this: TimeIntervalActionScriptConditionJPanel)
method update*(this: TimeIntervalActionScriptConditionJPanel)
method getTimeIntervalJTextField*(this: TimeIntervalActionScriptConditionJPanel): JTextField {.discardable.}
method setTimeIntervalJTextField*(this: TimeIntervalActionScriptConditionJPanel, timeIntervalJTextField: JTextField)
method getTimeIntervalActionJDialog*(this: TimeIntervalActionScriptConditionJPanel): JDialog {.discardable.}
method setTimeIntervalActionJDialog*(this: TimeIntervalActionScriptConditionJPanel, timeIntervalActionJDialog: JDialog)
method initComponents*(this: TimeIntervalActionScriptConditionJPanel)
method okJButtonActionPerformed*(this: TimeIntervalActionScriptConditionJPanel, evt: ActionEvent)
method timeIntervalActionJButtonActionPerformed*(this: TimeIntervalActionScriptConditionJPanel, evt: ActionEvent)



# Java field initializers run after the base initializer
proc initFieldsTimeIntervalActionScriptConditionJPanel(this: TimeIntervalActionScriptConditionJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    discard

proc initTimeIntervalActionScriptConditionJPanel*(this: TimeIntervalActionScriptConditionJPanel, timeIntervalActionScriptConditionInterface: TimeIntervalActionScriptConditionInterface) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsTimeIntervalActionScriptConditionJPanel()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.initComponents()
        this.timeIntervalActionScriptConditionInterface = timeIntervalActionScriptConditionInterface
        this.set()

proc newTimeIntervalActionScriptConditionJPanel*(timeIntervalActionScriptConditionInterface: TimeIntervalActionScriptConditionInterface): TimeIntervalActionScriptConditionJPanel =
    result = jnewNamed(TimeIntervalActionScriptConditionJPanel(), "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel")
    initTimeIntervalActionScriptConditionJPanel(result, timeIntervalActionScriptConditionInterface)

method set*(this: TimeIntervalActionScriptConditionJPanel) =
        this.getTimeIntervalJTextField().setText(jstr(this.timeIntervalActionScriptConditionInterface.getTimeDelayHelper().delay))
        this.timeIntervalActionScriptConditionInterface.log()

method update*(this: TimeIntervalActionScriptConditionJPanel) =
        this.timeIntervalActionScriptConditionInterface.getTimeDelayHelper().delay = jValueOfInt(this.getTimeIntervalJTextField().getText())
        this.timeIntervalActionScriptConditionInterface.log()

method getTimeIntervalJTextField*(this: TimeIntervalActionScriptConditionJPanel): JTextField {.discardable.} =
        return this.timeIntervalJTextField

method setTimeIntervalJTextField*(this: TimeIntervalActionScriptConditionJPanel, timeIntervalJTextField: JTextField) =
        this.timeIntervalJTextField = timeIntervalJTextField

method getTimeIntervalActionJDialog*(this: TimeIntervalActionScriptConditionJPanel): JDialog {.discardable.} =
        return this.timeIntervalActionJDialog

method setTimeIntervalActionJDialog*(this: TimeIntervalActionScriptConditionJPanel, timeIntervalActionJDialog: JDialog) =
        this.timeIntervalActionJDialog = timeIntervalActionJDialog

method initComponents*(this: TimeIntervalActionScriptConditionJPanel) =
        this.timeIntervalActionJDialog = newJDialog()
        this.titleJLabel = newJLabel()
        this.okJButton = newJButton()
        this.jLabel2 = newJLabel()
        this.timeIntervalJTextField = newJTextField()
        this.timeIntervalActionJButton = newJButton()
        this.jLabel1 = newJLabel()
        this.timeIntervalActionJDialog.setMinimumSize(newDimension(250, 150))
        this.titleJLabel.setText("Time Interval Condition Options")
        this.okJButton.setText("OK")
        this.okJButton.addActionListener(newTimeIntervalActionScriptConditionJPanel_Anon_initComponents_1(this))
        this.jLabel2.setText("Time (ms):")
        var timeIntervalActionJDialogLayout: GroupLayout = newGroupLayout(this.timeIntervalActionJDialog.getContentPane())
        this.timeIntervalActionJDialog.getContentPane().setLayout(timeIntervalActionJDialogLayout)
        timeIntervalActionJDialogLayout.setHorizontalGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addGroup(GroupLayout.Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup().addGap(82, 82, 82).addComponent(this.okJButton)).addGroup(GroupLayout.Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup().addGap(32, 32, 32).addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel2).addGap(16, 16, 16).addComponent(this.timeIntervalJTextField, GroupLayout.DEFAULT_SIZE, 85, Short.MAX_VALUE)).addComponent(this.titleJLabel)))).addContainerGap(36, Short.MAX_VALUE)))
        timeIntervalActionJDialogLayout.setVerticalGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.titleJLabel).addGap(20, 20, 20).addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel2).addComponent(this.timeIntervalJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGap(15, 15, 15).addComponent(this.okJButton).addContainerGap()))
        this.setMinimumSize(newDimension(100, 0))
        this.timeIntervalActionJButton.setText("Edit")
        this.timeIntervalActionJButton.addActionListener(newTimeIntervalActionScriptConditionJPanel_Anon_initComponents_2(this))
        this.jLabel1.setText("Time Interval:")
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(this.timeIntervalActionJButton)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.timeIntervalActionJButton)))

method okJButtonActionPerformed*(this: TimeIntervalActionScriptConditionJPanel, evt: ActionEvent) =
        this.update()
        this.getTimeIntervalActionJDialog().setVisible(false)

method timeIntervalActionJButtonActionPerformed*(this: TimeIntervalActionScriptConditionJPanel, evt: ActionEvent) =
        this.getTimeIntervalActionJDialog().setVisible(true)

when declared(newTimeIntervalActionScriptConditionJPanelHook1):
    newTimeIntervalActionScriptConditionJPanelHook1 = proc (timeIntervalActionScriptConditionInterface: TimeIntervalActionScriptConditionInterface): JPanel = newTimeIntervalActionScriptConditionJPanel(timeIntervalActionScriptConditionInterface)

