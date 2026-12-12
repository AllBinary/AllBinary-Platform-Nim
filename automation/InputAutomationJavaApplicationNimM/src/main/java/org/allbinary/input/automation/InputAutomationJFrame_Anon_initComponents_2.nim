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
import java/awt/event/FocusAdapter as FocusAdapterModule
export FocusAdapterModule
import java/awt/event/FocusEvent as FocusEventModule
export FocusEventModule
import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameModule
export InputAutomationJFrameModule

type
    InputAutomationJFrame_Anon_initComponents_2* = ref object of FocusAdapter
        jouter*: InputAutomationJFrame

proc newInputAutomationJFrame_Anon_initComponents_2*(jouter: InputAutomationJFrame): InputAutomationJFrame_Anon_initComponents_2
proc initInputAutomationJFrame_Anon_initComponents_2*(this: InputAutomationJFrame_Anon_initComponents_2, jouter: InputAutomationJFrame)
method focusGained*(this: InputAutomationJFrame_Anon_initComponents_2, evt: FocusEvent)
method focusLost*(this: InputAutomationJFrame_Anon_initComponents_2, evt: FocusEvent)

import org/allbinary/input/automation/InputAutomationJFrame as InputAutomationJFrameOuterModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationJFrame_Anon_initComponents_2(this: InputAutomationJFrame_Anon_initComponents_2) =
    
    discard

proc initInputAutomationJFrame_Anon_initComponents_2*(this: InputAutomationJFrame_Anon_initComponents_2, jouter: InputAutomationJFrame) =
        when declared(initFocusAdapter): initFocusAdapter(this)
        this.initFieldsInputAutomationJFrame_Anon_initComponents_2()
        this.jouter = jouter

proc newInputAutomationJFrame_Anon_initComponents_2*(jouter: InputAutomationJFrame): InputAutomationJFrame_Anon_initComponents_2 =
    result = jnewNamed(InputAutomationJFrame_Anon_initComponents_2(), "org.allbinary.input.automation.InputAutomationJFrame_Anon_initComponents_2")
    initInputAutomationJFrame_Anon_initComponents_2(result, jouter)

method focusGained*(this: InputAutomationJFrame_Anon_initComponents_2, evt: FocusEvent) =
        this.jouter.formFocusGained(evt)

method focusLost*(this: InputAutomationJFrame_Anon_initComponents_2, evt: FocusEvent) =
        this.jouter.formFocusLost(evt)

when declared(newInputAutomationJFrame_Anon_initComponents_2Hook1):
    newInputAutomationJFrame_Anon_initComponents_2Hook1 = proc (jouter: InputAutomationJFrame): FocusAdapter = newInputAutomationJFrame_Anon_initComponents_2(jouter)

