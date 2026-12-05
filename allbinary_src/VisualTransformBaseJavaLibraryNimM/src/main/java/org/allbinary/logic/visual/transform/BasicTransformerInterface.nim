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
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface as CompositeTransformInfoInterfaceModule
export CompositeTransformInfoInterfaceModule

type
    BasicTransformerInterface* = ref object of CompositeTransformInfoInterface

proc newBasicTransformerInterface*(): BasicTransformerInterface = BasicTransformerInterface()



method setInputStream*(this: BasicTransformerInterface, inputStream: InputStream) {.base.} =
        raise newJException("AbstractMethodError", "setInputStream")

method setURIResolver*(this: BasicTransformerInterface, uriResolver: URIResolver) {.base.} =
        raise newJException("AbstractMethodError", "setURIResolver")

method getStreamSource*(this: BasicTransformerInterface): StreamSource {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStreamSource")

method getInputStream*(this: BasicTransformerInterface): InputStream {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInputStream")

method getURIResolver*(this: BasicTransformerInterface): URIResolver {.base, discardable.} =
        raise newJException("AbstractMethodError", "getURIResolver")

method translate*(this: BasicTransformerInterface, xmlDocumentStr: string): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "translate")

