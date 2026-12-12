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
import java/util/HashMap as HashMapModule
export HashMapModule
import views/admin/payment/PaymentProcessorComponent as PaymentProcessorComponentModule
export PaymentProcessorComponentModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule

type
    PaymentProcessHelper* = ref object of TagHelper
        paymentProcessorComponent*: PaymentProcessorComponent

proc newPaymentProcessHelper*(propertiesHashMap: HashMap, pageContext: PageContext): PaymentProcessHelper
proc initPaymentProcessHelper*(this: PaymentProcessHelper, propertiesHashMap: HashMap, pageContext: PageContext)
method process*(this: PaymentProcessHelper): string {.base, discardable.}

import org/allbinary/logic/visual/transform/info/TransformInfoHttpFactory as TransformInfoHttpFactoryModule
export TransformInfoHttpFactoryModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsPaymentProcessHelper(this: PaymentProcessHelper) =
    
    discard

proc initPaymentProcessHelper*(this: PaymentProcessHelper, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsPaymentProcessHelper()
        var transformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(TransformInfoHttpFactory.getInstance(propertiesHashMap, pageContext)))
        this.paymentProcessorComponent = newPaymentProcessorComponent(transformInfoInterface)

proc newPaymentProcessHelper*(propertiesHashMap: HashMap, pageContext: PageContext): PaymentProcessHelper =
    result = jnewNamed(PaymentProcessHelper(), "admin.taghelpers.PaymentProcessHelper")
    initPaymentProcessHelper(result, propertiesHashMap, pageContext)

method process*(this: PaymentProcessHelper): string {.base, discardable.} =
        return this.paymentProcessorComponent.view()

when declared(newPaymentProcessHelperHook2):
    newPaymentProcessHelperHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): TagHelper = newPaymentProcessHelper(propertiesHashMap, pageContext)

