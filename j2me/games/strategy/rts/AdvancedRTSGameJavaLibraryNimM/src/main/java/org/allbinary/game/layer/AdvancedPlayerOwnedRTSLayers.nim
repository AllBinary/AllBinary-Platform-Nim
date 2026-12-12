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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/PlayerOwnedRTSLayers as PlayerOwnedRTSLayersModule
export PlayerOwnedRTSLayersModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/AllBinaryGameLayer as AllBinaryGameLayerModule
export AllBinaryGameLayerModule

type
    AdvancedPlayerOwnedRTSLayers* = ref object of PlayerOwnedRTSLayers
        unitsList*: BasicArrayList
        waypointsList*: BasicArrayList
        buildingList*: BasicArrayList
        baseList*: BasicArrayList
        garrisonList*: BasicArrayList
        houseList*: BasicArrayList
        labList*: BasicArrayList
        factoryList*: BasicArrayList

proc newAdvancedPlayerOwnedRTSLayers*(): AdvancedPlayerOwnedRTSLayers
method addUnit*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.}
method addWaypoint*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.}
method addBase*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.}
method addGarrison*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.}
method addHouse*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.}
method addLab*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.}
method addFactory*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.}
method removeUnit*(this: AdvancedPlayerOwnedRTSLayers, gameLayer: AllBinaryGameLayer) {.base.}
method removeWaypoint*(this: AdvancedPlayerOwnedRTSLayers, gameLayer: AllBinaryGameLayer) {.base.}
method getUnitsList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.}
method getWaypointsList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.}
method getBaseList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.}
method getGarrisonList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.}
method getHouseList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.}
method getLabList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.}
method getFactoryList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.}
method getTotalBuildings*(this: AdvancedPlayerOwnedRTSLayers): int32 {.base, discardable.}
method removeBuilding*(this: AdvancedPlayerOwnedRTSLayers, layerInterface: AllBinaryGameLayer) {.base.}
method toString*(this: AdvancedPlayerOwnedRTSLayers): string {.discardable.}
method getBuildingList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsAdvancedPlayerOwnedRTSLayers(this: AdvancedPlayerOwnedRTSLayers) =
    this.unitsList = newBasicArrayListD()
    this.waypointsList = newBasicArrayListD()
    this.buildingList = newBasicArrayListD()
    this.baseList = newBasicArrayListD()
    this.garrisonList = newBasicArrayListD()
    this.houseList = newBasicArrayListD()
    this.labList = newBasicArrayListD()
    this.factoryList = newBasicArrayListD()
    discard

proc initAdvancedPlayerOwnedRTSLayers*(this: AdvancedPlayerOwnedRTSLayers) =
    initPlayerOwnedRTSLayers(this)
    this.initFieldsAdvancedPlayerOwnedRTSLayers()

proc newAdvancedPlayerOwnedRTSLayers*(): AdvancedPlayerOwnedRTSLayers =
    result = jnewNamed(AdvancedPlayerOwnedRTSLayers(), "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers")
    initAdvancedPlayerOwnedRTSLayers(result)

method addUnit*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.} =
        this.unitsList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)

method addWaypoint*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.} =
        this.waypointsList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)

method addBase*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.} =
        this.baseList.add(rtsLayer)
        this.buildingList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)

method addGarrison*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.} =
        this.garrisonList.add(rtsLayer)
        this.buildingList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)

method addHouse*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.} =
        this.houseList.add(rtsLayer)
        this.buildingList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)

method addLab*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.} =
        this.labList.add(rtsLayer)
        this.buildingList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)

method addFactory*(this: AdvancedPlayerOwnedRTSLayers, rtsLayer: RTSLayer) {.base.} =
        this.factoryList.add(rtsLayer)
        this.buildingList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)

method removeUnit*(this: AdvancedPlayerOwnedRTSLayers, gameLayer: AllBinaryGameLayer) {.base.} =
        this.unitsList.remove(gameLayer)
        this.rtsLayerList.remove(gameLayer)

method removeWaypoint*(this: AdvancedPlayerOwnedRTSLayers, gameLayer: AllBinaryGameLayer) {.base.} =
        this.waypointsList.remove(gameLayer)
        this.rtsLayerList.remove(gameLayer)

method getUnitsList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.} =
        return this.unitsList

method getWaypointsList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.} =
        return this.waypointsList

method getBaseList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.} =
        return this.baseList

method getGarrisonList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.} =
        return this.garrisonList

method getHouseList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.} =
        return this.houseList

method getLabList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.} =
        return this.labList

method getFactoryList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.} =
        return this.factoryList

method getTotalBuildings*(this: AdvancedPlayerOwnedRTSLayers): int32 {.base, discardable.} =
        return this.baseList.size() +% this.garrisonList.size() +% this.houseList.size() +% this.labList.size() +% this.factoryList.size()

method removeBuilding*(this: AdvancedPlayerOwnedRTSLayers, layerInterface: AllBinaryGameLayer) {.base.} =
        this.buildingList.add(layerInterface)
        if this.getBaseList().remove(layerInterface):
            this.rtsLayerList.remove(layerInterface)
            discard
        elif this.getFactoryList().remove(layerInterface):
            this.rtsLayerList.remove(layerInterface)
            discard
        elif this.getGarrisonList().remove(layerInterface):
            this.rtsLayerList.remove(layerInterface)
            discard
        elif this.getLabList().remove(layerInterface):
            this.rtsLayerList.remove(layerInterface)
            discard
        elif this.getHouseList().remove(layerInterface):
            this.rtsLayerList.remove(layerInterface)

method toString*(this: AdvancedPlayerOwnedRTSLayers): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(procCall(PlayerOwnedRTSLayers(this).toString()))
        stringBuffer.append(" Bases: ")
        stringBuffer.appendint(this.getBaseList().size())
        stringBuffer.append(" Factory: ")
        stringBuffer.appendint(this.getFactoryList().size())
        stringBuffer.append(" Garrison: ")
        stringBuffer.appendint(this.getGarrisonList().size())
        stringBuffer.append(" Labs: ")
        stringBuffer.appendint(this.getLabList().size())
        stringBuffer.append(" Houses: ")
        stringBuffer.appendint(this.getHouseList().size())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.appendint(this.getWaypointsList().size())
        stringBuffer.append(" Units: ")
        stringBuffer.appendint(this.getUnitsList().size())
        return stringBuffer.toString()

method getBuildingList*(this: AdvancedPlayerOwnedRTSLayers): BasicArrayList {.base, discardable.} =
        return this.buildingList

when declared(newAdvancedPlayerOwnedRTSLayersHook0):
    newAdvancedPlayerOwnedRTSLayersHook0 = proc (): PlayerOwnedRTSLayers = newAdvancedPlayerOwnedRTSLayers()

