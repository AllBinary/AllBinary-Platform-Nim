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
# package org.allbinary.game.layer.unit

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/resources/BasicGameResources as BasicGameResourcesModule
export BasicGameResourcesModule
import org/allbinary/game/layer/waypoint/FlagGameResources as FlagGameResourcesModule
export FlagGameResourcesModule
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/graphics/form/item/ItemArraySingletonFactoryInterface as ItemArraySingletonFactoryInterfaceModule
export ItemArraySingletonFactoryInterfaceModule
import org/allbinary/layer/LayerInterfaceFactoryInterface as LayerInterfaceFactoryInterfaceModule
export LayerInterfaceFactoryInterfaceModule

type
    UnitItemArrayFactory* = ref object of ItemArraySingletonFactoryInterface
        commonSeps*: CommonSeps
        basicColor*: BasicColor
        resources*: JArray[BasicGameResources]

proc newUnitItemArrayFactory*(resources: JArray[BasicGameResources]): UnitItemArrayFactory
proc initUnitItemArrayFactory*(this: UnitItemArrayFactory, resources: JArray[BasicGameResources])
method createFlagItem*(this: UnitItemArrayFactory, flagResources: FlagGameResources, layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface): ABCustomItem {.base, discardable.}
method createNamedFlagItem*(this: UnitItemArrayFactory, flagResources: FlagGameResources, name: string, layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface): ABCustomItem {.base, discardable.}
method getItems*(this: UnitItemArrayFactory): JArray[ABCustomItem] {.discardable.}
method getResources*(this: UnitItemArrayFactory): JArray[BasicGameResources] {.base, discardable.}
method indexOf*(this: UnitItemArrayFactory, basicGameResources: BasicGameResources): int32 {.base, discardable.}

import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import javax/microedition/lcdui/ImageItem as ImageItemModule
export ImageItemModule
import org/allbinary/game/layer/RTSGameStrings as RTSGameStringsModule
export RTSGameStringsModule
import org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem as LayerInterfaceFactoryImageItemModule
export LayerInterfaceFactoryImageItemModule
import org/allbinary/game/layer/item/RTSLayerTextAnimation as RTSLayerTextAnimationModule
export RTSLayerTextAnimationModule
import org/allbinary/image/GameFeatureImageCacheFactory as GameFeatureImageCacheFactoryModule
export GameFeatureImageCacheFactoryModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/form/item/CustomItemUtil as CustomItemUtilModule
export CustomItemUtilModule
import org/allbinary/image/ImageCache as ImageCacheModule
export ImageCacheModule

var UnitItemArrayFactory_ITEMSValue: JArray[ABCustomItem]
var UnitItemArrayFactory_ITEMSSet = false
var UnitItemArrayFactory_ITEMSFailed = false
proc ITEMS*(t: typedesc[UnitItemArrayFactory]): JArray[ABCustomItem] =
    if not UnitItemArrayFactory_ITEMSSet:
        UnitItemArrayFactory_ITEMSSet = true
        try:
            UnitItemArrayFactory_ITEMSValue = CustomItemUtil.getInstance().CUSTOM_ITEM_ARRAY
        except JException:
            UnitItemArrayFactory_ITEMSFailed = true
            raise
    elif UnitItemArrayFactory_ITEMSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UnitItemArrayFactory")
    UnitItemArrayFactory_ITEMSValue


# Java field initializers run after the base initializer
proc initFieldsUnitItemArrayFactory(this: UnitItemArrayFactory) =
    this.commonSeps = CommonSeps.getInstance()
    this.basicColor = BasicColorFactory.getInstance().WHITE
    
    discard

proc initUnitItemArrayFactory*(this: UnitItemArrayFactory, resources: JArray[BasicGameResources]) =
        this.initFieldsUnitItemArrayFactory()
        this.resources = resources

proc newUnitItemArrayFactory*(resources: JArray[BasicGameResources]): UnitItemArrayFactory =
    result = jnewNamed(UnitItemArrayFactory(), "org.allbinary.game.layer.unit.UnitItemArrayFactory")
    initUnitItemArrayFactory(result, resources)

method createFlagItem*(this: UnitItemArrayFactory, flagResources: FlagGameResources, layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface): ABCustomItem {.base, discardable.} =
        var name: string = flagResources.NAME
        var index: int32 = jIndexOf(name, this.commonSeps.SPACE)
        if index >= 0:
            name = jSubstring(name, index)
        return this.createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface)

method createNamedFlagItem*(this: UnitItemArrayFactory, flagResources: FlagGameResources, name: string, layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface): ABCustomItem {.base, discardable.} =
        let IMAGE_CACHE: ImageCache = GameFeatureImageCacheFactory.getInstance()
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = IMAGE_CACHE.getWithKey(flagResources.RESOURCE_ICON)
        let item: ABCustomItem = newLayerInterfaceFactoryImageItem(name, image, ImageItem.LAYOUT_DEFAULT, flagResources.NAME, this.basicColor, newJArrayFromRefs[Animation](newRTSLayerTextAnimation(RTSGameStrings.getInstance().DRAGGABLE, image)), layerInterfaceFactoryInterface)
        return item

method getItems*(this: UnitItemArrayFactory): JArray[ABCustomItem] {.discardable.} =
        return UnitItemArrayFactory.ITEMS

method getResources*(this: UnitItemArrayFactory): JArray[BasicGameResources] {.base, discardable.} =
        return this.resources

method indexOf*(this: UnitItemArrayFactory, basicGameResources: BasicGameResources): int32 {.base, discardable.} =
        block:
            var index: int32 = this.resources.length -% 1
            while index >= 0:
                defer: index = index -% 1
                if (jSame(this.resources[index], basicGameResources)):
                    return index
        return -1

when defined(jStaticCheck):
    proc jStaticCheckUnitItemArrayFactory() {.used.} =
        discard UnitItemArrayFactory.ITEMS


when defined(jClinits):
    proc jclinitUnitItemArrayFactory*() =
        discard UnitItemArrayFactory.ITEMS


