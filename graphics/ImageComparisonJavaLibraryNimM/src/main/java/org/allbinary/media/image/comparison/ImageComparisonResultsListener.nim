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
# package org.allbinary.media.image.comparison

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/BasicEventListenerInterface as BasicEventListenerInterfaceModule
export BasicEventListenerInterfaceModule
import org/allbinary/media/image/comparison/ImageComparisonResultsEvent as ImageComparisonResultsEventModule
export ImageComparisonResultsEventModule

type
    ImageComparisonResultsListener* = ref object of BasicEventListenerInterface

proc newImageComparisonResultsListener*(): ImageComparisonResultsListener = ImageComparisonResultsListener()



method onImageComparisonResultsEvent*(this: ImageComparisonResultsListener, imageComparisonResultsEvent: ImageComparisonResultsEvent) {.base.} =
        raise newJException("AbstractMethodError", "onImageComparisonResultsEvent")

