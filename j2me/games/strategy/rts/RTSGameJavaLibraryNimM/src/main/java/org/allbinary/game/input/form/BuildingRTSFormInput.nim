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
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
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
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule

type
    BuildingRTSFormInput* = ref object of RTSFormInput
        isUnitProducer*: bool
        buildOnPathGameNotificationEvent*: GameNotificationEvent
        spotTakenGameNotificationEvent*: GameNotificationEvent
        selectBuildSpotGameNotificationEvent*: GameNotificationEvent
        roadCollisionGameNotificationEvent*: GameNotificationEvent
        noMoneyGameNotificationEvent*: GameNotificationEvent
        buildingCollisionGameNotificationEvent*: GameNotificationEvent
        structureToCloseCollisionGameNotificationEvent*: GameNotificationEvent
        buildingGameNotificationEvent*: GameNotificationEvent
        mapEdgeGameNotificationEvent*: GameNotificationEvent
        dropCellPositionHistory*: DropCellPositionHistory

proc newBuildingRTSFormInput*(groupInterface: JArray[Group], isUnitProducer: bool): BuildingRTSFormInput
proc initBuildingRTSFormInput*(this: BuildingRTSFormInput, groupInterface: JArray[Group], isUnitProducer: bool)
method setAllBinaryGameLayerManager*(this: BuildingRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method processGameSpecific*(this: BuildingRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, itemIndex: int32)
method isPositionBlocked*(this: BuildingRTSFormInput): bool {.base, discardable.}
method isDemoLocked*(this: BuildingRTSFormInput, item: ABCustomItem): bool {.base, discardable.}
method buildFromMotionInput*(this: BuildingRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, itemIndex: int32) {.base.}
method attemptBuild*(this: BuildingRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, layerInterface: RTSLayer, itemIndex: int32): bool {.base, discardable.}
method isBuildAttemptValid*(this: BuildingRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerInterface: RTSLayer): bool {.base, discardable.}
method add*(this: BuildingRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, layerInterface: RTSLayer) {.base.}
method isSurroundingCellsOffMap*(this: BuildingRTSFormInput, layerInterface: RTSLayer): bool {.base, discardable.}

import org/allbinary/game/input/RTSPlayerGameInput as RTSPlayerGameInputModule
export RTSPlayerGameInputModule
import org/allbinary/game/layer/DemoLockedWithCostLayerInterfaceFactoryInterface as DemoLockedWithCostLayerInterfaceFactoryInterfaceModule
export DemoLockedWithCostLayerInterfaceFactoryInterfaceModule
import org/allbinary/game/layer/GeographicMapCellPositionAreaBase as GeographicMapCellPositionAreaBaseModule
export GeographicMapCellPositionAreaBaseModule
import org/allbinary/game/layer/RTSGameStrings as RTSGameStringsModule
export RTSGameStringsModule
import org/allbinary/game/layer/capital/Capital as CapitalModule
export CapitalModule
import org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem as LayerInterfaceFactoryImageItemModule
export LayerInterfaceFactoryImageItemModule
import org/allbinary/media/audio/BuildingSound as BuildingSoundModule
export BuildingSoundModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil as LockedFeatureNotificationUtilModule
export LockedFeatureNotificationUtilModule
import org/allbinary/logic/system/security/licensing/LockedUtil as LockedUtilModule
export LockedUtilModule
import org/allbinary/game/layer/hud/event/GameNotificationEventHandler as GameNotificationEventHandlerModule
export GameNotificationEventHandlerModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/audio/ErrorSound as ErrorSoundModule
export ErrorSoundModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory as RaceTrackGeographicMapCellTypeFactoryModule
export RaceTrackGeographicMapCellTypeFactoryModule


# Java field initializers run after the base initializer
proc initFieldsBuildingRTSFormInput(this: BuildingRTSFormInput) =
    
    
    
    
    
    
    
    
    
    
    this.dropCellPositionHistory = DropCellPositionHistory.getInstance()
    discard

proc initBuildingRTSFormInput*(this: BuildingRTSFormInput, groupInterface: JArray[Group], isUnitProducer: bool) =
        initRTSFormInput(this, groupInterface)
        this.initFieldsBuildingRTSFormInput()
        this.isUnitProducer = isUnitProducer
        let smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        let basicColorFactory: BasicColorFactory = BasicColorFactory.getInstance()
        this.buildOnPathGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().BUILD_ON_PATH, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        this.spotTakenGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        this.selectBuildSpotGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().SELECT_BUILD_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        this.roadCollisionGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        this.noMoneyGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        this.buildingCollisionGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        this.structureToCloseCollisionGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().STRUCTURE_TO_CLOSE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        this.buildingGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().BUILDING, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        this.mapEdgeGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().MAP_EDGE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)

proc newBuildingRTSFormInput*(groupInterface: JArray[Group], isUnitProducer: bool): BuildingRTSFormInput =
    result = jnewNamed(BuildingRTSFormInput(), "org.allbinary.game.input.form.BuildingRTSFormInput")
    initBuildingRTSFormInput(result, groupInterface, isUnitProducer)

method setAllBinaryGameLayerManager*(this: BuildingRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        jSuperStatement(procCall(RTSFormInput(this).setAllBinaryGameLayerManager(allBinaryGameLayerManager)))
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(allBinaryGameLayerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        this.buildOnPathGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.selectBuildSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.structureToCloseCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.buildingGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.mapEdgeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())

method processGameSpecific*(this: BuildingRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, itemIndex: int32) =
        jSuperStatement(procCall(RTSFormInput(this).process(layerManager)))
        this.buildFromMotionInput(rtsPlayerLayerInterface, layerManager, item, itemIndex)

method isPositionBlocked*(this: BuildingRTSFormInput): bool {.base, discardable.} =
        return this.dropCellPositionHistory.isCellPositionWithDrop(this.getSelectedGeographicCellPosition())

method isDemoLocked*(this: BuildingRTSFormInput, item: ABCustomItem): bool {.base, discardable.} =
        let factoryItem: LayerInterfaceFactoryImageItem = LayerInterfaceFactoryImageItem(JObject(item))
        let layerInterfaceFactoryInterface: DemoLockedWithCostLayerInterfaceFactoryInterface = DemoLockedWithCostLayerInterfaceFactoryInterface(JObject(factoryItem.getLayerInterfaceFactoryInterface()))
        if LockedUtil.getInstance().isLocked() and layerInterfaceFactoryInterface.isDemoLocked():
            return true
        else:
            return false

method buildFromMotionInput*(this: BuildingRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, itemIndex: int32) {.base.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF(commonStrings.START, this, "buildFromMotionInput")
        if (jIsNil(layerManager)):
            raise newJException("RuntimeException", "")
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(layerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        if this.isDemoLocked(item):
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            LockedFeatureNotificationUtil.getInstance().fireWithColor(geographicMapInterface.getForegroundBasicColor())
            return
        let geographicMapCellPosition: GeographicMapCellPosition = this.getSelectedGeographicCellPosition()
        if (not jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            if (not this.isPositionBlocked()):
                let geographicMapCellType: GeographicMapCellType = geographicMapInterface.getCellTypeAt(geographicMapCellPosition)
                let raceTrackGeographicMapCellTypeFactory: RaceTrackGeographicMapCellTypeFactory = RaceTrackGeographicMapCellTypeFactory(JObject(geographicMapInterface.getGeographicMapCellTypeFactory()))
                if (not raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)):
                    if this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance():
                        this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, item, geographicMapCellPosition)
                        discard
                    else:
                        let positionedLayer: RTSLayer = RTSLayer(JObject(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]))
                        let cellPoint: GPoint = geographicMapCellPosition.getPoint()
                        positionedLayer.setPosition(cellPoint.getX(), cellPoint.getY(), cellPoint.getZ())
                        positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface)
                    let rtsLayer: RTSLayer = RTSLayer(JObject(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]))
                    this.attemptBuild(rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex)
                    discard
                else:
                    rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                    if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                        GameNotificationEventHandler.getInstance().fireEvent(this.buildOnPathGameNotificationEvent)
            else:
                rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                    GameNotificationEventHandler.getInstance().fireEvent(this.spotTakenGameNotificationEvent)
        else:
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.selectBuildSpotGameNotificationEvent)

method attemptBuild*(this: BuildingRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, layerInterface: RTSLayer, itemIndex: int32): bool {.base, discardable.} =
        this.logUtil.putF(newStringMaker().append("Layer: ").append(StringUtil.getInstance().toString(layerInterface)).toString(), this, "attemptBuild")
        let geographicMapCellPositionArea: GeographicMapCellPositionAreaBase = layerInterface.geographicMapCellPositionAreaBase
        let occupyList: BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        if (not this.isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface)):
            return false
        var geographicMapCellType: GeographicMapCellType = nil
        block:
            var index: int32 = occupyList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(layerManager))
                let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                geographicMapCellType = geographicMapInterface.getCellTypeAt(GeographicMapCellPosition(JObject(occupyList.get(index))))
                let raceTrackGeographicMapCellTypeFactory: RaceTrackGeographicMapCellTypeFactory = RaceTrackGeographicMapCellTypeFactory(JObject(geographicMapInterface.getGeographicMapCellTypeFactory()))
                if raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType):
                    rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                    if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                        GameNotificationEventHandler.getInstance().fireEvent(this.roadCollisionGameNotificationEvent)
                    return false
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
            capital.removeMoney(cost)
            this.add(rtsPlayerLayerInterface, layerManager, layerInterface)
            return true
        else:
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent)
            return false

method isBuildAttemptValid*(this: BuildingRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerInterface: RTSLayer): bool {.base, discardable.} =
        let geographicMapCellPositionArea: GeographicMapCellPositionAreaBase = layerInterface.geographicMapCellPositionAreaBase
        let occupyList: BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        if this.dropCellPositionHistory.anyCellPositionWithDrop(occupyList):
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.buildingCollisionGameNotificationEvent)
            return false
        if this.isUnitProducer and this.dropCellPositionHistory.anyCellPositionWithDrop(geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList()):
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.structureToCloseCollisionGameNotificationEvent)
            return false
        else:
            if this.isSurroundingCellsOffMap(layerInterface):
                rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                    GameNotificationEventHandler.getInstance().fireEvent(this.mapEdgeGameNotificationEvent)
                return false
        return true

method add*(this: BuildingRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, layerInterface: RTSLayer) {.base.} =
        let geographicMapCellPositionArea: GeographicMapCellPositionAreaBase = layerInterface.geographicMapCellPositionAreaBase
        let occupyList: BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        this.dropCellPositionHistory.addAll(occupyList, layerInterface)
        let rtsPlayerGameInput: RTSPlayerGameInput = RTSPlayerGameInput(JObject(rtsPlayerLayerInterface.getPlayerGameInput()))
        rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, this.getSelectedGeographicCellPosition())
        layerManager.append(layerInterface)
        rtsPlayerLayerInterface.add(BuildingSound.getInstance())
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
            GameNotificationEventHandler.getInstance().fireEvent(this.buildingGameNotificationEvent)

method isSurroundingCellsOffMap*(this: BuildingRTSFormInput, layerInterface: RTSLayer): bool {.base, discardable.} =
        var geographicMapCellPositionArea: GeographicMapCellPositionAreaBase = layerInterface.geographicMapCellPositionAreaBase
        var occupyList: BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        var surroundList: BasicArrayList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList()
        var occupySize: int32 = occupyList.size()
        var surroundSize: int32 = surroundList.size()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("occupySize: ")
        stringBuffer.appendint(occupySize)
        stringBuffer.append(" surroundSize: ")
        stringBuffer.appendint(surroundSize)
        stringBuffer.append(" surroundList: ")
        stringBuffer.append(StringUtil.getInstance().toString(surroundList))
        this.logUtil.putF(stringBuffer.toString(), this, "isSurroundingCellsOffMap")
        var isSurroundOffMap: bool = false
        if occupySize == 1 and surroundSize != 8:
            isSurroundOffMap = true
            discard
        elif occupySize == 4 and surroundSize != 12:
            isSurroundOffMap = true
        if occupySize == 0 or isSurroundOffMap:
            return true
        else:
            return false

when declared(newBuildingRTSFormInputHook2):
    newBuildingRTSFormInputHook2 = proc (groupInterface: JArray[Group], isUnitProducer: bool): RTSFormInput = newBuildingRTSFormInput(groupInterface, isUnitProducer)

