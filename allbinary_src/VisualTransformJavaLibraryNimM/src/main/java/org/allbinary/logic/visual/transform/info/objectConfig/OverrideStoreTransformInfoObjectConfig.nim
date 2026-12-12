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
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/visual/transform/info/objectConfig/GenericStoreTransformInfoObjectConfig as GenericStoreTransformInfoObjectConfigModule
export GenericStoreTransformInfoObjectConfigModule

type
    OverrideStoreTransformInfoObjectConfig* = ref object of GenericStoreTransformInfoObjectConfig

proc newOverrideStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): OverrideStoreTransformInfoObjectConfig
proc newOverrideStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): OverrideStoreTransformInfoObjectConfig
proc newOverrideStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string): OverrideStoreTransformInfoObjectConfig
proc initOverrideStoreTransformInfoObjectConfig*(this: OverrideStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface)
proc initOverrideStoreTransformInfoObjectConfig*(this: OverrideStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document)
proc initOverrideStoreTransformInfoObjectConfig*(this: OverrideStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string)
method generate*(this: OverrideStoreTransformInfoObjectConfig, objectConfigDocument: Document): Document {.discardable.}



proc initOverrideStoreTransformInfoObjectConfig*(this: OverrideStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface) =
        initGenericStoreTransformInfoObjectConfig(this, abeClientInformation, transformInfoInterface)

proc newOverrideStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): OverrideStoreTransformInfoObjectConfig =
    result = jnewNamed(OverrideStoreTransformInfoObjectConfig(), "org.allbinary.logic.visual.transform.info.objectConfig.OverrideStoreTransformInfoObjectConfig")
    initOverrideStoreTransformInfoObjectConfig(result, abeClientInformation, transformInfoInterface)

proc initOverrideStoreTransformInfoObjectConfig*(this: OverrideStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document) =
        initGenericStoreTransformInfoObjectConfig(this, abeClientInformation, transformInfoInterface, document)
        this.setDocument(this.generate(this.toXmlDoc()))

proc newOverrideStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): OverrideStoreTransformInfoObjectConfig =
    result = jnewNamed(OverrideStoreTransformInfoObjectConfig(), "org.allbinary.logic.visual.transform.info.objectConfig.OverrideStoreTransformInfoObjectConfig")
    initOverrideStoreTransformInfoObjectConfig(result, abeClientInformation, transformInfoInterface, document)

proc initOverrideStoreTransformInfoObjectConfig*(this: OverrideStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string) =
        initGenericStoreTransformInfoObjectConfig(this, abeClientInformation, transformInfoInterface, name, `type`)
        this.setDocument(this.generate(this.toXmlDoc()))

proc newOverrideStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string): OverrideStoreTransformInfoObjectConfig =
    result = jnewNamed(OverrideStoreTransformInfoObjectConfig(), "org.allbinary.logic.visual.transform.info.objectConfig.OverrideStoreTransformInfoObjectConfig")
    initOverrideStoreTransformInfoObjectConfig(result, abeClientInformation, transformInfoInterface, name, `type`)

method generate*(this: OverrideStoreTransformInfoObjectConfig, objectConfigDocument: Document): Document {.discardable.} =
        var newObjectConfigDocument: Document = procCall(GenericStoreTransformInfoObjectConfig(this).generate(objectConfigDocument))
        return newObjectConfigDocument

when declared(newOverrideStoreTransformInfoObjectConfigHook2):
    newOverrideStoreTransformInfoObjectConfigHook2 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): GenericStoreTransformInfoObjectConfig = newOverrideStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface)

when declared(newOverrideStoreTransformInfoObjectConfigHook3):
    newOverrideStoreTransformInfoObjectConfigHook3 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): GenericStoreTransformInfoObjectConfig = newOverrideStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface, document)

when declared(newOverrideStoreTransformInfoObjectConfigHook4):
    newOverrideStoreTransformInfoObjectConfigHook4 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string): GenericStoreTransformInfoObjectConfig = newOverrideStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface, name, `type`)

