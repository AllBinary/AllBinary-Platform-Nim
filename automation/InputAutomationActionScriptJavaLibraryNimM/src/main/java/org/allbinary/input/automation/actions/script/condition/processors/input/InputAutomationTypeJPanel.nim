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
import java/lang/Short as ShortModule
export ShortModule

type
    InputAutomationTypeJPanel* = ref object of JPanel
        inputAutomationTypeJComboBox*: JComboBox
        jLabel1*: JLabel

proc newInputAutomationTypeJPanel*(): InputAutomationTypeJPanel
proc initInputAutomationTypeJPanel*(this: InputAutomationTypeJPanel)
method getInputAutomationTypeJComboBox*(this: InputAutomationTypeJPanel): JComboBox {.discardable.}
method setInputAutomationTypeJComboBox*(this: InputAutomationTypeJPanel, inputAutomationTypeJComboBox: JComboBox)
method initComponents*(this: InputAutomationTypeJPanel)



# Java field initializers run after the base initializer
proc initFieldsInputAutomationTypeJPanel(this: InputAutomationTypeJPanel) =
    
    
    discard

proc initInputAutomationTypeJPanel*(this: InputAutomationTypeJPanel) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsInputAutomationTypeJPanel()
        this.initComponents()

proc newInputAutomationTypeJPanel*(): InputAutomationTypeJPanel =
    result = jnewNamed(InputAutomationTypeJPanel(), "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeJPanel")
    initInputAutomationTypeJPanel(result)

method getInputAutomationTypeJComboBox*(this: InputAutomationTypeJPanel): JComboBox {.discardable.} =
        return this.inputAutomationTypeJComboBox

method setInputAutomationTypeJComboBox*(this: InputAutomationTypeJPanel, inputAutomationTypeJComboBox: JComboBox) =
        this.inputAutomationTypeJComboBox = inputAutomationTypeJComboBox

method initComponents*(this: InputAutomationTypeJPanel) =
        this.inputAutomationTypeJComboBox = newJComboBox()
        this.jLabel1 = newJLabel()
        this.inputAutomationTypeJComboBox.setModel(newDefaultComboBoxModel(newJArrayFrom[string](["DirectX", "DirectX 8", "Low Level", "Java Robot"])))
        this.jLabel1.setText("Input Type:")
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.inputAutomationTypeJComboBox, 0, 98, Short.MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)))

when declared(newInputAutomationTypeJPanelHook0):
    newInputAutomationTypeJPanelHook0 = proc (): JPanel = newInputAutomationTypeJPanel()

