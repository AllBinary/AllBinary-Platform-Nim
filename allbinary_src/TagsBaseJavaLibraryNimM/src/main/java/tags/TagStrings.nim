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

type
    TagStrings* = ref object of JObject
        DO_START_TAG*: string

proc newTagStrings*(): TagStrings
proc getInstance*(t: typedesc[TagStrings]): TagStrings {.discardable.}


var TagStrings_instanceValue: TagStrings
var TagStrings_instanceSet = false
proc instance*(t: typedesc[TagStrings]): TagStrings =
    if not TagStrings_instanceSet:
        TagStrings_instanceSet = true
        TagStrings_instanceValue = newTagStrings()
    TagStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTagStrings(this: TagStrings) =
    this.DO_START_TAG = "doStartTag"
    discard

proc initTagStrings*(this: TagStrings) =
    this.initFieldsTagStrings()

proc newTagStrings*(): TagStrings =
    result = TagStrings()
    initTagStrings(result)

proc getInstance*(t: typedesc[TagStrings]): TagStrings {.discardable.} =
        return TagStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckTagStrings() {.used.} =
        discard TagStrings.getInstance()
        discard TagStrings.instance


