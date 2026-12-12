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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/game/identification/GroupCommonFactory as GroupCommonFactoryModule
export GroupCommonFactoryModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/combat/weapon/WeaponProperties as WeaponPropertiesModule
export WeaponPropertiesModule
import org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap as BaseRaceTrackGeographicMapModule
export BaseRaceTrackGeographicMapModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule

type
    RTSLayerUtil* = ref object of JObject
        logUtil*: LogUtil
        groupCommonFactory*: GroupCommonFactory
        MAX_RELOAD_TIME*: int64

proc newRTSLayerUtil*(): RTSLayerUtil
proc getInstance*(t: typedesc[RTSLayerUtil]): RTSLayerUtil {.discardable.}
method createWeaponProperties*(this: RTSLayerUtil, weaponProperties: WeaponProperties, currentLevel: int32, lastLevel: int32): WeaponProperties {.base, discardable.}
method downgrade*(this: RTSLayerUtil, rtsLayer: RTSLayer) {.base.}
method upgrade*(this: RTSLayerUtil, rtsLayer: RTSLayer) {.base.}
method getCostExponential*(this: RTSLayerUtil, cost: int64): int64 {.base, discardable.}
method getWeaponPropertiesCost*(this: RTSLayerUtil, weaponProperties: WeaponProperties): int32 {.base, discardable.}
method getCost*(this: RTSLayerUtil, rtsLayer: RTSLayer): int32 {.base, discardable.}
method getDowngradeCost*(this: RTSLayerUtil, rtsLayer: RTSLayer): int32 {.base, discardable.}
method getUpgradeCost*(this: RTSLayerUtil, rtsLayer: RTSLayer): int32 {.base, discardable.}
method destroyAndClear*(this: RTSLayerUtil, list: BasicArrayList) {.base.}
method createFakeRTSLayerHashtable*(this: RTSLayerUtil, baseRaceTrackGeographicMap: BaseRaceTrackGeographicMap): ABHashtable {.base, discardable.}

import org/allbinary/direction/DirectionFactory as DirectionFactoryModule
export DirectionFactoryModule
import org/allbinary/game/GameInfo as GameInfoModule
export GameInfoModule
import org/allbinary/game/identification/BasicGroupFactory as BasicGroupFactoryModule
export BasicGroupFactoryModule
import org/allbinary/game/part/PartInterface as PartInterfaceModule
export PartInterfaceModule
import org/allbinary/game/part/weapon/BasicWeaponPart as BasicWeaponPartModule
export BasicWeaponPartModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/game/layer/FakeLayerManager as FakeLayerManagerModule
export FakeLayerManagerModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule

var RTSLayerUtil_instanceValue: RTSLayerUtil
var RTSLayerUtil_instanceSet = false
var RTSLayerUtil_instanceFailed = false
proc instance*(t: typedesc[RTSLayerUtil]): RTSLayerUtil =
    if not RTSLayerUtil_instanceSet:
        RTSLayerUtil_instanceSet = true
        try:
            RTSLayerUtil_instanceValue = newRTSLayerUtil()
        except JException:
            RTSLayerUtil_instanceFailed = true
            raise
    elif RTSLayerUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSLayerUtil")
    RTSLayerUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsRTSLayerUtil(this: RTSLayerUtil) =
    this.logUtil = LogUtil.getInstance()
    this.groupCommonFactory = GroupCommonFactory.getInstance()
    this.MAX_RELOAD_TIME = int64(Integer.MAX_VALUE) div 100000'i64
    discard

proc initRTSLayerUtil*(this: RTSLayerUtil) =
    this.initFieldsRTSLayerUtil()

proc newRTSLayerUtil*(): RTSLayerUtil =
    result = jnewNamed(RTSLayerUtil(), "org.allbinary.game.layer.RTSLayerUtil")
    initRTSLayerUtil(result)

proc getInstance*(t: typedesc[RTSLayerUtil]): RTSLayerUtil {.discardable.} =
        return RTSLayerUtil.instance

method createWeaponProperties*(this: RTSLayerUtil, weaponProperties: WeaponProperties, currentLevel: int32, lastLevel: int32): WeaponProperties {.base, discardable.} =
        var reloadTime: int64 = weaponProperties.getReloadTime()
        if lastLevel > currentLevel:
            reloadTime = reloadTime +% 50'i64
            discard
        elif lastLevel < currentLevel:
            reloadTime = reloadTime -% 50'i64
        let newWeaponProperties: WeaponProperties = newWeaponProperties(reloadTime, weaponProperties.getTargetingTime(), weaponProperties.getSpeed().getUnscaled(), weaponProperties.getDamage() div lastLevel *% currentLevel, weaponProperties.getDissipation())
        return newWeaponProperties

method downgrade*(this: RTSLayerUtil, rtsLayer: RTSLayer) {.base.} =
        rtsLayer.setLevel(rtsLayer.getLevel() -% 1)
        let partInterfaceArray: JArray[PartInterface] = rtsLayer.getPartInterfaceArray()
        let size: int32 = partInterfaceArray.length
        var partInterface: BasicWeaponPart = nil
        block:
            var index: int32 = size
            while jPreDecrement(index) >= 0:
                partInterface = BasicWeaponPart(JObject(partInterfaceArray[index]))
                partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), rtsLayer.getLevel() +% 1))
        rtsLayer.select()

method upgrade*(this: RTSLayerUtil, rtsLayer: RTSLayer) {.base.} =
        rtsLayer.setLevel(rtsLayer.getLevel() +% 1)
        let partInterfaceArray: JArray[PartInterface] = rtsLayer.getPartInterfaceArray()
        let size: int32 = partInterfaceArray.length
        var partInterface: BasicWeaponPart = nil
        block:
            var index: int32 = size
            while jPreDecrement(index) >= 0:
                partInterface = BasicWeaponPart(JObject(partInterfaceArray[index]))
                partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), rtsLayer.getLevel() -% 1))
        rtsLayer.select()

method getCostExponential*(this: RTSLayerUtil, cost: int64): int64 {.base, discardable.} =
        return ((cost *% cost *% cost) div (cost *% 1000'i64))

method getWeaponPropertiesCost*(this: RTSLayerUtil, weaponProperties: WeaponProperties): int32 {.base, discardable.} =
        var cost: int64 = (int64(weaponProperties.getDamage() +% weaponProperties.getRange()) +% (ashr((this.MAX_RELOAD_TIME div weaponProperties.getReloadTime()), 1)))
        cost = this.getCostExponential(cost)
        return jToInt32(cost)

method getCost*(this: RTSLayerUtil, rtsLayer: RTSLayer): int32 {.base, discardable.} =
        var total: int32 = 0
        let partInterfaceArray: JArray[PartInterface] = rtsLayer.getPartInterfaceArray()
        let size: int32 = partInterfaceArray.length
        var partInterface: BasicWeaponPart = nil
        var weaponProperties: WeaponProperties = nil
        block:
            var index: int32 = size -% 1
            while index >= 0:
                defer: index = index -% 1
                partInterface = BasicWeaponPart(JObject(partInterfaceArray[index]))
                weaponProperties = partInterface.getWeaponProperties()
                total = total +% this.getWeaponPropertiesCost(weaponProperties)
        return total

method getDowngradeCost*(this: RTSLayerUtil, rtsLayer: RTSLayer): int32 {.base, discardable.} =
        let partInterfaceArray: JArray[PartInterface] = rtsLayer.getPartInterfaceArray()
        let size: int32 = partInterfaceArray.length
        var downgradeCost: int32 = 0
        var partInterface: BasicWeaponPart = nil
        var weaponProperties: WeaponProperties = nil
        var downgradeWeaponCost: int32 = 0
        var currentWeaponCost: int32 = 0
        block:
            var index: int32 = size -% 1
            while index >= 0:
                defer: index = index -% 1
                partInterface = BasicWeaponPart(JObject(partInterfaceArray[index]))
                weaponProperties = partInterface.getWeaponProperties()
                downgradeWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, rtsLayer.getLevel() -% 1, rtsLayer.getLevel()))
                currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties)
                downgradeCost = downgradeCost +% (currentWeaponCost -% downgradeWeaponCost)
        downgradeCost = downgradeCost *% 9 div 10
        this.logUtil.putF(newStringMaker().append("Total Cost: ").appendint(downgradeCost).toString(), this, "getDowngradeCost")
        return downgradeCost

method getUpgradeCost*(this: RTSLayerUtil, rtsLayer: RTSLayer): int32 {.base, discardable.} =
        var upgradeCost: int32 = 0
        let partInterfaceArray: JArray[PartInterface] = rtsLayer.getPartInterfaceArray()
        let size: int32 = partInterfaceArray.length
        var partInterface: BasicWeaponPart = nil
        var weaponProperties: WeaponProperties = nil
        var upgradedWeaponCost: int32 = 0
        var currentWeaponCost: int32 = 0
        block:
            var index: int32 = size -% 1
            while index >= 0:
                defer: index = index -% 1
                partInterface = BasicWeaponPart(JObject(partInterfaceArray[index]))
                weaponProperties = partInterface.getWeaponProperties()
                upgradedWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, rtsLayer.getLevel() +% 1, rtsLayer.getLevel()))
                currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties)
                upgradeCost = upgradeCost +% (upgradedWeaponCost -% currentWeaponCost)
        this.logUtil.putF(newStringMaker().append("Total Cost: ").appendint(upgradeCost).toString(), this, "getUpgradeCost")
        return upgradeCost

method destroyAndClear*(this: RTSLayerUtil, list: BasicArrayList) {.base.} =
        var rtsLayer: RTSLayer = nil
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                rtsLayer = RTSLayer(JObject(list.get(index)))
                rtsLayer.setDestroyed(true)
        list.clear()

method createFakeRTSLayerHashtable*(this: RTSLayerUtil, baseRaceTrackGeographicMap: BaseRaceTrackGeographicMap): ABHashtable {.base, discardable.} =
        let hashtable: ABHashtable = StdUtil.getInstance().createHashtable()
        let layerManager: FakeLayerManager = newFakeLayerManager(GameInfo.NONE)
        layerManager.setGeographicMapInterface(newJArrayFromRefs[BasicGeographicMap](baseRaceTrackGeographicMap))
        hashtable.put(AllBinaryGameLayerManager.ID, layerManager)
        hashtable.put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().LEFT)
        hashtable.put(this.groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY)
        return hashtable

when defined(jStaticCheck):
    proc jStaticCheckRTSLayerUtil() {.used.} =
        discard RTSLayerUtil.getInstance()
        discard RTSLayerUtil.instance


when defined(jClinits):
    proc jclinitRTSLayerUtil*() =
        discard RTSLayerUtil.instance


