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
import org/allbinary/game/input/SelectedRTSLayersPlayerGameInput as SelectedRTSLayersPlayerGameInputModule
export SelectedRTSLayersPlayerGameInputModule

type
    SelectAdvancedRTSLayerVisitor* = ref object of Visitor
        selectedRTSLayersPlayerGameInput*: SelectedRTSLayersPlayerGameInput

proc newSelectAdvancedRTSLayerVisitor*(selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): SelectAdvancedRTSLayerVisitor
proc initSelectAdvancedRTSLayerVisitor*(this: SelectAdvancedRTSLayerVisitor, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput)
method visit*(this: SelectAdvancedRTSLayerVisitor, anyType: JObject): JObject {.discardable.}

import org/allbinary/game/input/form/AssignWaypointsUtil as AssignWaypointsUtilModule
export AssignWaypointsUtilModule
import org/allbinary/game/layer/AdvancedRTSGameLayer as AdvancedRTSGameLayerModule
export AdvancedRTSGameLayerModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/building/BuildingLayer as BuildingLayerModule
export BuildingLayerModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/game/layer/unit/UnitLayer as UnitLayerModule
export UnitLayerModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule


# Java field initializers run after the base initializer
proc initFieldsSelectAdvancedRTSLayerVisitor(this: SelectAdvancedRTSLayerVisitor) =
    
    discard

proc initSelectAdvancedRTSLayerVisitor*(this: SelectAdvancedRTSLayerVisitor, selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput) =
        initVisitor(this)
        this.initFieldsSelectAdvancedRTSLayerVisitor()
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput

proc newSelectAdvancedRTSLayerVisitor*(selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): SelectAdvancedRTSLayerVisitor =
    result = jnewNamed(SelectAdvancedRTSLayerVisitor(), "org.allbinary.game.input.SelectAdvancedRTSLayerVisitor")
    initSelectAdvancedRTSLayerVisitor(result, selectedRTSLayersPlayerGameInput)

method visit*(this: SelectAdvancedRTSLayerVisitor, anyType: JObject): JObject {.discardable.} =
        let selectedLayer: CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(JObject(anyType))
        if (not jSame(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance())) and selectedLayer.getType() == BuildingLayer.getStaticType():
            let rtsGameLayer: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(selectedLayer))
            let assignWaypointsUtil: AssignWaypointsUtil = AssignWaypointsUtil.getInstance()
            let list: BasicArrayList = this.selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList()
            var currentRTSLayer: RTSLayer = nil
            var unitLayer: UnitLayer = nil
            block:
                var index: int32 = list.size() -% 1
                while index >= 0:
                    defer: index = index -% 1
                    currentRTSLayer = RTSLayer(JObject(list.get(index)))
                    if currentRTSLayer.getType() == UnitLayer.getStaticType():
                        unitLayer = UnitLayer(JObject(currentRTSLayer))
                        unitLayer.setParentLayer(rtsGameLayer)
                        assignWaypointsUtil.set(unitLayer, rtsGameLayer)
        return NullUtil.getInstance().NULL_OBJECT

when declared(newSelectAdvancedRTSLayerVisitorHook1):
    newSelectAdvancedRTSLayerVisitorHook1 = proc (selectedRTSLayersPlayerGameInput: SelectedRTSLayersPlayerGameInput): Visitor = newSelectAdvancedRTSLayerVisitor(selectedRTSLayersPlayerGameInput)

