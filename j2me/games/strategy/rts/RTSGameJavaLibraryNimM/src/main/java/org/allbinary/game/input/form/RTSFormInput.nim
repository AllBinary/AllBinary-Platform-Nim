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
# package org.allbinary.game.input.form

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/identification/GroupCommonFactory as GroupCommonFactoryModule
export GroupCommonFactoryModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule

type
    RTSFormInput* = ref object of JObject
        logUtil*: LogUtil
        groupCommonFactory*: GroupCommonFactory
        hashtable*: ABHashtable
        newUnconstructedRTSLayerInterfaceArray*: JArray[CollidableDestroyableDamageableLayer]
        groupInterfaceArray*: JArray[Group]
        selectedGeographicCellPosition*: GeographicMapCellPosition
        stickyItemSelected*: bool
        selectedStickyItemIndex*: int32
        selectedStickyItem*: ABCustomItem

proc newRTSFormInput*(groupInterfaceArray: JArray[Group]): RTSFormInput
proc initRTSFormInput*(this: RTSFormInput, groupInterfaceArray: JArray[Group])
method setAllBinaryGameLayerManager*(this: RTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) {.base.}
method processAtPoint*(this: RTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, point: GPoint) {.base.}
method process*(this: RTSFormInput, layerManager: AllBinaryLayerManager) {.base.}
method processGameSpecific*(this: RTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, index: int32) {.base.}
method processSticky*(this: RTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, point: GPoint): bool {.base, discardable.}
method processStickyGameSpecific*(this: RTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, index: int32) {.base.}
method getItemAt*(this: RTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, point: GPoint): ABCustomItem {.base, discardable.}
method getIndexAt*(this: RTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, point: GPoint): int32 {.base, discardable.}
method getInstance*(this: RTSFormInput, layerManager: AllBinaryLayerManager, aItem: ABCustomItem, geographicMapCellPosition: GeographicMapCellPosition): CollidableDestroyableDamageableLayer {.base, discardable.}
method getSelectedGeographicCellPosition*(this: RTSFormInput): GeographicMapCellPosition {.base, discardable.}
method setSelectedGeographicCellPosition*(this: RTSFormInput, selectedGeographicCellPosition: GeographicMapCellPosition) {.base.}
method isStickyItemSelected*(this: RTSFormInput): bool {.base, discardable.}
method setStickyItemSelected*(this: RTSFormInput, stickyItemSelected: bool) {.base.}
method getSelectedStickyItem*(this: RTSFormInput): ABCustomItem {.base, discardable.}
method setSelectedStickyItem*(this: RTSFormInput, selectedStickyItem: ABCustomItem) {.base.}
method getSelectedStickyItemIndex*(this: RTSFormInput): int32 {.base, discardable.}
method setSelectedStickyItemIndex*(this: RTSFormInput, selectedStickyItemIndex: int32) {.base.}
method getHashtable*(this: RTSFormInput): ABHashtable {.base, discardable.}

import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem as LayerInterfaceFactoryImageItemModule
export LayerInterfaceFactoryImageItemModule
import org/allbinary/direction/DirectionFactory as DirectionFactoryModule
export DirectionFactoryModule
import org/allbinary/graphics/form/ScrollSelectionForm as ScrollSelectionFormModule
export ScrollSelectionFormModule
import org/allbinary/layer/LayerInterfaceFactoryInterface as LayerInterfaceFactoryInterfaceModule
export LayerInterfaceFactoryInterfaceModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule


# Java field initializers run after the base initializer
proc initFieldsRTSFormInput(this: RTSFormInput) =
    this.logUtil = LogUtil.getInstance()
    this.groupCommonFactory = GroupCommonFactory.getInstance()
    this.hashtable = StdUtil.getInstance().createHashtable()
    this.newUnconstructedRTSLayerInterfaceArray = newJArray[CollidableDestroyableDamageableLayer](7, default(CollidableDestroyableDamageableLayer))
    
    this.selectedGeographicCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.stickyItemSelected = false
    this.selectedStickyItemIndex = 0
    this.selectedStickyItem = ABCustomItem.getNullInstance()
    discard

proc initRTSFormInput*(this: RTSFormInput, groupInterfaceArray: JArray[Group]) =
        this.initFieldsRTSFormInput()
        let size: int32 = this.newUnconstructedRTSLayerInterfaceArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                this.newUnconstructedRTSLayerInterfaceArray[index] = CollidableDestroyableDamageableLayer.getNullInstance()
        this.groupInterfaceArray = groupInterfaceArray
        this.hashtable.put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().DOWN)
        if (not jIsNil(groupInterfaceArray)):
            this.hashtable.put(this.groupCommonFactory.ID, groupInterfaceArray)

proc newRTSFormInput*(groupInterfaceArray: JArray[Group]): RTSFormInput =
    result = jnewNamed(RTSFormInput(), "org.allbinary.game.input.form.RTSFormInput")
    initRTSFormInput(result, groupInterfaceArray)

method setAllBinaryGameLayerManager*(this: RTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) {.base.} =
        discard

method processAtPoint*(this: RTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, point: GPoint) {.base.} =
        let index: int32 = this.getIndexAt(rtsPlayerLayerInterface, point)
        if index < 0:
            return
        let scrollSelectionForm: ScrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm()
        let item: ABCustomItem = scrollSelectionForm.get(index)
        if (jIsNil(item)):
            return
        this.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)

method process*(this: RTSFormInput, layerManager: AllBinaryLayerManager) {.base.} =
        this.setAllBinaryGameLayerManager(AllBinaryGameLayerManager(JObject(layerManager)))

method processGameSpecific*(this: RTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, index: int32) {.base.} =
        discard

method processSticky*(this: RTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, point: GPoint): bool {.base, discardable.} =
        var index: int32 = this.getIndexAt(rtsPlayerLayerInterface, point)
        if index < 0:
            return false
        let scrollSelectionForm: ScrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm()
        let item: ABCustomItem = scrollSelectionForm.get(index)
        if (jIsNil(item)):
            return false
        this.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        return true

method processStickyGameSpecific*(this: RTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, index: int32) {.base.} =
        discard

method getItemAt*(this: RTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, point: GPoint): ABCustomItem {.base, discardable.} =
        this.logUtil.putF(newStringMaker().append("Point: ").append(StringUtil.getInstance().toString(point)).toString(), this, "getItemAt")
        let scrollSelectionForm: ScrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm()
        return scrollSelectionForm.getSelectedItem(point)

method getIndexAt*(this: RTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, point: GPoint): int32 {.base, discardable.} =
        this.logUtil.putF(newStringMaker().append("Point: ").append(StringUtil.getInstance().toString(point)).toString(), this, "getItemAt")
        let scrollSelectionForm: ScrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm()
        return scrollSelectionForm.getSelectedIndexForPoint(point)

method getInstance*(this: RTSFormInput, layerManager: AllBinaryLayerManager, aItem: ABCustomItem, geographicMapCellPosition: GeographicMapCellPosition): CollidableDestroyableDamageableLayer {.base, discardable.} =
        let item: LayerInterfaceFactoryImageItem = LayerInterfaceFactoryImageItem(JObject(aItem))
        let layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface = item.getLayerInterfaceFactoryInterface()
        let cellPoint: GPoint = geographicMapCellPosition.getPoint()
        if (not jIsNil(layerInterfaceFactoryInterface)):
            this.hashtable.put(AllBinaryGameLayerManager.ID, layerManager)
            return RTSLayer(JObject(layerInterfaceFactoryInterface.getNextInstance(this.getHashtable(), cellPoint.getX(), cellPoint.getY(), cellPoint.getZ())))
        return CollidableDestroyableDamageableLayer.getNullInstance()

method getSelectedGeographicCellPosition*(this: RTSFormInput): GeographicMapCellPosition {.base, discardable.} =
        return this.selectedGeographicCellPosition

method setSelectedGeographicCellPosition*(this: RTSFormInput, selectedGeographicCellPosition: GeographicMapCellPosition) {.base.} =
        this.logUtil.putF(newStringMaker().append("Selected GeographicMapCellPosition: ").append(selectedGeographicCellPosition.toString()).toString(), this, "setSelectedGeographicCellPosition")
        this.selectedGeographicCellPosition = selectedGeographicCellPosition

method isStickyItemSelected*(this: RTSFormInput): bool {.base, discardable.} =
        return this.stickyItemSelected

method setStickyItemSelected*(this: RTSFormInput, stickyItemSelected: bool) {.base.} =
        this.stickyItemSelected = stickyItemSelected

method getSelectedStickyItem*(this: RTSFormInput): ABCustomItem {.base, discardable.} =
        return this.selectedStickyItem

method setSelectedStickyItem*(this: RTSFormInput, selectedStickyItem: ABCustomItem) {.base.} =
        this.selectedStickyItem = selectedStickyItem

method getSelectedStickyItemIndex*(this: RTSFormInput): int32 {.base, discardable.} =
        return this.selectedStickyItemIndex

method setSelectedStickyItemIndex*(this: RTSFormInput, selectedStickyItemIndex: int32) {.base.} =
        this.selectedStickyItemIndex = selectedStickyItemIndex

method getHashtable*(this: RTSFormInput): ABHashtable {.base, discardable.} =
        return this.hashtable

