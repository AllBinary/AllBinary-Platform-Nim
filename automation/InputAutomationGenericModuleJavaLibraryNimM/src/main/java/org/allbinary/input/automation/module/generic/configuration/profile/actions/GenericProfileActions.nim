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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/DataOutputStream as DataOutputStreamModule
export DataOutputStreamModule
import java/io/File as FileModule
export FileModule
import java/io/FileInputStream as FileInputStreamModule
export FileInputStreamModule
import java/io/FileOutputStream as FileOutputStreamModule
export FileOutputStreamModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface as DomDocumentMappingInterfaceModule
export DomDocumentMappingInterfaceModule
import org/allbinary/input/automation/module/DefaultListModelHelper as DefaultListModelHelperModule
export DefaultListModelHelperModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/CommonDataFileStrings as CommonDataFileStringsModule
export CommonDataFileStringsModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsJPanel as GenericProfileActionsJPanelModule
export GenericProfileActionsJPanelModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileAction as GenericProfileActionModule
export GenericProfileActionModule

type
    GenericProfileActions* = ref object of DomNodeInterface
        logUtil*: LogUtil
        commonFileStrings*: CommonDataFileStrings
        name*: string
        genericProfileActionsJPanel*: GenericProfileActionsJPanel
        actionsDefaultListModelHelper*: DefaultListModelHelper
        hashMap*: HashMap

converter jAsDomDocumentMappingInterface*(value: GenericProfileActions): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
proc newGenericProfileActions*(genericProfileActionsJPanel: GenericProfileActionsJPanel, name: string): GenericProfileActions
proc newGenericProfileActions*(genericProfileActionsJPanel: GenericProfileActionsJPanel, abPath: AbPath, name: string): GenericProfileActions
proc newGenericProfileActions*(genericProfileActionsJPanel: GenericProfileActionsJPanel, fileInputStream: FileInputStream, name: string): GenericProfileActions
proc initGenericProfileActions*(this: GenericProfileActions, genericProfileActionsJPanel: GenericProfileActionsJPanel, name: string)
proc initGenericProfileActions*(this: GenericProfileActions, genericProfileActionsJPanel: GenericProfileActionsJPanel, abPath: AbPath, name: string)
proc initGenericProfileActions*(this: GenericProfileActions, genericProfileActionsJPanel: GenericProfileActionsJPanel, fileInputStream: FileInputStream, name: string)
method init*(this: GenericProfileActions, genericProfileActionsJPanel: GenericProfileActionsJPanel) {.base.}
method save*(this: GenericProfileActions) {.base.}
method getFile*(this: GenericProfileActions, name: string): JFile {.base, discardable.}
method load*(this: GenericProfileActions) {.base.}
method fileInit*(this: GenericProfileActions, fileInputStream: FileInputStream) {.base.}
method initActions*(this: GenericProfileActions, nodeList: NodeList) {.base.}
method getDefaultListModelHelper*(this: GenericProfileActions): DefaultListModelHelper {.base, discardable.}
method getAction*(this: GenericProfileActions, string: string): GenericProfileAction {.base, discardable.}
method add*(this: GenericProfileActions, name: string) {.base.}
method remove*(this: GenericProfileActions, name: string) {.base.}
method toHashMap*(this: GenericProfileActions): HashMap {.base, discardable.}
method toXmlNode*(this: GenericProfileActions, document: Document): Node {.discardable.}
method toXmlDoc*(this: GenericProfileActions): Document {.base, discardable.}
method getGenericProfileActionsJPanel*(this: GenericProfileActions): GenericProfileActionsJPanel {.base, discardable.}
method setGenericProfileActionsJPanel*(this: GenericProfileActions, genericProfileActionsJPanel: GenericProfileActionsJPanel) {.base.}
method getHashMap*(this: GenericProfileActions): HashMap {.base, discardable.}
method setHashMap*(this: GenericProfileActions, hashMap: HashMap) {.base.}
method getName*(this: GenericProfileActions): string {.base, discardable.}
method setName*(this: GenericProfileActions, name: string) {.base.}

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfiles as GenericProfilesModule
export GenericProfilesModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionsData as GenericProfileActionsDataModule
export GenericProfileActionsDataModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionData as GenericProfileActionDataModule
export GenericProfileActionDataModule

var GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATHValue: string
var GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATHSet = false
var GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATHFailed = false
proc DEFAULT_PROFILE_ACTIONS_PATH*(t: typedesc[GenericProfileActions]): string =
    if not GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATHSet:
        GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATHSet = true
        try:
            GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATHValue = jstr(GenericProfiles.DEFAULT_PROFILES_PATH) & jstr("actions/")
        except JException:
            GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATHFailed = true
            raise
    elif GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileActions")
    GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATHValue


# Java field initializers run after the base initializer
proc initFieldsGenericProfileActions(this: GenericProfileActions) =
    this.logUtil = LogUtil.getInstance()
    this.commonFileStrings = CommonDataFileStrings.getInstance()
    this.name = ""
    
    
    
    discard

proc initGenericProfileActions*(this: GenericProfileActions, genericProfileActionsJPanel: GenericProfileActionsJPanel, name: string) =
        this.initFieldsGenericProfileActions()
        this.setName(name)
        this.init(genericProfileActionsJPanel)
        this.load()

proc newGenericProfileActions*(genericProfileActionsJPanel: GenericProfileActionsJPanel, name: string): GenericProfileActions =
    result = jnewNamed(GenericProfileActions(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions")
    initGenericProfileActions(result, genericProfileActionsJPanel, name)

proc initGenericProfileActions*(this: GenericProfileActions, genericProfileActionsJPanel: GenericProfileActionsJPanel, abPath: AbPath, name: string) =
        this.initFieldsGenericProfileActions()
        this.setName(name)
        this.init(genericProfileActionsJPanel)
        this.load()

proc newGenericProfileActions*(genericProfileActionsJPanel: GenericProfileActionsJPanel, abPath: AbPath, name: string): GenericProfileActions =
    result = jnewNamed(GenericProfileActions(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions")
    initGenericProfileActions(result, genericProfileActionsJPanel, abPath, name)

proc initGenericProfileActions*(this: GenericProfileActions, genericProfileActionsJPanel: GenericProfileActionsJPanel, fileInputStream: FileInputStream, name: string) =
        this.initFieldsGenericProfileActions()
        this.setName(name)
        this.init(genericProfileActionsJPanel)
        this.fileInit(fileInputStream)

proc newGenericProfileActions*(genericProfileActionsJPanel: GenericProfileActionsJPanel, fileInputStream: FileInputStream, name: string): GenericProfileActions =
    result = jnewNamed(GenericProfileActions(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions")
    initGenericProfileActions(result, genericProfileActionsJPanel, fileInputStream, name)

method init*(this: GenericProfileActions, genericProfileActionsJPanel: GenericProfileActionsJPanel) {.base.} =
        this.setGenericProfileActionsJPanel(genericProfileActionsJPanel)
        this.actionsDefaultListModelHelper = newDefaultListModelHelper()
        this.setHashMap(newHashMap())

method save*(this: GenericProfileActions) {.base.} =
        var idFile: FileOutputStream = newFileOutputStream(jstr(jstr(GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH) & jstr(this.getName())) & jstr(this.commonFileStrings.U_XML))
        var idOutData: DataOutputStream = newDataOutputStream(idFile)
        idOutData.writeBytes(XmlDocumentHelper.toString(this.toXmlDoc()))

method getFile*(this: GenericProfileActions, name: string): JFile {.base, discardable.} =
        var fileName: string = jstr(jstr(GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH) & jstr(name)) & jstr(this.commonFileStrings.U_XML)
        return newJFile(fileName)

method load*(this: GenericProfileActions) {.base.} =
        var file: JFile = this.getFile(this.getName())
        if file.isFile():
            var idFile: FileInputStream = newFileInputStream(file)
            this.fileInit(idFile)
            discard
        else:
            this.logUtil.putF(jstr("No Profile: ") & jstr(file.getAbsolutePath()), this, "Contructor")

method fileInit*(this: GenericProfileActions, fileInputStream: FileInputStream) {.base.} =
        var bytes: JArray[int8] = newJArray[int8](100000, default(int8))
        var length: int32 = fileInputStream.read(bytes)
        var data: string = jNewString(bytes)
        var endIndex: int32 = jLastIndexOf(data, uint16(ord('>')))
        var document: Document = DomDocumentHelper.create(jSubstring(data, 0, endIndex +% 1))
        var nameNodeList: NodeList = document.getElementsByTagName(GenericProfileActionsData.NAME)
        this.logUtil.putF(jstr("Number Of Profiles Specified: ") & jstr(nameNodeList.getLength()), this, "Contructor")
        block:
            var index: int32 = 0
            while index < nameNodeList.getLength():
                defer: index = index +% 1
                var node: Node = nameNodeList.item(index)
                var nodeList: NodeList = node.getChildNodes()
                if (not jIsNil(nodeList)):
                    this.initActions(nodeList)
                    discard
                else:
                    raise newJException("Exception", jstr(GenericProfileActionData.NAME) & jstr(" Name Node Node Children"))
        this.logUtil.putF(jstr(jstr("Loaded: ") & jstr(this.getHashMap().size())) & jstr(" Configuration Profile Action(s)"), this, "Contructor")
        this.getDefaultListModelHelper().initDefaultModelList()

method initActions*(this: GenericProfileActions, nodeList: NodeList) {.base.} =
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var actionNode: Node = nodeList.item(index)
                if (not jIsNil(actionNode)):
                    var genericConfigurationProfileAction: GenericProfileAction = newGenericProfileAction(this.getGenericProfileActionsJPanel().getGenericProfileActionJPanel(), actionNode)
                    this.getHashMap().put(genericConfigurationProfileAction.getName(), genericConfigurationProfileAction)
                    this.getDefaultListModelHelper().add(genericConfigurationProfileAction.getName())
                    discard
                else:
                    raise newJException("Exception", jstr(GenericProfileActionData.NAME) & jstr(" Node Null"))

method getDefaultListModelHelper*(this: GenericProfileActions): DefaultListModelHelper {.base, discardable.} =
        return this.actionsDefaultListModelHelper

method getAction*(this: GenericProfileActions, string: string): GenericProfileAction {.base, discardable.} =
        return GenericProfileAction(JObject(this.getHashMap().get(string)))

method add*(this: GenericProfileActions, name: string) {.base.} =
        var genericProfileAction: GenericProfileAction = newGenericProfileAction(name)
        this.getHashMap().put(genericProfileAction.getName(), genericProfileAction)
        this.getDefaultListModelHelper().add(genericProfileAction.getName())
        this.getDefaultListModelHelper().initDefaultModelList()
        this.save()

method remove*(this: GenericProfileActions, name: string) {.base.} =
        this.getHashMap().remove(name)
        this.getDefaultListModelHelper().remove(name)
        this.getDefaultListModelHelper().initDefaultModelList()
        this.save()

method toHashMap*(this: GenericProfileActions): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        this.logUtil.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, "toHashMap()")
        return hashMap

method toXmlNode*(this: GenericProfileActions, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(GenericProfileActionsData.NAME)
        var set: Set = this.getHashMap().keySet()
        let actionNameArray: JArray[JObject] = set.toArray()
        let size: int32 = actionNameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var nextActionName: string = jCastString(actionNameArray[index])
                var nextGenericProfileAction: GenericProfileAction = GenericProfileAction(JObject(this.getAction(nextActionName)))
                node.appendChild(nextGenericProfileAction.toXmlNode(document))
        return node

method toXmlDoc*(this: GenericProfileActions): Document {.base, discardable.} =
        var document: Document = DomDocumentHelper.create()
        var node: Node = this.toXmlNode(document)
        document.appendChild(node)
        return document

method getGenericProfileActionsJPanel*(this: GenericProfileActions): GenericProfileActionsJPanel {.base, discardable.} =
        return this.genericProfileActionsJPanel

method setGenericProfileActionsJPanel*(this: GenericProfileActions, genericProfileActionsJPanel: GenericProfileActionsJPanel) {.base.} =
        this.genericProfileActionsJPanel = genericProfileActionsJPanel

method getHashMap*(this: GenericProfileActions): HashMap {.base, discardable.} =
        return this.hashMap

method setHashMap*(this: GenericProfileActions, hashMap: HashMap) {.base.} =
        this.hashMap = hashMap

method getName*(this: GenericProfileActions): string {.base, discardable.} =
        return this.name

method setName*(this: GenericProfileActions, name: string) {.base.} =
        this.name = name

when defined(jStaticCheck):
    proc jStaticCheckGenericProfileActions() {.used.} =
        discard GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH


when defined(jClinits):
    proc jclinitGenericProfileActions*() =
        discard GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH


