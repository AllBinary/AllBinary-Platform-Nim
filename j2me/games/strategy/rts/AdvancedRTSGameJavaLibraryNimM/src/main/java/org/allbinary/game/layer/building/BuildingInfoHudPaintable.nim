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
# package org.allbinary.game.layer.building

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/ag/layer/hud/basic/NumberStringHud as NumberStringHudModule
export NumberStringHudModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/game/layer/building/BuildingNumberHud as BuildingNumberHudModule
export BuildingNumberHudModule

type
    BuildingInfoHudPaintable* = ref object of SelectionHudPaintable
        logUtil*: LogUtil
        HEALTH*: string
        productivityHud*: NumberStringHud
        efficiencyHud*: NumberStringHud
        healthHud*: NumberStringHud
        maxHealthHud*: NumberStringHud
        rtsLayer*: PathFindingLayerInterface
        currentHealth*: int32

proc newBuildingInfoHudPaintable*(): BuildingInfoHudPaintable
proc initBuildingInfoHudPaintable*(this: BuildingInfoHudPaintable)
proc getInstance*(t: typedesc[BuildingInfoHudPaintable]): BuildingInfoHudPaintable {.discardable.}
method updateMeasurement*(this: BuildingInfoHudPaintable, graphics: Graphics)
method setBasicColorP*(this: BuildingInfoHudPaintable, basicColor: BasicColor)
method paint*(this: BuildingInfoHudPaintable, graphics: Graphics)
method updateSelectionInfo*(this: BuildingInfoHudPaintable)
method setRtsLayer*(this: BuildingInfoHudPaintable, rtsLayer: PathFindingLayerInterface) {.base.}

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/game/ag/layer/hud/basic/NumberStringHudFactory as NumberStringHudFactoryModule
export NumberStringHudFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/game/graphics/hud/BasicHudFactory as BasicHudFactoryModule
export BasicHudFactoryModule
import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule
import org/allbinary/graphics/font/MyFontProcessor as MyFontProcessorModule
export MyFontProcessorModule
import org/allbinary/logic/math/MathUtil as MathUtilModule
export MathUtilModule
import org/allbinary/game/layer/building/BuildingLayer as BuildingLayerModule
export BuildingLayerModule

var BuildingInfoHudPaintable_instanceValue: BuildingInfoHudPaintable
var BuildingInfoHudPaintable_instanceSet = false
var BuildingInfoHudPaintable_instanceFailed = false
proc instance*(t: typedesc[BuildingInfoHudPaintable]): BuildingInfoHudPaintable =
    if not BuildingInfoHudPaintable_instanceSet:
        BuildingInfoHudPaintable_instanceSet = true
        try:
            BuildingInfoHudPaintable_instanceValue = newBuildingInfoHudPaintable()
        except JException:
            BuildingInfoHudPaintable_instanceFailed = true
            raise
    elif BuildingInfoHudPaintable_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BuildingInfoHudPaintable")
    BuildingInfoHudPaintable_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBuildingInfoHudPaintable(this: BuildingInfoHudPaintable) =
    this.logUtil = LogUtil.getInstance()
    this.HEALTH = "Health:"
    
    
    
    
    this.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic
    this.currentHealth = 0
    discard

proc getInstance*(t: typedesc[BuildingInfoHudPaintable]): BuildingInfoHudPaintable {.discardable.} =
        return BuildingInfoHudPaintable.instance

proc initBuildingInfoHudPaintable*(this: BuildingInfoHudPaintable) =
        initSelectionHudPaintable(this)
        this.initFieldsBuildingInfoHudPaintable()
        let numberStringHudFactory: NumberStringHudFactory = NumberStringHudFactory.getInstance()
        var productivityHud: NumberStringHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        var efficiencyHud: NumberStringHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        var healthHud: NumberStringHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        var maxHealthHud: NumberStringHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        try:
            let basicHudFactory: BasicHudFactory = BasicHudFactory.getInstance()
            let basicColor: BasicColor = this.getBasicColorP()
            let textX: int32 = this.textX
            let y: int32 = this.y
            productivityHud = newBuildingNumberHud("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, true)
            efficiencyHud = newBuildingNumberHud("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, false)
            healthHud = newBuildingNumberHud(this.HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true)
            maxHealthHud = newBuildingNumberHud("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, jLength(this.HEALTH) +% 1, false)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e)
        this.productivityHud = productivityHud
        this.efficiencyHud = efficiencyHud
        this.healthHud = healthHud
        this.maxHealthHud = maxHealthHud

proc newBuildingInfoHudPaintable*(): BuildingInfoHudPaintable =
    result = jnewNamed(BuildingInfoHudPaintable(), "org.allbinary.game.layer.building.BuildingInfoHudPaintable")
    initBuildingInfoHudPaintable(result)

method updateMeasurement*(this: BuildingInfoHudPaintable, graphics: Graphics) =
        let font: Font = graphics.getFont()
        let totalLength: int32 = jLength(this.HEALTH) +% MathUtil.getInstance().getTotalDigits(this.currentHealth)
        this.maxHealthHud.setX(this.textX +% MyFontProcessor.defaultStringWidth(font, totalLength))
        this.myFontProcessor = MyFontProcessor.getInstance()

method setBasicColorP*(this: BuildingInfoHudPaintable, basicColor: BasicColor) =
        jSuperStatement(procCall(SelectionHudPaintable(this).setBasicColorP(basicColor)))
        this.productivityHud.setBasicColorP(basicColor)
        this.efficiencyHud.setBasicColorP(basicColor)
        this.healthHud.setBasicColorP(basicColor)
        this.maxHealthHud.setBasicColorP(basicColor)

method paint*(this: BuildingInfoHudPaintable, graphics: Graphics) =
        jSuperStatement(procCall(SelectionHudPaintable(this).paint(graphics)))
        this.myFontProcessor.process(graphics)
        this.productivityHud.paint(graphics)
        this.efficiencyHud.paint(graphics)
        this.healthHud.paint(graphics)
        this.maxHealthHud.paint(graphics)
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y)

method updateSelectionInfo*(this: BuildingInfoHudPaintable) =
        let buildingLayer: BuildingLayer = BuildingLayer(JObject(this.rtsLayer))
        this.setName(buildingLayer.getName())
        this.setAnimationInterface(buildingLayer.getVerticleBuildAnimationInterface())
        this.productivityHud.set(buildingLayer.getProductivity())
        this.efficiencyHud.set(buildingLayer.getEfficiency() div 100)
        this.currentHealth = buildingLayer.getHealthInterface().getHealth()
        this.healthHud.set(this.currentHealth)
        this.myFontProcessor = this.updateMyFontProcessor
        this.maxHealthHud.set(buildingLayer.getHealthInterface().getMaxHealth())

method setRtsLayer*(this: BuildingInfoHudPaintable, rtsLayer: PathFindingLayerInterface) {.base.} =
        this.rtsLayer = rtsLayer

when defined(jStaticCheck):
    proc jStaticCheckBuildingInfoHudPaintable() {.used.} =
        discard BuildingInfoHudPaintable.getInstance()
        discard BuildingInfoHudPaintable.instance


when defined(jClinits):
    proc jclinitBuildingInfoHudPaintable*() =
        discard BuildingInfoHudPaintable.instance


when declared(newBuildingInfoHudPaintableHook0):
    newBuildingInfoHudPaintableHook0 = proc (): SelectionHudPaintable = newBuildingInfoHudPaintable()

