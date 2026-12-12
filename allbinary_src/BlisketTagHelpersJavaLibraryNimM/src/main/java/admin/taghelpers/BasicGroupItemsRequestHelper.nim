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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

type
    BasicGroupItemsRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        basicItemData*: BasicItemData
        request*: HttpServletRequest
        id*: string
        itemOne*: string
        itemTwo*: string
        itemThree*: string
        itemFour*: string
        itemFive*: string
        itemSix*: string
        itemSeven*: string
        itemEight*: string
        itemNine*: string
        itemTen*: string
        timeEntered*: string
        lastModified*: string

proc newBasicGroupItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): BasicGroupItemsRequestHelper
proc initBasicGroupItemsRequestHelper*(this: BasicGroupItemsRequestHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: BasicGroupItemsRequestHelper) {.base.}
method getHashMap*(this: BasicGroupItemsRequestHelper): HashMap {.base, discardable.}
method insert*(this: BasicGroupItemsRequestHelper): string {.discardable.}
method delete*(this: BasicGroupItemsRequestHelper): string {.discardable.}
method update*(this: BasicGroupItemsRequestHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/commerce/inventory/item/group/BasicGroupItemData as BasicGroupItemDataModule
export BasicGroupItemDataModule
import org/allbinary/data/tables/user/commerce/inventory/item/groups/BasicGroupItemsEntityFactory as BasicGroupItemsEntityFactoryModule
export BasicGroupItemsEntityFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicGroupItemsRequestHelper(this: BasicGroupItemsRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    this.id = ""
    this.itemOne = ""
    this.itemTwo = ""
    this.itemThree = ""
    this.itemFour = ""
    this.itemFive = ""
    this.itemSix = ""
    this.itemSeven = ""
    this.itemEight = ""
    this.itemNine = ""
    this.itemTen = ""
    this.timeEntered = ""
    this.lastModified = ""
    discard

proc initBasicGroupItemsRequestHelper*(this: BasicGroupItemsRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsBasicGroupItemsRequestHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.getFormData()

proc newBasicGroupItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): BasicGroupItemsRequestHelper =
    result = jnewNamed(BasicGroupItemsRequestHelper(), "admin.taghelpers.BasicGroupItemsRequestHelper")
    initBasicGroupItemsRequestHelper(result, hashMap, pageContext)

method getFormData*(this: BasicGroupItemsRequestHelper) {.base.} =
        this.id = this.request.getParameter(this.basicItemData.ID)
        this.itemOne = this.request.getParameter(BasicGroupItemData.ITEM_ONE)
        this.itemTwo = this.request.getParameter(BasicGroupItemData.ITEM_TWO)
        this.itemThree = this.request.getParameter(BasicGroupItemData.ITEM_THREE)
        this.itemFour = this.request.getParameter(BasicGroupItemData.ITEM_FOUR)
        this.itemFive = this.request.getParameter(BasicGroupItemData.ITEM_FIVE)
        this.itemSix = this.request.getParameter(BasicGroupItemData.ITEM_SIX)
        this.itemSeven = this.request.getParameter(BasicGroupItemData.ITEM_SEVEN)
        this.itemEight = this.request.getParameter(BasicGroupItemData.ITEM_EIGHT)
        this.itemNine = this.request.getParameter(BasicGroupItemData.ITEM_NINE)
        this.itemTen = this.request.getParameter(BasicGroupItemData.ITEM_TEN)
        this.timeEntered = this.request.getParameter(EntryData.getInstance().TIMECREATED)
        this.lastModified = this.request.getParameter(EntryData.getInstance().LASTMODIFIED)

method getHashMap*(this: BasicGroupItemsRequestHelper): HashMap {.base, discardable.} =
        var values: HashMap = StdUtil.getInstance().createHashMap()
        values.put(this.basicItemData.ID, this.id)
        values.put(BasicGroupItemData.ITEM_ONE, this.itemOne)
        values.put(BasicGroupItemData.ITEM_TWO, this.itemTwo)
        values.put(BasicGroupItemData.ITEM_THREE, this.itemThree)
        values.put(BasicGroupItemData.ITEM_FOUR, this.itemFour)
        values.put(BasicGroupItemData.ITEM_FIVE, this.itemFive)
        values.put(BasicGroupItemData.ITEM_SIX, this.itemSix)
        values.put(BasicGroupItemData.ITEM_SEVEN, this.itemSeven)
        values.put(BasicGroupItemData.ITEM_EIGHT, this.itemEight)
        values.put(BasicGroupItemData.ITEM_NINE, this.itemNine)
        values.put(BasicGroupItemData.ITEM_TEN, this.itemTen)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.put(EntryData.getInstance().LASTMODIFIED, time)
        return values

method insert*(this: BasicGroupItemsRequestHelper): string {.discardable.} =
        try:
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            var values: BasicArrayList = newBasicArrayListD()
            values.add(this.id)
            values.add(this.itemOne)
            values.add(this.itemTwo)
            values.add(this.itemThree)
            values.add(this.itemFour)
            values.add(this.itemFive)
            values.add(this.itemSix)
            values.add(this.itemSeven)
            values.add(this.itemEight)
            values.add(this.itemNine)
            values.add(this.itemTen)
            values.add(time)
            values.add(time)
            BasicGroupItemsEntityFactory.getInstance().getBasicGroupItemsEntityInstance().insert(values)
            var success: string = jstr(jstr("Successfully inserted ") & jstr(this.id)) & jstr(" into items table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr(jstr("Failed to insert ") & jstr(this.id)) & jstr(" into items table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "inserts()", e)
            return error

method delete*(this: BasicGroupItemsRequestHelper): string {.discardable.} =
        try:
            BasicGroupItemsEntityFactory.getInstance().getBasicGroupItemsEntityInstance().delete(this.id)
            var success: string = "Successfully deleted"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to delete"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

method update*(this: BasicGroupItemsRequestHelper): string {.discardable.} =
        try:
            var success: string = "Update Pricing Successful"
            var values: HashMap = this.getHashMap()
            BasicGroupItemsEntityFactory.getInstance().getBasicGroupItemsEntityInstance().update(values)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(newStringMaker().append(this.id).append(CommonSeps.getInstance().SPACE).append(success).toString(), this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr("Failed to update: ") & jstr(this.id)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when declared(newBasicGroupItemsRequestHelperHook2):
    newBasicGroupItemsRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newBasicGroupItemsRequestHelper(hashMap, pageContext)

