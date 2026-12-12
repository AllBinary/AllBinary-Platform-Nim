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
# package org.allbinary.game.layer.geographic.map

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/view/ViewPositionBase as ViewPositionBaseModule
export ViewPositionBaseModule
import org/allbinary/game/layer/geographic/map/MiniMapLayer as MiniMapLayerModule
export MiniMapLayerModule

type
    ImageMiniMapLayer* = ref object of MiniMapLayer
        image*: JQ_javax_microedition_lcdui_ImageModule.Image
        anchor*: int32

proc newImageMiniMapLayer*(geographicMapInterface: BasicGeographicMap, viewPosition: ViewPositionBase): ImageMiniMapLayer
proc initImageMiniMapLayer*(this: ImageMiniMapLayer, geographicMapInterface: BasicGeographicMap, viewPosition: ViewPositionBase)
method init*(this: ImageMiniMapLayer)
method paint*(this: ImageMiniMapLayer, graphics: Graphics)

import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule
import org/allbinary/image/PaintableToImageUtil as PaintableToImageUtilModule
export PaintableToImageUtilModule


# Java field initializers run after the base initializer
proc initFieldsImageMiniMapLayer(this: ImageMiniMapLayer) =
    this.image = NullImage.NULL_IMAGEStatic
    this.anchor = Anchor.TOP_LEFT
    discard

proc initImageMiniMapLayer*(this: ImageMiniMapLayer, geographicMapInterface: BasicGeographicMap, viewPosition: ViewPositionBase) =
        initMiniMapLayer(this, geographicMapInterface, viewPosition)
        this.initFieldsImageMiniMapLayer()

proc newImageMiniMapLayer*(geographicMapInterface: BasicGeographicMap, viewPosition: ViewPositionBase): ImageMiniMapLayer =
    result = jnewNamed(ImageMiniMapLayer(), "org.allbinary.game.layer.geographic.map.ImageMiniMapLayer")
    initImageMiniMapLayer(result, geographicMapInterface, viewPosition)

method init*(this: ImageMiniMapLayer) =
        var aWidth: int32 = this.allBinaryTiledLayer.getWidth()
        var aHeight: int32 = this.allBinaryTiledLayer.getHeight()
        this.image = PaintableToImageUtil.getImage(this.allBinaryTiledLayer, aWidth, aHeight)

method paint*(this: ImageMiniMapLayer, graphics: Graphics) =
        graphics.drawImage(this.image, this.x, this.y, this.anchor)
        this.paintDots(graphics)

when declared(newImageMiniMapLayerHook2):
    newImageMiniMapLayerHook2 = proc (geographicMapInterface: BasicGeographicMap, viewPosition: ViewPositionBase): MiniMapLayer = newImageMiniMapLayer(geographicMapInterface, viewPosition)

