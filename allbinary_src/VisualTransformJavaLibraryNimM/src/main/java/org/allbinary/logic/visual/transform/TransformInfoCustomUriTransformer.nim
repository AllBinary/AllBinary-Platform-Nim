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
# package org.allbinary.logic.visual.transform

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/BasicTransformer as BasicTransformerModule
export BasicTransformerModule

type
    TransformInfoCustomUriTransformer* = ref object of BasicTransformer

proc newTransformInfoCustomUriTransformer*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInfoCustomUriTransformer
proc initTransformInfoCustomUriTransformer*(this: TransformInfoCustomUriTransformer, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface)

import org/allbinary/data/tree/dom/BasicUriResolver as BasicUriResolverModule
export BasicUriResolverModule
import org/allbinary/data/tree/dom/CustomUriResolver as CustomUriResolverModule
export CustomUriResolverModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactory as TransformInfoObjectConfigAndManipulatorFactoryModule
export TransformInfoObjectConfigAndManipulatorFactoryModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule


proc initTransformInfoCustomUriTransformer*(this: TransformInfoCustomUriTransformer, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface) =
        initBasicTransformer(this, abeClientInformation, transformInfoInterface)
        let transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface = TransformInfoObjectConfigInterface(JObject(TransformInfoObjectConfigAndManipulatorFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface)))
        this.setURIResolver(URIResolver(JObject(newCustomUriResolver(transformInfoObjectConfigInterface.getImportUriPath(), BasicUriResolver(JObject(this.getURIResolver()))))))

proc newTransformInfoCustomUriTransformer*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInfoCustomUriTransformer =
    result = jnewNamed(TransformInfoCustomUriTransformer(), "org.allbinary.logic.visual.transform.TransformInfoCustomUriTransformer")
    initTransformInfoCustomUriTransformer(result, abeClientInformation, transformInfoInterface)

when declared(newTransformInfoCustomUriTransformerHook2):
    newTransformInfoCustomUriTransformerHook2 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): BasicTransformer = newTransformInfoCustomUriTransformer(abeClientInformation, transformInfoInterface)

