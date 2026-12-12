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
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionInterface as ProfileActionScriptConditionInterfaceModule
export ProfileActionScriptConditionInterfaceModule

type
    ProfileActionScriptConditionFactory* = ref object of JObject

proc newProfileActionScriptConditionFactory*(): ProfileActionScriptConditionFactory
proc initProfileActionScriptConditionFactory*(this: ProfileActionScriptConditionFactory)
proc getInstance*(t: typedesc[ProfileActionScriptConditionFactory], node: Node): ProfileActionScriptConditionInterface {.discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptConditionData as ColorAtActionScriptConditionDataModule
export ColorAtActionScriptConditionDataModule
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptConditionData as TimeIntervalActionScriptConditionDataModule
export TimeIntervalActionScriptConditionDataModule
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptConditionData as AlwaysActionScriptConditionDataModule
export AlwaysActionScriptConditionDataModule
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptCondition as AlwaysActionScriptConditionModule
export AlwaysActionScriptConditionModule
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptCondition as TimeIntervalActionScriptConditionModule
export TimeIntervalActionScriptConditionModule
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptCondition as ColorAtActionScriptConditionModule
export ColorAtActionScriptConditionModule


proc initProfileActionScriptConditionFactory*(this: ProfileActionScriptConditionFactory) =
        discard
        discard

proc newProfileActionScriptConditionFactory*(): ProfileActionScriptConditionFactory =
    result = jnewNamed(ProfileActionScriptConditionFactory(), "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory")
    initProfileActionScriptConditionFactory(result)

proc getInstance*(t: typedesc[ProfileActionScriptConditionFactory], node: Node): ProfileActionScriptConditionInterface {.discardable.} =
        var profileActionScriptConditionInterface: ProfileActionScriptConditionInterface = nil
        if (not jIsNil(DomSearchHelper.getNodeNoThrow(ColorAtActionScriptConditionData.NAME, node.getChildNodes()))):
            profileActionScriptConditionInterface = newColorAtActionScriptCondition(node)
            discard
        elif (not jIsNil(DomSearchHelper.getNodeNoThrow(TimeIntervalActionScriptConditionData.NAME, node.getChildNodes()))):
            profileActionScriptConditionInterface = newTimeIntervalActionScriptCondition(node)
            discard
        elif (not jIsNil(DomSearchHelper.getNodeNoThrow(AlwaysActionScriptConditionData.NAME, node.getChildNodes()))):
            profileActionScriptConditionInterface = newAlwaysActionScriptCondition(node)
        return profileActionScriptConditionInterface

when defined(jStaticCheck):
    proc jStaticCheckProfileActionScriptConditionFactory() {.used.} =
        discard ProfileActionScriptConditionFactory.getInstance(default(Node))


