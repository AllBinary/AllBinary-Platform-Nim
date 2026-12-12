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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

type
    BasicOptionItemsRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        basicItemData*: BasicItemData
        request*: HttpServletRequest
        id*: string
        optionOneTitle*: string
        defaultOptionItem*: string
        defaultOptionValue*: string
        optionItem*: BasicArrayList
        optionValue*: BasicArrayList
        timeEntered*: string
        lastModified*: string

proc newBasicOptionItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): BasicOptionItemsRequestHelper
proc initBasicOptionItemsRequestHelper*(this: BasicOptionItemsRequestHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: BasicOptionItemsRequestHelper) {.base.}
method getHashMap*(this: BasicOptionItemsRequestHelper): HashMap {.base, discardable.}
method insert*(this: BasicOptionItemsRequestHelper): string {.discardable.}
method delete*(this: BasicOptionItemsRequestHelper): string {.discardable.}
method update*(this: BasicOptionItemsRequestHelper): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/commerce/inventory/item/option/BasicOptionItemData as BasicOptionItemDataModule
export BasicOptionItemDataModule
import org/allbinary/data/tables/user/commerce/inventory/item/options/BasicOptionItemsEntityFactory as BasicOptionItemsEntityFactoryModule
export BasicOptionItemsEntityFactoryModule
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
proc initFieldsBasicOptionItemsRequestHelper(this: BasicOptionItemsRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    this.id = ""
    this.optionOneTitle = ""
    this.defaultOptionItem = ""
    this.defaultOptionValue = ""
    
    
    this.timeEntered = ""
    this.lastModified = ""
    discard

proc initBasicOptionItemsRequestHelper*(this: BasicOptionItemsRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsBasicOptionItemsRequestHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.getFormData()

proc newBasicOptionItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): BasicOptionItemsRequestHelper =
    result = jnewNamed(BasicOptionItemsRequestHelper(), "admin.taghelpers.BasicOptionItemsRequestHelper")
    initBasicOptionItemsRequestHelper(result, hashMap, pageContext)

method getFormData*(this: BasicOptionItemsRequestHelper) {.base.} =
        this.optionItem = newBasicArrayListD()
        this.optionValue = newBasicArrayListD()
        this.id = this.request.getParameter(this.basicItemData.ID)
        this.optionOneTitle = this.request.getParameter(BasicOptionItemData.OPTION_ONE_TITLE)
        this.defaultOptionItem = this.request.getParameter(BasicOptionItemData.DEFAULT_OPTION_ITEM)
        this.defaultOptionValue = this.request.getParameter(BasicOptionItemData.DEFAULT_OPTION_VALUE)
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_ONE_ITEM))
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_ONE_VALUE))
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_TWO_ITEM))
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_TWO_VALUE))
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_THREE_ITEM))
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_THREE_VALUE))
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_FOUR_ITEM))
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_FOUR_VALUE))
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_FIVE_ITEM))
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_FIVE_VALUE))
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_SIX_ITEM))
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_SIX_VALUE))
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM))
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE))
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM))
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE))
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_NINE_ITEM))
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_NINE_VALUE))
        this.timeEntered = this.request.getParameter(EntryData.getInstance().TIMECREATED)
        this.lastModified = this.request.getParameter(EntryData.getInstance().LASTMODIFIED)

method getHashMap*(this: BasicOptionItemsRequestHelper): HashMap {.base, discardable.} =
        let values: HashMap = StdUtil.getInstance().createHashMap()
        values.put(this.basicItemData.ID, this.id)
        values.put(BasicOptionItemData.OPTION_ONE_ONE_ITEM, this.optionItem.get(0))
        values.put(BasicOptionItemData.OPTION_ONE_ONE_VALUE, this.optionValue.get(0))
        values.put(BasicOptionItemData.OPTION_ONE_TWO_ITEM, this.optionItem.get(1))
        values.put(BasicOptionItemData.OPTION_ONE_TWO_VALUE, this.optionValue.get(1))
        values.put(BasicOptionItemData.OPTION_ONE_THREE_ITEM, this.optionItem.get(2))
        values.put(BasicOptionItemData.OPTION_ONE_THREE_VALUE, this.optionValue.get(2))
        values.put(BasicOptionItemData.OPTION_ONE_FOUR_ITEM, this.optionItem.get(3))
        values.put(BasicOptionItemData.OPTION_ONE_FOUR_VALUE, this.optionValue.get(3))
        values.put(BasicOptionItemData.OPTION_ONE_FIVE_ITEM, this.optionItem.get(4))
        values.put(BasicOptionItemData.OPTION_ONE_FIVE_VALUE, this.optionValue.get(4))
        values.put(BasicOptionItemData.OPTION_ONE_SIX_ITEM, this.optionItem.get(5))
        values.put(BasicOptionItemData.OPTION_ONE_SIX_VALUE, this.optionValue.get(5))
        values.put(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM, this.optionItem.get(6))
        values.put(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE, this.optionValue.get(6))
        values.put(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM, this.optionItem.get(7))
        values.put(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE, this.optionValue.get(7))
        values.put(BasicOptionItemData.OPTION_ONE_NINE_ITEM, this.optionItem.get(8))
        values.put(BasicOptionItemData.OPTION_ONE_NINE_VALUE, this.optionValue.get(8))
        let calendar: Calendar = Calendar.getInstance()
        let time: string = jNewString(calendar.getTimeInMillis().toString())
        values.put(EntryData.getInstance().LASTMODIFIED, time)
        return values

method insert*(this: BasicOptionItemsRequestHelper): string {.discardable.} =
        try:
            let calendar: Calendar = Calendar.getInstance()
            let time: string = jNewString(calendar.getTimeInMillis().toString())
            let values: BasicArrayList = newBasicArrayListD()
            values.add(this.id)
            let size: int32 = this.optionValue.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    values.add(this.optionValue.get(index))
                    values.add(this.optionItem.get(index))
            values.add(time)
            values.add(time)
            BasicOptionItemsEntityFactory.getInstance().getBasicOptionItemsEntityInstance().insert(values)
            let success: string = jstr(jstr("Successfully inserted ") & jstr(this.id)) & jstr(" into items table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr(jstr("Failed to insert ") & jstr(this.id)) & jstr(" into items table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "inserts()", e)
            return error

method delete*(this: BasicOptionItemsRequestHelper): string {.discardable.} =
        try:
            BasicOptionItemsEntityFactory.getInstance().getBasicOptionItemsEntityInstance().delete(this.id)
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

method update*(this: BasicOptionItemsRequestHelper): string {.discardable.} =
        try:
            var success: string = "Update Pricing Successful"
            var values: HashMap = this.getHashMap()
            BasicOptionItemsEntityFactory.getInstance().getBasicOptionItemsEntityInstance().update(values)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(newStringMaker().append(this.id).append(CommonSeps.getInstance().SPACE).append(success).toString(), this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr("Failed to update: ") & jstr(this.id)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when declared(newBasicOptionItemsRequestHelperHook2):
    newBasicOptionItemsRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newBasicOptionItemsRequestHelper(hashMap, pageContext)

