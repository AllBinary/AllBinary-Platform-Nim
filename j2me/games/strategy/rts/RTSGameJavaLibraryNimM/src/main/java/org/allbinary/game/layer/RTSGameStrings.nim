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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java

type
    RTSGameStrings* = ref object of JObject
        DRAG_TO_SPOT*: string
        NOT_YOURS*: string
        NEW_UNIT*: string
        NEW_WAYPOINT*: string
        BUILDING*: string
        UPGRADE*: string
        DOWNGRADE*: string
        NO_MONEY*: string
        SPOT_TAKEN*: string
        BUILDING_COLLISION*: string
        STRUCTURE_TO_CLOSE*: string
        MAP_EDGE*: string
        ROAD_COLLISION*: string
        SELECT_BUILD_SPOT*: string
        BUILD_ON_PATH*: string
        DRAGGABLE*: string

proc newRTSGameStrings*(): RTSGameStrings
proc getInstance*(t: typedesc[RTSGameStrings]): RTSGameStrings {.discardable.}


var RTSGameStrings_instanceValue: RTSGameStrings
var RTSGameStrings_instanceSet = false
var RTSGameStrings_instanceFailed = false
proc instance*(t: typedesc[RTSGameStrings]): RTSGameStrings =
    if not RTSGameStrings_instanceSet:
        RTSGameStrings_instanceSet = true
        try:
            RTSGameStrings_instanceValue = newRTSGameStrings()
        except JException:
            RTSGameStrings_instanceFailed = true
            raise
    elif RTSGameStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSGameStrings")
    RTSGameStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsRTSGameStrings(this: RTSGameStrings) =
    this.DRAG_TO_SPOT = "Please Drag"
    this.NOT_YOURS = "Not Yours"
    this.NEW_UNIT = "New Unit"
    this.NEW_WAYPOINT = "New Waypoint"
    this.BUILDING = "Building"
    this.UPGRADE = "Upgrading"
    this.DOWNGRADE = "Downgrading"
    this.NO_MONEY = "Not Enough Money"
    this.SPOT_TAKEN = "Spot Taken"
    this.BUILDING_COLLISION = "Building Collision"
    this.STRUCTURE_TO_CLOSE = "Building To Close"
    this.MAP_EDGE = "Map Edge"
    this.ROAD_COLLISION = "Road Collision"
    this.SELECT_BUILD_SPOT = "Select Build Spot"
    this.BUILD_ON_PATH = "Not On Path"
    this.DRAGGABLE = "Draggable"
    discard

proc initRTSGameStrings*(this: RTSGameStrings) =
    this.initFieldsRTSGameStrings()

proc newRTSGameStrings*(): RTSGameStrings =
    result = jnewNamed(RTSGameStrings(), "org.allbinary.game.layer.RTSGameStrings")
    initRTSGameStrings(result)

proc getInstance*(t: typedesc[RTSGameStrings]): RTSGameStrings {.discardable.} =
        return RTSGameStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckRTSGameStrings() {.used.} =
        discard RTSGameStrings.getInstance()
        discard RTSGameStrings.instance


when defined(jClinits):
    proc jclinitRTSGameStrings*() =
        discard RTSGameStrings.instance


