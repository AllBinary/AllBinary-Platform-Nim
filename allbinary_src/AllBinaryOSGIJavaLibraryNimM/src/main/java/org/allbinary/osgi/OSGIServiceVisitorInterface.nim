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
# package org.allbinary.osgi

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/util/visitor/VisitorInterface as VisitorInterfaceModule
export VisitorInterfaceModule
import org/allbinary/osgi/OSGIServiceInterface as OSGIServiceInterfaceModule
export OSGIServiceInterfaceModule

type
    OSGIServiceVisitorInterface* = ref object of VisitorInterface

proc newOSGIServiceVisitorInterface*(): OSGIServiceVisitorInterface = OSGIServiceVisitorInterface()



method visit*(this: OSGIServiceVisitorInterface, osgiServiceInterface: OSGIServiceInterface): bool {.discardable.} =
        raise newJException("AbstractMethodError", "visit")

