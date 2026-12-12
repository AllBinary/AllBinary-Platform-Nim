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
# package org.allbinary.input.automation.module.generic.configuration.profile

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActions as GenericProfileActionsModule
export GenericProfileActionsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerType as GenericProfileDataWorkerTypeModule
export GenericProfileDataWorkerTypeModule

type
    GenericProfile* = ref object of JObject
        logUtil*: LogUtil
        name*: string
        vector*: BasicArrayList
        genericProfileActions*: GenericProfileActions

proc newGenericProfile*(node: Node): GenericProfile
proc newGenericProfile*(name: string): GenericProfile
proc initGenericProfile*(this: GenericProfile, node: Node)
proc initGenericProfile*(this: GenericProfile, name: string)
method getGenericProfileDataWorkerTypeVector*(this: GenericProfile): BasicArrayList {.base, discardable.}
method add*(this: GenericProfile, genericProfileDataWorkerType: GenericProfileDataWorkerType) {.base.}
method remove*(this: GenericProfile, genericProfileDataWorkerType: GenericProfileDataWorkerType) {.base.}
method toXmlNode*(this: GenericProfile, document: Document): Node {.base, discardable.}
method getName*(this: GenericProfile): string {.base, discardable.}
method setName*(this: GenericProfile, name: string) {.base.}
method getGenericProfileActions*(this: GenericProfile): GenericProfileActions {.base, discardable.}
method setGenericProfileActions*(this: GenericProfile, genericProfileActions: GenericProfileActions) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerData as GenericProfileDataWorkerDataModule
export GenericProfileDataWorkerDataModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileData as GenericProfileDataModule
export GenericProfileDataModule


# Java field initializers run after the base initializer
proc initFieldsGenericProfile(this: GenericProfile) =
    this.logUtil = LogUtil.getInstance()
    this.name = ""
    
    
    discard

proc initGenericProfile*(this: GenericProfile, node: Node) =
        this.initFieldsGenericProfile()
        this.setName(DomNodeHelper.getTextNodeValue(node))
        this.vector = newBasicArrayListD()
        var nodeList: NodeList = node.getChildNodes()
        this.logUtil.putF(jstr(jstr(jstr("Name: ") & jstr(this.getName())) & jstr(" Child Nodes: ")) & jstr(nodeList.getLength()), this, "Contructor")
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var profileNode: Node = nodeList.item(index)
                if profileNode.getNodeName().compareTo(GenericProfileDataWorkerData.NAME) == 0:
                    var genericProfileDataWorkerType: GenericProfileDataWorkerType = GenericProfileDataWorkerType.getInstance(profileNode)
                    this.logUtil.putF(jstr("Adding GenericProfileDataWorkerType: ") & jstr(genericProfileDataWorkerType.toString()), this, "Contructor")
                    this.vector.add(genericProfileDataWorkerType)

proc newGenericProfile*(node: Node): GenericProfile =
    result = jnewNamed(GenericProfile(), "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile")
    initGenericProfile(result, node)

proc initGenericProfile*(this: GenericProfile, name: string) =
        this.initFieldsGenericProfile()
        this.setName(name)
        this.vector = newBasicArrayListD()

proc newGenericProfile*(name: string): GenericProfile =
    result = jnewNamed(GenericProfile(), "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile")
    initGenericProfile(result, name)

method getGenericProfileDataWorkerTypeVector*(this: GenericProfile): BasicArrayList {.base, discardable.} =
        return this.vector

method add*(this: GenericProfile, genericProfileDataWorkerType: GenericProfileDataWorkerType) {.base.} =
        if (not this.vector.contains(genericProfileDataWorkerType)):
            this.vector.add(genericProfileDataWorkerType)

method remove*(this: GenericProfile, genericProfileDataWorkerType: GenericProfileDataWorkerType) {.base.} =
        this.vector.remove(genericProfileDataWorkerType)

method toXmlNode*(this: GenericProfile, document: Document): Node {.base, discardable.} =
        var node: Node = ModDomHelper.createTextNode(document, GenericProfileData.NAME, this.name)
        let size: int32 = this.vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var genericProfileDataWorkerType: GenericProfileDataWorkerType = GenericProfileDataWorkerType(JObject(this.vector.get(index)))
                node.appendChild(genericProfileDataWorkerType.toXmlNode(document))
        return node

method getName*(this: GenericProfile): string {.base, discardable.} =
        return this.name

method setName*(this: GenericProfile, name: string) {.base.} =
        this.name = name

method getGenericProfileActions*(this: GenericProfile): GenericProfileActions {.base, discardable.} =
        return this.genericProfileActions

method setGenericProfileActions*(this: GenericProfile, genericProfileActions: GenericProfileActions) {.base.} =
        this.genericProfileActions = genericProfileActions

