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
# package org.allbinary.input.automation

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameModule
export InputAutomationJFrameModule

type
    InputAutomationJFrame_Anon_initComponents_10* = ref object of ActionListener
        jouter*: InputAutomationJFrame

proc newInputAutomationJFrame_Anon_initComponents_10*(jouter: InputAutomationJFrame): InputAutomationJFrame_Anon_initComponents_10
proc initInputAutomationJFrame_Anon_initComponents_10*(this: InputAutomationJFrame_Anon_initComponents_10, jouter: InputAutomationJFrame)
method actionPerformed*(this: InputAutomationJFrame_Anon_initComponents_10, evt: ActionEvent)

import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationJFrame_Anon_initComponents_10(this: InputAutomationJFrame_Anon_initComponents_10) =
    
    discard

proc initInputAutomationJFrame_Anon_initComponents_10*(this: InputAutomationJFrame_Anon_initComponents_10, jouter: InputAutomationJFrame) =
        this.initFieldsInputAutomationJFrame_Anon_initComponents_10()
        this.jouter = jouter

proc newInputAutomationJFrame_Anon_initComponents_10*(jouter: InputAutomationJFrame): InputAutomationJFrame_Anon_initComponents_10 =
    result = jnewNamed(InputAutomationJFrame_Anon_initComponents_10(), "org.allbinary.input.automation.InputAutomationJFrame_Anon_initComponents_10")
    initInputAutomationJFrame_Anon_initComponents_10(result, jouter)

method actionPerformed*(this: InputAutomationJFrame_Anon_initComponents_10, evt: ActionEvent) =
        this.jouter.subscriptionJMenuItemActionPerformed(evt)

