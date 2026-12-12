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
import java/lang/Character as CharacterModule
export CharacterModule
import org/allbinary/input/automation/actions/script/condition/processors/input/DefaultComboBoxModel as DefaultComboBoxModelModule
export DefaultComboBoxModelModule

type
    KeyCharDefaultComboBoxModelFactory* = ref object of JObject

proc newKeyCharDefaultComboBoxModelFactory*(): KeyCharDefaultComboBoxModelFactory
proc initKeyCharDefaultComboBoxModelFactory*(this: KeyCharDefaultComboBoxModelFactory)
proc getInstance*(t: typedesc[KeyCharDefaultComboBoxModelFactory]): DefaultComboBoxModel {.discardable.}

import abbot/tester/KeyStrokeMap as KeyStrokeMapModule
export KeyStrokeMapModule
import org/allbinary/input/KeySingletonFactory as KeySingletonFactoryModule
export KeySingletonFactoryModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyStroke as KeyStrokeModule
export KeyStrokeModule


proc initKeyCharDefaultComboBoxModelFactory*(this: KeyCharDefaultComboBoxModelFactory) =
        discard
        discard

proc newKeyCharDefaultComboBoxModelFactory*(): KeyCharDefaultComboBoxModelFactory =
    result = jnewNamed(KeyCharDefaultComboBoxModelFactory(), "org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory")
    initKeyCharDefaultComboBoxModelFactory(result)

proc getInstance*(t: typedesc[KeyCharDefaultComboBoxModelFactory]): DefaultComboBoxModel {.discardable.} =
        var defaultComboBoxModel: DefaultComboBoxModel = newDefaultComboBoxModel()
        var keyArray: JArray[int32] = KeySingletonFactory.getArray()
        block:
            var index: int32 = 0
            while index < keyArray.length:
                defer: index = index +% 1
                var nextKey: int32 = keyArray[index]
                var keyStroke: KeyStroke = KeyStroke.getKeyStroke(nextKey.intValue(), 0)
                var keyChar: uint16 = KeyStrokeMap.getChar(keyStroke)
                defaultComboBoxModel.addElement(jstr(keyChar))
        return defaultComboBoxModel

when defined(jStaticCheck):
    proc jStaticCheckKeyCharDefaultComboBoxModelFactory() {.used.} =
        discard KeyCharDefaultComboBoxModelFactory.getInstance()


