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
# package org.allbinary.globals

{.warning[UnusedImport]: off.}
import allbinary_java

type
    UrlGlobalsData* = ref object of JObject

proc newUrlGlobalsData*(): UrlGlobalsData
proc initUrlGlobalsData*(this: UrlGlobalsData)

var UrlGlobalsData_NAMEValue: string
var UrlGlobalsData_NAMESet = false
proc NAME*(t: typedesc[UrlGlobalsData]): string =
    if not UrlGlobalsData_NAMESet:
        UrlGlobalsData_NAMESet = true
        UrlGlobalsData_NAMEValue = "URLGLOBALS_NAME"
    UrlGlobalsData_NAMEValue

var UrlGlobalsData_WEBAPPPATHValue: string
var UrlGlobalsData_WEBAPPPATHSet = false
proc WEBAPPPATH*(t: typedesc[UrlGlobalsData]): string =
    if not UrlGlobalsData_WEBAPPPATHSet:
        UrlGlobalsData_WEBAPPPATHSet = true
        UrlGlobalsData_WEBAPPPATHValue = "URLGLOBALS_WEBAPPPATH"
    UrlGlobalsData_WEBAPPPATHValue

var UrlGlobalsData_TESTINGMODEValue: string
var UrlGlobalsData_TESTINGMODESet = false
proc TESTINGMODE*(t: typedesc[UrlGlobalsData]): string =
    if not UrlGlobalsData_TESTINGMODESet:
        UrlGlobalsData_TESTINGMODESet = true
        UrlGlobalsData_TESTINGMODEValue = "URLGLOBALS_TESTINGMODE"
    UrlGlobalsData_TESTINGMODEValue

var UrlGlobalsData_TESTINGHTMLPATHValue: string
var UrlGlobalsData_TESTINGHTMLPATHSet = false
proc TESTINGHTMLPATH*(t: typedesc[UrlGlobalsData]): string =
    if not UrlGlobalsData_TESTINGHTMLPATHSet:
        UrlGlobalsData_TESTINGHTMLPATHSet = true
        UrlGlobalsData_TESTINGHTMLPATHValue = "URLGLOBALS_TESTINGHTMLPATH"
    UrlGlobalsData_TESTINGHTMLPATHValue

var UrlGlobalsData_MAINPATHValue: string
var UrlGlobalsData_MAINPATHSet = false
proc MAINPATH*(t: typedesc[UrlGlobalsData]): string =
    if not UrlGlobalsData_MAINPATHSet:
        UrlGlobalsData_MAINPATHSet = true
        UrlGlobalsData_MAINPATHValue = "URLGLOBALS_MAINPATH"
    UrlGlobalsData_MAINPATHValue



proc initUrlGlobalsData*(this: UrlGlobalsData) =
        discard
        discard

proc newUrlGlobalsData*(): UrlGlobalsData =
    result = UrlGlobalsData()
    initUrlGlobalsData(result)

