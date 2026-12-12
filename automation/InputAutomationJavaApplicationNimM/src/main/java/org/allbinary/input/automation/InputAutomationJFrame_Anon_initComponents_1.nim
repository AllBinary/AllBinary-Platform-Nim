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
import java/awt/event/WindowEvent as WindowEventModule
export WindowEventModule
import java/awt/event/WindowFocusListener as WindowFocusListenerModule
export WindowFocusListenerModule
import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameModule
export InputAutomationJFrameModule

type
    InputAutomationJFrame_Anon_initComponents_1* = ref object of WindowFocusListener
        jouter*: InputAutomationJFrame

proc newInputAutomationJFrame_Anon_initComponents_1*(jouter: InputAutomationJFrame): InputAutomationJFrame_Anon_initComponents_1
proc initInputAutomationJFrame_Anon_initComponents_1*(this: InputAutomationJFrame_Anon_initComponents_1, jouter: InputAutomationJFrame)
method windowGainedFocus*(this: InputAutomationJFrame_Anon_initComponents_1, evt: WindowEvent)
method windowLostFocus*(this: InputAutomationJFrame_Anon_initComponents_1, evt: WindowEvent)

import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationJFrame_Anon_initComponents_1(this: InputAutomationJFrame_Anon_initComponents_1) =
    
    discard

proc initInputAutomationJFrame_Anon_initComponents_1*(this: InputAutomationJFrame_Anon_initComponents_1, jouter: InputAutomationJFrame) =
        this.initFieldsInputAutomationJFrame_Anon_initComponents_1()
        this.jouter = jouter

proc newInputAutomationJFrame_Anon_initComponents_1*(jouter: InputAutomationJFrame): InputAutomationJFrame_Anon_initComponents_1 =
    result = jnewNamed(InputAutomationJFrame_Anon_initComponents_1(), "org.allbinary.input.automation.InputAutomationJFrame_Anon_initComponents_1")
    initInputAutomationJFrame_Anon_initComponents_1(result, jouter)

method windowGainedFocus*(this: InputAutomationJFrame_Anon_initComponents_1, evt: WindowEvent) =
        this.jouter.formWindowGainedFocus(evt)

method windowLostFocus*(this: InputAutomationJFrame_Anon_initComponents_1, evt: WindowEvent) =
        this.jouter.formWindowLostFocus(evt)

