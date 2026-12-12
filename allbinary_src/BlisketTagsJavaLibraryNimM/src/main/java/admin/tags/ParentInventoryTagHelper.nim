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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ParentInventoryTagHelper* = ref object of JObject

proc newParentInventoryTagHelper*(): ParentInventoryTagHelper
proc getInstance*(t: typedesc[ParentInventoryTagHelper]): ParentInventoryTagHelper {.discardable.}
method isValid*(this: ParentInventoryTagHelper, tagClass: JObject, parentTag: Tag) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import tags/HelperTag as HelperTagModule
export HelperTagModule

var ParentInventoryTagHelper_instanceValue: ParentInventoryTagHelper
var ParentInventoryTagHelper_instanceSet = false
var ParentInventoryTagHelper_instanceFailed = false
proc instance*(t: typedesc[ParentInventoryTagHelper]): ParentInventoryTagHelper =
    if not ParentInventoryTagHelper_instanceSet:
        ParentInventoryTagHelper_instanceSet = true
        try:
            ParentInventoryTagHelper_instanceValue = newParentInventoryTagHelper()
        except JException:
            ParentInventoryTagHelper_instanceFailed = true
            raise
    elif ParentInventoryTagHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ParentInventoryTagHelper")
    ParentInventoryTagHelper_instanceValue


proc initParentInventoryTagHelper*(this: ParentInventoryTagHelper) =
    discard

proc newParentInventoryTagHelper*(): ParentInventoryTagHelper =
    result = jnewNamed(ParentInventoryTagHelper(), "admin.tags.ParentInventoryTagHelper")
    initParentInventoryTagHelper(result)

proc getInstance*(t: typedesc[ParentInventoryTagHelper]): ParentInventoryTagHelper {.discardable.} =
        return ParentInventoryTagHelper.instance

method isValid*(this: ParentInventoryTagHelper, tagClass: JObject, parentTag: Tag) {.base.} =
        if (jIsNil(parentTag)):
            raise newJException("Exception", "Must have parent tag.")
        elif (not ((parentTag of HelperTag))):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Must have at least a ")
            stringBuffer.append("tags.HelperTag")
            stringBuffer.append(" as parent")
            stringBuffer.append("and not: ")
            stringBuffer.append(jClassName(parentTag))
            raise newJException("Exception", stringBuffer.toString())

when defined(jStaticCheck):
    proc jStaticCheckParentInventoryTagHelper() {.used.} =
        discard ParentInventoryTagHelper.getInstance()
        discard ParentInventoryTagHelper.instance


when defined(jClinits):
    proc jclinitParentInventoryTagHelper*() =
        discard ParentInventoryTagHelper.instance


