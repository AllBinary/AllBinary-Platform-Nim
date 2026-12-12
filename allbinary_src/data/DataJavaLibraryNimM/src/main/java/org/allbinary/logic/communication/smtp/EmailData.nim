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
var EmailData_SERVERFailed = false
proc SERVER*(t: typedesc[EmailData]): string =
    if not EmailData_SERVERSet:
        EmailData_SERVERSet = true
        try:
            EmailData_SERVERValue = "EMAIL_SERVER"
        except JException:
            EmailData_SERVERFailed = true
            raise
    elif EmailData_SERVERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailData")
    EmailData_SERVERValue

var EmailData_NAMEValue: string
var EmailData_NAMESet = false
var EmailData_NAMEFailed = false
proc NAME*(t: typedesc[EmailData]): string =
    if not EmailData_NAMESet:
        EmailData_NAMESet = true
        try:
            EmailData_NAMEValue = "EMAIL_NAME"
        except JException:
            EmailData_NAMEFailed = true
            raise
    elif EmailData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailData")
    EmailData_NAMEValue

var EmailData_FROMValue: string
var EmailData_FROMSet = false
var EmailData_FROMFailed = false
proc FROM*(t: typedesc[EmailData]): string =
    if not EmailData_FROMSet:
        EmailData_FROMSet = true
        try:
            EmailData_FROMValue = "EMAIL_FROM"
        except JException:
            EmailData_FROMFailed = true
            raise
    elif EmailData_FROMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailData")
    EmailData_FROMValue

var EmailData_TOValue: string
var EmailData_TOSet = false
var EmailData_TOFailed = false
proc TO*(t: typedesc[EmailData]): string =
    if not EmailData_TOSet:
        EmailData_TOSet = true
        try:
            EmailData_TOValue = "EMAIL_TO"
        except JException:
            EmailData_TOFailed = true
            raise
    elif EmailData_TOFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailData")
    EmailData_TOValue

var EmailData_CCValue: string
var EmailData_CCSet = false
var EmailData_CCFailed = false
proc CC*(t: typedesc[EmailData]): string =
    if not EmailData_CCSet:
        EmailData_CCSet = true
        try:
            EmailData_CCValue = "EMAIL_CC"
        except JException:
            EmailData_CCFailed = true
            raise
    elif EmailData_CCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailData")
    EmailData_CCValue

var EmailData_BCCValue: string
var EmailData_BCCSet = false
var EmailData_BCCFailed = false
proc BCC*(t: typedesc[EmailData]): string =
    if not EmailData_BCCSet:
        EmailData_BCCSet = true
        try:
            EmailData_BCCValue = "EMAIL_BCC"
        except JException:
            EmailData_BCCFailed = true
            raise
    elif EmailData_BCCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailData")
    EmailData_BCCValue

var EmailData_SUBJECTValue: string
var EmailData_SUBJECTSet = false
var EmailData_SUBJECTFailed = false
proc SUBJECT*(t: typedesc[EmailData]): string =
    if not EmailData_SUBJECTSet:
        EmailData_SUBJECTSet = true
        try:
            EmailData_SUBJECTValue = "EMAIL_SUBJECT"
        except JException:
            EmailData_SUBJECTFailed = true
            raise
    elif EmailData_SUBJECTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailData")
    EmailData_SUBJECTValue

var EmailData_CONTENTValue: string
var EmailData_CONTENTSet = false
var EmailData_CONTENTFailed = false
proc CONTENT*(t: typedesc[EmailData]): string =
    if not EmailData_CONTENTSet:
        EmailData_CONTENTSet = true
        try:
            EmailData_CONTENTValue = "EMAIL_CONTENT"
        except JException:
            EmailData_CONTENTFailed = true
            raise
    elif EmailData_CONTENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EmailData")
    EmailData_CONTENTValue



proc initEmailData*(this: EmailData) =
        discard
        discard

proc newEmailData*(): EmailData =
    result = jnewNamed(EmailData(), "org.allbinary.logic.communication.smtp.EmailData")
    initEmailData(result)

