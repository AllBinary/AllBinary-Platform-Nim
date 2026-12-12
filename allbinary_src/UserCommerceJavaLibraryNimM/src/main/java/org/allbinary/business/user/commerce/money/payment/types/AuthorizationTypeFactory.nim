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
import org/allbinary/business/user/commerce/money/payment/types/AuthorizationType as AuthorizationTypeModule
export AuthorizationTypeModule

type
    AuthorizationTypeFactory* = ref object of JObject
        NONE*: AuthorizationType
        VOICE*: AuthorizationType
        RETINAL*: AuthorizationType
        IMAGE*: AuthorizationType
        DNA*: AuthorizationType
        PRINT*: AuthorizationType
        CHIP*: AuthorizationType

proc newAuthorizationTypeFactory*(): AuthorizationTypeFactory
proc getInstance*(t: typedesc[AuthorizationTypeFactory]): AuthorizationTypeFactory {.discardable.}


var AuthorizationTypeFactory_instanceValue: AuthorizationTypeFactory
var AuthorizationTypeFactory_instanceSet = false
var AuthorizationTypeFactory_instanceFailed = false
proc instance*(t: typedesc[AuthorizationTypeFactory]): AuthorizationTypeFactory =
    if not AuthorizationTypeFactory_instanceSet:
        AuthorizationTypeFactory_instanceSet = true
        try:
            AuthorizationTypeFactory_instanceValue = newAuthorizationTypeFactory()
        except JException:
            AuthorizationTypeFactory_instanceFailed = true
            raise
    elif AuthorizationTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizationTypeFactory")
    AuthorizationTypeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAuthorizationTypeFactory(this: AuthorizationTypeFactory) =
    this.NONE = newAuthorizationType("None")
    this.VOICE = newAuthorizationType("Voice")
    this.RETINAL = newAuthorizationType("Retinal")
    this.IMAGE = newAuthorizationType("Image")
    this.DNA = newAuthorizationType("DNA")
    this.PRINT = newAuthorizationType("Print")
    this.CHIP = newAuthorizationType("Chip")
    discard

proc initAuthorizationTypeFactory*(this: AuthorizationTypeFactory) =
    this.initFieldsAuthorizationTypeFactory()

proc newAuthorizationTypeFactory*(): AuthorizationTypeFactory =
    result = jnewNamed(AuthorizationTypeFactory(), "org.allbinary.business.user.commerce.money.payment.types.AuthorizationTypeFactory")
    initAuthorizationTypeFactory(result)

proc getInstance*(t: typedesc[AuthorizationTypeFactory]): AuthorizationTypeFactory {.discardable.} =
        return AuthorizationTypeFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckAuthorizationTypeFactory() {.used.} =
        discard AuthorizationTypeFactory.getInstance()
        discard AuthorizationTypeFactory.instance


when defined(jClinits):
    proc jclinitAuthorizationTypeFactory*() =
        discard AuthorizationTypeFactory.instance


