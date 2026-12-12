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
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
import org/allbinary/input/automation/actions/script/condition/processors/input/DefaultComboBoxModel as DefaultComboBoxModelModule
export DefaultComboBoxModelModule

type
    KeyNameDefaultComboBoxModelFactory* = ref object of JObject

proc newKeyNameDefaultComboBoxModelFactory*(): KeyNameDefaultComboBoxModelFactory
proc initKeyNameDefaultComboBoxModelFactory*(this: KeyNameDefaultComboBoxModelFactory)
proc getInstance*(t: typedesc[KeyNameDefaultComboBoxModelFactory]): DefaultComboBoxModel {.discardable.}

import org/allbinary/input/KeySingletonFactory as KeySingletonFactoryModule
export KeySingletonFactoryModule


proc initKeyNameDefaultComboBoxModelFactory*(this: KeyNameDefaultComboBoxModelFactory) =
        discard
        discard

proc newKeyNameDefaultComboBoxModelFactory*(): KeyNameDefaultComboBoxModelFactory =
    result = jnewNamed(KeyNameDefaultComboBoxModelFactory(), "org.allbinary.input.automation.actions.script.condition.processors.input.KeyNameDefaultComboBoxModelFactory")
    initKeyNameDefaultComboBoxModelFactory(result)

proc getInstance*(t: typedesc[KeyNameDefaultComboBoxModelFactory]): DefaultComboBoxModel {.discardable.} =
        var defaultComboBoxModel: DefaultComboBoxModel = newDefaultComboBoxModel()
        var keyArray: JArray[int32] = KeySingletonFactory.getArray()
        block:
            var index: int32 = 0
            while index < keyArray.length:
                defer: index = index +% 1
                var keyAsString: string = KeyEvent.getKeyText(keyArray[index])
                defaultComboBoxModel.addElement(keyAsString)
        return defaultComboBoxModel

when defined(jStaticCheck):
    proc jStaticCheckKeyNameDefaultComboBoxModelFactory() {.used.} =
        discard KeyNameDefaultComboBoxModelFactory.getInstance()


