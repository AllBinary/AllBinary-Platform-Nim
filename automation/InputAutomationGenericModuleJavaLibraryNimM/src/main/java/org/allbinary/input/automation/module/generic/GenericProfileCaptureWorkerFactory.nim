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
# package org.allbinary.input.automation.module.generic

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfile as GenericProfileModule
export GenericProfileModule
import org/allbinary/input/media/image/capture/CaptureWorkerInterface as CaptureWorkerInterfaceModule
export CaptureWorkerInterfaceModule

type
    GenericProfileCaptureWorkerFactory* = ref object of JObject

proc newGenericProfileCaptureWorkerFactory*(): GenericProfileCaptureWorkerFactory
proc initGenericProfileCaptureWorkerFactory*(this: GenericProfileCaptureWorkerFactory)
proc getInstance*(t: typedesc[GenericProfileCaptureWorkerFactory], genericProfile: GenericProfile): CaptureWorkerInterface {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerType as GenericProfileDataWorkerTypeModule
export GenericProfileDataWorkerTypeModule
import org/allbinary/input/automation/module/generic/configuration/profile/SavedCaptureGenericProfileDataWorkerType as SavedCaptureGenericProfileDataWorkerTypeModule
export SavedCaptureGenericProfileDataWorkerTypeModule
import org/allbinary/input/media/image/capture/ScreenCaptureImagesWorker as ScreenCaptureImagesWorkerModule
export ScreenCaptureImagesWorkerModule
import org/allbinary/input/automation/module/generic/SavedCaptureImagesWorker as SavedCaptureImagesWorkerModule
export SavedCaptureImagesWorkerModule


proc initGenericProfileCaptureWorkerFactory*(this: GenericProfileCaptureWorkerFactory) =
        discard
        discard

proc newGenericProfileCaptureWorkerFactory*(): GenericProfileCaptureWorkerFactory =
    result = jnewNamed(GenericProfileCaptureWorkerFactory(), "org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory")
    initGenericProfileCaptureWorkerFactory(result)

proc getInstance*(t: typedesc[GenericProfileCaptureWorkerFactory], genericProfile: GenericProfile): CaptureWorkerInterface {.discardable.} =
        let vector: BasicArrayList = genericProfile.getGenericProfileDataWorkerTypeVector()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var genericProfileDataWorkerType: GenericProfileDataWorkerType = GenericProfileDataWorkerType(JObject(vector.get(index)))
                if (jSame(genericProfileDataWorkerType, GenericProfileDataWorkerType.SCREEN_CAPTURE)):
                    return newScreenCaptureImagesWorker()
                elif (jSame(genericProfileDataWorkerType, GenericProfileDataWorkerType.SAVED_CAPTURE)):
                    return newSavedCaptureImagesWorker(SavedCaptureGenericProfileDataWorkerType(JObject(genericProfileDataWorkerType)))
        raise newJException("Exception", "No CaptureWorkerInterface specified in GenericProfile")

when defined(jStaticCheck):
    proc jStaticCheckGenericProfileCaptureWorkerFactory() {.used.} =
        discard GenericProfileCaptureWorkerFactory.getInstance(default(GenericProfile))


