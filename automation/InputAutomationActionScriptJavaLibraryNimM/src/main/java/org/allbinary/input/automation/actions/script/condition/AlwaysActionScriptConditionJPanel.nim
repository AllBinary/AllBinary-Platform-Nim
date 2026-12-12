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
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptConditionJPanel_Anon_initComponents_1 as AlwaysActionScriptConditionJPanel_Anon_initComponents_1Module
export AlwaysActionScriptConditionJPanel_Anon_initComponents_1Module
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptConditionJPanel_Anon_initComponents_2 as AlwaysActionScriptConditionJPanel_Anon_initComponents_2Module
export AlwaysActionScriptConditionJPanel_Anon_initComponents_2Module
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptConditionInterface as AlwaysActionScriptConditionInterfaceModule
export AlwaysActionScriptConditionInterfaceModule

type
    AlwaysActionScriptConditionJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        alwaysActionScriptConditionInterface*: AlwaysActionScriptConditionInterface
        alwaysActionJButton*: JButton
        alwaysActionJDialog*: JDialog
        alwaysJComboBox*: JComboBox
        jLabel1*: JLabel
        jLabel2*: JLabel
        okJButton*: JButton
        titleJLabel*: JLabel

proc newAlwaysActionScriptConditionJPanel*(alwaysActionScriptConditionInterface: AlwaysActionScriptConditionInterface): AlwaysActionScriptConditionJPanel
proc initAlwaysActionScriptConditionJPanel*(this: AlwaysActionScriptConditionJPanel, alwaysActionScriptConditionInterface: AlwaysActionScriptConditionInterface)
method set*(this: AlwaysActionScriptConditionJPanel)
method update*(this: AlwaysActionScriptConditionJPanel)
method getAlwaysActionJDialog*(this: AlwaysActionScriptConditionJPanel): JDialog {.discardable.}
method setAlwaysActionJDialog*(this: AlwaysActionScriptConditionJPanel, alwaysActionJDialog: JDialog)
method initComponents*(this: AlwaysActionScriptConditionJPanel)
method okJButtonActionPerformed*(this: AlwaysActionScriptConditionJPanel, evt: ActionEvent)
method alwaysActionJButtonActionPerformed*(this: AlwaysActionScriptConditionJPanel, evt: ActionEvent)



# Java field initializers run after the base initializer
proc initFieldsAlwaysActionScriptConditionJPanel(this: AlwaysActionScriptConditionJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    discard

proc initAlwaysActionScriptConditionJPanel*(this: AlwaysActionScriptConditionJPanel, alwaysActionScriptConditionInterface: AlwaysActionScriptConditionInterface) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsAlwaysActionScriptConditionJPanel()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.initComponents()
        this.alwaysActionScriptConditionInterface = alwaysActionScriptConditionInterface
        this.set()

proc newAlwaysActionScriptConditionJPanel*(alwaysActionScriptConditionInterface: AlwaysActionScriptConditionInterface): AlwaysActionScriptConditionJPanel =
    result = jnewNamed(AlwaysActionScriptConditionJPanel(), "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel")
    initAlwaysActionScriptConditionJPanel(result, alwaysActionScriptConditionInterface)

method set*(this: AlwaysActionScriptConditionJPanel) =
        if this.alwaysActionScriptConditionInterface.isIsOn():
            this.alwaysJComboBox.setSelectedIndex(0)
            discard
        else:
            this.alwaysJComboBox.setSelectedIndex(1)
        this.alwaysActionScriptConditionInterface.log()

method update*(this: AlwaysActionScriptConditionJPanel) =
        if this.alwaysJComboBox.getSelectedIndex() == 0:
            this.alwaysActionScriptConditionInterface.setIsOn(true)
            discard
        else:
            this.alwaysActionScriptConditionInterface.setIsOn(false)
        this.alwaysActionScriptConditionInterface.log()

method getAlwaysActionJDialog*(this: AlwaysActionScriptConditionJPanel): JDialog {.discardable.} =
        return this.alwaysActionJDialog

method setAlwaysActionJDialog*(this: AlwaysActionScriptConditionJPanel, alwaysActionJDialog: JDialog) =
        this.alwaysActionJDialog = alwaysActionJDialog

method initComponents*(this: AlwaysActionScriptConditionJPanel) =
        this.alwaysActionJDialog = newJDialog()
        this.titleJLabel = newJLabel()
        this.okJButton = newJButton()
        this.jLabel2 = newJLabel()
        this.alwaysJComboBox = newJComboBox()
        this.alwaysActionJButton = newJButton()
        this.jLabel1 = newJLabel()
        this.alwaysActionJDialog.setMinimumSize(newDimension(250, 150))
        this.titleJLabel.setText("Always Condition Options")
        this.okJButton.setText("OK")
        this.okJButton.addActionListener(newAlwaysActionScriptConditionJPanel_Anon_initComponents_1(this))
        this.jLabel2.setText("On:")
        this.alwaysJComboBox.setModel(newDefaultComboBoxModel(newJArrayFrom[string](["true", "false"])))
        var alwaysActionJDialogLayout: GroupLayout = newGroupLayout(this.alwaysActionJDialog.getContentPane())
        this.alwaysActionJDialog.getContentPane().setLayout(alwaysActionJDialogLayout)
        alwaysActionJDialogLayout.setHorizontalGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGap(47, 47, 47).addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addGroup(GroupLayout.Alignment.TRAILING, alwaysActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel2).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(this.alwaysJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addComponent(this.titleJLabel))).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGap(79, 79, 79).addComponent(this.okJButton))).addContainerGap(45, Short.MAX_VALUE)))
        alwaysActionJDialogLayout.setVerticalGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.titleJLabel).addGap(20, 20, 20).addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.alwaysJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel2)).addGap(15, 15, 15).addComponent(this.okJButton).addContainerGap()))
        this.setMinimumSize(newDimension(100, 0))
        this.alwaysActionJButton.setText("Edit")
        this.alwaysActionJButton.addActionListener(newAlwaysActionScriptConditionJPanel_Anon_initComponents_2(this))
        this.jLabel1.setText("Always:")
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 33, Short.MAX_VALUE).addComponent(this.alwaysActionJButton)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.alwaysActionJButton)))

method okJButtonActionPerformed*(this: AlwaysActionScriptConditionJPanel, evt: ActionEvent) =
        this.update()
        this.getAlwaysActionJDialog().setVisible(false)

method alwaysActionJButtonActionPerformed*(this: AlwaysActionScriptConditionJPanel, evt: ActionEvent) =
        this.getAlwaysActionJDialog().setVisible(true)

when declared(newAlwaysActionScriptConditionJPanelHook1):
    newAlwaysActionScriptConditionJPanelHook1 = proc (alwaysActionScriptConditionInterface: AlwaysActionScriptConditionInterface): JPanel = newAlwaysActionScriptConditionJPanel(alwaysActionScriptConditionInterface)

