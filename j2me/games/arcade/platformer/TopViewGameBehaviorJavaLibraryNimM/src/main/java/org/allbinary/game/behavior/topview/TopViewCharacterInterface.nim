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
# package org.allbinary.game.behavior.topview

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule

type
    TopViewCharacterInterface* = ref object of JObject

proc newTopViewCharacterInterface*(): TopViewCharacterInterface = TopViewCharacterInterface()



method terrainMove*(this: TopViewCharacterInterface, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], x: int32, y: int32) {.base.} =
        raise newJException("AbstractMethodError", "terrainMove")

method terrainEvent*(this: TopViewCharacterInterface, x: int32, y: int32, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        raise newJException("AbstractMethodError", "terrainEvent")

method move*(this: TopViewCharacterInterface) {.base.} =
        raise newJException("AbstractMethodError", "move")

method upp*(this: TopViewCharacterInterface) {.base.} =
        raise newJException("AbstractMethodError", "upp")

method leftp*(this: TopViewCharacterInterface) {.base.} =
        raise newJException("AbstractMethodError", "leftp")

method rightp*(this: TopViewCharacterInterface) {.base.} =
        raise newJException("AbstractMethodError", "rightp")

method reset*(this: TopViewCharacterInterface) {.base.} =
        raise newJException("AbstractMethodError", "reset")

