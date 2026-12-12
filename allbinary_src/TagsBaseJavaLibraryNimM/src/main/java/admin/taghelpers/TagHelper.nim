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
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import admin/taghelpers/TagHelperInterface as TagHelperInterfaceModule
export TagHelperInterfaceModule

type
    TagHelper* = ref object of TagHelperInterface
        commonStrings*: CommonStrings

proc newTagHelper*(): TagHelper



# Java field initializers run after the base initializer
proc initFieldsTagHelper(this: TagHelper) =
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initTagHelper*(this: TagHelper) =
    this.initFieldsTagHelper()

proc newTagHelper*(): TagHelper =
    result = jnewNamed(TagHelper(), "admin.taghelpers.TagHelper")
    initTagHelper(result)

