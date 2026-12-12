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
# package org.allbinary.input.automation.actions.script.condition.processors.input

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Short as ShortModule
export ShortModule
import java/awt/event/InputEvent as InputEventModule
export InputEventModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/Insets as InsetsModule
export InsetsModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputJPanel_Anon_initComponents_1 as MouseActionScriptInputJPanel_Anon_initComponents_1Module
export MouseActionScriptInputJPanel_Anon_initComponents_1Module
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputJPanel_Anon_initComponents_2 as MouseActionScriptInputJPanel_Anon_initComponents_2Module
export MouseActionScriptInputJPanel_Anon_initComponents_2Module
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputJPanel_Anon_initComponents_3 as MouseActionScriptInputJPanel_Anon_initComponents_3Module
export MouseActionScriptInputJPanel_Anon_initComponents_3Module
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputInterface as MouseActionScriptInputInterfaceModule
export MouseActionScriptInputInterfaceModule

type
    MouseActionScriptInputJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        mouseActionScriptInputInterface*: MouseActionScriptInputInterface
        button1JCheckBox*: JCheckBox
        button2JCheckBox*: JCheckBox
        inputAutomationTypeJComboBox*: JComboBox
        inputTypeJLabel*: JLabel
        jLabel1*: JLabel
        jLabel2*: JLabel
        jLabel3*: JLabel
        jLabel4*: JLabel
        jLabel5*: JLabel
        jLabel6*: JLabel
        mouseActionJButton*: JButton
        mouseActionJDialog*: JDialog
        mouseDelayJTextField*: JTextField
        mouseXJTextField*: JTextField
        mouseYJTextField*: JTextField
        okJButton*: JButton
        titleJLabel*: JLabel

proc newMouseActionScriptInputJPanel*(mouseActionScriptInputInterface: MouseActionScriptInputInterface): MouseActionScriptInputJPanel
proc initMouseActionScriptInputJPanel*(this: MouseActionScriptInputJPanel, mouseActionScriptInputInterface: MouseActionScriptInputInterface)
method set*(this: MouseActionScriptInputJPanel)
method updateInputType*(this: MouseActionScriptInputJPanel)
method update*(this: MouseActionScriptInputJPanel)
method getMouseActionJDialog*(this: MouseActionScriptInputJPanel): JDialog {.discardable.}
method setMouseActionJDialog*(this: MouseActionScriptInputJPanel, mouseActionJDialog: JDialog)
method initComponents*(this: MouseActionScriptInputJPanel)
method button2JCheckBoxActionPerformed*(this: MouseActionScriptInputJPanel, evt: ActionEvent)
method okJButtonActionPerformed*(this: MouseActionScriptInputJPanel, evt: ActionEvent)
method mouseActionJButtonActionPerformed*(this: MouseActionScriptInputJPanel, evt: ActionEvent)

import org/allbinary/input/automation/robot/InputRobot as InputRobotModule
export InputRobotModule
import org/allbinary/input/automation/robot/InputRobotFactory as InputRobotFactoryModule
export InputRobotFactoryModule
import org/allbinary/input/automation/robot/TempInputRobotNames as TempInputRobotNamesModule
export TempInputRobotNamesModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/input/automation/actions/script/condition/processors/input/DefaultComboBoxModel as DefaultComboBoxModelModule
export DefaultComboBoxModelModule
import org/allbinary/input/automation/actions/script/condition/processors/input/ComboBoxModel as ComboBoxModelModule
export ComboBoxModelModule


# Java field initializers run after the base initializer
proc initFieldsMouseActionScriptInputJPanel(this: MouseActionScriptInputJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initMouseActionScriptInputJPanel*(this: MouseActionScriptInputJPanel, mouseActionScriptInputInterface: MouseActionScriptInputInterface) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsMouseActionScriptInputJPanel()
        this.logUtil.putF(jstr(CommonLabels.getInstance().START) & jstr(mouseActionScriptInputInterface), this, this.commonStrings.CONSTRUCTOR)
        this.initComponents()
        this.mouseActionScriptInputInterface = mouseActionScriptInputInterface
        let defaultComboBoxModel: DefaultComboBoxModel = newDefaultComboBoxModel()
        defaultComboBoxModel.addElement(TempInputRobotNames.LOW_NAME)
        defaultComboBoxModel.addElement(TempInputRobotNames.SYS_NAME)
        defaultComboBoxModel.addElement(InputRobot.NAME)
        this.inputAutomationTypeJComboBox.setModel(defaultComboBoxModel)
        this.set()

proc newMouseActionScriptInputJPanel*(mouseActionScriptInputInterface: MouseActionScriptInputInterface): MouseActionScriptInputJPanel =
    result = jnewNamed(MouseActionScriptInputJPanel(), "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel")
    initMouseActionScriptInputJPanel(result, mouseActionScriptInputInterface)

method set*(this: MouseActionScriptInputJPanel) =
        let inputTypeComboBoxModel: ComboBoxModel = this.inputAutomationTypeJComboBox.getModel()
        inputTypeComboBoxModel.setSelectedItem(this.mouseActionScriptInputInterface.getInputRobotInterface().getName())
        if (this.mouseActionScriptInputInterface.getButtonClicks() and InputEvent.BUTTON1_MASK) != 0:
            this.button1JCheckBox.setSelected(true)
            discard
        else:
            this.button1JCheckBox.setSelected(false)
        if (this.mouseActionScriptInputInterface.getButtonClicks() and InputEvent.BUTTON2_MASK) != 0:
            this.button2JCheckBox.setSelected(true)
            discard
        else:
            this.button2JCheckBox.setSelected(false)
        this.mouseDelayJTextField.setText(jstr(this.mouseActionScriptInputInterface.getTime()))
        this.mouseXJTextField.setText(jstr(this.mouseActionScriptInputInterface.getPoint().x))
        this.mouseYJTextField.setText(jstr(this.mouseActionScriptInputInterface.getPoint().y))
        this.mouseActionScriptInputInterface.log()

method updateInputType*(this: MouseActionScriptInputJPanel) =
        let comboBoxModel: ComboBoxModel = this.inputAutomationTypeJComboBox.getModel()
        let selectedItem: string = jCastString(comboBoxModel.getSelectedItem())
        if (not StringValidationUtil.getInstance().isEmpty(selectedItem)):
            this.mouseActionScriptInputInterface.setInputRobotInterface(InputRobotFactory.getInstance().get(selectedItem))

method update*(this: MouseActionScriptInputJPanel) =
        this.updateInputType()
        this.mouseActionScriptInputInterface.setTime(jValueOfInt(this.mouseDelayJTextField.getText()))
        this.logUtil.putF(jstr("Button State: ") & jstr(this.mouseActionScriptInputInterface.getButtonClicks()), this, "update")
        if this.button1JCheckBox.isSelected():
            if (this.mouseActionScriptInputInterface.getButtonClicks() and InputEvent.BUTTON1_MASK) == 0:
                this.mouseActionScriptInputInterface.setButtonClicks(this.mouseActionScriptInputInterface.getButtonClicks() or InputEvent.BUTTON1_MASK)
                this.logUtil.putF(jstr("Button 1 Selected: ") & jstr(this.mouseActionScriptInputInterface.getButtonClicks()), this, "update")
        else:
            if (this.mouseActionScriptInputInterface.getButtonClicks() and InputEvent.BUTTON1_MASK) != 0:
                this.mouseActionScriptInputInterface.setButtonClicks(this.mouseActionScriptInputInterface.getButtonClicks() xor InputEvent.BUTTON1_MASK)
                this.logUtil.putF(jstr("Button 1 Deselected: ") & jstr(this.mouseActionScriptInputInterface.getButtonClicks()), this, "update")
        if this.button2JCheckBox.isSelected():
            if (this.mouseActionScriptInputInterface.getButtonClicks() and InputEvent.BUTTON2_MASK) == 0:
                this.mouseActionScriptInputInterface.setButtonClicks(this.mouseActionScriptInputInterface.getButtonClicks() or InputEvent.BUTTON2_MASK)
                this.logUtil.putF(jstr("Button 2 Selected: ") & jstr(this.mouseActionScriptInputInterface.getButtonClicks()), this, "update")
        else:
            if (this.mouseActionScriptInputInterface.getButtonClicks() and InputEvent.BUTTON2_MASK) != 0:
                this.mouseActionScriptInputInterface.setButtonClicks(this.mouseActionScriptInputInterface.getButtonClicks() xor InputEvent.BUTTON2_MASK)
                this.logUtil.putF(jstr("Button 2 Deselected: ") & jstr(this.mouseActionScriptInputInterface.getButtonClicks()), this, "update")
        var mouseXString: string = this.mouseXJTextField.getText()
        if (not StringValidationUtil.getInstance().isEmpty(mouseXString)) and StringValidationUtil.getInstance().isNumber(mouseXString):
            this.mouseActionScriptInputInterface.getPoint().x = jParseInt(mouseXString)
        var mouseYString: string = this.mouseYJTextField.getText()
        if (not StringValidationUtil.getInstance().isEmpty(mouseYString)) and StringValidationUtil.getInstance().isNumber(mouseYString):
            this.mouseActionScriptInputInterface.getPoint().y = jParseInt(mouseYString)
        this.mouseActionScriptInputInterface.log()

method getMouseActionJDialog*(this: MouseActionScriptInputJPanel): JDialog {.discardable.} =
        return this.mouseActionJDialog

method setMouseActionJDialog*(this: MouseActionScriptInputJPanel, mouseActionJDialog: JDialog) =
        this.mouseActionJDialog = mouseActionJDialog

method initComponents*(this: MouseActionScriptInputJPanel) =
        this.mouseActionJDialog = newJDialog()
        this.titleJLabel = newJLabel()
        this.okJButton = newJButton()
        this.jLabel2 = newJLabel()
        this.jLabel3 = newJLabel()
        this.button1JCheckBox = newJCheckBox()
        this.button2JCheckBox = newJCheckBox()
        this.jLabel4 = newJLabel()
        this.mouseXJTextField = newJTextField()
        this.jLabel5 = newJLabel()
        this.mouseYJTextField = newJTextField()
        this.inputTypeJLabel = newJLabel()
        this.inputAutomationTypeJComboBox = newJComboBox()
        this.jLabel6 = newJLabel()
        this.mouseDelayJTextField = newJTextField()
        this.mouseActionJButton = newJButton()
        this.jLabel1 = newJLabel()
        this.mouseActionJDialog.setMinimumSize(newDimension(275, 185))
        this.titleJLabel.setText("Mouse Input Options")
        this.okJButton.setText("OK")
        this.okJButton.addActionListener(newMouseActionScriptInputJPanel_Anon_initComponents_1(this))
        this.jLabel2.setText("Buttons:")
        this.jLabel3.setText("Move To:")
        this.button1JCheckBox.setText(CommonPhoneStrings.getInstance().ONE)
        this.button1JCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.button1JCheckBox.setMargin(newInsets(0, 0, 0, 0))
        this.button2JCheckBox.setText(CommonPhoneStrings.getInstance().TWO)
        this.button2JCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.button2JCheckBox.setMargin(newInsets(0, 0, 0, 0))
        this.button2JCheckBox.addActionListener(newMouseActionScriptInputJPanel_Anon_initComponents_2(this))
        this.jLabel4.setText("x:")
        this.mouseXJTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        this.jLabel5.setText("y:")
        this.mouseYJTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        this.inputTypeJLabel.setText("Input Type:")
        this.jLabel6.setText("Delay:")
        this.mouseDelayJTextField.setText("100")
        var mouseActionJDialogLayout: GroupLayout = newGroupLayout(this.mouseActionJDialog.getContentPane())
        this.mouseActionJDialog.getContentPane().setLayout(mouseActionJDialogLayout)
        mouseActionJDialogLayout.setHorizontalGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.inputTypeJLabel).addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel2).addGap(25, 25, 25)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel3).addComponent(this.jLabel6)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED))).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.mouseDelayJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 154, Short.MAX_VALUE).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addGap(45, 45, 45)).addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.inputAutomationTypeJComboBox, 0, 154, Short.MAX_VALUE)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.button1JCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.button2JCheckBox)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.okJButton)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel4).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 5, Short.MAX_VALUE).addComponent(this.mouseXJTextField, GroupLayout.PREFERRED_SIZE, 59, GroupLayout.PREFERRED_SIZE))).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel5).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.mouseYJTextField, GroupLayout.DEFAULT_SIZE, 62, Short.MAX_VALUE))))).addContainerGap()))
        mouseActionJDialogLayout.setVerticalGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.inputTypeJLabel).addComponent(this.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel2, GroupLayout.PREFERRED_SIZE, 15, GroupLayout.PREFERRED_SIZE).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.button1JCheckBox).addComponent(this.button2JCheckBox))).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel6).addComponent(this.mouseDelayJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel3).addComponent(this.jLabel4).addComponent(this.jLabel5).addComponent(this.mouseYJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.mouseXJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(this.okJButton).addContainerGap()))
        this.setMinimumSize(newDimension(100, 0))
        this.mouseActionJButton.setText("Edit")
        this.mouseActionJButton.addActionListener(newMouseActionScriptInputJPanel_Anon_initComponents_3(this))
        this.jLabel1.setText("Mouse:")
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 36, Short.MAX_VALUE).addComponent(this.mouseActionJButton)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.mouseActionJButton)))

method button2JCheckBoxActionPerformed*(this: MouseActionScriptInputJPanel, evt: ActionEvent) =
        discard

method okJButtonActionPerformed*(this: MouseActionScriptInputJPanel, evt: ActionEvent) =
        try:
            this.update()
            this.getMouseActionJDialog().setVisible(false)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okButtonActionPerformed", e)

method mouseActionJButtonActionPerformed*(this: MouseActionScriptInputJPanel, evt: ActionEvent) =
        this.getMouseActionJDialog().setVisible(true)

when declared(newMouseActionScriptInputJPanelHook1):
    newMouseActionScriptInputJPanelHook1 = proc (mouseActionScriptInputInterface: MouseActionScriptInputInterface): JPanel = newMouseActionScriptInputJPanel(mouseActionScriptInputInterface)

