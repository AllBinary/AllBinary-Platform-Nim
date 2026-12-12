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
    AbTagData* = ref object of JObject

proc newAbTagData*(): AbTagData
proc initAbTagData*(this: AbTagData)

var AbTagData_PARENTValue: string
var AbTagData_PARENTSet = false
var AbTagData_PARENTFailed = false
proc PARENT*(t: typedesc[AbTagData]): string =
    if not AbTagData_PARENTSet:
        AbTagData_PARENTSet = true
        try:
            AbTagData_PARENTValue = "TAG_PARENT"
        except JException:
            AbTagData_PARENTFailed = true
            raise
    elif AbTagData_PARENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbTagData")
    AbTagData_PARENTValue



proc initAbTagData*(this: AbTagData) =
        discard
        discard

proc newAbTagData*(): AbTagData =
    result = jnewNamed(AbTagData(), "admin.tags.AbTagData")
    initAbTagData(result)

