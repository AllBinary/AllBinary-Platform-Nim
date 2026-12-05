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
proc ANYSINGLECHARACTERMATCH*(t: typedesc[AbSqlData]): string =
    if not AbSqlData_ANYSINGLECHARACTERMATCHSet:
        AbSqlData_ANYSINGLECHARACTERMATCHSet = true
        AbSqlData_ANYSINGLECHARACTERMATCHValue = "_"
    AbSqlData_ANYSINGLECHARACTERMATCHValue

var AbSqlData_ANYMULTICHARACTERMATCHValue: string
var AbSqlData_ANYMULTICHARACTERMATCHSet = false
proc ANYMULTICHARACTERMATCH*(t: typedesc[AbSqlData]): string =
    if not AbSqlData_ANYMULTICHARACTERMATCHSet:
        AbSqlData_ANYMULTICHARACTERMATCHSet = true
        AbSqlData_ANYMULTICHARACTERMATCHValue = "%"
    AbSqlData_ANYMULTICHARACTERMATCHValue

var AbSqlData_MAXNUMValue: int32
var AbSqlData_MAXNUMSet = false
proc MAXNUM*(t: typedesc[AbSqlData]): int32 =
    if not AbSqlData_MAXNUMSet:
        AbSqlData_MAXNUMSet = true
        AbSqlData_MAXNUMValue = 19
    AbSqlData_MAXNUMValue

var AbSqlData_MINSTRINGValue: int32
var AbSqlData_MINSTRINGSet = false
proc MINSTRING*(t: typedesc[AbSqlData]): int32 =
    if not AbSqlData_MINSTRINGSet:
        AbSqlData_MINSTRINGSet = true
        AbSqlData_MINSTRINGValue = 1
    AbSqlData_MINSTRINGValue

var AbSqlData_MAXSTRINGValue: int32
var AbSqlData_MAXSTRINGSet = false
proc MAXSTRING*(t: typedesc[AbSqlData]): int32 =
    if not AbSqlData_MAXSTRINGSet:
        AbSqlData_MAXSTRINGSet = true
        AbSqlData_MAXSTRINGValue = 255
    AbSqlData_MAXSTRINGValue

var AbSqlData_MAXBLOBValue: int32
var AbSqlData_MAXBLOBSet = false
proc MAXBLOB*(t: typedesc[AbSqlData]): int32 =
    if not AbSqlData_MAXBLOBSet:
        AbSqlData_MAXBLOBSet = true
        AbSqlData_MAXBLOBValue = 32000
    AbSqlData_MAXBLOBValue



proc initAbSqlData*(this: AbSqlData) =
        discard
        discard

proc newAbSqlData*(): AbSqlData =
    result = AbSqlData()
    initAbSqlData(result)

