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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem as DownloadableItemModule
export DownloadableItemModule

type
    DownloadableItemView* = ref object of DomNodeInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        downloadableItem*: DownloadableItem

proc newDownloadableItemView*(downloadableItem: DownloadableItem): DownloadableItemView
proc initDownloadableItemView*(this: DownloadableItemView, downloadableItem: DownloadableItem)
method toXmlNode*(this: DownloadableItemView, document: Document): Node {.discardable.}
method toXmlDoc*(this: DownloadableItemView): Document {.base, discardable.}
method view*(this: DownloadableItemView): string {.base, discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData as DownloadItemDataModule
export DownloadItemDataModule


# Java field initializers run after the base initializer
proc initFieldsDownloadableItemView(this: DownloadableItemView) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initDownloadableItemView*(this: DownloadableItemView, downloadableItem: DownloadableItem) =
        this.initFieldsDownloadableItemView()
        this.downloadableItem = downloadableItem

proc newDownloadableItemView*(downloadableItem: DownloadableItem): DownloadableItemView =
    result = jnewNamed(DownloadableItemView(), "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView")
    initDownloadableItemView(result, downloadableItem)

method toXmlNode*(this: DownloadableItemView, document: Document): Node {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING):
            this.logUtil.putF(this.commonStrings.START, this, "toXmlNode")
        var hashMap: HashMap = this.downloadableItem.toHashMap()
        var totalTime: int64 = this.downloadableItem.getValidTime().longValue()
        var calendar: Calendar = Calendar.getInstance()
        var year: int32 = calendar.get(Calendar.YEAR)
        var month: int32 = calendar.get(Calendar.MONTH)
        var day: int32 = calendar.get(Calendar.DAY_OF_MONTH)
        var hour: int32 = calendar.get(Calendar.HOUR)
        var minute: int32 = calendar.get(Calendar.MINUTE)
        var second: int32 = calendar.get(Calendar.SECOND)
        calendar.setTimeInMillis(calendar.getTimeInMillis() +% totalTime)
        var yearDelta: int32 = calendar.get(Calendar.YEAR)
        var monthDelta: int32 = calendar.get(Calendar.MONTH)
        var dayDelta: int32 = calendar.get(Calendar.DAY_OF_MONTH)
        var hourDelta: int32 = calendar.get(Calendar.HOUR)
        var minuteDelta: int32 = calendar.get(Calendar.MINUTE)
        var secondDelta: int32 = calendar.get(Calendar.SECOND)
        hashMap.put(DownloadItemData.VALID_TIME_YEARS, jValueOfInt(yearDelta -% year))
        hashMap.put(DownloadItemData.VALID_TIME_MONTHS, jValueOfInt(monthDelta -% month))
        hashMap.put(DownloadItemData.VALID_TIME_DAYS, jValueOfInt(dayDelta -% day))
        hashMap.put(DownloadItemData.VALID_TIME_HOURS, jValueOfInt(hourDelta -% hour))
        hashMap.put(DownloadItemData.VALID_TIME_MINUTES, jValueOfInt(minuteDelta -% minute))
        hashMap.put(DownloadItemData.VALID_TIME_SECONDS, jValueOfInt(secondDelta -% second))
        var keySet: Set = hashMap.keySet()
        var node: Node = document.createElement(DownloadItemData.NAME)
        var stringUtil: StringUtil = StringUtil.getInstance()
        let nameArray: JArray[JObject] = keySet.toArray()
        let size: int32 = nameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var name: string = jCastString(nameArray[index])
                var value: string = jCastString(hashMap.get(name))
                value = stringUtil.getNonNull(value)
                node.appendChild(ModDomHelper.createNameValueNodes(document, name, value))
        return node

method toXmlDoc*(this: DownloadableItemView): Document {.base, discardable.} =
        return nil

method view*(this: DownloadableItemView): string {.base, discardable.} =
        return ""

