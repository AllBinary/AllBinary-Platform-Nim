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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule

type
    TagHelperFactoryInterface* = ref object of JObject

proc newTagHelperFactoryInterface*(): TagHelperFactoryInterface = TagHelperFactoryInterface()

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


method getInstance*(this: TagHelperFactoryInterface, hashMap: HashMap, pageContext: PageContext): JObject {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

