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
# package org.allbinary.business.user.modules.customer.subscriber

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/business/user/subscription/Subscription as SubscriptionModule
export SubscriptionModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    SubscriberUser* = ref object of User
        subscription*: Subscription

proc newSubscriberUser*(): SubscriberUser
proc newSubscriberUser*(userHashMap: HashMap): SubscriberUser
proc initSubscriberUser*(this: SubscriberUser)
proc initSubscriberUser*(this: SubscriberUser, userHashMap: HashMap)
method validateSession*(this: SubscriberUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: SubscriberUser, weblisketSession: WeblisketSessionInterface)
method isSessionValid*(this: SubscriberUser): bool {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsSubscriberUser(this: SubscriberUser) =
    
    discard

proc initSubscriberUser*(this: SubscriberUser) =
        initUser(this)
        this.initFieldsSubscriberUser()
        this.subscription = newSubscription()

proc newSubscriberUser*(): SubscriberUser =
    result = jnewNamed(SubscriberUser(), "org.allbinary.business.user.modules.customer.subscriber.SubscriberUser")
    initSubscriberUser(result)

proc initSubscriberUser*(this: SubscriberUser, userHashMap: HashMap) =
        initUser(this, userHashMap)
        this.initFieldsSubscriberUser()
        this.subscription = newSubscription()

proc newSubscriberUser*(userHashMap: HashMap): SubscriberUser =
    result = jnewNamed(SubscriberUser(), "org.allbinary.business.user.modules.customer.subscriber.SubscriberUser")
    initSubscriberUser(result, userHashMap)

method validateSession*(this: SubscriberUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: SubscriberUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

method isSessionValid*(this: SubscriberUser): bool {.discardable.} =
        return this.subscription.isSubscribed()

when declared(newSubscriberUserHook0):
    newSubscriberUserHook0 = proc (): User = newSubscriberUser()

when declared(newSubscriberUserHook1):
    newSubscriberUserHook1 = proc (userHashMap: HashMap): User = newSubscriberUser(userHashMap)

