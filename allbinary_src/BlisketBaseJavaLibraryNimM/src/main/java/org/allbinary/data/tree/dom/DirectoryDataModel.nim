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
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule

type
    DirectoryDataModel* = ref object of DomNodeInterface
        fileBasicArrayList*: BasicArrayList
        transformDocumentInterface*: TransformDocumentInterface
        NO_TYPE*: int32

converter jAsTransformInterface*(value: DirectoryDataModel): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: DirectoryDataModel): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: DirectoryDataModel): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
proc newDirectoryDataModel*(file: AbFile): DirectoryDataModel
proc initDirectoryDataModel*(this: DirectoryDataModel, file: AbFile)
method getTypeId*(this: DirectoryDataModel): int32 {.base, discardable.}
method getTransformInfoInterface*(this: DirectoryDataModel): TransformInfoInterface {.base, discardable.}
method setTransformDocumentInterface*(this: DirectoryDataModel, transformDocumentInterface: TransformDocumentInterface) {.base.}
method getTransformDocumentInterface*(this: DirectoryDataModel): TransformDocumentInterface {.base, discardable.}
method toXmlNode*(this: DirectoryDataModel, document: Document): Node {.discardable.}
method toXmlDoc*(this: DirectoryDataModel): Document {.base, discardable.}
method view*(this: DirectoryDataModel): string {.base, discardable.}

import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/logic/visual/transform/data/TransformDocumentFactory as TransformDocumentFactoryModule
export TransformDocumentFactoryModule
import org/allbinary/data/tree/dom/FileDomDataModel as FileDomDataModelModule
export FileDomDataModelModule


# Java field initializers run after the base initializer
proc initFieldsDirectoryDataModel(this: DirectoryDataModel) =
    
    
    this.NO_TYPE = 0
    discard

proc initDirectoryDataModel*(this: DirectoryDataModel, file: AbFile) =
        this.initFieldsDirectoryDataModel()
        this.fileBasicArrayList = Directory.getInstance().search(file)
        this.transformDocumentInterface = TransformDocumentInterface(JObject(TransformDocumentFactory.getInstance()))

proc newDirectoryDataModel*(file: AbFile): DirectoryDataModel =
    result = jnewNamed(DirectoryDataModel(), "org.allbinary.data.tree.dom.DirectoryDataModel")
    initDirectoryDataModel(result, file)

method getTypeId*(this: DirectoryDataModel): int32 {.base, discardable.} =
        return this.NO_TYPE

method getTransformInfoInterface*(this: DirectoryDataModel): TransformInfoInterface {.base, discardable.} =
        return nil

method setTransformDocumentInterface*(this: DirectoryDataModel, transformDocumentInterface: TransformDocumentInterface) {.base.} =
        this.transformDocumentInterface = transformDocumentInterface

method getTransformDocumentInterface*(this: DirectoryDataModel): TransformDocumentInterface {.base, discardable.} =
        return this.transformDocumentInterface

method toXmlNode*(this: DirectoryDataModel, document: Document): Node {.discardable.} =
        let dirNode: Node = document.createElement("dir")
        let size: int32 = this.fileBasicArrayList.size()
        var nextFile: AbFile = nil
        var fileNode: Node = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                nextFile = AbFile(JObject(this.fileBasicArrayList.get(index)))
                fileNode = newFileDomDataModel(nextFile).toXmlNode(document)
                dirNode.appendChild(fileNode)
        return dirNode

method toXmlDoc*(this: DirectoryDataModel): Document {.base, discardable.} =
        return this.getTransformDocumentInterface().getDoc()

method view*(this: DirectoryDataModel): string {.base, discardable.} =
        var node: Node = this.toXmlNode(this.getTransformDocumentInterface().getDoc())
        this.getTransformDocumentInterface().getBaseNode().appendChild(node)
        return XmlDocumentHelper.toString(this.getTransformDocumentInterface().getDoc())

