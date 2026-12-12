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
    SpecialItemsRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        basicItemData*: BasicItemData
        request*: HttpServletRequest
        id*: string
        enabled*: string
        number*: string
        startTime*: string
        endTime*: string
        price*: string
        timeEntered*: string
        lastModified*: string

proc newSpecialItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): SpecialItemsRequestHelper
proc initSpecialItemsRequestHelper*(this: SpecialItemsRequestHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: SpecialItemsRequestHelper) {.base.}
method getHashMap*(this: SpecialItemsRequestHelper): HashMap {.base, discardable.}
method insert*(this: SpecialItemsRequestHelper): string {.discardable.}
method delete*(this: SpecialItemsRequestHelper): string {.discardable.}
method update*(this: SpecialItemsRequestHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/commerce/inventory/item/special/SpecialItemData as SpecialItemDataModule
export SpecialItemDataModule
import org/allbinary/data/tables/user/commerce/inventory/item/special/SpecialItemsEntityFactory as SpecialItemsEntityFactoryModule
export SpecialItemsEntityFactoryModule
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
proc initFieldsSpecialItemsRequestHelper(this: SpecialItemsRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    this.id = ""
    this.enabled = ""
    this.number = ""
    this.startTime = ""
    this.endTime = ""
    this.price = ""
    this.timeEntered = ""
    this.lastModified = ""
    discard

proc initSpecialItemsRequestHelper*(this: SpecialItemsRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsSpecialItemsRequestHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.getFormData()

proc newSpecialItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): SpecialItemsRequestHelper =
    result = jnewNamed(SpecialItemsRequestHelper(), "admin.taghelpers.SpecialItemsRequestHelper")
    initSpecialItemsRequestHelper(result, hashMap, pageContext)

method getFormData*(this: SpecialItemsRequestHelper) {.base.} =
        this.id = this.request.getParameter(this.basicItemData.ID)
        this.number = this.request.getParameter(this.basicItemData.NUMBER)
        this.enabled = this.request.getParameter(EntryData.getInstance().ENABLE)
        this.startTime = this.request.getParameter(SpecialItemData.START_TIME)
        this.endTime = this.request.getParameter(SpecialItemData.END_TIME)
        this.price = this.request.getParameter(this.basicItemData.PRICE)
        this.timeEntered = this.request.getParameter(EntryData.getInstance().TIMECREATED)
        this.lastModified = this.request.getParameter(EntryData.getInstance().LASTMODIFIED)

method getHashMap*(this: SpecialItemsRequestHelper): HashMap {.base, discardable.} =
        var values: HashMap = StdUtil.getInstance().createHashMap()
        values.put(this.basicItemData.ID, this.id)
        values.put(this.basicItemData.NUMBER, this.number)
        values.put(EntryData.getInstance().ENABLE, this.enabled)
        values.put(SpecialItemData.START_TIME, this.startTime)
        values.put(SpecialItemData.END_TIME, this.endTime)
        values.put(this.basicItemData.PRICE, this.price)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.put(EntryData.getInstance().LASTMODIFIED, time)
        return values

method insert*(this: SpecialItemsRequestHelper): string {.discardable.} =
        try:
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            var values: BasicArrayList = newBasicArrayListD()
            values.add(this.id)
            values.add(this.number)
            values.add(this.enabled)
            values.add(this.startTime)
            values.add(this.endTime)
            values.add(this.price)
            values.add(time)
            values.add(time)
            SpecialItemsEntityFactory.getInstance().getSpecialItemsEntityInstance().insert(values)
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

method delete*(this: SpecialItemsRequestHelper): string {.discardable.} =
        try:
            SpecialItemsEntityFactory.getInstance().getSpecialItemsEntityInstance().delete(this.id)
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

method update*(this: SpecialItemsRequestHelper): string {.discardable.} =
        try:
            var success: string = "Update Successful"
            var values: HashMap = this.getHashMap()
            SpecialItemsEntityFactory.getInstance().getSpecialItemsEntityInstance().update(values)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(newStringMaker().append(this.id).append(CommonSeps.getInstance().SPACE).append(success).toString(), this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr("Failed to update: ") & jstr(this.id)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when declared(newSpecialItemsRequestHelperHook2):
    newSpecialItemsRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newSpecialItemsRequestHelper(hashMap, pageContext)

