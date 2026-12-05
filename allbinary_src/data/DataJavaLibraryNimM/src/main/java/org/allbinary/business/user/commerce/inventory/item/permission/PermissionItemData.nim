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
# package org.allbinary.business.user.commerce.inventory.item.permission

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PermissionItemData* = ref object of JObject

proc newPermissionItemData*(): PermissionItemData

var PermissionItemData_WHOValue: string
var PermissionItemData_WHOSet = false
proc WHO*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_WHOSet:
        PermissionItemData_WHOSet = true
        PermissionItemData_WHOValue = "PERMISSIONSITEM_WHO"
    PermissionItemData_WHOValue

var PermissionItemData_WHATValue: string
var PermissionItemData_WHATSet = false
proc WHAT*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_WHATSet:
        PermissionItemData_WHATSet = true
        PermissionItemData_WHATValue = "PERMISSIONSITEM_WHAT"
    PermissionItemData_WHATValue

var PermissionItemData_TYPEValue: string
var PermissionItemData_TYPESet = false
proc TYPE*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_TYPESet:
        PermissionItemData_TYPESet = true
        PermissionItemData_TYPEValue = "PERMISSIONSITEM_TYPE"
    PermissionItemData_TYPEValue

var PermissionItemData_START_TIMEValue: string
var PermissionItemData_START_TIMESet = false
proc START_TIME*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_START_TIMESet:
        PermissionItemData_START_TIMESet = true
        PermissionItemData_START_TIMEValue = "PERMISSIONSITEM_START_TIME"
    PermissionItemData_START_TIMEValue

var PermissionItemData_END_TIMEValue: string
var PermissionItemData_END_TIMESet = false
proc END_TIME*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_END_TIMESet:
        PermissionItemData_END_TIMESet = true
        PermissionItemData_END_TIMEValue = "PERMISSIONSITEM_END_TIME"
    PermissionItemData_END_TIMEValue

var PermissionItemData_REMOTE_ADDRValue: string
var PermissionItemData_REMOTE_ADDRSet = false
proc REMOTE_ADDR*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_REMOTE_ADDRSet:
        PermissionItemData_REMOTE_ADDRSet = true
        PermissionItemData_REMOTE_ADDRValue = "PERMISSIONSITEM_REMOTE_ADDR"
    PermissionItemData_REMOTE_ADDRValue



proc initPermissionItemData*(this: PermissionItemData) =
    discard

proc newPermissionItemData*(): PermissionItemData =
    result = PermissionItemData()
    initPermissionItemData(result)

