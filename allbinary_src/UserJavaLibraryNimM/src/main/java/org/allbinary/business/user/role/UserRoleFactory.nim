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
# package org.allbinary.business.user.role

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/role/BasicUserRoleFactory as BasicUserRoleFactoryModule
export BasicUserRoleFactoryModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule

type
    UserRoleFactory* = ref object of JObject
        basicUserRoleFactory*: BasicUserRoleFactory
        INSTALLER*: UserRole
        ADMINISTRATOR*: UserRole
        CUSTOMER*: UserRole
        SUBSCRIBERCUSTOMER*: UserRole
        WHOLESALECUSTOMER*: UserRole
        STOREMANAGER*: UserRole
        PRODUCTMANAGER*: UserRole
        CUSTOMERMANAGER*: UserRole
        PAYMENTMANAGER*: UserRole
        ORDERMANAGER*: UserRole
        WEBMANAGER*: UserRole
        REVIEWER*: UserRole
        SHIPPING*: UserRole
        ADJUSTER*: UserRole
        WORKFLOWEDITOR*: UserRole
        WIZARD*: UserRole
        VIEWEDITOR*: UserRole

proc newUserRoleFactory*(): UserRoleFactory
proc getInstance*(t: typedesc[UserRoleFactory]): UserRoleFactory {.discardable.}

import org/allbinary/business/user/modules/UserFactory as UserFactoryModule
export UserFactoryModule
import org/allbinary/business/user/modules/admin/AdminUserFactory as AdminUserFactoryModule
export AdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/StoreAdminUserFactory as StoreAdminUserFactoryModule
export StoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/customer/CustomerStoreAdminUserFactory as CustomerStoreAdminUserFactoryModule
export CustomerStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/order/OrderStoreAdminUserFactory as OrderStoreAdminUserFactoryModule
export OrderStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/order/adjust/AdjustOrderStoreAdminUserFactory as AdjustOrderStoreAdminUserFactoryModule
export AdjustOrderStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/order/review/ReviewOrderStoreAdminUserFactory as ReviewOrderStoreAdminUserFactoryModule
export ReviewOrderStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/order/ship/ShipOrderStoreAdminUserFactory as ShipOrderStoreAdminUserFactoryModule
export ShipOrderStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/payment/PaymentStoreAdminUserFactory as PaymentStoreAdminUserFactoryModule
export PaymentStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/product/ProductStoreAdminUserFactory as ProductStoreAdminUserFactoryModule
export ProductStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/web/WebStoreAdminUserFactory as WebStoreAdminUserFactoryModule
export WebStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/web/view/editor/ViewEditorWebStoreAdminUserFactory as ViewEditorWebStoreAdminUserFactoryModule
export ViewEditorWebStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/web/wizard/WizardWebStoreAdminUserFactory as WizardWebStoreAdminUserFactoryModule
export WizardWebStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/admin/store/web/workflow/editor/WorkflowEditorWebStoreAdminUserFactory as WorkflowEditorWebStoreAdminUserFactoryModule
export WorkflowEditorWebStoreAdminUserFactoryModule
import org/allbinary/business/user/modules/customer/subscriber/SubscriberUserFactory as SubscriberUserFactoryModule
export SubscriberUserFactoryModule
import org/allbinary/business/user/modules/customer/wholesale/WholesaleUserFactory as WholesaleUserFactoryModule
export WholesaleUserFactoryModule
import org/allbinary/business/user/role/UserRoleB as UserRoleBModule
export UserRoleBModule

var UserRoleFactory_instanceValue: UserRoleFactory
var UserRoleFactory_instanceSet = false
var UserRoleFactory_instanceFailed = false
proc instance*(t: typedesc[UserRoleFactory]): UserRoleFactory =
    if not UserRoleFactory_instanceSet:
        UserRoleFactory_instanceSet = true
        try:
            UserRoleFactory_instanceValue = newUserRoleFactory()
        except JException:
            UserRoleFactory_instanceFailed = true
            raise
    elif UserRoleFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserRoleFactory")
    UserRoleFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsUserRoleFactory(this: UserRoleFactory) =
    this.basicUserRoleFactory = BasicUserRoleFactory.getInstance()
    this.INSTALLER = newUserRoleB(this.basicUserRoleFactory.INSTALLER, nil)
    this.ADMINISTRATOR = newUserRoleB(this.basicUserRoleFactory.ADMINISTRATOR, newAdminUserFactory())
    this.CUSTOMER = newUserRoleB(this.basicUserRoleFactory.CUSTOMER, newUserFactory())
    this.SUBSCRIBERCUSTOMER = newUserRoleB(this.basicUserRoleFactory.SUBSCRIBERCUSTOMER, newSubscriberUserFactory())
    this.WHOLESALECUSTOMER = newUserRoleB(this.basicUserRoleFactory.WHOLESALECUSTOMER, newWholesaleUserFactory())
    this.STOREMANAGER = newUserRoleB(this.basicUserRoleFactory.STOREMANAGER, newStoreAdminUserFactory())
    this.PRODUCTMANAGER = newUserRoleB(this.basicUserRoleFactory.PRODUCTMANAGER, newProductStoreAdminUserFactory())
    this.CUSTOMERMANAGER = newUserRoleB(this.basicUserRoleFactory.CUSTOMERMANAGER, newCustomerStoreAdminUserFactory())
    this.PAYMENTMANAGER = newUserRoleB(this.basicUserRoleFactory.PAYMENTMANAGER, newPaymentStoreAdminUserFactory())
    this.ORDERMANAGER = newUserRoleB(this.basicUserRoleFactory.ORDERMANAGER, newOrderStoreAdminUserFactory())
    this.WEBMANAGER = newUserRoleB(this.basicUserRoleFactory.WEBMANAGER, newWebStoreAdminUserFactory())
    this.REVIEWER = newUserRoleB(this.basicUserRoleFactory.REVIEWER, newReviewOrderStoreAdminUserFactory())
    this.SHIPPING = newUserRoleB(this.basicUserRoleFactory.SHIPPING, newShipOrderStoreAdminUserFactory())
    this.ADJUSTER = newUserRoleB(this.basicUserRoleFactory.ADJUSTER, newAdjustOrderStoreAdminUserFactory())
    this.WORKFLOWEDITOR = newUserRoleB(this.basicUserRoleFactory.WORKFLOWEDITOR, newWorkflowEditorWebStoreAdminUserFactory())
    this.WIZARD = newUserRoleB(this.basicUserRoleFactory.WIZARD, newWizardWebStoreAdminUserFactory())
    this.VIEWEDITOR = newUserRoleB(this.basicUserRoleFactory.VIEWEDITOR, newViewEditorWebStoreAdminUserFactory())
    discard

proc initUserRoleFactory*(this: UserRoleFactory) =
    this.initFieldsUserRoleFactory()

proc newUserRoleFactory*(): UserRoleFactory =
    result = jnewNamed(UserRoleFactory(), "org.allbinary.business.user.role.UserRoleFactory")
    initUserRoleFactory(result)

proc getInstance*(t: typedesc[UserRoleFactory]): UserRoleFactory {.discardable.} =
        return UserRoleFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckUserRoleFactory() {.used.} =
        discard UserRoleFactory.getInstance()
        discard UserRoleFactory.instance


when defined(jClinits):
    proc jclinitUserRoleFactory*() =
        discard UserRoleFactory.instance


