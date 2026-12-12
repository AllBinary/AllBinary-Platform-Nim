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
# package org.allbinary.data.tree.dom

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule

type
    FileDomDataModel* = ref object of DomNodeInterface
        file*: AbFile

proc newFileDomDataModel*(file: AbFile): FileDomDataModel
proc initFileDomDataModel*(this: FileDomDataModel, file: AbFile)
method toXmlNode*(this: FileDomDataModel, document: Document): Node {.discardable.}

import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/data/tree/dom/FileTableMapping as FileTableMappingModule
export FileTableMappingModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule


# Java field initializers run after the base initializer
proc initFieldsFileDomDataModel(this: FileDomDataModel) =
    
    discard

proc initFileDomDataModel*(this: FileDomDataModel, file: AbFile) =
        this.initFieldsFileDomDataModel()
        this.file = file

proc newFileDomDataModel*(file: AbFile): FileDomDataModel =
    result = jnewNamed(FileDomDataModel(), "org.allbinary.data.tree.dom.FileDomDataModel")
    initFileDomDataModel(result, file)

method toXmlNode*(this: FileDomDataModel, document: Document): Node {.discardable.} =
        var tableMappingInterface: TableMappingInterface = TableMappingInterface(JObject(newFileTableMapping(this.file)))
        var hashMap: HashMap = tableMappingInterface.toHashMap()
        return ModDomHelper.createNodeWithValueNodes(document, "file", hashMap)

