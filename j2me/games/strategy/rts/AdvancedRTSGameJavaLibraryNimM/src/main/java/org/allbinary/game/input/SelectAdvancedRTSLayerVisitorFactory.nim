#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/visitor/Visitor as VisitorModule
export VisitorModule
import org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface as SelectRTSLayerVisitorFactoryInterfaceModule
export SelectRTSLayerVisitorFactoryInterfaceModule
import org/allbinary/game/input/SelectedRTSLayersPlayerGameInput as SelectedRTSLayersPlayerGameInputModule
export SelectedRTSLayersPlayerGameInputModule

type
    SelectAdvancedRTSLayerVisitorFactory* = ref object of SelectRTSLayerVisitorFactoryInterface

proc newSelectAdvancedRTSLayerVisitorFactory*(): SelectAdvancedRTSLayerVisitorFactory
proc initSelectAdvancedRTSLayerVisitorFactory*(this: SelectAdvancedRTSLayerVisitorFactory)
proc getInstance*(t: typedesc[SelectAdvancedRTSLayerVisitorFactory]): SelectAdvancedRTSLayerVisitorFactory {.discardable.}
method create*(this: SelectAdvancedRTSLayerVisitorFactory, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): Visitor {.discardable.}

import org/allbinary/game/input/SelectAdvancedRTSLayerVisitor as SelectAdvancedRTSLayerVisitorModule
export SelectAdvancedRTSLayerVisitorModule

var SelectAdvancedRTSLayerVisitorFactory_instanceValue: SelectAdvancedRTSLayerVisitorFactory
var SelectAdvancedRTSLayerVisitorFactory_instanceSet = false
var SelectAdvancedRTSLayerVisitorFactory_instanceFailed = false
proc instance*(t: typedesc[SelectAdvancedRTSLayerVisitorFactory]): SelectAdvancedRTSLayerVisitorFactory =
    if not SelectAdvancedRTSLayerVisitorFactory_instanceSet:
        SelectAdvancedRTSLayerVisitorFactory_instanceSet = true
        try:
            SelectAdvancedRTSLayerVisitorFactory_instanceValue = newSelectAdvancedRTSLayerVisitorFactory()
        except JException:
            SelectAdvancedRTSLayerVisitorFactory_instanceFailed = true
            raise
    elif SelectAdvancedRTSLayerVisitorFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SelectAdvancedRTSLayerVisitorFactory")
    SelectAdvancedRTSLayerVisitorFactory_instanceValue


proc getInstance*(t: typedesc[SelectAdvancedRTSLayerVisitorFactory]): SelectAdvancedRTSLayerVisitorFactory {.discardable.} =
        return SelectAdvancedRTSLayerVisitorFactory.instance

proc initSelectAdvancedRTSLayerVisitorFactory*(this: SelectAdvancedRTSLayerVisitorFactory) =
        discard
        discard

proc newSelectAdvancedRTSLayerVisitorFactory*(): SelectAdvancedRTSLayerVisitorFactory =
    result = jnewNamed(SelectAdvancedRTSLayerVisitorFactory(), "org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory")
    initSelectAdvancedRTSLayerVisitorFactory(result)

method create*(this: SelectAdvancedRTSLayerVisitorFactory, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): Visitor {.discardable.} =
        return newSelectAdvancedRTSLayerVisitor(selectedRTSLayersPlayerGameInput)

when defined(jStaticCheck):
    proc jStaticCheckSelectAdvancedRTSLayerVisitorFactory() {.used.} =
        discard SelectAdvancedRTSLayerVisitorFactory.getInstance()
        discard SelectAdvancedRTSLayerVisitorFactory.instance


when defined(jClinits):
    proc jclinitSelectAdvancedRTSLayerVisitorFactory*() =
        discard SelectAdvancedRTSLayerVisitorFactory.instance


