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
import java/lang/Long as LongModule
export LongModule
import java/lang/Float as FloatModule
export FloatModule

type
    Money* = ref object of JObject
        units*: int64
        DEFAULT_CURRENCY*: string

proc newMoney*(money: Money): Money
proc newMoney*(): Money
proc newMoney*(usDollarStr: string): Money
proc newMoney*(units: int64): Money
proc initMoney*(this: Money, money: Money)
proc initMoney*(this: Money)
proc initMoney*(this: Money, usDollarStr: string)
proc initMoney*(this: Money, units: int64)
method isValid*(this: Money): bool {.base, discardable.}
method add*(this: Money, moreMoney: Money) {.base.}
method add*(this: Money, usDollarStr: string) {.base.}
method subtract*(this: Money, usDollarStr: string) {.base.}
method multiply*(this: Money, multiplier: float32) {.base.}
method multiply*(this: Money, multiplier: int32) {.base.}
method convertUnitsTo*(this: Money, currency: string): string {.base, discardable.}
method convertUsdToUnits*(this: Money, usDollarStr: string): int64 {.base, discardable.}
method getUnits*(this: Money): int64 {.base, discardable.}
method getUnitsLong*(this: Money): int64 {.base, discardable.}
method toString*(this: Money): string {.discardable.}

import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule


# Java field initializers run after the base initializer
proc initFieldsMoney(this: Money) =
    
    this.DEFAULT_CURRENCY = "USD"
    discard

proc initMoney*(this: Money, money: Money) =
        this.initFieldsMoney()
        this.units = money.getUnits()

proc newMoney*(money: Money): Money =
    result = jnewNamed(Money(), "org.allbinary.business.user.commerce.money.Money")
    initMoney(result, money)

proc initMoney*(this: Money) =
        this.initFieldsMoney()
        this.units = 0

proc newMoney*(): Money =
    result = jnewNamed(Money(), "org.allbinary.business.user.commerce.money.Money")
    initMoney(result)

proc initMoney*(this: Money, usDollarStr: string) =
        this.initFieldsMoney()
        if (not jIsNil(usDollarStr)) and StringValidationUtil.getInstance().isNumber(usDollarStr):
            this.units = this.convertUsdToUnits(usDollarStr)

proc newMoney*(usDollarStr: string): Money =
    result = jnewNamed(Money(), "org.allbinary.business.user.commerce.money.Money")
    initMoney(result, usDollarStr)

proc initMoney*(this: Money, units: int64) =
        this.initFieldsMoney()
        this.units = units

proc newMoney*(units: int64): Money =
    result = jnewNamed(Money(), "org.allbinary.business.user.commerce.money.Money")
    initMoney(result, units)

method isValid*(this: Money): bool {.base, discardable.} =
        if (not jIsNil(this.units)) and this.units.longValue() > 0 and this.units.longValue() < Long.MAX_VALUE:
            return true
        else:
            return false

method add*(this: Money, moreMoney: Money) {.base.} =
        this.add(moreMoney.toString())

method add*(this: Money, usDollarStr: string) {.base.} =
        this.units = this.units.longValue() +% this.convertUsdToUnits(usDollarStr)

method subtract*(this: Money, usDollarStr: string) {.base.} =
        this.units = this.units.longValue() -% this.convertUsdToUnits(usDollarStr)

method multiply*(this: Money, multiplier: float32) {.base.} =
        this.units = this.units.longValue() * multiplier.floatValue().longValue()

method multiply*(this: Money, multiplier: int32) {.base.} =
        this.units = this.units.longValue() *% multiplier

method convertUnitsTo*(this: Money, currency: string): string {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        if jCompareTo(currency, this.DEFAULT_CURRENCY) == 0:
            var dollar: int64 = this.units.longValue() div 100
            var cents: int64 = this.units.longValue() -% (dollar *% 100'i64)
            stringBuffer.append(dollar.toString())
            stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP)
            if cents < 10'i64:
                stringBuffer.append(CommonPhoneStrings.getInstance().ZERO)
            stringBuffer.append(cents.toString())
        return stringBuffer.toString()

method convertUsdToUnits*(this: Money, usDollarStr: string): int64 {.base, discardable.} =
        var localUnit: int64 = 0'i64
        var index: int32 = jIndexOf(usDollarStr, AbPathData.getInstance().EXTENSION_SEP)
        let stringUtil: StringUtil = StringUtil.getInstance()
        var dollarStr: string = stringUtil.EMPTY_STRING
        var centsStr: string = stringUtil.EMPTY_STRING
        if index < 1:
            dollarStr = jNewString(usDollarStr)
            centsStr = "00"
            discard
        else:
            dollarStr = jNewString(jSubstring(usDollarStr, 0, index))
            centsStr = jNewString(jSubstring(usDollarStr, index +% 1))
        localUnit = jParseLong(dollarStr).longValue() *% 100.longValue()
        localUnit = localUnit +% jParseLong(centsStr).longValue()
        return localUnit

method getUnits*(this: Money): int64 {.base, discardable.} =
        return this.units.longValue()

method getUnitsLong*(this: Money): int64 {.base, discardable.} =
        return this.units

method toString*(this: Money): string {.discardable.} =
        return jNewString(this.convertUnitsTo(this.DEFAULT_CURRENCY))

