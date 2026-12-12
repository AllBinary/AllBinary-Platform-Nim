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
# package org.allbinary.logic.communication.sql

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AbSqlData* = ref object of JObject

proc newAbSqlData*(): AbSqlData
proc initAbSqlData*(this: AbSqlData)

var AbSqlData_ANYSINGLECHARACTERMATCHValue: string
var AbSqlData_ANYSINGLECHARACTERMATCHSet = false
var AbSqlData_ANYSINGLECHARACTERMATCHFailed = false
proc ANYSINGLECHARACTERMATCH*(t: typedesc[AbSqlData]): string =
    if not AbSqlData_ANYSINGLECHARACTERMATCHSet:
        AbSqlData_ANYSINGLECHARACTERMATCHSet = true
        try:
            AbSqlData_ANYSINGLECHARACTERMATCHValue = "_"
        except JException:
            AbSqlData_ANYSINGLECHARACTERMATCHFailed = true
            raise
    elif AbSqlData_ANYSINGLECHARACTERMATCHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbSqlData")
    AbSqlData_ANYSINGLECHARACTERMATCHValue

var AbSqlData_ANYMULTICHARACTERMATCHValue: string
var AbSqlData_ANYMULTICHARACTERMATCHSet = false
var AbSqlData_ANYMULTICHARACTERMATCHFailed = false
proc ANYMULTICHARACTERMATCH*(t: typedesc[AbSqlData]): string =
    if not AbSqlData_ANYMULTICHARACTERMATCHSet:
        AbSqlData_ANYMULTICHARACTERMATCHSet = true
        try:
            AbSqlData_ANYMULTICHARACTERMATCHValue = "%"
        except JException:
            AbSqlData_ANYMULTICHARACTERMATCHFailed = true
            raise
    elif AbSqlData_ANYMULTICHARACTERMATCHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbSqlData")
    AbSqlData_ANYMULTICHARACTERMATCHValue

var AbSqlData_MAXNUMValue: int32
var AbSqlData_MAXNUMSet = false
var AbSqlData_MAXNUMFailed = false
proc MAXNUM*(t: typedesc[AbSqlData]): int32 =
    if not AbSqlData_MAXNUMSet:
        AbSqlData_MAXNUMSet = true
        try:
            AbSqlData_MAXNUMValue = 19
        except JException:
            AbSqlData_MAXNUMFailed = true
            raise
    elif AbSqlData_MAXNUMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbSqlData")
    AbSqlData_MAXNUMValue

var AbSqlData_MINSTRINGValue: int32
var AbSqlData_MINSTRINGSet = false
var AbSqlData_MINSTRINGFailed = false
proc MINSTRING*(t: typedesc[AbSqlData]): int32 =
    if not AbSqlData_MINSTRINGSet:
        AbSqlData_MINSTRINGSet = true
        try:
            AbSqlData_MINSTRINGValue = 1
        except JException:
            AbSqlData_MINSTRINGFailed = true
            raise
    elif AbSqlData_MINSTRINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbSqlData")
    AbSqlData_MINSTRINGValue

var AbSqlData_MAXSTRINGValue: int32
var AbSqlData_MAXSTRINGSet = false
var AbSqlData_MAXSTRINGFailed = false
proc MAXSTRING*(t: typedesc[AbSqlData]): int32 =
    if not AbSqlData_MAXSTRINGSet:
        AbSqlData_MAXSTRINGSet = true
        try:
            AbSqlData_MAXSTRINGValue = 255
        except JException:
            AbSqlData_MAXSTRINGFailed = true
            raise
    elif AbSqlData_MAXSTRINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbSqlData")
    AbSqlData_MAXSTRINGValue

var AbSqlData_MAXBLOBValue: int32
var AbSqlData_MAXBLOBSet = false
var AbSqlData_MAXBLOBFailed = false
proc MAXBLOB*(t: typedesc[AbSqlData]): int32 =
    if not AbSqlData_MAXBLOBSet:
        AbSqlData_MAXBLOBSet = true
        try:
            AbSqlData_MAXBLOBValue = 32000
        except JException:
            AbSqlData_MAXBLOBFailed = true
            raise
    elif AbSqlData_MAXBLOBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbSqlData")
    AbSqlData_MAXBLOBValue



proc initAbSqlData*(this: AbSqlData) =
        discard
        discard

proc newAbSqlData*(): AbSqlData =
    result = jnewNamed(AbSqlData(), "org.allbinary.logic.communication.sql.AbSqlData")
    initAbSqlData(result)

