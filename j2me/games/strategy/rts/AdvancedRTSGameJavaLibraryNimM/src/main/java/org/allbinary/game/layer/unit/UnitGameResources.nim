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
# package org.allbinary.game.layer.unit

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/resources/BasicGameResources as BasicGameResourcesModule
export BasicGameResourcesModule

type
    UnitGameResources* = ref object of BasicGameResources
        NAME*: string
        RESOURCE_ICON_ANIMATION*: string
        RESOURCE_ICON_BUILD*: string
        RESOURCE_ICON*: string
        ICON_SIZE*: string

proc newUnitGameResources*(): UnitGameResources
proc initUnitGameResources*(this: UnitGameResources)
method append*(this: UnitGameResources, ROOT: string, sizeString: string)
method getString*(this: UnitGameResources): string {.discardable.}

var UnitGameResources_ICONValue: string
var UnitGameResources_ICONSet = false
proc ICON*(t: typedesc[UnitGameResources]): string =
    if not UnitGameResources_ICONSet:
        UnitGameResources_ICONSet = true
        UnitGameResources_ICONValue = "_icon"
    UnitGameResources_ICONValue

var UnitGameResources_BUILDValue: string
var UnitGameResources_BUILDSet = false
proc BUILD*(t: typedesc[UnitGameResources]): string =
    if not UnitGameResources_BUILDSet:
        UnitGameResources_BUILDSet = true
        UnitGameResources_BUILDValue = "_build"
    UnitGameResources_BUILDValue

var UnitGameResources_DESTROYValue: string
var UnitGameResources_DESTROYSet = false
proc DESTROY*(t: typedesc[UnitGameResources]): string =
    if not UnitGameResources_DESTROYSet:
        UnitGameResources_DESTROYSet = true
        UnitGameResources_DESTROYValue = "_destroy"
    UnitGameResources_DESTROYValue

import org/allbinary/game/layer/resources/GameGraphicsResourceUtil as GameGraphicsResourceUtilModule
export GameGraphicsResourceUtilModule
import org/allbinary/AndroidUtil as AndroidUtilModule
export AndroidUtilModule
import org/allbinary/game/configuration/feature/GraphicsFeatureFactory as GraphicsFeatureFactoryModule
export GraphicsFeatureFactoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var UnitGameResources_ICON_BUILDValue: string
var UnitGameResources_ICON_BUILDSet = false
proc ICON_BUILDPrivate*(t: typedesc[UnitGameResources]): string =
    if not UnitGameResources_ICON_BUILDSet:
        UnitGameResources_ICON_BUILDSet = true
        UnitGameResources_ICON_BUILDValue = jstr("_icon") & jstr(UnitGameResources.BUILD)
    UnitGameResources_ICON_BUILDValue


# Java field initializers run after the base initializer
proc initFieldsUnitGameResources(this: UnitGameResources) =
    this.NAME = StringUtil.getInstance().EMPTY_STRING
    this.RESOURCE_ICON_ANIMATION = StringUtil.getInstance().EMPTY_STRING
    this.RESOURCE_ICON_BUILD = StringUtil.getInstance().EMPTY_STRING
    this.RESOURCE_ICON = StringUtil.getInstance().EMPTY_STRING
    this.ICON_SIZE = "_64_by_64.png"
    discard

proc initUnitGameResources*(this: UnitGameResources) =
        initBasicGameResources(this)
        this.initFieldsUnitGameResources()
        discard

proc newUnitGameResources*(): UnitGameResources =
    result = UnitGameResources()
    initUnitGameResources(result)

method append*(this: UnitGameResources, ROOT: string, sizeString: string) =
        jSuperStatement(procCall BasicGameResources(this).append(ROOT, sizeString))
        var string: string = GameGraphicsResourceUtil.getInstance().getName()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(ROOT)
        BasicGameResources.stringBuffer.append(UnitGameResources.DESTROY)
        BasicGameResources.stringBuffer.append(string)
        BasicGameResources.stringBuffer.append(sizeString)
        this.RESOURCE_DESTROY = BasicGameResources.stringBuffer.toString()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON)
        BasicGameResources.stringBuffer.append(ROOT)
        this.RESOURCE_ICON_ANIMATION = BasicGameResources.stringBuffer.toString()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(ROOT)
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON)
        BasicGameResources.stringBuffer.append(string)
        BasicGameResources.stringBuffer.append(this.ICON_SIZE)
        this.RESOURCE_ICON = BasicGameResources.stringBuffer.toString()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(ROOT)
        BasicGameResources.stringBuffer.append(UnitGameResources.ICON_BUILDPrivate)
        BasicGameResources.stringBuffer.append(string)
        BasicGameResources.stringBuffer.append(this.ICON_SIZE)
        this.RESOURCE_ICON_BUILD = BasicGameResources.stringBuffer.toString()

method getString*(this: UnitGameResources): string {.discardable.} =
        if AndroidUtil.isAndroid():
            return GameGraphicsResourceUtil.getInstance().getStringForFeature(GraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS)
        else:
            return procCall BasicGameResources(this).getString()

when defined(jStaticCheck):
    proc jStaticCheckUnitGameResources() {.used.} =
        discard UnitGameResources.ICON_BUILDPrivate


when declared(newUnitGameResourcesHook0):
    newUnitGameResourcesHook0 = proc (): BasicGameResources = newUnitGameResources()

