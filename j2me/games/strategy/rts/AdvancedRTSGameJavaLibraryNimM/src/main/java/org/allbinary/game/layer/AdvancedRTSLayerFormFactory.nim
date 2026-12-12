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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/RTSLayerFormFactory as RTSLayerFormFactoryModule
export RTSLayerFormFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/graphics/form/ScrollSelectionForm as ScrollSelectionFormModule
export ScrollSelectionFormModule
import org/allbinary/graphics/form/item/ItemArraySingletonFactoryInterface as ItemArraySingletonFactoryInterfaceModule
export ItemArraySingletonFactoryInterfaceModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule

type
    AdvancedRTSLayerFormFactory* = ref object of RTSLayerFormFactory
        logUtil*: LogUtil
        scrollSelectionForm*: ScrollSelectionForm

proc newAdvancedRTSLayerFormFactory*(label: string, itemArrayFactoryInterface: ItemArraySingletonFactoryInterface): AdvancedRTSLayerFormFactory
proc initAdvancedRTSLayerFormFactory*(this: AdvancedRTSLayerFormFactory, label: string, itemArrayFactoryInterface: ItemArraySingletonFactoryInterface)
method getInstance*(this: AdvancedRTSLayerFormFactory, rtsLayer: RTSLayer): ScrollSelectionForm {.discardable.}

import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/game/layer/RTSScrollSelectionFormFactory as RTSScrollSelectionFormFactoryModule
export RTSScrollSelectionFormFactoryModule


# Java field initializers run after the base initializer
proc initFieldsAdvancedRTSLayerFormFactory(this: AdvancedRTSLayerFormFactory) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initAdvancedRTSLayerFormFactory*(this: AdvancedRTSLayerFormFactory, label: string, itemArrayFactoryInterface: ItemArraySingletonFactoryInterface) =
        initRTSLayerFormFactory(this)
        this.initFieldsAdvancedRTSLayerFormFactory()
        var scrollSelectionForm: ScrollSelectionForm = ScrollSelectionForm.getNullScrollSelectionForm()
        try:
            let items: JArray[ABCustomItem] = itemArrayFactoryInterface.getItems()
            scrollSelectionForm = RTSScrollSelectionFormFactory.getInstance(label, items)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e)
        this.scrollSelectionForm = scrollSelectionForm

proc newAdvancedRTSLayerFormFactory*(label: string, itemArrayFactoryInterface: ItemArraySingletonFactoryInterface): AdvancedRTSLayerFormFactory =
    result = jnewNamed(AdvancedRTSLayerFormFactory(), "org.allbinary.game.layer.AdvancedRTSLayerFormFactory")
    initAdvancedRTSLayerFormFactory(result, label, itemArrayFactoryInterface)

method getInstance*(this: AdvancedRTSLayerFormFactory, rtsLayer: RTSLayer): ScrollSelectionForm {.discardable.} =
        return this.scrollSelectionForm

when declared(newAdvancedRTSLayerFormFactoryHook2):
    newAdvancedRTSLayerFormFactoryHook2 = proc (label: string, itemArrayFactoryInterface: ItemArraySingletonFactoryInterface): RTSLayerFormFactory = newAdvancedRTSLayerFormFactory(label, itemArrayFactoryInterface)

