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
# package org.allbinary.business.user.commerce.inventory.item

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Long as LongModule
export LongModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule

type
    BasicItem* = ref object of ItemInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        basicItemData*: BasicItemData
        itemId*: string
        number*: string
        inBaskets*: string
        weight*: string
        enabled*: string
        newOrUsed*: string
        summary*: string
        distributor*: string
        idUsedByDistributor*: string
        producedBy*: string
        productionDate*: string
        startProductionDate*: string
        description*: string
        keywords*: string
        category*: string
        `type`*: string
        smallImage*: string
        mediumImage*: string
        largeImage*: string
        price*: Money
        comment*: string
        customs*: string
        downloads*: string
        groups*: string
        options*: string
        permissions*: string
        specials*: string
        downloadable*: bool
        timeEntered*: string
        lastModified*: string

proc newBasicItem*(itemHashMap: HashMap): BasicItem
proc newBasicItem*(): BasicItem
proc initBasicItem*(this: BasicItem, itemHashMap: HashMap)
proc initBasicItem*(this: BasicItem)
method setId*(this: BasicItem, itemId: string)
method setNumber*(this: BasicItem, number: string)
method setInBaskets*(this: BasicItem, value: string)
method setWeight*(this: BasicItem, value: string)
method setNewOrUsed*(this: BasicItem, value: string)
method setSummary*(this: BasicItem, value: string)
method setDistributor*(this: BasicItem, value: string)
method setIdUsedByDistributor*(this: BasicItem, value: string)
method setProducedBy*(this: BasicItem, value: string)
method setProductionDate*(this: BasicItem, value: string)
method setStartProductionDate*(this: BasicItem, value: string)
method setDescription*(this: BasicItem, value: string)
method setKeywords*(this: BasicItem, value: string)
method setCategory*(this: BasicItem, value: string)
method setType*(this: BasicItem, value: string)
method setSmallImage*(this: BasicItem, value: string)
method setMediumImage*(this: BasicItem, value: string)
method setLargeImage*(this: BasicItem, value: string)
method setTimeEntered*(this: BasicItem, value: string)
method setLastModified*(this: BasicItem, value: string)
method setPrice*(this: BasicItem, value: Money)
method setComment*(this: BasicItem, value: string)
method setCustoms*(this: BasicItem, value: string)
method setDownloads*(this: BasicItem, value: string)
method setGroups*(this: BasicItem, value: string)
method setOptions*(this: BasicItem, value: string)
method setPermissions*(this: BasicItem, value: string)
method setSpecials*(this: BasicItem, value: string)
method setEnabled*(this: BasicItem, value: string)
method getId*(this: BasicItem): string {.discardable.}
method getNumber*(this: BasicItem): string {.discardable.}
method getInBaskets*(this: BasicItem): string {.discardable.}
method getWeight*(this: BasicItem): string {.discardable.}
method getNewOrUsed*(this: BasicItem): string {.discardable.}
method getSummary*(this: BasicItem): string {.discardable.}
method getDistributor*(this: BasicItem): string {.discardable.}
method getIdUsedByDistributor*(this: BasicItem): string {.discardable.}
method getProducedBy*(this: BasicItem): string {.discardable.}
method getProductionDate*(this: BasicItem): string {.discardable.}
method getStartProductionDate*(this: BasicItem): string {.discardable.}
method getDescription*(this: BasicItem): string {.discardable.}
method getKeywords*(this: BasicItem): string {.discardable.}
method getCategory*(this: BasicItem): string {.discardable.}
method getType*(this: BasicItem): string {.discardable.}
method getSmallImage*(this: BasicItem): string {.discardable.}
method getMediumImage*(this: BasicItem): string {.discardable.}
method getLargeImage*(this: BasicItem): string {.discardable.}
method getTimeEntered*(this: BasicItem): string {.discardable.}
method getLastModified*(this: BasicItem): string {.discardable.}
method getPrice*(this: BasicItem): Money {.discardable.}
method getComment*(this: BasicItem): string {.discardable.}
method getCustoms*(this: BasicItem): string {.discardable.}
method getDownloads*(this: BasicItem): string {.discardable.}
method getGroups*(this: BasicItem): string {.discardable.}
method getOptions*(this: BasicItem): string {.discardable.}
method getPermissions*(this: BasicItem): string {.discardable.}
method getSpecials*(this: BasicItem): string {.discardable.}
method setDownloadable*(this: BasicItem, downloadable: bool) {.base.}
method isDownloadable*(this: BasicItem): bool {.base, discardable.}
method getEnabled*(this: BasicItem): string {.discardable.}
method getTotal*(this: BasicItem): Money {.discardable.}
method toHashMap*(this: BasicItem): HashMap {.discardable.}
method toVector*(this: BasicItem): BasicArrayList {.discardable.}
method getKey*(this: BasicItem): JObject {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule
import org/allbinary/data/generator/ProductIdGenerator as ProductIdGeneratorModule
export ProductIdGeneratorModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicItem(this: BasicItem) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.downloads = ""
    
    
    
    
    this.downloadable = false
    
    
    discard

proc initBasicItem*(this: BasicItem, itemHashMap: HashMap) =
        this.initFieldsBasicItem()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING):
            this.logUtil.putF(this.commonStrings.START, this, "Constructor(HashMap)")
        this.itemId = jCastString(itemHashMap.get(this.basicItemData.ID))
        this.number = jCastString(itemHashMap.get(this.basicItemData.NUMBER))
        this.inBaskets = jCastString(itemHashMap.get(this.basicItemData.INBASKETS))
        this.weight = jCastString(itemHashMap.get(this.basicItemData.WEIGHT))
        this.enabled = jCastString(itemHashMap.get(EntryData.getInstance().ENABLE))
        this.newOrUsed = jCastString(itemHashMap.get(this.basicItemData.NEWORUSED))
        this.summary = jCastString(itemHashMap.get(this.basicItemData.SUMMARY))
        this.distributor = jCastString(itemHashMap.get(this.basicItemData.DISTRIBUTOR))
        this.idUsedByDistributor = jCastString(itemHashMap.get(this.basicItemData.IDUSEDBYDISTRIBUTOR))
        this.producedBy = jCastString(itemHashMap.get(this.basicItemData.PRODUCEDBY))
        this.productionDate = jCastString(itemHashMap.get(this.basicItemData.PRODUCTIONDATE))
        this.startProductionDate = jCastString(itemHashMap.get(this.basicItemData.STARTPRODUCTIONDATE))
        this.description = jCastString(itemHashMap.get(this.basicItemData.DESCRIPTION))
        this.keywords = jCastString(itemHashMap.get(this.basicItemData.KEYWORDS))
        this.category = jCastString(itemHashMap.get(this.basicItemData.CATEGORY))
        this.`type` = jCastString(itemHashMap.get(this.basicItemData.TYPE))
        this.smallImage = jCastString(itemHashMap.get(this.basicItemData.SMALLIMAGE))
        this.mediumImage = jCastString(itemHashMap.get(this.basicItemData.MEDIUMIMAGE))
        this.largeImage = jCastString(itemHashMap.get(this.basicItemData.LARGEIMAGE))
        this.timeEntered = jCastString(itemHashMap.get(EntryData.getInstance().TIMECREATED))
        this.lastModified = jCastString(itemHashMap.get(EntryData.getInstance().LASTMODIFIED))
        this.price = newMoney(jCastString(itemHashMap.get(this.basicItemData.PRICE)))
        this.comment = jCastString(itemHashMap.get(this.basicItemData.COMMENT))
        this.customs = jCastString(itemHashMap.get(this.basicItemData.CUSTOMS))
        this.setDownloads(jCastString(itemHashMap.get(this.basicItemData.DOWNLOADS)))
        this.groups = jCastString(itemHashMap.get(this.basicItemData.GROUPS))
        this.options = jCastString(itemHashMap.get(this.basicItemData.OPTIONS))
        this.permissions = jCastString(itemHashMap.get(this.basicItemData.PERMISSIONS))
        this.specials = jCastString(itemHashMap.get(this.basicItemData.SPECIALS))

proc newBasicItem*(itemHashMap: HashMap): BasicItem =
    result = jnewNamed(BasicItem(), "org.allbinary.business.user.commerce.inventory.item.BasicItem")
    initBasicItem(result, itemHashMap)

proc initBasicItem*(this: BasicItem) =
        this.initFieldsBasicItem()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        var EMPTY: string = StringUtil.getInstance().EMPTY_STRING
        this.itemId = newProductIdGenerator().getNext()
        this.number = CommonPhoneStrings.getInstance().ZERO
        this.inBaskets = EMPTY
        this.weight = EMPTY
        this.enabled = EMPTY
        this.newOrUsed = EMPTY
        this.summary = EMPTY
        this.distributor = EMPTY
        this.idUsedByDistributor = EMPTY
        this.producedBy = EMPTY
        this.productionDate = EMPTY
        this.startProductionDate = EMPTY
        this.description = EMPTY
        this.keywords = EMPTY
        this.category = EMPTY
        this.`type` = EMPTY
        this.smallImage = EMPTY
        this.mediumImage = EMPTY
        this.largeImage = EMPTY
        this.timeEntered = EMPTY
        this.lastModified = EMPTY
        this.price = newMoney()
        this.comment = EMPTY
        this.customs = EMPTY
        this.setDownloads(EMPTY)
        this.groups = EMPTY
        this.options = EMPTY
        this.permissions = EMPTY
        this.specials = EMPTY

proc newBasicItem*(): BasicItem =
    result = jnewNamed(BasicItem(), "org.allbinary.business.user.commerce.inventory.item.BasicItem")
    initBasicItem(result)

method setId*(this: BasicItem, itemId: string) =
        this.itemId = itemId

method setNumber*(this: BasicItem, number: string) =
        this.number = number

method setInBaskets*(this: BasicItem, value: string) =
        this.inBaskets = value

method setWeight*(this: BasicItem, value: string) =
        this.weight = value

method setNewOrUsed*(this: BasicItem, value: string) =
        this.newOrUsed = value

method setSummary*(this: BasicItem, value: string) =
        this.summary = value

method setDistributor*(this: BasicItem, value: string) =
        this.distributor = value

method setIdUsedByDistributor*(this: BasicItem, value: string) =
        this.idUsedByDistributor = value

method setProducedBy*(this: BasicItem, value: string) =
        this.producedBy = value

method setProductionDate*(this: BasicItem, value: string) =
        this.productionDate = value

method setStartProductionDate*(this: BasicItem, value: string) =
        this.startProductionDate = value

method setDescription*(this: BasicItem, value: string) =
        this.description = value

method setKeywords*(this: BasicItem, value: string) =
        this.keywords = value

method setCategory*(this: BasicItem, value: string) =
        this.category = value

method setType*(this: BasicItem, value: string) =
        this.`type` = value

method setSmallImage*(this: BasicItem, value: string) =
        this.smallImage = value

method setMediumImage*(this: BasicItem, value: string) =
        this.mediumImage = value

method setLargeImage*(this: BasicItem, value: string) =
        this.largeImage = value

method setTimeEntered*(this: BasicItem, value: string) =
        this.timeEntered = value

method setLastModified*(this: BasicItem, value: string) =
        this.lastModified = value

method setPrice*(this: BasicItem, value: Money) =
        this.price = value

method setComment*(this: BasicItem, value: string) =
        this.comment = value

method setCustoms*(this: BasicItem, value: string) =
        this.customs = value

method setDownloads*(this: BasicItem, value: string) =
        this.downloads = value
        if (not StringValidationUtil.getInstance().isEmpty(this.downloads)):
            var downloadInteger: int32 = jUnboxInteger(jValueOfInt(this.downloads))
            if downloadInteger.intValue() != 0:
                this.setDownloadable(true)

method setGroups*(this: BasicItem, value: string) =
        this.groups = value

method setOptions*(this: BasicItem, value: string) =
        this.options = value

method setPermissions*(this: BasicItem, value: string) =
        this.permissions = value

method setSpecials*(this: BasicItem, value: string) =
        this.specials = value

method setEnabled*(this: BasicItem, value: string) =
        this.enabled = value

method getId*(this: BasicItem): string {.discardable.} =
        return this.itemId

method getNumber*(this: BasicItem): string {.discardable.} =
        return this.number

method getInBaskets*(this: BasicItem): string {.discardable.} =
        return this.inBaskets

method getWeight*(this: BasicItem): string {.discardable.} =
        return this.weight

method getNewOrUsed*(this: BasicItem): string {.discardable.} =
        return this.newOrUsed

method getSummary*(this: BasicItem): string {.discardable.} =
        return this.summary

method getDistributor*(this: BasicItem): string {.discardable.} =
        return this.distributor

method getIdUsedByDistributor*(this: BasicItem): string {.discardable.} =
        return this.idUsedByDistributor

method getProducedBy*(this: BasicItem): string {.discardable.} =
        return this.producedBy

method getProductionDate*(this: BasicItem): string {.discardable.} =
        return this.productionDate

method getStartProductionDate*(this: BasicItem): string {.discardable.} =
        return this.startProductionDate

method getDescription*(this: BasicItem): string {.discardable.} =
        return this.description

method getKeywords*(this: BasicItem): string {.discardable.} =
        return this.keywords

method getCategory*(this: BasicItem): string {.discardable.} =
        return this.category

method getType*(this: BasicItem): string {.discardable.} =
        return this.`type`

method getSmallImage*(this: BasicItem): string {.discardable.} =
        return this.smallImage

method getMediumImage*(this: BasicItem): string {.discardable.} =
        return this.mediumImage

method getLargeImage*(this: BasicItem): string {.discardable.} =
        return this.largeImage

method getTimeEntered*(this: BasicItem): string {.discardable.} =
        return this.timeEntered

method getLastModified*(this: BasicItem): string {.discardable.} =
        return this.lastModified

method getPrice*(this: BasicItem): Money {.discardable.} =
        return this.price

method getComment*(this: BasicItem): string {.discardable.} =
        return this.comment

method getCustoms*(this: BasicItem): string {.discardable.} =
        return this.customs

method getDownloads*(this: BasicItem): string {.discardable.} =
        return this.downloads

method getGroups*(this: BasicItem): string {.discardable.} =
        return this.groups

method getOptions*(this: BasicItem): string {.discardable.} =
        return this.options

method getPermissions*(this: BasicItem): string {.discardable.} =
        return this.permissions

method getSpecials*(this: BasicItem): string {.discardable.} =
        return this.specials

method setDownloadable*(this: BasicItem, downloadable: bool) {.base.} =
        this.downloadable = downloadable

method isDownloadable*(this: BasicItem): bool {.base, discardable.} =
        return this.downloadable

method getEnabled*(this: BasicItem): string {.discardable.} =
        return this.enabled

method getTotal*(this: BasicItem): Money {.discardable.} =
        var itemTotal: Money = newMoney(this.price)
        itemTotal.multiply(this.number.intValue())
        return itemTotal

method toHashMap*(this: BasicItem): HashMap {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING):
            this.logUtil.putF(this.commonStrings.START, this, "toHashMap")
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(this.basicItemData.ID, this.itemId)
        hashMap.put(this.basicItemData.NUMBER, this.number)
        hashMap.put(this.basicItemData.INBASKETS, this.inBaskets)
        hashMap.put(this.basicItemData.WEIGHT, this.weight)
        hashMap.put(EntryData.getInstance().ENABLE, this.enabled)
        hashMap.put(this.basicItemData.NEWORUSED, this.newOrUsed)
        hashMap.put(this.basicItemData.SUMMARY, this.summary)
        hashMap.put(this.basicItemData.DISTRIBUTOR, this.distributor)
        hashMap.put(this.basicItemData.IDUSEDBYDISTRIBUTOR, this.idUsedByDistributor)
        hashMap.put(this.basicItemData.PRODUCEDBY, this.producedBy)
        hashMap.put(this.basicItemData.PRODUCTIONDATE, this.productionDate)
        hashMap.put(this.basicItemData.STARTPRODUCTIONDATE, this.startProductionDate)
        hashMap.put(this.basicItemData.DESCRIPTION, this.description)
        hashMap.put(this.basicItemData.KEYWORDS, this.keywords)
        hashMap.put(this.basicItemData.CATEGORY, this.category)
        hashMap.put(this.basicItemData.TYPE, this.`type`)
        hashMap.put(this.basicItemData.SMALLIMAGE, this.smallImage)
        hashMap.put(this.basicItemData.MEDIUMIMAGE, this.mediumImage)
        hashMap.put(this.basicItemData.LARGEIMAGE, this.largeImage)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = calendar.getTimeInMillis().toString()
        hashMap.put(EntryData.getInstance().LASTMODIFIED, time)
        hashMap.put(this.basicItemData.PRICE, this.price.toString())
        hashMap.put(this.basicItemData.COMMENT, this.comment)
        hashMap.put(this.basicItemData.CUSTOMS, this.customs)
        hashMap.put(this.basicItemData.DOWNLOADS, this.getDownloads())
        hashMap.put(this.basicItemData.GROUPS, this.groups)
        hashMap.put(this.basicItemData.OPTIONS, this.options)
        hashMap.put(this.basicItemData.PERMISSIONS, this.permissions)
        hashMap.put(this.basicItemData.SPECIALS, this.specials)
        return hashMap

method toVector*(this: BasicItem): BasicArrayList {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING):
            this.logUtil.putF(this.commonStrings.START, this, "toVector")
        var values: BasicArrayList = newBasicArrayListD()
        values.add(this.itemId)
        values.add(this.number)
        values.add(this.inBaskets)
        values.add(this.weight)
        values.add(this.enabled)
        values.add(this.newOrUsed)
        values.add(this.summary)
        values.add(this.distributor)
        values.add(this.idUsedByDistributor)
        values.add(this.producedBy)
        values.add(this.productionDate)
        values.add(this.startProductionDate)
        values.add(this.description)
        values.add(this.keywords)
        values.add(this.category)
        values.add(this.`type`)
        values.add(this.getSmallImage())
        values.add(this.getMediumImage())
        values.add(this.getLargeImage())
        var calendar: Calendar = Calendar.getInstance()
        var time: string = calendar.getTimeInMillis().toString()
        values.add(time)
        values.add(time)
        values.add(this.price.toString())
        values.add(this.comment)
        values.add(this.customs)
        values.add(this.getDownloads())
        values.add(this.groups)
        values.add(this.options)
        values.add(this.permissions)
        values.add(this.specials)
        return values

method getKey*(this: BasicItem): JObject {.discardable.} =
        return JObject(JObject(this.getId()))

