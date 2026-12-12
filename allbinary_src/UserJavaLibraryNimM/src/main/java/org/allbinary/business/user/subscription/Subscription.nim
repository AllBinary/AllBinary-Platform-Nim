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
# package org.allbinary.business.user.subscription

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule

type
    Subscription* = ref object of JObject

proc newSubscription*(): Subscription
proc initSubscription*(this: Subscription)
method isSubscribed*(this: Subscription): bool {.base, discardable.}



proc initSubscription*(this: Subscription) =
        discard
        discard

proc newSubscription*(): Subscription =
    result = jnewNamed(Subscription(), "org.allbinary.business.user.subscription.Subscription")
    initSubscription(result)

method isSubscribed*(this: Subscription): bool {.base, discardable.} =
        return true

