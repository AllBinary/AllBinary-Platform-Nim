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
import org/allbinary/logic/visual/transform/info/TransformInfoHttpStore as TransformInfoHttpStoreModule
export TransformInfoHttpStoreModule

type
    TransformInfoHttpStoreNoManipulation* = ref object of TransformInfoHttpStore

proc newTransformInfoHttpStoreNoManipulation*(propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpStoreNoManipulation
proc initTransformInfoHttpStoreNoManipulation*(this: TransformInfoHttpStoreNoManipulation, propertiesHashMap: HashMap, pageContext: PageContext)
method setObjectConfigFile*(this: TransformInfoHttpStoreNoManipulation, value: string)
method setObjectConfig*(this: TransformInfoHttpStoreNoManipulation, value: string)

import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigNoManipulationFactory as TransformInfoObjectConfigNoManipulationFactoryModule
export TransformInfoObjectConfigNoManipulationFactoryModule


proc initTransformInfoHttpStoreNoManipulation*(this: TransformInfoHttpStoreNoManipulation, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTransformInfoHttpStore(this, propertiesHashMap, pageContext)

proc newTransformInfoHttpStoreNoManipulation*(propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpStoreNoManipulation =
    result = jnewNamed(TransformInfoHttpStoreNoManipulation(), "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreNoManipulation")
    initTransformInfoHttpStoreNoManipulation(result, propertiesHashMap, pageContext)

method setObjectConfigFile*(this: TransformInfoHttpStoreNoManipulation, value: string) =
        this.setObjectConfigFileName(value)
        this.setObjectConfigInterface(TransformInfoObjectConfigNoManipulationFactory.getInstance().getInstance(this, this.getObjectConfigFilePath()))

method setObjectConfig*(this: TransformInfoHttpStoreNoManipulation, value: string) =
        raise newJException("Exception", "Should not set from config")

when declared(newTransformInfoHttpStoreNoManipulationHook2):
    newTransformInfoHttpStoreNoManipulationHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpStore = newTransformInfoHttpStoreNoManipulation(propertiesHashMap, pageContext)

