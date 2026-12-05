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
# package org.allbinary.game.layer.waypoint

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/resources/BasicGameResources as BasicGameResourcesModule
export BasicGameResourcesModule

type
    FlagGameResources* = ref object of BasicGameResources
        NAME*: string
        RESOURCE_ICON_ANIMATION*: string
        RESOURCE_ICON_BUILD*: string
        RESOURCE_ICON*: string
        ICON_SIZE*: string

proc newFlagGameResources*(): FlagGameResources
proc initFlagGameResources*(this: FlagGameResources)
method append*(this: FlagGameResources, ROOT: string, sizeString: string)

var FlagGameResources_ICONValue: string
var FlagGameResources_ICONSet = false
proc ICON*(t: typedesc[FlagGameResources]): string =
    if not FlagGameResources_ICONSet:
        FlagGameResources_ICONSet = true
        FlagGameResources_ICONValue = "_icon"
    FlagGameResources_ICONValue

var FlagGameResources_BUILDValue: string
var FlagGameResources_BUILDSet = false
proc BUILD*(t: typedesc[FlagGameResources]): string =
    if not FlagGameResources_BUILDSet:
        FlagGameResources_BUILDSet = true
        FlagGameResources_BUILDValue = "_build"
    FlagGameResources_BUILDValue

var FlagGameResources_DESTROYValue: string
var FlagGameResources_DESTROYSet = false
proc DESTROY*(t: typedesc[FlagGameResources]): string =
    if not FlagGameResources_DESTROYSet:
        FlagGameResources_DESTROYSet = true
        FlagGameResources_DESTROYValue = "_destroy"
    FlagGameResources_DESTROYValue

import org/allbinary/game/layer/resources/GameGraphicsResourceUtil as GameGraphicsResourceUtilModule
export GameGraphicsResourceUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var FlagGameResources_ICON_BUILDValue: string
var FlagGameResources_ICON_BUILDSet = false
proc ICON_BUILDPrivate*(t: typedesc[FlagGameResources]): string =
    if not FlagGameResources_ICON_BUILDSet:
        FlagGameResources_ICON_BUILDSet = true
        FlagGameResources_ICON_BUILDValue = jstr("_icon") & jstr(FlagGameResources.BUILD)
    FlagGameResources_ICON_BUILDValue


# Java field initializers run after the base initializer
proc initFieldsFlagGameResources(this: FlagGameResources) =
    this.NAME = StringUtil.getInstance().EMPTY_STRING
    this.RESOURCE_ICON_ANIMATION = StringUtil.getInstance().EMPTY_STRING
    this.RESOURCE_ICON_BUILD = StringUtil.getInstance().EMPTY_STRING
    this.RESOURCE_ICON = StringUtil.getInstance().EMPTY_STRING
    this.ICON_SIZE = "_64_by_64.png"
    discard

proc initFlagGameResources*(this: FlagGameResources) =
        initBasicGameResources(this)
        this.initFieldsFlagGameResources()
        discard

proc newFlagGameResources*(): FlagGameResources =
    result = FlagGameResources()
    initFlagGameResources(result)

method append*(this: FlagGameResources, ROOT: string, sizeString: string) =
        jSuperStatement(procCall BasicGameResources(this).append(ROOT, sizeString))
        var string: string = GameGraphicsResourceUtil.getInstance().getName()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(ROOT)
        BasicGameResources.stringBuffer.append(FlagGameResources.DESTROY)
        BasicGameResources.stringBuffer.append(string)
        BasicGameResources.stringBuffer.append(sizeString)
        this.RESOURCE_DESTROY = BasicGameResources.stringBuffer.toString()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(FlagGameResources.ICON)
        BasicGameResources.stringBuffer.append(ROOT)
        this.RESOURCE_ICON_ANIMATION = BasicGameResources.stringBuffer.toString()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(ROOT)
        BasicGameResources.stringBuffer.append(FlagGameResources.ICON)
        BasicGameResources.stringBuffer.append(string)
        BasicGameResources.stringBuffer.append(this.ICON_SIZE)
        this.RESOURCE_ICON = BasicGameResources.stringBuffer.toString()
        BasicGameResources.stringBuffer.delete(0, BasicGameResources.stringBuffer.length())
        BasicGameResources.stringBuffer.append(ROOT)
        BasicGameResources.stringBuffer.append(FlagGameResources.ICON_BUILDPrivate)
        BasicGameResources.stringBuffer.append(string)
        BasicGameResources.stringBuffer.append(this.ICON_SIZE)
        this.RESOURCE_ICON_BUILD = BasicGameResources.stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckFlagGameResources() {.used.} =
        discard FlagGameResources.ICON_BUILDPrivate


when declared(newFlagGameResourcesHook0):
    newFlagGameResourcesHook0 = proc (): BasicGameResources = newFlagGameResources()

