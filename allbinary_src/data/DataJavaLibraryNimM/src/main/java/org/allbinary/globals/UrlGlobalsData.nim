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
var UrlGlobalsData_NAMEFailed = false
proc NAME*(t: typedesc[UrlGlobalsData]): string =
    if not UrlGlobalsData_NAMESet:
        UrlGlobalsData_NAMESet = true
        try:
            UrlGlobalsData_NAMEValue = "URLGLOBALS_NAME"
        except JException:
            UrlGlobalsData_NAMEFailed = true
            raise
    elif UrlGlobalsData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UrlGlobalsData")
    UrlGlobalsData_NAMEValue

var UrlGlobalsData_WEBAPPPATHValue: string
var UrlGlobalsData_WEBAPPPATHSet = false
var UrlGlobalsData_WEBAPPPATHFailed = false
proc WEBAPPPATH*(t: typedesc[UrlGlobalsData]): string =
    if not UrlGlobalsData_WEBAPPPATHSet:
        UrlGlobalsData_WEBAPPPATHSet = true
        try:
            UrlGlobalsData_WEBAPPPATHValue = "URLGLOBALS_WEBAPPPATH"
        except JException:
            UrlGlobalsData_WEBAPPPATHFailed = true
            raise
    elif UrlGlobalsData_WEBAPPPATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UrlGlobalsData")
    UrlGlobalsData_WEBAPPPATHValue

var UrlGlobalsData_TESTINGMODEValue: string
var UrlGlobalsData_TESTINGMODESet = false
var UrlGlobalsData_TESTINGMODEFailed = false
proc TESTINGMODE*(t: typedesc[UrlGlobalsData]): string =
    if not UrlGlobalsData_TESTINGMODESet:
        UrlGlobalsData_TESTINGMODESet = true
        try:
            UrlGlobalsData_TESTINGMODEValue = "URLGLOBALS_TESTINGMODE"
        except JException:
            UrlGlobalsData_TESTINGMODEFailed = true
            raise
    elif UrlGlobalsData_TESTINGMODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UrlGlobalsData")
    UrlGlobalsData_TESTINGMODEValue

var UrlGlobalsData_TESTINGHTMLPATHValue: string
var UrlGlobalsData_TESTINGHTMLPATHSet = false
var UrlGlobalsData_TESTINGHTMLPATHFailed = false
proc TESTINGHTMLPATH*(t: typedesc[UrlGlobalsData]): string =
    if not UrlGlobalsData_TESTINGHTMLPATHSet:
        UrlGlobalsData_TESTINGHTMLPATHSet = true
        try:
            UrlGlobalsData_TESTINGHTMLPATHValue = "URLGLOBALS_TESTINGHTMLPATH"
        except JException:
            UrlGlobalsData_TESTINGHTMLPATHFailed = true
            raise
    elif UrlGlobalsData_TESTINGHTMLPATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UrlGlobalsData")
    UrlGlobalsData_TESTINGHTMLPATHValue

var UrlGlobalsData_MAINPATHValue: string
var UrlGlobalsData_MAINPATHSet = false
var UrlGlobalsData_MAINPATHFailed = false
proc MAINPATH*(t: typedesc[UrlGlobalsData]): string =
    if not UrlGlobalsData_MAINPATHSet:
        UrlGlobalsData_MAINPATHSet = true
        try:
            UrlGlobalsData_MAINPATHValue = "URLGLOBALS_MAINPATH"
        except JException:
            UrlGlobalsData_MAINPATHFailed = true
            raise
    elif UrlGlobalsData_MAINPATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UrlGlobalsData")
    UrlGlobalsData_MAINPATHValue



proc initUrlGlobalsData*(this: UrlGlobalsData) =
        discard
        discard

proc newUrlGlobalsData*(): UrlGlobalsData =
    result = jnewNamed(UrlGlobalsData(), "org.allbinary.globals.UrlGlobalsData")
    initUrlGlobalsData(result)

