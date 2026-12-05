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
# package org.allbinary.input.media.image.capture

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/handler/BasicEventHandlerInterface as BasicEventHandlerInterfaceModule
export BasicEventHandlerInterfaceModule
import org/allbinary/thread/RunnableInterface as RunnableInterfaceModule
export RunnableInterfaceModule

type
    CaptureWorkerInterface* = ref object of RunnableInterface

converter jAsBasicEventHandlerInterface*(value: CaptureWorkerInterface): BasicEventHandlerInterface = cast[BasicEventHandlerInterface](value)
proc newCaptureWorkerInterface*(): CaptureWorkerInterface = CaptureWorkerInterface()



