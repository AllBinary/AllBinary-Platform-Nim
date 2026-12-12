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
# package org.allbinary.game.input.form

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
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
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule

type
    CompositeRTSFormInput* = ref object of RTSFormInput
        rtsFormInputArray*: JArray[RTSFormInput]
        itemIndex*: JArray[int32]
        isPrimaryWaypointCreator*: bool

proc newCompositeRTSFormInput*(groupInterface: JArray[Group], isPrimaryWaypointCreator: bool, itemIndex: JArray[int32]): CompositeRTSFormInput
proc initCompositeRTSFormInput*(this: CompositeRTSFormInput, groupInterface: JArray[Group], isPrimaryWaypointCreator: bool, itemIndex: JArray[int32])
method setAllBinaryGameLayerManager*(this: CompositeRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method processAtPoint*(this: CompositeRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, point: GPoint)
method processGameSpecific*(this: CompositeRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, index: int32)
method processSticky*(this: CompositeRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, point: GPoint): bool {.discardable.}
method processStickyGameSpecific*(this: CompositeRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, index: int32)
method getSelectedStickyItemIndex*(this: CompositeRTSFormInput): int32 {.discardable.}
method isStickyItemSelected*(this: CompositeRTSFormInput): bool {.discardable.}
method setStickyItemSelected*(this: CompositeRTSFormInput, stickyItemSelected: bool)
method getSelectedStickyItem*(this: CompositeRTSFormInput): ABCustomItem {.discardable.}
method setSelectedStickyItem*(this: CompositeRTSFormInput, selectedStickyItem: ABCustomItem)

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/graphics/form/ScrollSelectionForm as ScrollSelectionFormModule
export ScrollSelectionFormModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/game/input/form/WaypointRTSFormInput as WaypointRTSFormInputModule
export WaypointRTSFormInputModule
import org/allbinary/game/input/form/UnitRTSFormInput as UnitRTSFormInputModule
export UnitRTSFormInputModule


# Java field initializers run after the base initializer
proc initFieldsCompositeRTSFormInput(this: CompositeRTSFormInput) =
    
    
    
    discard

proc initCompositeRTSFormInput*(this: CompositeRTSFormInput, groupInterface: JArray[Group], isPrimaryWaypointCreator: bool, itemIndex: JArray[int32]) =
        initRTSFormInput(this, groupInterface)
        this.initFieldsCompositeRTSFormInput()
        this.itemIndex = itemIndex
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator
        this.rtsFormInputArray = newJArray[RTSFormInput](2, default(RTSFormInput))
        this.rtsFormInputArray[0] = newWaypointRTSFormInput(this.groupInterfaceArray, isPrimaryWaypointCreator)
        this.rtsFormInputArray[1] = newUnitRTSFormInput(this.groupInterfaceArray)

proc newCompositeRTSFormInput*(groupInterface: JArray[Group], isPrimaryWaypointCreator: bool, itemIndex: JArray[int32]): CompositeRTSFormInput =
    result = jnewNamed(CompositeRTSFormInput(), "org.allbinary.game.input.form.CompositeRTSFormInput")
    initCompositeRTSFormInput(result, groupInterface, isPrimaryWaypointCreator, itemIndex)

method setAllBinaryGameLayerManager*(this: CompositeRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        jSuperStatement(procCall(RTSFormInput(this).setAllBinaryGameLayerManager(allBinaryGameLayerManager)))
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(allBinaryGameLayerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        let size: int32 = this.rtsFormInputArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                this.rtsFormInputArray[index].setAllBinaryGameLayerManager(allBinaryGameLayerManager)

method processAtPoint*(this: CompositeRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, point: GPoint) =
        var scrollSelectionForm: ScrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm()
        var index: int32 = scrollSelectionForm.getSelectedIndexForPoint(point)
        if this.isStickyItemSelected() and (jSame(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())):
            if this.getSelectedStickyItemIndex() <= this.itemIndex[0]:
                this.rtsFormInputArray[0].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
        elif index > this.itemIndex[0]:
            this.rtsFormInputArray[1].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)

method processGameSpecific*(this: CompositeRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, index: int32) =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF(jstr(jstr(jstr(CommonLabels.getInstance().INDEX_LABEL) & jstr(index)) & jstr(" > ")) & jstr(this.itemIndex[0]), this, commonStrings.PROCESS)
        if this.isStickyItemSelected() and (jSame(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())):
            if this.getSelectedStickyItemIndex() <= this.itemIndex[0]:
                this.rtsFormInputArray[0].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        elif index > this.itemIndex[0]:
            this.rtsFormInputArray[1].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)

method processSticky*(this: CompositeRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, point: GPoint): bool {.discardable.} =
        return this.rtsFormInputArray[0].processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)

method processStickyGameSpecific*(this: CompositeRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, index: int32) =
        this.rtsFormInputArray[0].processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)

method getSelectedStickyItemIndex*(this: CompositeRTSFormInput): int32 {.discardable.} =
        return this.rtsFormInputArray[0].getSelectedStickyItemIndex()

method isStickyItemSelected*(this: CompositeRTSFormInput): bool {.discardable.} =
        return this.rtsFormInputArray[0].isStickyItemSelected()

method setStickyItemSelected*(this: CompositeRTSFormInput, stickyItemSelected: bool) =
        this.rtsFormInputArray[0].setStickyItemSelected(stickyItemSelected)

method getSelectedStickyItem*(this: CompositeRTSFormInput): ABCustomItem {.discardable.} =
        return this.rtsFormInputArray[0].getSelectedStickyItem()

method setSelectedStickyItem*(this: CompositeRTSFormInput, selectedStickyItem: ABCustomItem) =
        this.rtsFormInputArray[0].setSelectedStickyItem(selectedStickyItem)

when declared(newCompositeRTSFormInputHook3):
    newCompositeRTSFormInputHook3 = proc (groupInterface: JArray[Group], isPrimaryWaypointCreator: bool, itemIndex: JArray[int32]): RTSFormInput = newCompositeRTSFormInput(groupInterface, isPrimaryWaypointCreator, itemIndex)

