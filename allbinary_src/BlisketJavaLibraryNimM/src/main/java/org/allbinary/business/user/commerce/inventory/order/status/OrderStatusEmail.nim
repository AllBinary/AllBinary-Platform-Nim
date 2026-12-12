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
# package org.allbinary.business.user.commerce.inventory.order.status

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    OrderStatusEmail* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        abeClientInformation*: AbeClientInformationInterface
        orderHistory*: OrderHistory
        storeFrontInterface*: StoreFrontInterface
        user*: UserInterface

proc newOrderStatusEmail*(abeClientInformation: AbeClientInformationInterface, orderHistory: OrderHistory): OrderStatusEmail
proc initOrderStatusEmail*(this: OrderStatusEmail, abeClientInformation: AbeClientInformationInterface, orderHistory: OrderHistory)
method process*(this: OrderStatusEmail) {.base.}
method notifyStoreAdmin*(this: OrderStatusEmail) {.base.}
method notifyUser*(this: OrderStatusEmail) {.base.}

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/logic/communication/smtp/event/UserEmailEventNameData as UserEmailEventNameDataModule
export UserEmailEventNameDataModule
import org/allbinary/logic/communication/smtp/event/handler/UserEmailEventHandler as UserEmailEventHandlerModule
export UserEmailEventHandlerModule
import org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons as AdminUserEmailEventHandlerSingletonsModule
export AdminUserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/event/handler/factory/StoreAdminUserEmailEventHandlerSingletons as StoreAdminUserEmailEventHandlerSingletonsModule
export StoreAdminUserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/event/handler/factory/UserEmailEventHandlerSingletons as UserEmailEventHandlerSingletonsModule
export UserEmailEventHandlerSingletonsModule
import org/allbinary/logic/communication/smtp/info/AdminEmailInfo as AdminEmailInfoModule
export AdminEmailInfoModule
import org/allbinary/logic/communication/smtp/info/BasicEmailInfo as BasicEmailInfoModule
export BasicEmailInfoModule
import org/allbinary/logic/communication/smtp/info/EmailInfo as EmailInfoModule
export EmailInfoModule
import org/allbinary/logic/communication/smtp/info/StoreEmailInfo as StoreEmailInfoModule
export StoreEmailInfoModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderStatusEmail(this: OrderStatusEmail) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    discard

proc initOrderStatusEmail*(this: OrderStatusEmail, abeClientInformation: AbeClientInformationInterface, orderHistory: OrderHistory) =
        this.initFieldsOrderStatusEmail()
        this.abeClientInformation = abeClientInformation
        this.orderHistory = orderHistory
        var storeName: string = orderHistory.getStoreName()
        this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
        this.user = UserEntityFactory.getInstance().getUser(orderHistory.getUserName())

proc newOrderStatusEmail*(abeClientInformation: AbeClientInformationInterface, orderHistory: OrderHistory): OrderStatusEmail =
    result = jnewNamed(OrderStatusEmail(), "org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail")
    initOrderStatusEmail(result, abeClientInformation, orderHistory)

method process*(this: OrderStatusEmail) {.base.} =
        this.notifyStoreAdmin()
        this.notifyUser()

method notifyStoreAdmin*(this: OrderStatusEmail) {.base.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.putF("Order Email", this, "emailStoreAdmin")
            var adminEmailSubject: string = jstr(jstr("Order ") & jstr(this.orderHistory.getStatus())) & jstr(" Attempt")
            var adminEmailTextBody: string = jstr(jstr(jstr("Order attempt: ") & jstr(this.orderHistory.getId())) & jstr(" Preprocessing by: ")) & jstr(this.user.getUserName())
            var adminBasicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newAdminEmailInfo(adminEmailSubject, adminEmailTextBody)))
            var storeAdminBasicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newStoreEmailInfo(this.storeFrontInterface, adminEmailSubject, adminEmailTextBody)))
            var storeAdminEmailInfo: EmailInfo = newEmailInfo(storeAdminBasicEmailInfo)
            var adminEmailInfo: EmailInfo = newEmailInfo(adminBasicEmailInfo)
            var userEmailEventNameData: UserEmailEventNameData = UserEmailEventNameData.getInstance(this.orderHistory.getStatus())
            var adminUserEmailEventHandler: UserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, userEmailEventNameData)
            var storeAdminUserEmailEventHandler: UserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance().getInstance(userEmailEventNameData, this.abeClientInformation, this.storeFrontInterface)
            storeAdminUserEmailEventHandler.receiveEmailInfo(userEmailEventNameData, storeAdminEmailInfo)
            adminUserEmailEventHandler.receiveEmailInfo(userEmailEventNameData, adminEmailInfo)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "emailAdmin", e)

method notifyUser*(this: OrderStatusEmail) {.base.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
                this.logUtil.putF("Email User", this, "notifyUser()")
            var subject: string = jstr(jstr("Order ") & jstr(this.orderHistory.getStatus())) & jstr(" Attempt")
            var textBody: string = jstr(jstr(jstr("Order attempt: ") & jstr(this.orderHistory.getId())) & jstr(" Preprocessing by: ")) & jstr(this.user.getUserName())
            var basicEmailInfo: BasicEmailInfo = BasicEmailInfo(JObject(newStoreEmailInfo(this.storeFrontInterface, subject, textBody)))
            var emailInfo: EmailInfo = newEmailInfo(basicEmailInfo)
            var userEmailEventNameData: UserEmailEventNameData = UserEmailEventNameData.getInstance(this.orderHistory.getStatus())
            var userEmailEventHandler: UserEmailEventHandler = UserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, userEmailEventNameData, this.user)
            userEmailEventHandler.receiveEmailInfo(userEmailEventNameData, emailInfo)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "notifyUser", e)
            raise e

