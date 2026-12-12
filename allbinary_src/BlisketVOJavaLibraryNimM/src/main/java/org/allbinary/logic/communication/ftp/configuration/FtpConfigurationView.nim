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
# package org.allbinary.logic.communication.ftp.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/ftp/configuration/FtpConfigurationInterface as FtpConfigurationInterfaceModule
export FtpConfigurationInterfaceModule

type
    FtpConfigurationView* = ref object of DomNodeInterface
        ftpConfigurationInterface*: FtpConfigurationInterface

proc newFtpConfigurationView*(node: Node): FtpConfigurationView
proc newFtpConfigurationView*(ftpConfigurationInterface: FtpConfigurationInterface): FtpConfigurationView
proc initFtpConfigurationView*(this: FtpConfigurationView, node: Node)
proc initFtpConfigurationView*(this: FtpConfigurationView, ftpConfigurationInterface: FtpConfigurationInterface)
method toXmlNode*(this: FtpConfigurationView, document: Document): Node {.discardable.}
method getFtpConfigurationInterface*(this: FtpConfigurationView): FtpConfigurationInterface {.base, discardable.}
method setFtpConfigurationInterface*(this: FtpConfigurationView, ftpConfigurationInterface: FtpConfigurationInterface) {.base.}

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/ftp/configuration/FtpConfiguration as FtpConfigurationModule
export FtpConfigurationModule
import org/allbinary/logic/communication/ftp/configuration/FtpConfigurationData as FtpConfigurationDataModule
export FtpConfigurationDataModule
import org/allbinary/logic/communication/ftp/configuration/FtpConfigurationMapping as FtpConfigurationMappingModule
export FtpConfigurationMappingModule


# Java field initializers run after the base initializer
proc initFieldsFtpConfigurationView(this: FtpConfigurationView) =
    
    discard

proc initFtpConfigurationView*(this: FtpConfigurationView, node: Node) =
        this.initFieldsFtpConfigurationView()
        this.setFtpConfigurationInterface(FtpConfigurationInterface(JObject(newFtpConfiguration())))
        var chileNodeList: NodeList = node.getChildNodes()
        var server: string = DomNodeHelper.getTextNodeValue(FtpConfigurationData.SERVER, chileNodeList)
        this.getFtpConfigurationInterface().setServer(server)
        var userName: string = DomNodeHelper.getTextNodeValue(FtpConfigurationData.USERNAME, chileNodeList)
        this.getFtpConfigurationInterface().setUserName(userName)
        var password: string = DomNodeHelper.getTextNodeValue(FtpConfigurationData.PASSWORD, chileNodeList)
        this.getFtpConfigurationInterface().setPassword(password)
        var path: string = DomNodeHelper.getTextNodeValue(FtpConfigurationData.PATH, chileNodeList)
        this.getFtpConfigurationInterface().setPath(path)

proc newFtpConfigurationView*(node: Node): FtpConfigurationView =
    result = jnewNamed(FtpConfigurationView(), "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationView")
    initFtpConfigurationView(result, node)

proc initFtpConfigurationView*(this: FtpConfigurationView, ftpConfigurationInterface: FtpConfigurationInterface) =
        this.initFieldsFtpConfigurationView()
        this.setFtpConfigurationInterface(ftpConfigurationInterface)

proc newFtpConfigurationView*(ftpConfigurationInterface: FtpConfigurationInterface): FtpConfigurationView =
    result = jnewNamed(FtpConfigurationView(), "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationView")
    initFtpConfigurationView(result, ftpConfigurationInterface)

method toXmlNode*(this: FtpConfigurationView, document: Document): Node {.discardable.} =
        var ftpConfigurationMapping: FtpConfigurationMapping = newFtpConfigurationMapping(this.getFtpConfigurationInterface())
        var hashMap: HashMap = ftpConfigurationMapping.toHashMap()
        var node: Node = ModDomHelper.createNameValueNodes(document, FtpConfigurationData.NAME, hashMap)
        return node

method getFtpConfigurationInterface*(this: FtpConfigurationView): FtpConfigurationInterface {.base, discardable.} =
        return this.ftpConfigurationInterface

method setFtpConfigurationInterface*(this: FtpConfigurationView, ftpConfigurationInterface: FtpConfigurationInterface) {.base.} =
        this.ftpConfigurationInterface = ftpConfigurationInterface

