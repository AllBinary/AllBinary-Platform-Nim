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
import org/allbinary/game/layer/hud/event/GameNotificationEvent as GameNotificationEventModule
export GameNotificationEventModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule

type
    TechRTSFormInput* = ref object of RTSFormInput
        EVENT*: AllBinaryEventObject
        noMoneyGameNotificationEvent*: GameNotificationEvent

proc newTechRTSFormInput*(groupInterface: JArray[Group]): TechRTSFormInput
proc initTechRTSFormInput*(this: TechRTSFormInput, groupInterface: JArray[Group])
method setAllBinaryGameLayerManager*(this: TechRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method processGameSpecific*(this: TechRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, itemIndex: int32)

import org/allbinary/game/layer/RTSGameStrings as RTSGameStringsModule
export RTSGameStringsModule
import org/allbinary/game/layer/RTSInterface as RTSInterfaceModule
export RTSInterfaceModule
import org/allbinary/game/layer/TechnologyRTSInterfaceImageItem as TechnologyRTSInterfaceImageItemModule
export TechnologyRTSInterfaceImageItemModule
import org/allbinary/game/layer/capital/Capital as CapitalModule
export CapitalModule
import org/allbinary/game/rts/technology/event/TechEventHandler as TechEventHandlerModule
export TechEventHandlerModule
import org/allbinary/media/audio/BuildingSound as BuildingSoundModule
export BuildingSoundModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/game/layer/hud/event/GameNotificationEventHandler as GameNotificationEventHandlerModule
export GameNotificationEventHandlerModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/audio/ErrorSound as ErrorSoundModule
export ErrorSoundModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsTechRTSFormInput(this: TechRTSFormInput) =
    this.EVENT = newAllBinaryEventObject(this)
    
    discard

proc initTechRTSFormInput*(this: TechRTSFormInput, groupInterface: JArray[Group]) =
        initRTSFormInput(this, groupInterface)
        this.initFieldsTechRTSFormInput()
        let basicColorFactory: BasicColorFactory = BasicColorFactory.getInstance()
        this.noMoneyGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)

proc newTechRTSFormInput*(groupInterface: JArray[Group]): TechRTSFormInput =
    result = jnewNamed(TechRTSFormInput(), "org.allbinary.game.input.form.TechRTSFormInput")
    initTechRTSFormInput(result, groupInterface)

method setAllBinaryGameLayerManager*(this: TechRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        jSuperStatement(procCall(RTSFormInput(this).setAllBinaryGameLayerManager(allBinaryGameLayerManager)))
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(allBinaryGameLayerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())

method processGameSpecific*(this: TechRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, itemIndex: int32) =
        jSuperStatement(procCall(RTSFormInput(this).process(layerManager)))
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let stringMaker: StringMaker = newStringMaker()
        let technologyRTSInterfaceImageItem: TechnologyRTSInterfaceImageItem = TechnologyRTSInterfaceImageItem(JObject(item))
        let rtsInterface: RTSInterface = technologyRTSInterfaceImageItem.getRtsInterface()
        this.logUtil.putF(stringMaker.append("isUpgradeable: ").appendboolean(rtsInterface.isUpgradeable()).toString(), this, commonStrings.PROCESS)
        if rtsInterface.isUpgradeable():
            let cost: int32 = rtsInterface.getUpgradeCost()
            let capital: Capital = rtsPlayerLayerInterface.getCapital()
            stringMaker.delete(0, stringMaker.length())
            this.logUtil.putF(stringMaker.appendint(cost).append("<=").appendint(capital.getTotalMoney()).toString(), this, commonStrings.PROCESS)
            if cost <= capital.getTotalMoney():
                rtsPlayerLayerInterface.add(BuildingSound.getInstance())
                capital.removeMoney(cost)
                rtsInterface.upgrade()
                technologyRTSInterfaceImageItem.update()
                TechEventHandler.getInstance().fireEvent(this.EVENT)
                discard
            else:
                rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                    GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent)

when declared(newTechRTSFormInputHook1):
    newTechRTSFormInputHook1 = proc (groupInterface: JArray[Group]): RTSFormInput = newTechRTSFormInput(groupInterface)

