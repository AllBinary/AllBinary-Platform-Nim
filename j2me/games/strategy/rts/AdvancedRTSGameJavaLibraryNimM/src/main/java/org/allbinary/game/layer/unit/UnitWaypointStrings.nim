#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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

type
    UnitWaypointStrings* = ref object of JObject
        PATHING*: string
        WANDERING*: string
        THINKING*: string
        THINKING_ABOUT_TARGET*: string
        TARGET*: string
        KILL*: string
        STOP*: string
        WAYPOINT_DESTROYED_SHORT*: string
        WAYPOINT_DESTROYED*: string
        ALL_VISITED_SHORT*: string
        ALL_VISITED*: string
        ALREADY_THERE_SHORT*: string
        ALREADY_THERE*: string
        NEXT_PATH_NODE*: string
        U_ALL_VISITED_SHORT*: string
        U_ALREADY_THERE_SHORT*: string
        VISITED_MOST_OF_THE_PATH*: string
        RETURNING_AS_WAYPOINT_PATH_LIST*: string

proc newUnitWaypointStrings*(): UnitWaypointStrings
proc getInstance*(t: typedesc[UnitWaypointStrings]): UnitWaypointStrings {.discardable.}

import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule

var UnitWaypointStrings_instanceValue: UnitWaypointStrings
var UnitWaypointStrings_instanceSet = false
var UnitWaypointStrings_instanceFailed = false
proc instance*(t: typedesc[UnitWaypointStrings]): UnitWaypointStrings =
    if not UnitWaypointStrings_instanceSet:
        UnitWaypointStrings_instanceSet = true
        try:
            UnitWaypointStrings_instanceValue = newUnitWaypointStrings()
        except JException:
            UnitWaypointStrings_instanceFailed = true
            raise
    elif UnitWaypointStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UnitWaypointStrings")
    UnitWaypointStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsUnitWaypointStrings(this: UnitWaypointStrings) =
    this.PATHING = "Pathing"
    this.WANDERING = "Order?"
    this.THINKING = "Thinking"
    this.THINKING_ABOUT_TARGET = "Hmmm"
    this.TARGET = "Target"
    this.KILL = "Kill!"
    this.STOP = "Stop"
    this.WAYPOINT_DESTROYED_SHORT = "Uh Oh"
    this.WAYPOINT_DESTROYED = "Waypoint Destroyed"
    this.ALL_VISITED_SHORT = "Arrived"
    this.ALL_VISITED = "All Visited"
    this.ALREADY_THERE_SHORT = "Again?"
    this.ALREADY_THERE = "Already There"
    this.NEXT_PATH_NODE = jstr(CommonLabels.getInstance().NEXT) & jstr(" Path Node")
    this.U_ALL_VISITED_SHORT = " Arrived"
    this.U_ALREADY_THERE_SHORT = " Again?"
    this.VISITED_MOST_OF_THE_PATH = " visited most of the path"
    this.RETURNING_AS_WAYPOINT_PATH_LIST = " returning as waypointPathsList was runningWaypointPathList"
    discard

proc initUnitWaypointStrings*(this: UnitWaypointStrings) =
    this.initFieldsUnitWaypointStrings()

proc newUnitWaypointStrings*(): UnitWaypointStrings =
    result = jnewNamed(UnitWaypointStrings(), "org.allbinary.game.layer.unit.UnitWaypointStrings")
    initUnitWaypointStrings(result)

proc getInstance*(t: typedesc[UnitWaypointStrings]): UnitWaypointStrings {.discardable.} =
        return UnitWaypointStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckUnitWaypointStrings() {.used.} =
        discard UnitWaypointStrings.getInstance()
        discard UnitWaypointStrings.instance


when defined(jClinits):
    proc jclinitUnitWaypointStrings*() =
        discard UnitWaypointStrings.instance


