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
import java/util/Set as SetModule
export SetModule
import org/allbinary/input/automation/actions/script/condition/processors/input/DefaultComboBoxModel as DefaultComboBoxModelModule
export DefaultComboBoxModelModule

type
    InputAutomationTypeDefaultComboBoxModelFactory* = ref object of JObject

proc newInputAutomationTypeDefaultComboBoxModelFactory*(): InputAutomationTypeDefaultComboBoxModelFactory
proc initInputAutomationTypeDefaultComboBoxModelFactory*(this: InputAutomationTypeDefaultComboBoxModelFactory)
proc getInstance*(t: typedesc[InputAutomationTypeDefaultComboBoxModelFactory]): DefaultComboBoxModel {.discardable.}

import org/allbinary/input/automation/robot/InputRobotFactory as InputRobotFactoryModule
export InputRobotFactoryModule


proc initInputAutomationTypeDefaultComboBoxModelFactory*(this: InputAutomationTypeDefaultComboBoxModelFactory) =
        discard
        discard

proc newInputAutomationTypeDefaultComboBoxModelFactory*(): InputAutomationTypeDefaultComboBoxModelFactory =
    result = jnewNamed(InputAutomationTypeDefaultComboBoxModelFactory(), "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeDefaultComboBoxModelFactory")
    initInputAutomationTypeDefaultComboBoxModelFactory(result)

proc getInstance*(t: typedesc[InputAutomationTypeDefaultComboBoxModelFactory]): DefaultComboBoxModel {.discardable.} =
        var defaultComboBoxModel: DefaultComboBoxModel = newDefaultComboBoxModel()
        var set: Set = InputRobotFactory.getInstance().get().keySet()
        let nameArray: JArray[JObject] = set.toArray()
        let size: int32 = nameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                defaultComboBoxModel.addElement(jCastString(nameArray[index]))
        return defaultComboBoxModel

when defined(jStaticCheck):
    proc jStaticCheckInputAutomationTypeDefaultComboBoxModelFactory() {.used.} =
        discard InputAutomationTypeDefaultComboBoxModelFactory.getInstance()


