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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/visual/transform/info/TransformInfoFactoryInterface as TransformInfoFactoryInterfaceModule
export TransformInfoFactoryInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoHttpStoreFactory* = ref object of TransformInfoFactoryInterface

proc newTransformInfoHttpStoreFactory*(): TransformInfoHttpStoreFactory
proc initTransformInfoHttpStoreFactory*(this: TransformInfoHttpStoreFactory)
proc getInstance*(t: typedesc[TransformInfoHttpStoreFactory]): TransformInfoHttpStoreFactory {.discardable.}
method getInstance*(this: TransformInfoHttpStoreFactory, databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoInterface {.discardable.}

import org/allbinary/logic/visual/transform/info/TransformInfoHttpStore as TransformInfoHttpStoreModule
export TransformInfoHttpStoreModule

var TransformInfoHttpStoreFactory_instanceValue: TransformInfoHttpStoreFactory
var TransformInfoHttpStoreFactory_instanceSet = false
var TransformInfoHttpStoreFactory_instanceFailed = false
proc instance*(t: typedesc[TransformInfoHttpStoreFactory]): TransformInfoHttpStoreFactory =
    if not TransformInfoHttpStoreFactory_instanceSet:
        TransformInfoHttpStoreFactory_instanceSet = true
        try:
            TransformInfoHttpStoreFactory_instanceValue = newTransformInfoHttpStoreFactory()
        except JException:
            TransformInfoHttpStoreFactory_instanceFailed = true
            raise
    elif TransformInfoHttpStoreFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoHttpStoreFactory")
    TransformInfoHttpStoreFactory_instanceValue


proc getInstance*(t: typedesc[TransformInfoHttpStoreFactory]): TransformInfoHttpStoreFactory {.discardable.} =
        return TransformInfoHttpStoreFactory.instance

proc initTransformInfoHttpStoreFactory*(this: TransformInfoHttpStoreFactory) =
        discard
        discard

proc newTransformInfoHttpStoreFactory*(): TransformInfoHttpStoreFactory =
    result = jnewNamed(TransformInfoHttpStoreFactory(), "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreFactory")
    initTransformInfoHttpStoreFactory(result)

method getInstance*(this: TransformInfoHttpStoreFactory, databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoInterface {.discardable.} =
        return newTransformInfoHttpStore(databaseHashMap, propertiesHashMap, pageContext)

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoHttpStoreFactory() {.used.} =
        discard TransformInfoHttpStoreFactory.getInstance()
        discard TransformInfoHttpStoreFactory.instance


when defined(jClinits):
    proc jclinitTransformInfoHttpStoreFactory*() =
        discard TransformInfoHttpStoreFactory.instance


