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
# package org.allbinary.business.user.group

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GroupData* = ref object of JObject

proc newGroupData*(): GroupData
proc initGroupData*(this: GroupData)

var GroupData_NAMEValue: string
var GroupData_NAMESet = false
var GroupData_NAMEFailed = false
proc NAME*(t: typedesc[GroupData]): string =
    if not GroupData_NAMESet:
        GroupData_NAMESet = true
        try:
            GroupData_NAMEValue = "GROUP_NAME"
        except JException:
            GroupData_NAMEFailed = true
            raise
    elif GroupData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GroupData")
    GroupData_NAMEValue



proc initGroupData*(this: GroupData) =
        discard
        discard

proc newGroupData*(): GroupData =
    result = jnewNamed(GroupData(), "org.allbinary.business.user.group.GroupData")
    initGroupData(result)

