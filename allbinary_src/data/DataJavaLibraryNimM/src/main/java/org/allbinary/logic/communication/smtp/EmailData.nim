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
# package org.allbinary.logic.communication.smtp

{.warning[UnusedImport]: off.}
import allbinary_java

type
    EmailData* = ref object of JObject

proc newEmailData*(): EmailData
proc initEmailData*(this: EmailData)

var EmailData_SERVERValue: string
var EmailData_SERVERSet = false
proc SERVER*(t: typedesc[EmailData]): string =
    if not EmailData_SERVERSet:
        EmailData_SERVERSet = true
        EmailData_SERVERValue = "EMAIL_SERVER"
    EmailData_SERVERValue

var EmailData_NAMEValue: string
var EmailData_NAMESet = false
proc NAME*(t: typedesc[EmailData]): string =
    if not EmailData_NAMESet:
        EmailData_NAMESet = true
        EmailData_NAMEValue = "EMAIL_NAME"
    EmailData_NAMEValue

var EmailData_FROMValue: string
var EmailData_FROMSet = false
proc FROM*(t: typedesc[EmailData]): string =
    if not EmailData_FROMSet:
        EmailData_FROMSet = true
        EmailData_FROMValue = "EMAIL_FROM"
    EmailData_FROMValue

var EmailData_TOValue: string
var EmailData_TOSet = false
proc TO*(t: typedesc[EmailData]): string =
    if not EmailData_TOSet:
        EmailData_TOSet = true
        EmailData_TOValue = "EMAIL_TO"
    EmailData_TOValue

var EmailData_CCValue: string
var EmailData_CCSet = false
proc CC*(t: typedesc[EmailData]): string =
    if not EmailData_CCSet:
        EmailData_CCSet = true
        EmailData_CCValue = "EMAIL_CC"
    EmailData_CCValue

var EmailData_BCCValue: string
var EmailData_BCCSet = false
proc BCC*(t: typedesc[EmailData]): string =
    if not EmailData_BCCSet:
        EmailData_BCCSet = true
        EmailData_BCCValue = "EMAIL_BCC"
    EmailData_BCCValue

var EmailData_SUBJECTValue: string
var EmailData_SUBJECTSet = false
proc SUBJECT*(t: typedesc[EmailData]): string =
    if not EmailData_SUBJECTSet:
        EmailData_SUBJECTSet = true
        EmailData_SUBJECTValue = "EMAIL_SUBJECT"
    EmailData_SUBJECTValue

var EmailData_CONTENTValue: string
var EmailData_CONTENTSet = false
proc CONTENT*(t: typedesc[EmailData]): string =
    if not EmailData_CONTENTSet:
        EmailData_CONTENTSet = true
        EmailData_CONTENTValue = "EMAIL_CONTENT"
    EmailData_CONTENTValue



proc initEmailData*(this: EmailData) =
        discard
        discard

proc newEmailData*(): EmailData =
    result = EmailData()
    initEmailData(result)

