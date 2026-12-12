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
# package org.allbinary.business.user.commerce.money

{.warning[UnusedImport]: off.}
import allbinary_java

type
    MoneyException* = ref object of JException

proc newMoneyException*(): MoneyException
proc initMoneyException*(this: MoneyException)



proc initMoneyException*(this: MoneyException) =
        when declared(initException): initException(this)
        discard
        discard

proc newMoneyException*(): MoneyException =
    result = jnewNamed(MoneyException(), "org.allbinary.business.user.commerce.money.MoneyException")
    initMoneyException(result)

when declared(newMoneyExceptionHook0):
    newMoneyExceptionHook0 = proc (): JException = newMoneyException()

