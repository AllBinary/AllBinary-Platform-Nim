#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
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
    SelectRTSLayerVisitorFactory* = ref object of SelectRTSLayerVisitorFactoryInterface

proc newSelectRTSLayerVisitorFactory*(): SelectRTSLayerVisitorFactory
proc initSelectRTSLayerVisitorFactory*(this: SelectRTSLayerVisitorFactory)
proc getInstance*(t: typedesc[SelectRTSLayerVisitorFactory]): SelectRTSLayerVisitorFactory {.discardable.}
method create*(this: SelectRTSLayerVisitorFactory, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): Visitor {.discardable.}

import org/allbinary/game/input/SelectRTSLayerVisitor as SelectRTSLayerVisitorModule
export SelectRTSLayerVisitorModule

var SelectRTSLayerVisitorFactory_instanceValue: SelectRTSLayerVisitorFactory
var SelectRTSLayerVisitorFactory_instanceSet = false
var SelectRTSLayerVisitorFactory_instanceFailed = false
proc instance*(t: typedesc[SelectRTSLayerVisitorFactory]): SelectRTSLayerVisitorFactory =
    if not SelectRTSLayerVisitorFactory_instanceSet:
        SelectRTSLayerVisitorFactory_instanceSet = true
        try:
            SelectRTSLayerVisitorFactory_instanceValue = newSelectRTSLayerVisitorFactory()
        except JException:
            SelectRTSLayerVisitorFactory_instanceFailed = true
            raise
    elif SelectRTSLayerVisitorFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SelectRTSLayerVisitorFactory")
    SelectRTSLayerVisitorFactory_instanceValue


proc getInstance*(t: typedesc[SelectRTSLayerVisitorFactory]): SelectRTSLayerVisitorFactory {.discardable.} =
        return SelectRTSLayerVisitorFactory.instance

proc initSelectRTSLayerVisitorFactory*(this: SelectRTSLayerVisitorFactory) =
        discard
        discard

proc newSelectRTSLayerVisitorFactory*(): SelectRTSLayerVisitorFactory =
    result = jnewNamed(SelectRTSLayerVisitorFactory(), "org.allbinary.game.input.SelectRTSLayerVisitorFactory")
    initSelectRTSLayerVisitorFactory(result)

method create*(this: SelectRTSLayerVisitorFactory, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): Visitor {.discardable.} =
        return newSelectRTSLayerVisitor()

when defined(jStaticCheck):
    proc jStaticCheckSelectRTSLayerVisitorFactory() {.used.} =
        discard SelectRTSLayerVisitorFactory.getInstance()
        discard SelectRTSLayerVisitorFactory.instance


when defined(jClinits):
    proc jclinitSelectRTSLayerVisitorFactory*() =
        discard SelectRTSLayerVisitorFactory.instance


