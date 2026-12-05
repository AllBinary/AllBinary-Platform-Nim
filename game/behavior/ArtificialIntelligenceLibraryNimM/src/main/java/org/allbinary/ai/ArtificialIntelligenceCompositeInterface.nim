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
# package org.allbinary.ai

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/ai/ArtificialIntelligenceInterface as ArtificialIntelligenceInterfaceModule
export ArtificialIntelligenceInterfaceModule

type
    ArtificialIntelligenceCompositeInterface* = ref object of JObject

proc newArtificialIntelligenceCompositeInterface*(): ArtificialIntelligenceCompositeInterface = ArtificialIntelligenceCompositeInterface()



method getArtificialIntelligenceInterface*(this: ArtificialIntelligenceCompositeInterface): ArtificialIntelligenceInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getArtificialIntelligenceInterface")

