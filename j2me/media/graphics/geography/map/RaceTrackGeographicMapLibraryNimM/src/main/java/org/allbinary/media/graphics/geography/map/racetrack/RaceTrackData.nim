#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule

type
    RaceTrackData* = ref object of JObject
        tileSetImage*: JQ_javax_microedition_lcdui_ImageModule.Image
        miniTileSetImage*: JQ_javax_microedition_lcdui_ImageModule.Image
        cellWidth*: int32
        cellHeight*: int32
        miniCellWidth*: int32
        miniCellHeight*: int32
        mapArray*: JArray[JArray[int32]]
        cellTypeIdToGeographicMapCellTypeArray*: JArray[int32]
        NO_OVER_PASSES_ARRAY*: JArray[CellPosition]
        overPassGeographicMapCellPositionArray*: JArray[CellPosition]
        id*: int32

proc newRaceTrackData*(id: int32, cellWidth: int32, cellHeight: int32, miniCellWidth: int32, miniCellHeight: int32, cellTypeIdToGeographicMapCellTypeArray: JArray[int32], mapArray: JArray[JArray[int32]]): RaceTrackData
proc initRaceTrackData*(this: RaceTrackData, id: int32, cellWidth: int32, cellHeight: int32, miniCellWidth: int32, miniCellHeight: int32, cellTypeIdToGeographicMapCellTypeArray: JArray[int32], mapArray: JArray[JArray[int32]])
method setMapArray*(this: RaceTrackData, mapArray: JArray[JArray[int32]]) {.base.}
method getMapArray*(this: RaceTrackData): JArray[JArray[int32]] {.base, discardable.}
method setCellTypeIdToGeographicMapCellTypeArray*(this: RaceTrackData, cellTypeIdToGeographicMapCellTypeArray: JArray[int32]) {.base.}
method getCellTypeIdToGeographicMapCellTypeArray*(this: RaceTrackData): JArray[int32] {.base, discardable.}
method setCellWidth*(this: RaceTrackData, cellWidth: int32) {.base.}
method getCellWidth*(this: RaceTrackData): int32 {.base, discardable.}
method setCellHeight*(this: RaceTrackData, cellHeight: int32) {.base.}
method getCellHeight*(this: RaceTrackData): int32 {.base, discardable.}
method getOverPassGeographicMapCellPositionArray*(this: RaceTrackData): JArray[CellPosition] {.base, discardable.}
method setOverPassGeographicMapCellPositionArray*(this: RaceTrackData, overPassGeographicMapCellPositionArray: JArray[CellPosition]) {.base.}
method getTileSetImage*(this: RaceTrackData): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method setTileSetImage*(this: RaceTrackData, tileSetImage: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.}
method getMiniTileSetImage*(this: RaceTrackData): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method setMiniTileSetImage*(this: RaceTrackData, miniTileSetImage: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.}
method getMiniCellWidth*(this: RaceTrackData): int32 {.base, discardable.}
method setMiniCellWidth*(this: RaceTrackData, miniCellWidth: int32) {.base.}
method getMiniCellHeight*(this: RaceTrackData): int32 {.base, discardable.}
method setMiniCellHeight*(this: RaceTrackData, miniCellHeight: int32) {.base.}
method setId*(this: RaceTrackData, id: int32) {.base.}
method getId*(this: RaceTrackData): int32 {.base, discardable.}

import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule


# Java field initializers run after the base initializer
proc initFieldsRaceTrackData(this: RaceTrackData) =
    this.tileSetImage = NullImage.NULL_IMAGEStatic
    this.miniTileSetImage = NullImage.NULL_IMAGEStatic
    this.cellWidth = 0
    this.cellHeight = 0
    this.miniCellWidth = 0
    this.miniCellHeight = 0
    this.mapArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY
    this.cellTypeIdToGeographicMapCellTypeArray = NullUtil.getInstance().NULL_INT_ARRAY
    this.NO_OVER_PASSES_ARRAY = newJArray[CellPosition](0, default(CellPosition))
    this.overPassGeographicMapCellPositionArray = this.NO_OVER_PASSES_ARRAY
    
    discard

proc initRaceTrackData*(this: RaceTrackData, id: int32, cellWidth: int32, cellHeight: int32, miniCellWidth: int32, miniCellHeight: int32, cellTypeIdToGeographicMapCellTypeArray: JArray[int32], mapArray: JArray[JArray[int32]]) =
        this.initFieldsRaceTrackData()
        this.id = id
        this.cellWidth = cellWidth
        this.cellHeight = cellHeight
        this.miniCellWidth = miniCellWidth
        this.miniCellHeight = miniCellHeight
        this.mapArray = mapArray
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray

proc newRaceTrackData*(id: int32, cellWidth: int32, cellHeight: int32, miniCellWidth: int32, miniCellHeight: int32, cellTypeIdToGeographicMapCellTypeArray: JArray[int32], mapArray: JArray[JArray[int32]]): RaceTrackData =
    result = jnewNamed(RaceTrackData(), "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData")
    initRaceTrackData(result, id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray)

method setMapArray*(this: RaceTrackData, mapArray: JArray[JArray[int32]]) {.base.} =
        this.mapArray = mapArray

method getMapArray*(this: RaceTrackData): JArray[JArray[int32]] {.base, discardable.} =
        return this.mapArray

method setCellTypeIdToGeographicMapCellTypeArray*(this: RaceTrackData, cellTypeIdToGeographicMapCellTypeArray: JArray[int32]) {.base.} =
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray

method getCellTypeIdToGeographicMapCellTypeArray*(this: RaceTrackData): JArray[int32] {.base, discardable.} =
        return this.cellTypeIdToGeographicMapCellTypeArray

method setCellWidth*(this: RaceTrackData, cellWidth: int32) {.base.} =
        this.cellWidth = cellWidth

method getCellWidth*(this: RaceTrackData): int32 {.base, discardable.} =
        return this.cellWidth

method setCellHeight*(this: RaceTrackData, cellHeight: int32) {.base.} =
        this.cellHeight = cellHeight

method getCellHeight*(this: RaceTrackData): int32 {.base, discardable.} =
        return this.cellHeight

method getOverPassGeographicMapCellPositionArray*(this: RaceTrackData): JArray[CellPosition] {.base, discardable.} =
        return this.overPassGeographicMapCellPositionArray

method setOverPassGeographicMapCellPositionArray*(this: RaceTrackData, overPassGeographicMapCellPositionArray: JArray[CellPosition]) {.base.} =
        this.overPassGeographicMapCellPositionArray = overPassGeographicMapCellPositionArray

method getTileSetImage*(this: RaceTrackData): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return this.tileSetImage

method setTileSetImage*(this: RaceTrackData, tileSetImage: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.} =
        this.tileSetImage = tileSetImage

method getMiniTileSetImage*(this: RaceTrackData): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return this.miniTileSetImage

method setMiniTileSetImage*(this: RaceTrackData, miniTileSetImage: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.} =
        this.miniTileSetImage = miniTileSetImage

method getMiniCellWidth*(this: RaceTrackData): int32 {.base, discardable.} =
        return this.miniCellWidth

method setMiniCellWidth*(this: RaceTrackData, miniCellWidth: int32) {.base.} =
        this.miniCellWidth = miniCellWidth

method getMiniCellHeight*(this: RaceTrackData): int32 {.base, discardable.} =
        return this.miniCellHeight

method setMiniCellHeight*(this: RaceTrackData, miniCellHeight: int32) {.base.} =
        this.miniCellHeight = miniCellHeight

method setId*(this: RaceTrackData, id: int32) {.base.} =
        this.id = id

method getId*(this: RaceTrackData): int32 {.base, discardable.} =
        return this.id

