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
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/actions/script/condition/processors/input/ProfileActionScriptInputInterface as ProfileActionScriptInputInterfaceModule
export ProfileActionScriptInputInterfaceModule

type
    ProfileActionScriptInputFactory* = ref object of JObject

proc newProfileActionScriptInputFactory*(): ProfileActionScriptInputFactory
proc initProfileActionScriptInputFactory*(this: ProfileActionScriptInputFactory)
proc getInstance*(t: typedesc[ProfileActionScriptInputFactory], node: Node): ProfileActionScriptInputInterface {.discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputData as KeyboardActionScriptInputDataModule
export KeyboardActionScriptInputDataModule
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputData as MouseActionScriptInputDataModule
export MouseActionScriptInputDataModule
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInput as MouseActionScriptInputModule
export MouseActionScriptInputModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInput as KeyboardActionScriptInputModule
export KeyboardActionScriptInputModule


proc initProfileActionScriptInputFactory*(this: ProfileActionScriptInputFactory) =
        discard
        discard

proc newProfileActionScriptInputFactory*(): ProfileActionScriptInputFactory =
    result = jnewNamed(ProfileActionScriptInputFactory(), "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory")
    initProfileActionScriptInputFactory(result)

proc getInstance*(t: typedesc[ProfileActionScriptInputFactory], node: Node): ProfileActionScriptInputInterface {.discardable.} =
        var profileActionScriptInputInterface: ProfileActionScriptInputInterface = nil
        if (not jIsNil(DomSearchHelper.getNodeNoThrow(KeyboardActionScriptInputData.NAME, node.getChildNodes()))):
            profileActionScriptInputInterface = newKeyboardActionScriptInput(node)
            discard
        elif (not jIsNil(DomSearchHelper.getNodeNoThrow(MouseActionScriptInputData.NAME, node.getChildNodes()))):
            profileActionScriptInputInterface = newMouseActionScriptInput(node)
            discard
        else:
            raise newJException("Exception", "No Such ActionScript Input")
        return profileActionScriptInputInterface

when defined(jStaticCheck):
    proc jStaticCheckProfileActionScriptInputFactory() {.used.} =
        discard ProfileActionScriptInputFactory.getInstance(default(Node))


