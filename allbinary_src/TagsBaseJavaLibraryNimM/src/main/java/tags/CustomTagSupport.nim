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
# package tags

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import tags/TagStrings as TagStringsModule
export TagStringsModule

type
    CustomTagSupport* = ref object of TagSupport
        commonStrings*: CommonStrings
        tagStrings*: TagStrings

proc newCustomTagSupport*(): CustomTagSupport



# Java field initializers run after the base initializer
proc initFieldsCustomTagSupport(this: CustomTagSupport) =
    this.commonStrings = CommonStrings.getInstance()
    this.tagStrings = TagStrings.getInstance()
    discard

proc initCustomTagSupport*(this: CustomTagSupport) =
    when declared(initTagSupport): initTagSupport(this)
    this.initFieldsCustomTagSupport()

proc newCustomTagSupport*(): CustomTagSupport =
    result = jnewNamed(CustomTagSupport(), "tags.CustomTagSupport")
    initCustomTagSupport(result)

when declared(newCustomTagSupportHook0):
    newCustomTagSupportHook0 = proc (): TagSupport = newCustomTagSupport()

