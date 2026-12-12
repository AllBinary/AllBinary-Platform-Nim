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
# package org.allbinary.business.user.commerce.inventory.item.download

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    DownloadableItem* = ref object of JObject
        id*: string
        basicItemId*: string
        enabled*: string
        system*: string
        platform*: string
        specialName*: string
        version*: string
        changes*: string
        licenseFile*: string
        file*: string
        size*: int64
        validTime*: int64
        retries*: string

proc newDownloadableItem*(id: string): DownloadableItem
proc newDownloadableItem*(hashMap: HashMap): DownloadableItem
proc initDownloadableItem*(this: DownloadableItem, id: string)
proc initDownloadableItem*(this: DownloadableItem, hashMap: HashMap)
method toVector*(this: DownloadableItem): BasicArrayList {.base, discardable.}
method toHashMap*(this: DownloadableItem): HashMap {.base, discardable.}
method getId*(this: DownloadableItem): string {.base, discardable.}
method getSystem*(this: DownloadableItem): string {.base, discardable.}
method getPlatform*(this: DownloadableItem): string {.base, discardable.}
method getSpecialName*(this: DownloadableItem): string {.base, discardable.}
method getVersion*(this: DownloadableItem): string {.base, discardable.}
method getChanges*(this: DownloadableItem): string {.base, discardable.}
method getLicenseFile*(this: DownloadableItem): string {.base, discardable.}
method getFile*(this: DownloadableItem): string {.base, discardable.}
method getSize*(this: DownloadableItem): int64 {.base, discardable.}
method getValidTime*(this: DownloadableItem): int64 {.base, discardable.}
method getRetries*(this: DownloadableItem): string {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/data/generator/ProductIdGenerator as ProductIdGeneratorModule
export ProductIdGeneratorModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/time/TimeUtil as TimeUtilModule
export TimeUtilModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData as DownloadItemDataModule
export DownloadItemDataModule


# Java field initializers run after the base initializer
proc initFieldsDownloadableItem(this: DownloadableItem) =
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initDownloadableItem*(this: DownloadableItem, id: string) =
        this.initFieldsDownloadableItem()
        let EMPTY_STRING: string = StringUtil.getInstance().EMPTY_STRING
        this.id = newProductIdGenerator().getNext()
        this.basicItemId = id
        this.enabled = EntryData.getInstance().YES
        this.system = "Java"
        this.platform = "Android"
        this.specialName = EMPTY_STRING
        this.version = EMPTY_STRING
        this.changes = EMPTY_STRING
        this.licenseFile = EMPTY_STRING
        this.file = EMPTY_STRING
        this.size = jValueOfLong(0)
        this.validTime = jValueOfLong(0)
        this.retries = EMPTY_STRING

proc newDownloadableItem*(id: string): DownloadableItem =
    result = jnewNamed(DownloadableItem(), "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem")
    initDownloadableItem(result, id)

proc initDownloadableItem*(this: DownloadableItem, hashMap: HashMap) =
        this.initFieldsDownloadableItem()
        this.id = jCastString(hashMap.get(DownloadItemData.ID))
        this.basicItemId = jCastString(hashMap.get(BasicItemData.getInstance().ID))
        this.enabled = jCastString(hashMap.get(EntryData.getInstance().ENABLE))
        this.system = jCastString(hashMap.get(DownloadItemData.SYSTEM))
        this.platform = jCastString(hashMap.get(DownloadItemData.PLATFORM))
        this.specialName = jCastString(hashMap.get(DownloadItemData.SPECIAL_NAME))
        this.version = jCastString(hashMap.get(DownloadItemData.VERSION))
        this.changes = jCastString(hashMap.get(DownloadItemData.CHANGES))
        this.licenseFile = jCastString(hashMap.get(DownloadItemData.LICENSE_FILE))
        this.file = jCastString(hashMap.get(DownloadItemData.FILE))
        var value: string = jCastString(hashMap.get(DownloadItemData.SIZE))
        if (not StringValidationUtil.getInstance().isEmpty(value)):
            this.size = jValueOfLong(value)
            discard
        else:
            this.size = 0
        var validTime: string = jCastString(hashMap.get(DownloadItemData.VALID_TIME))
        if (not StringValidationUtil.getInstance().isEmpty(validTime)):
            this.validTime = jValueOfLong(validTime)
            discard
        else:
            var totalYears: string = jCastString(hashMap.get(DownloadItemData.VALID_TIME_YEARS))
            var totalMonths: string = jCastString(hashMap.get(DownloadItemData.VALID_TIME_MONTHS))
            var totalDays: string = jCastString(hashMap.get(DownloadItemData.VALID_TIME_DAYS))
            var totalHours: string = jCastString(hashMap.get(DownloadItemData.VALID_TIME_HOURS))
            var totalMinutes: string = jCastString(hashMap.get(DownloadItemData.VALID_TIME_MINUTES))
            var totalSeconds: string = jCastString(hashMap.get(DownloadItemData.VALID_TIME_SECONDS))
            var totalTime: int64 = TimeUtil.getInstance().getTotalTime(totalYears, totalMonths, totalDays, totalHours, totalMinutes, totalSeconds)
            this.validTime = totalTime
        this.retries = jCastString(hashMap.get(DownloadItemData.RETRIES))

proc newDownloadableItem*(hashMap: HashMap): DownloadableItem =
    result = jnewNamed(DownloadableItem(), "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem")
    initDownloadableItem(result, hashMap)

method toVector*(this: DownloadableItem): BasicArrayList {.base, discardable.} =
        var calendar: Calendar = Calendar.getInstance()
        var time: string = calendar.getTimeInMillis().toString()
        var values: BasicArrayList = newBasicArrayListD()
        values.add(this.getId())
        values.add(this.basicItemId)
        values.add(this.enabled)
        values.add(this.getSpecialName())
        values.add(this.getVersion())
        values.add(this.getChanges())
        values.add(this.getSystem())
        values.add(this.getPlatform())
        values.add(this.getLicenseFile())
        values.add(this.getFile())
        values.add(this.getSize().toString())
        values.add(this.getValidTime().toString())
        values.add(this.getRetries())
        values.add(time)
        values.add(time)
        return values

method toHashMap*(this: DownloadableItem): HashMap {.base, discardable.} =
        var values: HashMap = StdUtil.getInstance().createHashMap()
        values.put(DownloadItemData.ID, this.getId())
        values.put(BasicItemData.getInstance().ID, this.basicItemId)
        values.put(EntryData.getInstance().ENABLE, this.enabled)
        values.put(DownloadItemData.SYSTEM, this.getSystem())
        values.put(DownloadItemData.PLATFORM, this.getPlatform())
        values.put(DownloadItemData.SPECIAL_NAME, this.getSpecialName())
        values.put(DownloadItemData.VERSION, this.getVersion())
        values.put(DownloadItemData.CHANGES, this.getChanges())
        values.put(DownloadItemData.LICENSE_FILE, this.getLicenseFile())
        values.put(DownloadItemData.FILE, this.getFile())
        values.put(DownloadItemData.SIZE, this.getSize().toString())
        values.put(DownloadItemData.VALID_TIME, this.getValidTime().toString())
        values.put(DownloadItemData.RETRIES, this.getRetries())
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.put(EntryData.getInstance().LASTMODIFIED, time)
        return values

method getId*(this: DownloadableItem): string {.base, discardable.} =
        return this.id

method getSystem*(this: DownloadableItem): string {.base, discardable.} =
        return this.system

method getPlatform*(this: DownloadableItem): string {.base, discardable.} =
        return this.platform

method getSpecialName*(this: DownloadableItem): string {.base, discardable.} =
        return this.specialName

method getVersion*(this: DownloadableItem): string {.base, discardable.} =
        return this.version

method getChanges*(this: DownloadableItem): string {.base, discardable.} =
        return this.changes

method getLicenseFile*(this: DownloadableItem): string {.base, discardable.} =
        return this.licenseFile

method getFile*(this: DownloadableItem): string {.base, discardable.} =
        return this.file

method getSize*(this: DownloadableItem): int64 {.base, discardable.} =
        return this.size

method getValidTime*(this: DownloadableItem): int64 {.base, discardable.} =
        return this.validTime

method getRetries*(this: DownloadableItem): string {.base, discardable.} =
        return this.retries

