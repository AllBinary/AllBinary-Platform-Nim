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
# package org.allbinary.logic.visual.transform.info.objectConfig

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule

type
    TransformInfoObjectConfigAndManipulatorFactoryInterface* = ref object of JObject

proc newTransformInfoObjectConfigAndManipulatorFactoryInterface*(): TransformInfoObjectConfigAndManipulatorFactoryInterface = TransformInfoObjectConfigAndManipulatorFactoryInterface()



method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactoryInterface, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, objectConfigFileAbPath: AbPath): TransformInfoObjectConfigInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactoryInterface, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfigInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactoryInterface, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): TransformInfoObjectConfigInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

