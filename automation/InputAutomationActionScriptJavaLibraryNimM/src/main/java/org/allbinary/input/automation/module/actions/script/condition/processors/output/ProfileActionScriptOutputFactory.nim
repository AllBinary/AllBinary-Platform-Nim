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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ProfileActionScriptOutputInterface as ProfileActionScriptOutputInterfaceModule
export ProfileActionScriptOutputInterfaceModule

type
    ProfileActionScriptOutputFactory* = ref object of JObject

proc newProfileActionScriptOutputFactory*(): ProfileActionScriptOutputFactory
proc initProfileActionScriptOutputFactory*(this: ProfileActionScriptOutputFactory)
proc getInstance*(t: typedesc[ProfileActionScriptOutputFactory], node: Node): ProfileActionScriptOutputInterface {.discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputData as ImageActionScriptOutputDataModule
export ImageActionScriptOutputDataModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutput as ImageActionScriptOutputModule
export ImageActionScriptOutputModule


proc initProfileActionScriptOutputFactory*(this: ProfileActionScriptOutputFactory) =
        discard
        discard

proc newProfileActionScriptOutputFactory*(): ProfileActionScriptOutputFactory =
    result = jnewNamed(ProfileActionScriptOutputFactory(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputFactory")
    initProfileActionScriptOutputFactory(result)

proc getInstance*(t: typedesc[ProfileActionScriptOutputFactory], node: Node): ProfileActionScriptOutputInterface {.discardable.} =
        var profileActionScriptOutputInterface: ProfileActionScriptOutputInterface = nil
        if (not jIsNil(DomSearchHelper.getNodeNoThrow(ImageActionScriptOutputData.NAME, node.getChildNodes()))):
            profileActionScriptOutputInterface = newImageActionScriptOutput(node)
            discard
        else:
            raise newJException("Exception", "No Such ActionScript Output")
        return profileActionScriptOutputInterface

when defined(jStaticCheck):
    proc jStaticCheckProfileActionScriptOutputFactory() {.used.} =
        discard ProfileActionScriptOutputFactory.getInstance(default(Node))


