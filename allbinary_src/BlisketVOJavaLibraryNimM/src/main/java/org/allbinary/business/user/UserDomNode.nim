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
# package org.allbinary.business.user

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    UserDomNode* = ref object of DomNodeInterface
        dataMappingInterface*: TableMappingInterface

proc newUserDomNode*(dataMappingInterface: TableMappingInterface): UserDomNode
proc initUserDomNode*(this: UserDomNode, dataMappingInterface: TableMappingInterface)
method toXmlNode*(this: UserDomNode, document: Document): Node {.discardable.}
method toXmlDoc*(this: UserDomNode): Document {.base, discardable.}
method view*(this: UserDomNode): string {.base, discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule


# Java field initializers run after the base initializer
proc initFieldsUserDomNode(this: UserDomNode) =
    
    discard

proc initUserDomNode*(this: UserDomNode, dataMappingInterface: TableMappingInterface) =
        this.initFieldsUserDomNode()
        this.dataMappingInterface = dataMappingInterface

proc newUserDomNode*(dataMappingInterface: TableMappingInterface): UserDomNode =
    result = jnewNamed(UserDomNode(), "org.allbinary.business.user.UserDomNode")
    initUserDomNode(result, dataMappingInterface)

method toXmlNode*(this: UserDomNode, document: Document): Node {.discardable.} =
        let EMPTY_STRING: string = StringUtil.getInstance().EMPTY_STRING
        var hashMap: HashMap = this.dataMappingInterface.toHashMap()
        hashMap.put(EntryData.getInstance().LASTMODIFIED, EMPTY_STRING)
        hashMap.put(EntryData.getInstance().ENCRYPTION, EMPTY_STRING)
        hashMap.put(UserData.PASSWORD, EMPTY_STRING)
        return ModDomHelper.createNameValueNodes(document, UserData.NAME, hashMap)

method toXmlDoc*(this: UserDomNode): Document {.base, discardable.} =
        return nil

method view*(this: UserDomNode): string {.base, discardable.} =
        return ""

