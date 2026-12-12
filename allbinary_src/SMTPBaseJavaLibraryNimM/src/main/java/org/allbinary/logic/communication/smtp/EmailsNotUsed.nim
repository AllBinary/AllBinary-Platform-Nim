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
# package org.allbinary.logic.communication.smtp

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    EmailsNotUsed* = ref object of DomNodeInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        emailInfoVector*: BasicArrayList

proc newEmailsNotUsed*(): EmailsNotUsed
proc initEmailsNotUsed*(this: EmailsNotUsed)
method toXmlNode*(this: EmailsNotUsed, document: Document): Node {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/BasicErrorNodeUtil as BasicErrorNodeUtilModule
export BasicErrorNodeUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/smtp/EmailData as EmailDataModule
export EmailDataModule
import org/allbinary/logic/communication/smtp/Email as EmailModule
export EmailModule


# Java field initializers run after the base initializer
proc initFieldsEmailsNotUsed(this: EmailsNotUsed) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initEmailsNotUsed*(this: EmailsNotUsed) =
        this.initFieldsEmailsNotUsed()
        this.emailInfoVector = newBasicArrayListD()

proc newEmailsNotUsed*(): EmailsNotUsed =
    result = jnewNamed(EmailsNotUsed(), "org.allbinary.logic.communication.smtp.EmailsNotUsed")
    initEmailsNotUsed(result)

method toXmlNode*(this: EmailsNotUsed, document: Document): Node {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT):
                this.logUtil.putF(this.commonStrings.START, this, "toXmlNode")
            var node: Node = document.createElement(EmailData.NAME)
            let size: int32 = this.emailInfoVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var email: Email = Email(JObject(this.emailInfoVector.get(index)))
                    var emailNode: Node = email.toXmlNode(document)
                    if (not jIsNil(emailNode)):
                        node.appendChild(emailNode)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT):
                this.logUtil.putF(this.commonStrings.END, this, "toXmlNode()")
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlNode()", e)
            var error: string = "Error Processing Order.  Please contact us if error persists.<p/>"
            return BasicErrorNodeUtil.get(document, error)

