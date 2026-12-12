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
# package org.allbinary.business.entry

{.warning[UnusedImport]: off.}
import allbinary_java

type
    EntryData* = ref object of JObject
        ID*: string
        ENCRYPTION*: string
        TIMECREATED*: string
        LASTMODIFIED*: string
        DEFAULT*: string
        SPECIAL*: string
        ENABLE*: string
        YES*: string
        NO*: string

proc newEntryData*(): EntryData
proc initEntryData*(this: EntryData)
proc getInstance*(t: typedesc[EntryData]): EntryData {.discardable.}


var EntryData_instanceValue: EntryData
var EntryData_instanceSet = false
var EntryData_instanceFailed = false
proc instance*(t: typedesc[EntryData]): EntryData =
    if not EntryData_instanceSet:
        EntryData_instanceSet = true
        try:
            EntryData_instanceValue = newEntryData()
        except JException:
            EntryData_instanceFailed = true
            raise
    elif EntryData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EntryData")
    EntryData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsEntryData(this: EntryData) =
    this.ID = "ENTRY_ID"
    this.ENCRYPTION = "ENTRY_ENCRYPTION"
    this.TIMECREATED = "ENTRY_TIMECREATED"
    this.LASTMODIFIED = "ENTRY_LASTMODIFIED"
    this.DEFAULT = "ENTRY_DEFAULT"
    this.SPECIAL = "ENTRY_SPECIAL"
    this.ENABLE = "ENTRY_ENABLE"
    this.YES = "Yes"
    this.NO = "No"
    discard

proc getInstance*(t: typedesc[EntryData]): EntryData {.discardable.} =
        return EntryData.instance

proc initEntryData*(this: EntryData) =
        this.initFieldsEntryData()
        discard

proc newEntryData*(): EntryData =
    result = jnewNamed(EntryData(), "org.allbinary.business.entry.EntryData")
    initEntryData(result)

when defined(jStaticCheck):
    proc jStaticCheckEntryData() {.used.} =
        discard EntryData.getInstance()
        discard EntryData.instance


when defined(jClinits):
    proc jclinitEntryData*() =
        discard EntryData.instance


