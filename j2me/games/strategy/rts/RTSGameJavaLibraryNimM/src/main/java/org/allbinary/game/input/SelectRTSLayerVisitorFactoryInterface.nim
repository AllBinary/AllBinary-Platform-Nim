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
import org/allbinary/game/input/SelectedRTSLayersPlayerGameInput as SelectedRTSLayersPlayerGameInputModule
export SelectedRTSLayersPlayerGameInputModule

type
    SelectRTSLayerVisitorFactoryInterface* = ref object of JObject

proc newSelectRTSLayerVisitorFactoryInterface*(): SelectRTSLayerVisitorFactoryInterface = SelectRTSLayerVisitorFactoryInterface()



method create*(this: SelectRTSLayerVisitorFactoryInterface, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): Visitor {.base, discardable.} =
        raise newJException("AbstractMethodError", "create")

