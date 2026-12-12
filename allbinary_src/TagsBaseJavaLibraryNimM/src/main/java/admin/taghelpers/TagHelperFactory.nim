#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule

type
    TagHelperFactory* = ref object of TagHelperFactoryInterface
        commonStrings*: CommonStrings

proc newTagHelperFactory*(): TagHelperFactory
method getInstance*(this: TagHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


# Java field initializers run after the base initializer
proc initFieldsTagHelperFactory(this: TagHelperFactory) =
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initTagHelperFactory*(this: TagHelperFactory) =
    this.initFieldsTagHelperFactory()

proc newTagHelperFactory*(): TagHelperFactory =
    result = jnewNamed(TagHelperFactory(), "admin.taghelpers.TagHelperFactory")
    initTagHelperFactory(result)

method getInstance*(this: TagHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        raise newJException("RuntimeException", "")

