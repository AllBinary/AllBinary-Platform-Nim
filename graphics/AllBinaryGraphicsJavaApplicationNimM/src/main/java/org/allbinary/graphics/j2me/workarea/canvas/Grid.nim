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
# package org.allbinary.graphics.j2me.workarea.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule

type
    Grid* = ref object of JObject
        grid*: GPoint
        isGridOn*: bool
        isGridPossible*: bool
        zoom*: int32
        isChanged*: bool

proc newGrid*(): Grid
proc newGrid*(grid: Grid): Grid
proc initGrid*(this: Grid)
proc initGrid*(this: Grid, grid: Grid)
method isGridOn*(this: Grid): bool {.base, discardable.}
method isGridPossible*(this: Grid): bool {.base, discardable.}
method getGrid*(this: Grid): GPoint {.base, discardable.}
method getZoom*(this: Grid): int32 {.base, discardable.}
method showGrid*(this: Grid, value: bool) {.base.}
method setZoom*(this: Grid, zoom: int32) {.base.}



# Java field initializers run after the base initializer
proc initFieldsGrid(this: Grid) =
    
    this.isGridOn = true
    this.isGridPossible = false
    this.zoom = 3
    this.isChanged = true
    discard

proc initGrid*(this: Grid) =
        this.initFieldsGrid()
        discard

proc newGrid*(): Grid =
    result = jnewNamed(Grid(), "org.allbinary.graphics.j2me.workarea.canvas.Grid")
    initGrid(result)

proc initGrid*(this: Grid, grid: Grid) =
        this.initFieldsGrid()
        this.grid = grid.grid
        this.showGrid(grid.isGridOn)
        this.isGridPossible = grid.isGridPossible
        this.setZoom(grid.getZoom())

proc newGrid*(grid: Grid): Grid =
    result = jnewNamed(Grid(), "org.allbinary.graphics.j2me.workarea.canvas.Grid")
    initGrid(result, grid)

method isGridOn*(this: Grid): bool {.base, discardable.} =
        return this.isGridOn

method isGridPossible*(this: Grid): bool {.base, discardable.} =
        return this.isGridPossible

method getGrid*(this: Grid): GPoint {.base, discardable.} =
        return this.grid

method getZoom*(this: Grid): int32 {.base, discardable.} =
        return this.zoom

method showGrid*(this: Grid, value: bool) {.base.} =
        this.isGridOn = value

method setZoom*(this: Grid, zoom: int32) {.base.} =
        var zoom = zoom
        this.zoom = zoom
        if this.zoom < 1:
            zoom = 1
        this.isChanged = true

