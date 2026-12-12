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
    ContextTransformer* = ref object of BasicTransformer

proc newContextTransformer*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): ContextTransformer
proc initContextTransformer*(this: ContextTransformer, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface)

import org/allbinary/data/tree/dom/BasicUriResolver as BasicUriResolverModule
export BasicUriResolverModule
import org/allbinary/data/tree/dom/ContextUriResolver as ContextUriResolverModule
export ContextUriResolverModule


proc initContextTransformer*(this: ContextTransformer, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface) =
        initBasicTransformer(this, abeClientInformation, transformInfoInterface)
        this.setURIResolver(URIResolver(JObject(newContextUriResolver(BasicUriResolver(JObject(this.getURIResolver()))))))

proc newContextTransformer*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): ContextTransformer =
    result = jnewNamed(ContextTransformer(), "org.allbinary.logic.visual.transform.ContextTransformer")
    initContextTransformer(result, abeClientInformation, transformInfoInterface)

when declared(newContextTransformerHook2):
    newContextTransformerHook2 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): BasicTransformer = newContextTransformer(abeClientInformation, transformInfoInterface)

