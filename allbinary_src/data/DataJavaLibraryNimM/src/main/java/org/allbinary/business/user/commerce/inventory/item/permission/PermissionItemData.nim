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
var PermissionItemData_WHOFailed = false
proc WHO*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_WHOSet:
        PermissionItemData_WHOSet = true
        try:
            PermissionItemData_WHOValue = "PERMISSIONSITEM_WHO"
        except JException:
            PermissionItemData_WHOFailed = true
            raise
    elif PermissionItemData_WHOFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PermissionItemData")
    PermissionItemData_WHOValue

var PermissionItemData_WHATValue: string
var PermissionItemData_WHATSet = false
var PermissionItemData_WHATFailed = false
proc WHAT*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_WHATSet:
        PermissionItemData_WHATSet = true
        try:
            PermissionItemData_WHATValue = "PERMISSIONSITEM_WHAT"
        except JException:
            PermissionItemData_WHATFailed = true
            raise
    elif PermissionItemData_WHATFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PermissionItemData")
    PermissionItemData_WHATValue

var PermissionItemData_TYPEValue: string
var PermissionItemData_TYPESet = false
var PermissionItemData_TYPEFailed = false
proc TYPE*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_TYPESet:
        PermissionItemData_TYPESet = true
        try:
            PermissionItemData_TYPEValue = "PERMISSIONSITEM_TYPE"
        except JException:
            PermissionItemData_TYPEFailed = true
            raise
    elif PermissionItemData_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PermissionItemData")
    PermissionItemData_TYPEValue

var PermissionItemData_START_TIMEValue: string
var PermissionItemData_START_TIMESet = false
var PermissionItemData_START_TIMEFailed = false
proc START_TIME*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_START_TIMESet:
        PermissionItemData_START_TIMESet = true
        try:
            PermissionItemData_START_TIMEValue = "PERMISSIONSITEM_START_TIME"
        except JException:
            PermissionItemData_START_TIMEFailed = true
            raise
    elif PermissionItemData_START_TIMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PermissionItemData")
    PermissionItemData_START_TIMEValue

var PermissionItemData_END_TIMEValue: string
var PermissionItemData_END_TIMESet = false
var PermissionItemData_END_TIMEFailed = false
proc END_TIME*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_END_TIMESet:
        PermissionItemData_END_TIMESet = true
        try:
            PermissionItemData_END_TIMEValue = "PERMISSIONSITEM_END_TIME"
        except JException:
            PermissionItemData_END_TIMEFailed = true
            raise
    elif PermissionItemData_END_TIMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PermissionItemData")
    PermissionItemData_END_TIMEValue

var PermissionItemData_REMOTE_ADDRValue: string
var PermissionItemData_REMOTE_ADDRSet = false
var PermissionItemData_REMOTE_ADDRFailed = false
proc REMOTE_ADDR*(t: typedesc[PermissionItemData]): string =
    if not PermissionItemData_REMOTE_ADDRSet:
        PermissionItemData_REMOTE_ADDRSet = true
        try:
            PermissionItemData_REMOTE_ADDRValue = "PERMISSIONSITEM_REMOTE_ADDR"
        except JException:
            PermissionItemData_REMOTE_ADDRFailed = true
            raise
    elif PermissionItemData_REMOTE_ADDRFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PermissionItemData")
    PermissionItemData_REMOTE_ADDRValue



proc initPermissionItemData*(this: PermissionItemData) =
    discard

proc newPermissionItemData*(): PermissionItemData =
    result = jnewNamed(PermissionItemData(), "org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData")
    initPermissionItemData(result)

