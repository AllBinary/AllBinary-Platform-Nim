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
var FlagGameResources_ICONFailed = false
proc ICON*(t: typedesc[FlagGameResources]): string =
    if not FlagGameResources_ICONSet:
        FlagGameResources_ICONSet = true
        try:
            FlagGameResources_ICONValue = "_icon"
        except JException:
            FlagGameResources_ICONFailed = true
            raise
    elif FlagGameResources_ICONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FlagGameResources")
    FlagGameResources_ICONValue

var FlagGameResources_BUILDValue: string
var FlagGameResources_BUILDSet = false
var FlagGameResources_BUILDFailed = false
proc BUILD*(t: typedesc[FlagGameResources]): string =
    if not FlagGameResources_BUILDSet:
        FlagGameResources_BUILDSet = true
        try:
            FlagGameResources_BUILDValue = "_build"
        except JException:
            FlagGameResources_BUILDFailed = true
            raise
    elif FlagGameResources_BUILDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FlagGameResources")
    FlagGameResources_BUILDValue

var FlagGameResources_DESTROYValue: string
var FlagGameResources_DESTROYSet = false
var FlagGameResources_DESTROYFailed = false
proc DESTROY*(t: typedesc[FlagGameResources]): string =
    if not FlagGameResources_DESTROYSet:
        FlagGameResources_DESTROYSet = true
        try:
            FlagGameResources_DESTROYValue = "_destroy"
        except JException:
            FlagGameResources_DESTROYFailed = true
            raise
    elif FlagGameResources_DESTROYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FlagGameResources")
    FlagGameResources_DESTROYValue

import org/allbinary/game/layer/resources/GameGraphicsResourceUtil as GameGraphicsResourceUtilModule
export GameGraphicsResourceUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var FlagGameResources_ICON_BUILDValue: string
var FlagGameResources_ICON_BUILDSet = false
var FlagGameResources_ICON_BUILDFailed = false
proc ICON_BUILDPrivate*(t: typedesc[FlagGameResources]): string =
    if not FlagGameResources_ICON_BUILDSet:
        FlagGameResources_ICON_BUILDSet = true
        try:
            FlagGameResources_ICON_BUILDValue = jstr("_icon") & jstr(FlagGameResources.BUILD)
        except JException:
            FlagGameResources_ICON_BUILDFailed = true
            raise
    elif FlagGameResources_ICON_BUILDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FlagGameResources")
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
    result = jnewNamed(FlagGameResources(), "org.allbinary.game.layer.waypoint.FlagGameResources")
    initFlagGameResources(result)

method append*(this: FlagGameResources, ROOT: string, sizeString: string) =
        jSuperStatement(procCall(BasicGameResources(this).append(ROOT, sizeString)))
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


when defined(jClinits):
    proc jclinitFlagGameResources*() =
        discard FlagGameResources.ICON_BUILDPrivate


when declared(newFlagGameResourcesHook0):
    newFlagGameResourcesHook0 = proc (): BasicGameResources = newFlagGameResources()

