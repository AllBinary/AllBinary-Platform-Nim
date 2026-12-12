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
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel_Anon_initComponents_1 as KeyboardActionScriptInputJPanel_Anon_initComponents_1Module
export KeyboardActionScriptInputJPanel_Anon_initComponents_1Module
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel_Anon_initComponents_2 as KeyboardActionScriptInputJPanel_Anon_initComponents_2Module
export KeyboardActionScriptInputJPanel_Anon_initComponents_2Module
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel_Anon_initComponents_3 as KeyboardActionScriptInputJPanel_Anon_initComponents_3Module
export KeyboardActionScriptInputJPanel_Anon_initComponents_3Module
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel_Anon_initComponents_4 as KeyboardActionScriptInputJPanel_Anon_initComponents_4Module
export KeyboardActionScriptInputJPanel_Anon_initComponents_4Module
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel_Anon_initComponents_5 as KeyboardActionScriptInputJPanel_Anon_initComponents_5Module
export KeyboardActionScriptInputJPanel_Anon_initComponents_5Module
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel_Anon_initComponents_6 as KeyboardActionScriptInputJPanel_Anon_initComponents_6Module
export KeyboardActionScriptInputJPanel_Anon_initComponents_6Module
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel_Anon_initComponents_7 as KeyboardActionScriptInputJPanel_Anon_initComponents_7Module
export KeyboardActionScriptInputJPanel_Anon_initComponents_7Module
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel_Anon_initComponents_8 as KeyboardActionScriptInputJPanel_Anon_initComponents_8Module
export KeyboardActionScriptInputJPanel_Anon_initComponents_8Module
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel_Anon_initComponents_9 as KeyboardActionScriptInputJPanel_Anon_initComponents_9Module
export KeyboardActionScriptInputJPanel_Anon_initComponents_9Module
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputInterface as KeyboardActionScriptInputInterfaceModule
export KeyboardActionScriptInputInterfaceModule

type
    KeyboardActionScriptInputJPanel* = ref object of JPanel
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        keyActionScriptInputInterface*: KeyboardActionScriptInputInterface
        addKeyJLabel*: JLabel
        delayBetweenJLabel*: JLabel
        delayJTextField*: JTextField
        holdTimeJLabel*: JLabel
        inputAutomationTypeJComboBox*: JComboBox
        inputTypeJLabel*: JLabel
        jLabel1*: JLabel
        jPanel1*: JPanel
        keyActionJButton*: JButton
        keyActionJDialog*: JDialog
        keyIntegerJComboBox*: JComboBox
        keyNameJComboBox*: JComboBox
        normalJRadioButton*: JRadioButton
        okJButton*: JButton
        pressJRadioButton*: JRadioButton
        releaseJRadioButton*: JRadioButton
        sequenceJRadioButton*: JRadioButton
        simultaneousJRadioButton*: JRadioButton
        testJLabel*: JLabel
        textJTextField*: JTextField
        timeJTextField*: JTextField
        titleJLabel*: JLabel

proc newKeyboardActionScriptInputJPanel*(keyActionScriptInputInterface: KeyboardActionScriptInputInterface): KeyboardActionScriptInputJPanel
proc initKeyboardActionScriptInputJPanel*(this: KeyboardActionScriptInputJPanel, keyActionScriptInputInterface: KeyboardActionScriptInputInterface)
method set*(this: KeyboardActionScriptInputJPanel)
method updateInputType*(this: KeyboardActionScriptInputJPanel)
method getSelectedKey*(this: KeyboardActionScriptInputJPanel): int32 {.discardable.}
method updateKeys*(this: KeyboardActionScriptInputJPanel)
method update*(this: KeyboardActionScriptInputJPanel)
method getKeyActionJDialog*(this: KeyboardActionScriptInputJPanel): JDialog {.discardable.}
method setKeyActionJDialog*(this: KeyboardActionScriptInputJPanel, keyActionJDialog: JDialog)
method initComponents*(this: KeyboardActionScriptInputJPanel)
method prependText*(this: KeyboardActionScriptInputJPanel, integer: int32)
method keyIntegerJComboBoxActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent)
method sequenceJRadioButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent)
method simultaneousJRadioButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent)
method keyNameJComboBoxActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent)
method okJButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent)
method keyActionJButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent)
method normalJRadioButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent)
method releaseJRadioButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent)
method pressJRadioButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent)

import org/allbinary/input/KeySingletonFactory as KeySingletonFactoryModule
export KeySingletonFactoryModule
import org/allbinary/input/automation/robot/InputRobot as InputRobotModule
export InputRobotModule
import org/allbinary/input/automation/robot/InputRobotFactory as InputRobotFactoryModule
export InputRobotFactoryModule
import org/allbinary/input/automation/robot/TempInputRobotNames as TempInputRobotNamesModule
export TempInputRobotNamesModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/input/automation/actions/script/condition/processors/input/DefaultComboBoxModel as DefaultComboBoxModelModule
export DefaultComboBoxModelModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyNameDefaultComboBoxModelFactory as KeyNameDefaultComboBoxModelFactoryModule
export KeyNameDefaultComboBoxModelFactoryModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyCharDefaultComboBoxModelFactory as KeyCharDefaultComboBoxModelFactoryModule
export KeyCharDefaultComboBoxModelFactoryModule
import org/allbinary/input/automation/actions/script/condition/processors/input/ComboBoxModel as ComboBoxModelModule
export ComboBoxModelModule


# Java field initializers run after the base initializer
proc initFieldsKeyboardActionScriptInputJPanel(this: KeyboardActionScriptInputJPanel) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initKeyboardActionScriptInputJPanel*(this: KeyboardActionScriptInputJPanel, keyActionScriptInputInterface: KeyboardActionScriptInputInterface) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsKeyboardActionScriptInputJPanel()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.initComponents()
        this.keyActionScriptInputInterface = keyActionScriptInputInterface
        var defaultComboBoxModel: DefaultComboBoxModel = newDefaultComboBoxModel()
        defaultComboBoxModel.addElement(TempInputRobotNames.DX_NAME)
        defaultComboBoxModel.addElement(InputRobot.NAME)
        this.inputAutomationTypeJComboBox.setModel(defaultComboBoxModel)
        this.keyNameJComboBox.setModel(KeyNameDefaultComboBoxModelFactory.getInstance())
        this.keyIntegerJComboBox.setModel(KeyCharDefaultComboBoxModelFactory.getInstance())
        if this.keyActionScriptInputInterface.isNormal():
            this.normalJRadioButton.setSelected(true)
            this.pressJRadioButton.setSelected(false)
            this.releaseJRadioButton.setSelected(false)
            discard
        elif this.keyActionScriptInputInterface.isPress():
            this.normalJRadioButton.setSelected(false)
            this.pressJRadioButton.setSelected(true)
            this.releaseJRadioButton.setSelected(false)
            discard
        elif this.keyActionScriptInputInterface.isRelease():
            this.normalJRadioButton.setSelected(false)
            this.pressJRadioButton.setSelected(false)
            this.releaseJRadioButton.setSelected(true)
        this.set()

proc newKeyboardActionScriptInputJPanel*(keyActionScriptInputInterface: KeyboardActionScriptInputInterface): KeyboardActionScriptInputJPanel =
    result = jnewNamed(KeyboardActionScriptInputJPanel(), "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel")
    initKeyboardActionScriptInputJPanel(result, keyActionScriptInputInterface)

method set*(this: KeyboardActionScriptInputJPanel) =
        var inputTypeComboBoxModel: ComboBoxModel = this.inputAutomationTypeJComboBox.getModel()
        inputTypeComboBoxModel.setSelectedItem(this.keyActionScriptInputInterface.getInputRobotInterface().getName())
        this.textJTextField.setText(this.keyActionScriptInputInterface.getText())
        this.delayJTextField.setText(jstr(this.keyActionScriptInputInterface.getDelayBetweenKeys()))
        this.timeJTextField.setText(jstr(this.keyActionScriptInputInterface.getTime()))
        this.keyActionScriptInputInterface.log()

method updateInputType*(this: KeyboardActionScriptInputJPanel) =
        var comboBoxModel: ComboBoxModel = this.inputAutomationTypeJComboBox.getModel()
        var selectedItem: string = jCastString(comboBoxModel.getSelectedItem())
        if (not StringValidationUtil.getInstance().isEmpty(selectedItem)):
            this.keyActionScriptInputInterface.setInputRobotInterface(InputRobotFactory.getInstance().get(selectedItem))

method getSelectedKey*(this: KeyboardActionScriptInputJPanel): int32 {.discardable.} =
        var comboBoxModel: ComboBoxModel = this.keyNameJComboBox.getModel()
        var selectedItem: string = jCastString(comboBoxModel.getSelectedItem())
        if (not StringValidationUtil.getInstance().isEmpty(selectedItem)):
            return jUnboxInteger(KeySingletonFactory.getHashtable().get(selectedItem))
        return nil

method updateKeys*(this: KeyboardActionScriptInputJPanel) =
        var text: string = this.textJTextField.getText()
        this.keyActionScriptInputInterface.setText(text)

method update*(this: KeyboardActionScriptInputJPanel) =
        this.updateInputType()
        this.updateKeys()
        this.keyActionScriptInputInterface.setTime(jValueOfInt(this.timeJTextField.getText()).intValue())
        this.keyActionScriptInputInterface.log()

method getKeyActionJDialog*(this: KeyboardActionScriptInputJPanel): JDialog {.discardable.} =
        return this.keyActionJDialog

method setKeyActionJDialog*(this: KeyboardActionScriptInputJPanel, keyActionJDialog: JDialog) =
        this.keyActionJDialog = keyActionJDialog

method initComponents*(this: KeyboardActionScriptInputJPanel) =
        this.keyActionJDialog = newJDialog()
        this.titleJLabel = newJLabel()
        this.addKeyJLabel = newJLabel()
        this.keyNameJComboBox = newJComboBox()
        this.timeJTextField = newJTextField()
        this.holdTimeJLabel = newJLabel()
        this.inputAutomationTypeJComboBox = newJComboBox()
        this.inputTypeJLabel = newJLabel()
        this.delayJTextField = newJTextField()
        this.delayBetweenJLabel = newJLabel()
        this.testJLabel = newJLabel()
        this.textJTextField = newJTextField()
        this.pressJRadioButton = newJRadioButton()
        this.releaseJRadioButton = newJRadioButton()
        this.normalJRadioButton = newJRadioButton()
        this.simultaneousJRadioButton = newJRadioButton()
        this.sequenceJRadioButton = newJRadioButton()
        this.jPanel1 = newJPanel()
        this.okJButton = newJButton()
        this.keyIntegerJComboBox = newJComboBox()
        this.keyActionJButton = newJButton()
        this.jLabel1 = newJLabel()
        this.keyActionJDialog.setMinimumSize(newDimension(255, 280))
        this.titleJLabel.setHorizontalAlignment(SwingConstants.CENTER)
        this.titleJLabel.setText("Keyboard Input Options")
        this.addKeyJLabel.setText("Add Key:")
        this.keyNameJComboBox.addActionListener(newKeyboardActionScriptInputJPanel_Anon_initComponents_1(this))
        this.timeJTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        this.holdTimeJLabel.setText("Hold Time (ms):")
        this.inputTypeJLabel.setText("Input Type:")
        this.delayJTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        this.delayBetweenJLabel.setText("Delay Between Keys (ms):")
        this.testJLabel.setText("Text:")
        this.textJTextField.setText(CommonPhoneStrings.getInstance().ZERO)
        this.pressJRadioButton.setText("Press")
        this.pressJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.pressJRadioButton.setMargin(newInsets(0, 0, 0, 0))
        this.pressJRadioButton.addActionListener(newKeyboardActionScriptInputJPanel_Anon_initComponents_2(this))
        this.releaseJRadioButton.setText("Release")
        this.releaseJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.releaseJRadioButton.setMargin(newInsets(0, 0, 0, 0))
        this.releaseJRadioButton.addActionListener(newKeyboardActionScriptInputJPanel_Anon_initComponents_3(this))
        this.normalJRadioButton.setSelected(true)
        this.normalJRadioButton.setText("Normal")
        this.normalJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.normalJRadioButton.setMargin(newInsets(0, 0, 0, 0))
        this.normalJRadioButton.addActionListener(newKeyboardActionScriptInputJPanel_Anon_initComponents_4(this))
        this.simultaneousJRadioButton.setSelected(true)
        this.simultaneousJRadioButton.setText("Simultaneous")
        this.simultaneousJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.simultaneousJRadioButton.setMargin(newInsets(0, 0, 0, 0))
        this.simultaneousJRadioButton.addActionListener(newKeyboardActionScriptInputJPanel_Anon_initComponents_5(this))
        this.sequenceJRadioButton.setText("Sequence")
        this.sequenceJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
        this.sequenceJRadioButton.setMargin(newInsets(0, 0, 0, 0))
        this.sequenceJRadioButton.addActionListener(newKeyboardActionScriptInputJPanel_Anon_initComponents_6(this))
        this.okJButton.setText("OK")
        this.okJButton.setHorizontalTextPosition(SwingConstants.CENTER)
        this.okJButton.addActionListener(newKeyboardActionScriptInputJPanel_Anon_initComponents_7(this))
        this.jPanel1.add(this.okJButton)
        this.keyIntegerJComboBox.addActionListener(newKeyboardActionScriptInputJPanel_Anon_initComponents_8(this))
        var keyActionJDialogLayout: GroupLayout = newGroupLayout(this.keyActionJDialog.getContentPane())
        this.keyActionJDialog.getContentPane().setLayout(keyActionJDialogLayout)
        keyActionJDialogLayout.setHorizontalGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(this.addKeyJLabel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent(this.inputTypeJLabel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.inputAutomationTypeJComboBox, 0, 148, Short.MAX_VALUE).addComponent(this.textJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 148, Short.MAX_VALUE).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.keyNameJComboBox, 0, 101, Short.MAX_VALUE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.keyIntegerJComboBox, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE)))).addComponent(this.testJLabel, GroupLayout.PREFERRED_SIZE, 60, GroupLayout.PREFERRED_SIZE).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.normalJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.pressJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.releaseJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 48, GroupLayout.PREFERRED_SIZE)).addGroup(GroupLayout.Alignment.TRAILING, keyActionJDialogLayout.createSequentialGroup().addComponent(this.holdTimeJLabel).addGap(22, 22, 22).addComponent(this.timeJTextField, GroupLayout.DEFAULT_SIZE, 113, Short.MAX_VALUE)).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.delayBetweenJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 15, Short.MAX_VALUE).addComponent(this.delayJTextField, GroupLayout.PREFERRED_SIZE, 68, GroupLayout.PREFERRED_SIZE)).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.simultaneousJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.sequenceJRadioButton))).addContainerGap()).addComponent(this.titleJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE))
        keyActionJDialogLayout.setVerticalGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.inputTypeJLabel).addComponent(this.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.addKeyJLabel).addComponent(this.keyIntegerJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.keyNameJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.testJLabel).addComponent(this.textJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.pressJRadioButton).addComponent(this.normalJRadioButton).addComponent(this.releaseJRadioButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.holdTimeJLabel).addComponent(this.timeJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.delayBetweenJLabel).addComponent(this.delayJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.simultaneousJRadioButton).addComponent(this.sequenceJRadioButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addContainerGap()))
        this.setMinimumSize(newDimension(100, 0))
        this.keyActionJButton.setText("Edit")
        this.keyActionJButton.addActionListener(newKeyboardActionScriptInputJPanel_Anon_initComponents_9(this))
        this.jLabel1.setText("Key:")
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 49, Short.MAX_VALUE).addComponent(this.keyActionJButton)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.keyActionJButton)))

method prependText*(this: KeyboardActionScriptInputJPanel, integer: int32) =
        if (not jIsNil(integer)):
            var newKey: string = jstr(jstr("&#") & jstr(integer.toString())) & jstr(";")
            this.textJTextField.setText(jstr(newKey) & jstr(this.textJTextField.getText()))

method keyIntegerJComboBoxActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent) =
        this.keyIntegerJComboBox.getSelectedIndex()
        this.keyNameJComboBox.setSelectedIndex(this.keyIntegerJComboBox.getSelectedIndex())

method sequenceJRadioButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent) =
        if this.sequenceJRadioButton.isSelected():
            this.delayJTextField.setText(CommonPhoneStrings.getInstance().ONE)
            this.simultaneousJRadioButton.setSelected(false)

method simultaneousJRadioButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent) =
        if this.simultaneousJRadioButton.isSelected():
            this.delayJTextField.setText(CommonPhoneStrings.getInstance().ZERO)
            this.sequenceJRadioButton.setSelected(false)

method keyNameJComboBoxActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent) =
        var integer: int32 = jUnboxInteger(this.getSelectedKey())
        this.prependText(integer)
        this.keyIntegerJComboBox.setSelectedIndex(this.keyNameJComboBox.getSelectedIndex())

method okJButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent) =
        try:
            this.update()
            this.getKeyActionJDialog().setVisible(false)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okButtonActionPerformed", e)

method keyActionJButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent) =
        this.getKeyActionJDialog().setVisible(true)

method normalJRadioButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent) =
        if this.normalJRadioButton.isSelected():
            this.keyActionScriptInputInterface.setNormal()
            this.pressJRadioButton.setSelected(false)
            this.releaseJRadioButton.setSelected(false)

method releaseJRadioButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent) =
        if this.releaseJRadioButton.isSelected():
            this.keyActionScriptInputInterface.setRelease(true)
            this.keyActionScriptInputInterface.setPress(false)
            this.pressJRadioButton.setSelected(false)
            this.normalJRadioButton.setSelected(false)

method pressJRadioButtonActionPerformed*(this: KeyboardActionScriptInputJPanel, evt: ActionEvent) =
        if this.pressJRadioButton.isSelected():
            this.keyActionScriptInputInterface.setPress(true)
            this.keyActionScriptInputInterface.setRelease(false)
            this.releaseJRadioButton.setSelected(false)
            this.normalJRadioButton.setSelected(false)

when declared(newKeyboardActionScriptInputJPanelHook1):
    newKeyboardActionScriptInputJPanelHook1 = proc (keyActionScriptInputInterface: KeyboardActionScriptInputInterface): JPanel = newKeyboardActionScriptInputJPanel(keyActionScriptInputInterface)

