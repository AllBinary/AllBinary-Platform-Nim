#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BasicTopViewGeographicMapStrings* = ref object of JObject
        DEFAULT*: string
        OTHER*: string
        WALL*: string
        OFF_MAP*: string
        FLOOR*: string
        DOOR*: string
        STAIRS_UP*: string
        STAIRS_DOWN*: string

proc newBasicTopViewGeographicMapStrings*(): BasicTopViewGeographicMapStrings
proc getInstance*(t: typedesc[BasicTopViewGeographicMapStrings]): BasicTopViewGeographicMapStrings {.discardable.}


var BasicTopViewGeographicMapStrings_instanceValue: BasicTopViewGeographicMapStrings
var BasicTopViewGeographicMapStrings_instanceSet = false
var BasicTopViewGeographicMapStrings_instanceFailed = false
proc instance*(t: typedesc[BasicTopViewGeographicMapStrings]): BasicTopViewGeographicMapStrings =
    if not BasicTopViewGeographicMapStrings_instanceSet:
        BasicTopViewGeographicMapStrings_instanceSet = true
        try:
            BasicTopViewGeographicMapStrings_instanceValue = newBasicTopViewGeographicMapStrings()
        except JException:
            BasicTopViewGeographicMapStrings_instanceFailed = true
            raise
    elif BasicTopViewGeographicMapStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicTopViewGeographicMapStrings")
    BasicTopViewGeographicMapStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBasicTopViewGeographicMapStrings(this: BasicTopViewGeographicMapStrings) =
    this.DEFAULT = "Default"
    this.OTHER = "Other"
    this.WALL = "Wall"
    this.OFF_MAP = "OffMap"
    this.FLOOR = "Floor"
    this.DOOR = "Door"
    this.STAIRS_UP = "StairsUp"
    this.STAIRS_DOWN = "StairsDown"
    discard

proc initBasicTopViewGeographicMapStrings*(this: BasicTopViewGeographicMapStrings) =
    this.initFieldsBasicTopViewGeographicMapStrings()

proc newBasicTopViewGeographicMapStrings*(): BasicTopViewGeographicMapStrings =
    result = jnewNamed(BasicTopViewGeographicMapStrings(), "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings")
    initBasicTopViewGeographicMapStrings(result)

proc getInstance*(t: typedesc[BasicTopViewGeographicMapStrings]): BasicTopViewGeographicMapStrings {.discardable.} =
        return BasicTopViewGeographicMapStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckBasicTopViewGeographicMapStrings() {.used.} =
        discard BasicTopViewGeographicMapStrings.getInstance()
        discard BasicTopViewGeographicMapStrings.instance


when defined(jClinits):
    proc jclinitBasicTopViewGeographicMapStrings*() =
        discard BasicTopViewGeographicMapStrings.instance


