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
# package org.allbinary.business.user.commerce.money.payment.types

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AuthorizationType* = ref object of JObject
        name*: string

proc newAuthorizationType*(name: string): AuthorizationType
proc initAuthorizationType*(this: AuthorizationType, name: string)
method toString*(this: AuthorizationType): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsAuthorizationType(this: AuthorizationType) =
    
    discard

proc initAuthorizationType*(this: AuthorizationType, name: string) =
        this.initFieldsAuthorizationType()
        this.name = name

proc newAuthorizationType*(name: string): AuthorizationType =
    result = jnewNamed(AuthorizationType(), "org.allbinary.business.user.commerce.money.payment.types.AuthorizationType")
    initAuthorizationType(result, name)

method toString*(this: AuthorizationType): string {.discardable.} =
        return this.name

