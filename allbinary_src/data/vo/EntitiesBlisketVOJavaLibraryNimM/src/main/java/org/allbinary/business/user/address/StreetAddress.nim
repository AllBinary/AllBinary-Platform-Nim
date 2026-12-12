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
# package org.allbinary.business.user.address

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    StreetAddress* = ref object of JObject
        logUtil*: LogUtil
        id*: string
        name*: string
        street*: string
        city*: string
        state*: string
        code*: string
        country*: string
        isDefault*: bool

proc newStreetAddress*(): StreetAddress
proc newStreetAddress*(node: Node): StreetAddress
proc newStreetAddress*(streetAddress: StreetAddress): StreetAddress
proc newStreetAddress*(request: HttpServletRequest): StreetAddress
proc newStreetAddress*(name: string, street: string, city: string, state: string, code: string, country: string): StreetAddress
proc newStreetAddress*(address: HashMap): StreetAddress
proc initStreetAddress*(this: StreetAddress)
proc initStreetAddress*(this: StreetAddress, node: Node)
proc initStreetAddress*(this: StreetAddress, streetAddress: StreetAddress)
proc initStreetAddress*(this: StreetAddress, request: HttpServletRequest)
proc initStreetAddress*(this: StreetAddress, name: string, street: string, city: string, state: string, code: string, country: string)
proc initStreetAddress*(this: StreetAddress, address: HashMap)
method log*(this: StreetAddress) {.base.}
method setId*(this: StreetAddress, id: string) {.base.}
method setName*(this: StreetAddress, name: string) {.base.}
method setStreet*(this: StreetAddress, value: string) {.base.}
method setCity*(this: StreetAddress, value: string) {.base.}
method setState*(this: StreetAddress, value: string) {.base.}
method setCode*(this: StreetAddress, value: string) {.base.}
method setCountry*(this: StreetAddress, value: string) {.base.}
method getName*(this: StreetAddress): string {.base, discardable.}
method getStreet*(this: StreetAddress): string {.base, discardable.}
method getCity*(this: StreetAddress): string {.base, discardable.}
method getState*(this: StreetAddress): string {.base, discardable.}
method getCode*(this: StreetAddress): string {.base, discardable.}
method getCountry*(this: StreetAddress): string {.base, discardable.}
method getId*(this: StreetAddress): string {.base, discardable.}
method isDefault*(this: StreetAddress): bool {.base, discardable.}
method isEmpty*(this: StreetAddress): bool {.base, discardable.}
method isValid*(this: StreetAddress): bool {.base, discardable.}
method validationInfo*(this: StreetAddress): string {.base, discardable.}
method toValidationInfoDoc*(this: StreetAddress): Document {.base, discardable.}
method toValidationInfoNode*(this: StreetAddress, document: Document): Node {.base, discardable.}
method toHashMap*(this: StreetAddress): HashMap {.base, discardable.}
method toXmlNode*(this: StreetAddress, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/user/address/StreetAddressData as StreetAddressDataModule
export StreetAddressDataModule


# Java field initializers run after the base initializer
proc initFieldsStreetAddress(this: StreetAddress) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    
    
    
    this.isDefault = false
    discard

proc initStreetAddress*(this: StreetAddress) =
        this.initFieldsStreetAddress()
        discard

proc newStreetAddress*(): StreetAddress =
    result = jnewNamed(StreetAddress(), "org.allbinary.business.user.address.StreetAddress")
    initStreetAddress(result)

proc initStreetAddress*(this: StreetAddress, node: Node) =
        this.initFieldsStreetAddress()
        let nameNode: Node = DomSearchHelper.getNode(StreetAddressData.NAME, node.getChildNodes())
        this.name = DomNodeHelper.getTextNodeValue(nameNode)
        let streetNode: Node = DomSearchHelper.getNode(StreetAddressData.STREET, node.getChildNodes())
        this.street = DomNodeHelper.getTextNodeValue(streetNode)
        let cityNode: Node = DomSearchHelper.getNode(StreetAddressData.CITY, node.getChildNodes())
        this.city = DomNodeHelper.getTextNodeValue(cityNode)
        let stateNode: Node = DomSearchHelper.getNode(StreetAddressData.STATE, node.getChildNodes())
        this.state = DomNodeHelper.getTextNodeValue(stateNode)
        let codeNode: Node = DomSearchHelper.getNode(StreetAddressData.CODE, node.getChildNodes())
        this.code = DomNodeHelper.getTextNodeValue(codeNode)
        let countryNode: Node = DomSearchHelper.getNode(StreetAddressData.COUNTRY, node.getChildNodes())
        this.country = DomNodeHelper.getTextNodeValue(countryNode)
        this.log()

proc newStreetAddress*(node: Node): StreetAddress =
    result = jnewNamed(StreetAddress(), "org.allbinary.business.user.address.StreetAddress")
    initStreetAddress(result, node)

proc initStreetAddress*(this: StreetAddress, streetAddress: StreetAddress) =
        this.initFieldsStreetAddress()
        this.id = streetAddress.getId()
        this.name = streetAddress.getName()
        this.street = streetAddress.getStreet()
        this.city = streetAddress.getCity()
        this.state = streetAddress.getState()
        this.code = streetAddress.getCode()
        this.country = streetAddress.getCountry()
        this.isDefault = streetAddress.isDefault()
        this.log()

proc newStreetAddress*(streetAddress: StreetAddress): StreetAddress =
    result = jnewNamed(StreetAddress(), "org.allbinary.business.user.address.StreetAddress")
    initStreetAddress(result, streetAddress)

proc initStreetAddress*(this: StreetAddress, request: HttpServletRequest) =
        this.initFieldsStreetAddress()
        this.setId(request.getParameter(StreetAddressData.ID))
        this.setName(request.getParameter(StreetAddressData.NAME))
        this.setStreet(request.getParameter(StreetAddressData.STREET))
        this.setCity(request.getParameter(StreetAddressData.CITY))
        this.setState(request.getParameter(StreetAddressData.STATE))
        this.setCode(request.getParameter(StreetAddressData.CODE))
        this.setCountry(request.getParameter(StreetAddressData.COUNTRY))
        this.log()

proc newStreetAddress*(request: HttpServletRequest): StreetAddress =
    result = jnewNamed(StreetAddress(), "org.allbinary.business.user.address.StreetAddress")
    initStreetAddress(result, request)

proc initStreetAddress*(this: StreetAddress, name: string, street: string, city: string, state: string, code: string, country: string) =
        this.initFieldsStreetAddress()
        this.name = name
        this.street = street
        this.city = city
        this.state = state
        this.code = code
        this.country = country
        this.log()

proc newStreetAddress*(name: string, street: string, city: string, state: string, code: string, country: string): StreetAddress =
    result = jnewNamed(StreetAddress(), "org.allbinary.business.user.address.StreetAddress")
    initStreetAddress(result, name, street, city, state, code, country)

proc initStreetAddress*(this: StreetAddress, address: HashMap) =
        this.initFieldsStreetAddress()
        this.id = jCastString(address.get(StreetAddressData.ID))
        this.name = jCastString(address.get(StreetAddressData.NAME))
        this.street = jCastString(address.get(StreetAddressData.STREET))
        this.city = jCastString(address.get(StreetAddressData.CITY))
        this.state = jCastString(address.get(StreetAddressData.STATE))
        this.code = jCastString(address.get(StreetAddressData.CODE))
        this.country = jCastString(address.get(StreetAddressData.COUNTRY))
        var def: string = jCastString(address.get(StreetAddressData.DEFAULT))
        if (not jIsNil(def)) and jCompareTo(def, StreetAddressData.DEFAULT) == 0:
            this.isDefault = true
            discard
        else:
            this.isDefault = false
        this.log()

proc newStreetAddress*(address: HashMap): StreetAddress =
    result = jnewNamed(StreetAddress(), "org.allbinary.business.user.address.StreetAddress")
    initStreetAddress(result, address)

method log*(this: StreetAddress) {.base.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
            this.logUtil.putF(jstr("Created Address: \n") & jstr(this.toHashMap()), this, "log")

method setId*(this: StreetAddress, id: string) {.base.} =
        this.id = id

method setName*(this: StreetAddress, name: string) {.base.} =
        this.name = name

method setStreet*(this: StreetAddress, value: string) {.base.} =
        this.street = value

method setCity*(this: StreetAddress, value: string) {.base.} =
        this.city = value

method setState*(this: StreetAddress, value: string) {.base.} =
        this.state = value

method setCode*(this: StreetAddress, value: string) {.base.} =
        this.code = value

method setCountry*(this: StreetAddress, value: string) {.base.} =
        this.country = value

method getName*(this: StreetAddress): string {.base, discardable.} =
        return this.name

method getStreet*(this: StreetAddress): string {.base, discardable.} =
        return this.street

method getCity*(this: StreetAddress): string {.base, discardable.} =
        return this.city

method getState*(this: StreetAddress): string {.base, discardable.} =
        return this.state

method getCode*(this: StreetAddress): string {.base, discardable.} =
        return this.code

method getCountry*(this: StreetAddress): string {.base, discardable.} =
        return this.country

method getId*(this: StreetAddress): string {.base, discardable.} =
        return this.id

method isDefault*(this: StreetAddress): bool {.base, discardable.} =
        return this.isDefault

method isEmpty*(this: StreetAddress): bool {.base, discardable.} =
        let EMPTY_STRING: string = StringUtil.getInstance().EMPTY_STRING
        if (jIsNil(this.getName())) and jCompareTo(this.getName(), EMPTY_STRING) == 0 and (jIsNil(this.getStreet())) and jCompareTo(this.getStreet(), EMPTY_STRING) == 0 and (jIsNil(this.getCity())) and jCompareTo(this.getCity(), EMPTY_STRING) == 0 and (jIsNil(this.getState())) and jCompareTo(this.getState(), EMPTY_STRING) == 0 and (jIsNil(this.getCode())) and jCompareTo(this.getCode(), EMPTY_STRING) == 0 and (jIsNil(this.getCountry())) and jCompareTo(this.getCountry(), EMPTY_STRING) == 0:
            return true
        return false

method isValid*(this: StreetAddress): bool {.base, discardable.} =
        let EMPTY_STRING: string = StringUtil.getInstance().EMPTY_STRING
        if (jIsNil(this.getName())) or jCompareTo(this.getName(), EMPTY_STRING) == 0 or (jIsNil(this.getStreet())) or jCompareTo(this.getStreet(), EMPTY_STRING) == 0 or (jIsNil(this.getCity())) or jCompareTo(this.getCity(), EMPTY_STRING) == 0 or (jIsNil(this.getState())) or jCompareTo(this.getState(), EMPTY_STRING) == 0 or (jIsNil(this.getCode())) or jCompareTo(this.getCode(), EMPTY_STRING) == 0 or (jIsNil(this.getCountry())) or jCompareTo(this.getCountry(), EMPTY_STRING) == 0:
            return false
        return true

method validationInfo*(this: StreetAddress): string {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("Address Failed To Validate - All fields must contain data.<br></br>")
        var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if (not stringValidationUtil.isValidRequired(this.getName(), StreetAddressData.MIN, StreetAddressData.MAX)):
            stringBuffer.append("Please enter a valid name")
            stringBuffer.append("<br></br>")
        if (not stringValidationUtil.isValidRequired(this.getStreet(), StreetAddressData.MIN, StreetAddressData.MAX)):
            stringBuffer.append("Please enter a valid street")
            stringBuffer.append("<br></br>")
        if (not stringValidationUtil.isValidRequired(this.getCity(), StreetAddressData.MIN, StreetAddressData.MAX)):
            stringBuffer.append("Please enter a valid city")
            stringBuffer.append("<br></br>")
        if (not stringValidationUtil.isValidRequired(this.getState(), StreetAddressData.MIN, StreetAddressData.MAX)):
            stringBuffer.append("Please enter a valid state")
            stringBuffer.append("<br></br>")
        if (not stringValidationUtil.isValidRequired(this.getCode(), StreetAddressData.MIN, StreetAddressData.MAX)):
            stringBuffer.append("Please enter a valid zipcode")
            stringBuffer.append("<br></br>")
        if (not stringValidationUtil.isValidRequired(this.getCountry(), StreetAddressData.MIN, StreetAddressData.MAX)):
            stringBuffer.append("Please enter a valid country")
            stringBuffer.append("<br></br>")
        return stringBuffer.toString()

method toValidationInfoDoc*(this: StreetAddress): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: StreetAddress, document: Document): Node {.base, discardable.} =
        try:
            var node: Node = document.createElement(StreetAddressData.FORM)
            node.appendChild(this.toXmlNode(document))
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "toValidationInfoNode", e)
            return nil

method toHashMap*(this: StreetAddress): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(StreetAddressData.ID, this.id)
        hashMap.put(StreetAddressData.NAME, this.name)
        hashMap.put(StreetAddressData.STREET, this.street)
        hashMap.put(StreetAddressData.CITY, this.city)
        hashMap.put(StreetAddressData.STATE, this.state)
        hashMap.put(StreetAddressData.CODE, this.code)
        hashMap.put(StreetAddressData.COUNTRY, this.country)
        return hashMap

method toXmlNode*(this: StreetAddress, document: Document): Node {.base, discardable.} =
        var stringUtil: StringUtil = StringUtil.getInstance()
        var hashMap: HashMap = this.toHashMap()
        var keySet: Set = hashMap.keySet()
        var keyArray: JArray[JObject] = keySet.toArray()
        var size: int32 = keyArray.length
        var node: Node = document.createElement(StreetAddressData.ADDRESS)
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var name: string = jCastString(keyArray[i])
                var value: string = stringUtil.getNonNull(jCastString(hashMap.get(name)))
                node.appendChild(ModDomHelper.createNameValueNodes(document, name, value))
        return node

