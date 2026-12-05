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
import org/allbinary/logic/util/event/BasicEventListenerInterface as BasicEventListenerInterfaceModule
export BasicEventListenerInterfaceModule
import org/allbinary/input/media/image/capture/CapturedImageWorkerResultsEvent as CapturedImageWorkerResultsEventModule
export CapturedImageWorkerResultsEventModule

type
    CapturedImageWorkerResultsListener* = ref object of BasicEventListenerInterface

proc newCapturedImageWorkerResultsListener*(): CapturedImageWorkerResultsListener = CapturedImageWorkerResultsListener()



method onCaptureEvent*(this: CapturedImageWorkerResultsListener, capturedimageworkerresultsevent: CapturedImageWorkerResultsEvent) {.base.} =
        raise newJException("AbstractMethodError", "onCaptureEvent")

