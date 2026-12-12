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
import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameModule
export InputAutomationJFrameModule

type
    InputAutomationJFrame_Anon_initComponents_3* = ref object of ListSelectionListener
        jouter*: InputAutomationJFrame

proc newInputAutomationJFrame_Anon_initComponents_3*(jouter: InputAutomationJFrame): InputAutomationJFrame_Anon_initComponents_3
proc initInputAutomationJFrame_Anon_initComponents_3*(this: InputAutomationJFrame_Anon_initComponents_3, jouter: InputAutomationJFrame)
method valueChanged*(this: InputAutomationJFrame_Anon_initComponents_3, evt: ListSelectionEvent)

import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationJFrame_Anon_initComponents_3(this: InputAutomationJFrame_Anon_initComponents_3) =
    
    discard

proc initInputAutomationJFrame_Anon_initComponents_3*(this: InputAutomationJFrame_Anon_initComponents_3, jouter: InputAutomationJFrame) =
        this.initFieldsInputAutomationJFrame_Anon_initComponents_3()
        this.jouter = jouter

proc newInputAutomationJFrame_Anon_initComponents_3*(jouter: InputAutomationJFrame): InputAutomationJFrame_Anon_initComponents_3 =
    result = jnewNamed(InputAutomationJFrame_Anon_initComponents_3(), "org.allbinary.input.automation.InputAutomationJFrame_Anon_initComponents_3")
    initInputAutomationJFrame_Anon_initComponents_3(result, jouter)

method valueChanged*(this: InputAutomationJFrame_Anon_initComponents_3, evt: ListSelectionEvent) =
        this.jouter.inputAutomationModuleJListValueChanged(evt)

