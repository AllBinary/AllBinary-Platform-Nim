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
# package views.admin.orderhistory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/Calendar as CalendarModule
export CalendarModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    DateRangeOrderHistoryView* = ref object of HttpStoreComponentView
        logUtilOfDateRangeOrderHistoryView*: LogUtil
        VIEWALLORDERS*: string
        VIEWORDERSINLASTHOUR*: string
        VIEWORDERSINLASTDAY*: string
        VIEWORDERSINLASTWEEK*: string
        VIEWORDERSINLAST30DAYS*: string
        request*: HttpServletRequest
        shipped*: string
        partiallyShipped*: string
        processing*: string
        preprocessing*: string
        cancelled*: string
        dateType*: string
        toDate*: string
        fromDate*: string
        fromYear*: string
        fromMonth*: string
        fromDay*: string
        fromHour*: string
        toYear*: string
        toMonth*: string
        toDay*: string
        toHour*: string
        command*: string
        ON*: string
        MAXLEN*: int32

converter jAsValidationComponentInterface*(value: DateRangeOrderHistoryView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: DateRangeOrderHistoryView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: DateRangeOrderHistoryView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: DateRangeOrderHistoryView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: DateRangeOrderHistoryView): ValidationInterface = cast[ValidationInterface](value)
converter jAsDomNodeInterface*(value: DateRangeOrderHistoryView): DomNodeInterface = cast[DomNodeInterface](value)
proc newDateRangeOrderHistoryView*(transformInfoInterface: TransformInfoInterface): DateRangeOrderHistoryView
proc initDateRangeOrderHistoryView*(this: DateRangeOrderHistoryView, transformInfoInterface: TransformInfoInterface)
method getFormData*(this: DateRangeOrderHistoryView) {.base.}
method addDomNodeInterfaces*(this: DateRangeOrderHistoryView) {.base.}
method view*(this: DateRangeOrderHistoryView): string {.discardable.}
method toXmlNode*(this: DateRangeOrderHistoryView, document: Document): Node {.base, discardable.}
method isValid*(this: DateRangeOrderHistoryView): bool {.base, discardable.}
method toValidationInfoDoc*(this: DateRangeOrderHistoryView): Document {.base, discardable.}
method toValidationInfoNode*(this: DateRangeOrderHistoryView, document: Document): Node {.base, discardable.}
method validationInfo*(this: DateRangeOrderHistoryView): string {.base, discardable.}
method getTransformInfoInterface*(this: DateRangeOrderHistoryView): TransformInfoInterface {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory as OrderHistoryEntityFactoryModule
export OrderHistoryEntityFactoryModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/time/TimeUtil as TimeUtilModule
export TimeUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsDateRangeOrderHistoryView(this: DateRangeOrderHistoryView) =
    this.logUtilOfDateRangeOrderHistoryView = LogUtil.getInstance()
    this.VIEWALLORDERS = "View All"
    this.VIEWORDERSINLASTHOUR = "Last Hour"
    this.VIEWORDERSINLASTDAY = "Last Day"
    this.VIEWORDERSINLASTWEEK = "Last Week"
    this.VIEWORDERSINLAST30DAYS = "30 Days"
    
    this.shipped = ""
    this.partiallyShipped = ""
    this.processing = ""
    this.preprocessing = ""
    this.cancelled = ""
    this.dateType = ""
    this.toDate = ""
    this.fromDate = ""
    this.fromYear = ""
    this.fromMonth = ""
    this.fromDay = ""
    this.fromHour = ""
    this.toYear = ""
    this.toMonth = ""
    this.toDay = ""
    this.toHour = ""
    this.command = ""
    this.ON = "on"
    this.MAXLEN = 15
    discard

proc initDateRangeOrderHistoryView*(this: DateRangeOrderHistoryView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsDateRangeOrderHistoryView()
        this.request = HttpServletRequest(JObject(this.getPageContext().getRequest()))
        this.getFormData()

proc newDateRangeOrderHistoryView*(transformInfoInterface: TransformInfoInterface): DateRangeOrderHistoryView =
    result = jnewNamed(DateRangeOrderHistoryView(), "views.admin.orderhistory.DateRangeOrderHistoryView")
    initDateRangeOrderHistoryView(result, transformInfoInterface)

method getFormData*(this: DateRangeOrderHistoryView) {.base.} =
        this.dateType = this.request.getParameter(OrderHistoryData.DATETYPE)
        this.preprocessing = this.request.getParameter(OrderHistoryData.PREPROCESSINGNAME)
        this.shipped = this.request.getParameter(OrderHistoryData.SHIPPEDNAME)
        this.partiallyShipped = this.request.getParameter(OrderHistoryData.PARTIALLYSHIPPEDNAME)
        this.processing = this.request.getParameter(OrderHistoryData.PROCESSINGNAME)
        this.cancelled = this.request.getParameter(OrderHistoryData.CANCELLEDNAME)
        this.fromYear = this.request.getParameter(OrderHistoryData.FROMYEAR)
        this.fromMonth = this.request.getParameter(OrderHistoryData.FROMMONTH)
        this.fromDay = this.request.getParameter(OrderHistoryData.FROMDAY)
        this.fromHour = this.request.getParameter(OrderHistoryData.FROMHOUR)
        this.toYear = this.request.getParameter(OrderHistoryData.TOYEAR)
        this.toMonth = this.request.getParameter(OrderHistoryData.TOMONTH)
        this.toDay = this.request.getParameter(OrderHistoryData.TODAY)
        this.toHour = this.request.getParameter(OrderHistoryData.TOHOUR)
        this.command = this.request.getParameter(GLOBALS2.ADMINCOMMAND)

method addDomNodeInterfaces*(this: DateRangeOrderHistoryView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: DateRangeOrderHistoryView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfDateRangeOrderHistoryView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method toXmlNode*(this: DateRangeOrderHistoryView, document: Document): Node {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Attempt to View orders in (fromDate=")
                stringBuffer.append(this.fromDate)
                stringBuffer.append(",toDate=")
                stringBuffer.append(this.toDate)
                stringBuffer.append(") and status")
                this.logUtilOfDateRangeOrderHistoryView.putF(stringBuffer.toString(), this, "view")
            var node: Node = document.createElement(OrderData.ORDERS)
            if (not jIsNil(this.preprocessing)) and jCompareTo(this.preprocessing, this.ON) == 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfDateRangeOrderHistoryView.putF("Adding Preprocessing Orders", this, "toXmlNode")
                var orderHistoryVector: BasicArrayList = OrderHistoryEntityFactory.getInstance().getOrders(OrderHistoryData.PREPROCESSING, this.fromDate, this.toDate)
                let size: int32 = orderHistoryVector.size()
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var orderHistory: OrderHistory = OrderHistory(JObject(orderHistoryVector.get(index)))
                        node.appendChild(orderHistory.toXmlNode(document))
            if (not jIsNil(this.shipped)) and jCompareTo(this.shipped, this.ON) == 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfDateRangeOrderHistoryView.putF("Adding Shipped Orders", this, "toXmlNode")
                var orderHistoryVector: BasicArrayList = OrderHistoryEntityFactory.getInstance().getOrders(OrderHistoryData.SHIPPED, this.fromDate, this.toDate)
                let size: int32 = orderHistoryVector.size()
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var orderHistory: OrderHistory = OrderHistory(JObject(orderHistoryVector.get(index)))
                        node.appendChild(orderHistory.toXmlNode(document))
            if (not jIsNil(this.partiallyShipped)) and jCompareTo(this.partiallyShipped, this.ON) == 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfDateRangeOrderHistoryView.putF("Adding Partially Shipped Orders", this, "toDomNode")
                var orderHistoryVector: BasicArrayList = OrderHistoryEntityFactory.getInstance().getOrders(OrderHistoryData.PARTIALLYSHIPPED, this.fromDate, this.toDate)
                let size: int32 = orderHistoryVector.size()
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var orderHistory: OrderHistory = OrderHistory(JObject(orderHistoryVector.get(index)))
                        node.appendChild(orderHistory.toXmlNode(document))
            if (not jIsNil(this.processing)) and jCompareTo(this.processing, this.ON) == 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfDateRangeOrderHistoryView.putF("Adding Processing Orders", this, "toXmlNode")
                var orderHistoryVector: BasicArrayList = OrderHistoryEntityFactory.getInstance().getOrders(OrderHistoryData.PROCESSING, this.fromDate, this.toDate)
                let size: int32 = orderHistoryVector.size()
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var orderHistory: OrderHistory = OrderHistory(JObject(orderHistoryVector.get(index)))
                        node.appendChild(orderHistory.toXmlNode(document))
            if (not jIsNil(this.cancelled)) and jCompareTo(this.cancelled, this.ON) == 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfDateRangeOrderHistoryView.putF("Adding Cancelled Orders", this, "view")
                var orderHistoryVector: BasicArrayList = OrderHistoryEntityFactory.getInstance().getOrders(OrderHistoryData.CANCELLED, this.fromDate, this.toDate)
                let size: int32 = orderHistoryVector.size()
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var orderHistory: OrderHistory = OrderHistory(JObject(orderHistoryVector.get(index)))
                        node.appendChild(orderHistory.toXmlNode(document))
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PREPROCESSINGNAME, OrderHistoryData.PREPROCESSING))
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PROCESSINGNAME, OrderHistoryData.PROCESSING))
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.CANCELLEDNAME, OrderHistoryData.CANCELLED))
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PARTIALLYSHIPPEDNAME, OrderHistoryData.PARTIALLYSHIPPED))
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.SHIPPEDNAME, OrderHistoryData.SHIPPED))
            node.appendChild(ModDomHelper.createNameValueNodes(document, GLOBALS2.VIEWNAME, GLOBALS2.VIEW))
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfDateRangeOrderHistoryView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            return nil

method isValid*(this: DateRangeOrderHistoryView): bool {.base, discardable.} =
        try:
            var isValid: bool = true
            if (jIsNil(this.dateType)) or (jCompareTo(this.dateType, OrderHistoryData.TYPELONG) != 0 and jCompareTo(this.dateType, OrderHistoryData.TYPECAESAR) != 0):
                isValid = false
            if (not jIsNil(this.dateType)):
                if jCompareTo(this.dateType, OrderHistoryData.TYPELONG) == 0:
                    var calendar: Calendar = Calendar.getInstance()
                    var currentTime: int64 = calendar.getTimeInMillis()
                    var rangeDate: string = StringUtil.getInstance().EMPTY_STRING
                    if jCompareTo(this.command, this.VIEWORDERSINLASTHOUR) == 0:
                        var oneHour: int64 = 60'i64 *% 60'i64 *% 1000'i64
                        rangeDate = oneHour.toString()
                        discard
                    elif jCompareTo(this.command, this.VIEWORDERSINLASTDAY) == 0:
                        var oneDay: int64 = 24'i64 *% 60'i64 *% 60'i64 *% 1000'i64
                        rangeDate = oneDay.toString()
                        discard
                    elif jCompareTo(this.command, this.VIEWORDERSINLASTWEEK) == 0:
                        var oneWeek: int64 = 7'i64 *% 24'i64 *% 60'i64 *% 60'i64 *% 1000'i64
                        rangeDate = oneWeek.toString()
                        discard
                    elif jCompareTo(this.command, this.VIEWORDERSINLAST30DAYS) == 0:
                        var thirtyDays: int64 = 30'i64 *% 24'i64 *% 60'i64 *% 60'i64 *% 1000'i64
                        rangeDate = thirtyDays.toString()
                        discard
                    elif jCompareTo(this.command, this.VIEWALLORDERS) == 0:
                        rangeDate = currentTime.toString()
                    var rangeDateLong: int64 = jParseLong(rangeDate).longValue()
                    this.fromDate = currentTime -% rangeDateLong.toString()
                    var time: string = jNewString(currentTime.toString())
                    this.toDate = time
                    discard
                elif jCompareTo(this.dateType, OrderHistoryData.TYPECAESAR) == 0:
                    var calendar: Calendar = Calendar.getInstance()
                    TimeUtil.getInstance().setCalendar(calendar, this.fromYear, this.fromMonth, this.fromDay, this.fromHour)
                    this.fromDate = calendar.getTimeInMillis().toString()
                    TimeUtil.getInstance().setCalendar(calendar, this.toYear, this.toMonth, this.toDay, this.toHour)
                    this.toDate = calendar.getTimeInMillis().toString()
                if StringValidationUtil.getInstance().isEmpty(this.toDate) or jLength(this.toDate) > this.MAXLEN:
                    isValid = false
                if StringValidationUtil.getInstance().isEmpty(this.fromDate) or jLength(this.fromDate) > this.MAXLEN:
                    isValid = false
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Attempt to View orders in (fromDate=")
                stringBuffer.append(this.fromDate)
                stringBuffer.append(",toDate=")
                stringBuffer.append(this.toDate)
                stringBuffer.append(")")
                this.logUtilOfDateRangeOrderHistoryView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfDateRangeOrderHistoryView.put("Exception in validation", this, this.commonStrings.IS_VALID, e)
            return false

method toValidationInfoDoc*(this: DateRangeOrderHistoryView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: DateRangeOrderHistoryView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: DateRangeOrderHistoryView): string {.base, discardable.} =
        try:
            var jresult: StringMaker = newStringMaker()
            if (jIsNil(this.dateType)) or (jCompareTo(this.dateType, OrderHistoryData.TYPELONG) != 0 and jCompareTo(this.dateType, OrderHistoryData.TYPECAESAR) != 0):
                jresult.append("DATETYPE not recognized")
            if StringValidationUtil.getInstance().isEmpty(this.toDate) or jLength(this.toDate) > this.MAXLEN:
                jresult.append("Invalid To Date")
            if StringValidationUtil.getInstance().isEmpty(this.fromDate) or jLength(this.fromDate) > this.MAXLEN:
                jresult.append("Invalid From Date")
            return jresult.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfDateRangeOrderHistoryView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method getTransformInfoInterface*(this: DateRangeOrderHistoryView): TransformInfoInterface {.discardable.} =
        return procCall(HttpStoreComponentView(this).getTransformInfoInterface())

when declared(newDateRangeOrderHistoryViewHook1):
    newDateRangeOrderHistoryViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newDateRangeOrderHistoryView(transformInfoInterface)

