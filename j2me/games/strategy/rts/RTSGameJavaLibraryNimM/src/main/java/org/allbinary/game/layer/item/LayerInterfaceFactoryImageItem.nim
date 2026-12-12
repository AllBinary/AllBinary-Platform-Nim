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
# package org.allbinary.game.layer.item

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/form/item/ABCustomImageItem as ABCustomImageItemModule
export ABCustomImageItemModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/layer/LayerInterfaceFactoryInterface as LayerInterfaceFactoryInterfaceModule
export LayerInterfaceFactoryInterfaceModule

type
    LayerInterfaceFactoryImageItem* = ref object of ABCustomImageItem
        animationArray*: JArray[Animation]
        layerInterfaceFactoryInterface*: LayerInterfaceFactoryInterface

proc newLayerInterfaceFactoryImageItem*(label: string, img: JQ_javax_microedition_lcdui_ImageModule.Image, layout: int32, altText: string, basicColor: BasicColor, animationArray: JArray[Animation], layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface): LayerInterfaceFactoryImageItem
proc initLayerInterfaceFactoryImageItem*(this: LayerInterfaceFactoryImageItem, label: string, img: JQ_javax_microedition_lcdui_ImageModule.Image, layout: int32, altText: string, basicColor: BasicColor, animationArray: JArray[Animation], layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface)
method getLayerInterfaceFactoryInterface*(this: LayerInterfaceFactoryImageItem): LayerInterfaceFactoryInterface {.base, discardable.}
method paintXY*(this: LayerInterfaceFactoryImageItem, graphics: Graphics, x: int32, y: int32)



# Java field initializers run after the base initializer
proc initFieldsLayerInterfaceFactoryImageItem(this: LayerInterfaceFactoryImageItem) =
    
    
    discard

proc initLayerInterfaceFactoryImageItem*(this: LayerInterfaceFactoryImageItem, label: string, img: JQ_javax_microedition_lcdui_ImageModule.Image, layout: int32, altText: string, basicColor: BasicColor, animationArray: JArray[Animation], layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface) =
        initABCustomImageItem(this, label, img, layout, altText, basicColor, 0)
        this.initFieldsLayerInterfaceFactoryImageItem()
        this.animationArray = animationArray
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface

proc newLayerInterfaceFactoryImageItem*(label: string, img: JQ_javax_microedition_lcdui_ImageModule.Image, layout: int32, altText: string, basicColor: BasicColor, animationArray: JArray[Animation], layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface): LayerInterfaceFactoryImageItem =
    result = jnewNamed(LayerInterfaceFactoryImageItem(), "org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem")
    initLayerInterfaceFactoryImageItem(result, label, img, layout, altText, basicColor, animationArray, layerInterfaceFactoryInterface)

method getLayerInterfaceFactoryInterface*(this: LayerInterfaceFactoryImageItem): LayerInterfaceFactoryInterface {.base, discardable.} =
        return this.layerInterfaceFactoryInterface

method paintXY*(this: LayerInterfaceFactoryImageItem, graphics: Graphics, x: int32, y: int32) =
        jSuperStatement(procCall(ABCustomImageItem(this).paintXY(graphics, x, y)))
        block:
            var index: int32 = this.animationArray.length
            while jPreDecrement(index) >= 0:
                this.animationArray[index].paintXY(graphics, x, y)

when declared(newLayerInterfaceFactoryImageItemHook7):
    newLayerInterfaceFactoryImageItemHook7 = proc (label: string, img: JQ_javax_microedition_lcdui_ImageModule.Image, layout: int32, altText: string, basicColor: BasicColor, animationArray: JArray[Animation], layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface): ABCustomImageItem = newLayerInterfaceFactoryImageItem(label, img, layout, altText, basicColor, animationArray, layerInterfaceFactoryInterface)

