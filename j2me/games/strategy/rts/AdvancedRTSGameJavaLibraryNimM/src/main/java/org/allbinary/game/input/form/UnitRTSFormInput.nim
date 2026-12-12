#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/hud/event/GameNotificationEvent as GameNotificationEventModule
export GameNotificationEventModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule

type
    UnitRTSFormInput* = ref object of RTSFormInput
        noMoneyGameNotificationEvent*: GameNotificationEvent
        newUnitGameNotificationEvent*: GameNotificationEvent

proc newUnitRTSFormInput*(groupInterface: JArray[Group]): UnitRTSFormInput
proc initUnitRTSFormInput*(this: UnitRTSFormInput, groupInterface: JArray[Group])
method setAllBinaryGameLayerManager*(this: UnitRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method processGameSpecific*(this: UnitRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, itemIndex: int32)
method attemptBuild*(this: UnitRTSFormInput, associatedRtsLayer: RTSLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, layerInterface: RTSLayer, itemIndex: int32) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/game/layer/AdvancedPlayerOwnedRTSLayers as AdvancedPlayerOwnedRTSLayersModule
export AdvancedPlayerOwnedRTSLayersModule
import org/allbinary/game/layer/AdvancedRTSGameLayer as AdvancedRTSGameLayerModule
export AdvancedRTSGameLayerModule
import org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface as AdvancedRTSPlayerLayerInterfaceModule
export AdvancedRTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/RTSGameStrings as RTSGameStringsModule
export RTSGameStringsModule
import org/allbinary/game/layer/capital/Capital as CapitalModule
export CapitalModule
import org/allbinary/game/layer/unit/UnitLayer as UnitLayerModule
export UnitLayerModule
import org/allbinary/game/layer/waypoint/WorkWaypoint as WorkWaypointModule
export WorkWaypointModule
import org/allbinary/media/audio/BuildingSound as BuildingSoundModule
export BuildingSoundModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/game/layer/GeographicMapCellPositionAreaBase as GeographicMapCellPositionAreaBaseModule
export GeographicMapCellPositionAreaBaseModule
import org/allbinary/game/layer/hud/event/GameNotificationEventHandler as GameNotificationEventHandlerModule
export GameNotificationEventHandlerModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/media/audio/ErrorSound as ErrorSoundModule
export ErrorSoundModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/game/input/form/AssignWaypointsUtil as AssignWaypointsUtilModule
export AssignWaypointsUtilModule
import org/allbinary/game/input/form/PlayersSingletonFactory as PlayersSingletonFactoryModule
export PlayersSingletonFactoryModule

var UnitRTSFormInput_DECAL_IDValue: int32
var UnitRTSFormInput_DECAL_IDSet = false
var UnitRTSFormInput_DECAL_IDFailed = false
proc DECAL_ID*(t: typedesc[UnitRTSFormInput]): int32 =
    if not UnitRTSFormInput_DECAL_IDSet:
        UnitRTSFormInput_DECAL_IDSet = true
        try:
            UnitRTSFormInput_DECAL_IDValue = SmallIntegerSingletonFactory.getInstance().getAt(23)
        except JException:
            UnitRTSFormInput_DECAL_IDFailed = true
            raise
    elif UnitRTSFormInput_DECAL_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UnitRTSFormInput")
    UnitRTSFormInput_DECAL_IDValue


# Java field initializers run after the base initializer
proc initFieldsUnitRTSFormInput(this: UnitRTSFormInput) =
    
    
    discard

proc initUnitRTSFormInput*(this: UnitRTSFormInput, groupInterface: JArray[Group]) =
        initRTSFormInput(this, groupInterface)
        this.initFieldsUnitRTSFormInput()
        let smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        let basicColorFactory: BasicColorFactory = BasicColorFactory.getInstance()
        this.noMoneyGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        this.newUnitGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().NEW_UNIT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        this.getHashtable().put(WorkWaypoint.ID, smallIntegerSingletonFactory.getAt(50))

proc newUnitRTSFormInput*(groupInterface: JArray[Group]): UnitRTSFormInput =
    result = jnewNamed(UnitRTSFormInput(), "org.allbinary.game.input.form.UnitRTSFormInput")
    initUnitRTSFormInput(result, groupInterface)

method setAllBinaryGameLayerManager*(this: UnitRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        jSuperStatement(procCall(RTSFormInput(this).setAllBinaryGameLayerManager(allBinaryGameLayerManager)))
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(allBinaryGameLayerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.newUnitGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())

method processGameSpecific*(this: UnitRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, itemIndex: int32) =
        jSuperStatement(procCall(RTSFormInput(this).process(layerManager)))
        let associatedRtsLayer2: RTSLayer = RTSLayer(JObject(associatedRtsLayer))
        let geographicMapCellPositionArea: GeographicMapCellPositionAreaBase = associatedRtsLayer2.geographicMapCellPositionAreaBase
        let geographicMapCellPosition: GeographicMapCellPosition = geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition()
        this.getHashtable().put(Layer.ID, associatedRtsLayer)
        this.getHashtable().put(UnitRTSFormInput.DECAL_ID, (AdvancedRTSPlayerLayerInterface(JObject(rtsPlayerLayerInterface))).getDecalBasicColor())
        if this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance():
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, item, geographicMapCellPosition)
            discard
        else:
            var selectedCellPoint: GPoint = geographicMapCellPosition.getPoint()
            let positionedLayer: RTSLayer = RTSLayer(JObject(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]))
            positionedLayer.setPosition(selectedCellPoint.getX(), selectedCellPoint.getY(), positionedLayer.getZP())
            let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(positionedLayer.allBinaryGameLayerManagerP))
            let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface)
        let cellPoint: GPoint = geographicMapCellPosition.getMidPoint()
        let rtsLayer: RTSLayer = RTSLayer(JObject(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]))
        rtsLayer.setPosition(cellPoint.getX() -% rtsLayer.getHalfWidth(), cellPoint.getY() -% rtsLayer.getHalfHeight(), rtsLayer.getZP())
        this.attemptBuild(associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, RTSLayer(JObject(rtsLayer)), itemIndex)

method attemptBuild*(this: UnitRTSFormInput, associatedRtsLayer: RTSLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, layerInterface: RTSLayer, itemIndex: int32) {.base.} =
        let cost: int32 = layerInterface.getCost()
        let capital: Capital = rtsPlayerLayerInterface.getCapital()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("Trying to Build: ")
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" for: $")
        stringBuffer.appendint(cost)
        stringBuffer.append(" with ")
        stringBuffer.appendint(capital.getTotalMoney())
        this.logUtil.putF(stringBuffer.toString(), this, "attemptBuild")
        if cost <= capital.getTotalMoney():
            layerInterface.construct(rtsPlayerLayerInterface)
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer.getNullInstance()
            rtsPlayerLayerInterface.add(BuildingSound.getInstance())
            capital.removeMoney(cost)
            AssignWaypointsUtil.getInstance().set(UnitLayer(JObject(layerInterface)), AdvancedRTSGameLayer(JObject(associatedRtsLayer)))
            layerManager.appendAt(layerInterface, PlayersSingletonFactory.total)
            let advancedRTSPlayerLayerInterface: AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface(JObject(rtsPlayerLayerInterface))
            let advancedPlayerOwnedRTSLayers: AdvancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers()
            advancedPlayerOwnedRTSLayers.addUnit(layerInterface)
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.newUnitGameNotificationEvent)
        else:
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent)

when defined(jStaticCheck):
    proc jStaticCheckUnitRTSFormInput() {.used.} =
        discard UnitRTSFormInput.DECAL_ID


when defined(jClinits):
    proc jclinitUnitRTSFormInput*() =
        discard UnitRTSFormInput.DECAL_ID


when declared(newUnitRTSFormInputHook1):
    newUnitRTSFormInputHook1 = proc (groupInterface: JArray[Group]): RTSFormInput = newUnitRTSFormInput(groupInterface)

