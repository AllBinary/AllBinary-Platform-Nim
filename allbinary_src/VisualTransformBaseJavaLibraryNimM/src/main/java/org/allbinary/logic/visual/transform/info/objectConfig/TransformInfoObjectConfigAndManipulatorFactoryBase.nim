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
# package org.allbinary.logic.visual.transform.info.objectConfig

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactoryInterface as TransformInfoObjectConfigAndManipulatorFactoryInterfaceModule
export TransformInfoObjectConfigAndManipulatorFactoryInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule

type
    TransformInfoObjectConfigAndManipulatorFactoryBase* = ref object of TransformInfoObjectConfigAndManipulatorFactoryInterface
        commonStrings*: CommonStrings

proc newTransformInfoObjectConfigAndManipulatorFactoryBase*(): TransformInfoObjectConfigAndManipulatorFactoryBase
method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactoryBase, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, objectConfigFileAbPath: AbPath): TransformInfoObjectConfigInterface {.discardable.}
method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactoryBase, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfigInterface {.discardable.}
method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactoryBase, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): TransformInfoObjectConfigInterface {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsTransformInfoObjectConfigAndManipulatorFactoryBase(this: TransformInfoObjectConfigAndManipulatorFactoryBase) =
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initTransformInfoObjectConfigAndManipulatorFactoryBase*(this: TransformInfoObjectConfigAndManipulatorFactoryBase) =
    this.initFieldsTransformInfoObjectConfigAndManipulatorFactoryBase()

proc newTransformInfoObjectConfigAndManipulatorFactoryBase*(): TransformInfoObjectConfigAndManipulatorFactoryBase =
    result = jnewNamed(TransformInfoObjectConfigAndManipulatorFactoryBase(), "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase")
    initTransformInfoObjectConfigAndManipulatorFactoryBase(result)

method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactoryBase, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, objectConfigFileAbPath: AbPath): TransformInfoObjectConfigInterface {.discardable.} =
        raise newJException("RuntimeException", "")

method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactoryBase, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfigInterface {.discardable.} =
        raise newJException("RuntimeException", "")

method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactoryBase, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): TransformInfoObjectConfigInterface {.discardable.} =
        raise newJException("RuntimeException", "")

