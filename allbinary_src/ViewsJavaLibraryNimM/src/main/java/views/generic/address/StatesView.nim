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
# package views.generic.address

{.warning[UnusedImport]: off.}
import allbinary_java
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
    StatesView* = ref object of DomNodeInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newStatesView*(): StatesView
proc initStatesView*(this: StatesView)
method toXmlNode*(this: StatesView, document: Document): Node {.discardable.}

import org/allbinary/business/user/address/StreetAddressData as StreetAddressDataModule
export StreetAddressDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/io/LineReader as LineReaderModule
export LineReaderModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStatesView(this: StatesView) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initStatesView*(this: StatesView) =
        this.initFieldsStatesView()
        discard

proc newStatesView*(): StatesView =
    result = jnewNamed(StatesView(), "views.generic.address.StatesView")
    initStatesView(result)

method toXmlNode*(this: StatesView, document: Document): Node {.discardable.} =
        try:
            var node: Node = document.createElement(StreetAddressData.STATES)
            var statesFile: string = jstr(jstr(URLGLOBALS.getMainPath()) & jstr(FREEBLISKET_PATH_GLOBALS.getInstance().LINEDATAPATH)) & jstr("states.txt")
            var lineReader: LineReader = newLineReader(statesFile)
            while lineReader.hasNext():
                var option: string = lineReader.next()
                node.appendChild(ModDomHelper.createNameValueNodes(document, StreetAddressData.STATE, option))
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtil.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            return nil

