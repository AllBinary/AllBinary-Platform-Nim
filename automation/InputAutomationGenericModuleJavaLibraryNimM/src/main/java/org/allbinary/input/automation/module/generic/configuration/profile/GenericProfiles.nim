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
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfile as GenericProfileModule
export GenericProfileModule

type
    GenericProfiles* = ref object of DomNodeInterface
        logUtil*: LogUtil
        hashMap*: HashMap
        profilesDefaultListModelHelper*: DefaultListModelHelper
        fileName*: string

converter jAsDomDocumentMappingInterface*(value: GenericProfiles): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
proc newGenericProfiles*(fileName: string): GenericProfiles
proc initGenericProfiles*(this: GenericProfiles, fileName: string)
method initProfiles*(this: GenericProfiles, node: Node) {.base.}
method getDefaultListModelHelper*(this: GenericProfiles): DefaultListModelHelper {.base, discardable.}
method get*(this: GenericProfiles, name: string): GenericProfile {.base, discardable.}
method add*(this: GenericProfiles, name: string) {.base.}
method remove*(this: GenericProfiles, name: string) {.base.}
method toXmlNode*(this: GenericProfiles, document: Document): Node {.discardable.}
method toXmlDoc*(this: GenericProfiles): Document {.base, discardable.}
method save*(this: GenericProfiles) {.base.}

var GenericProfiles_DEFAULT_PROFILES_PATHValue: string
var GenericProfiles_DEFAULT_PROFILES_PATHSet = false
var GenericProfiles_DEFAULT_PROFILES_PATHFailed = false
proc DEFAULT_PROFILES_PATH*(t: typedesc[GenericProfiles]): string =
    if not GenericProfiles_DEFAULT_PROFILES_PATHSet:
        GenericProfiles_DEFAULT_PROFILES_PATHSet = true
        try:
            GenericProfiles_DEFAULT_PROFILES_PATHValue = "./modules/configs/profiles/"
        except JException:
            GenericProfiles_DEFAULT_PROFILES_PATHFailed = true
            raise
    elif GenericProfiles_DEFAULT_PROFILES_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfiles")
    GenericProfiles_DEFAULT_PROFILES_PATHValue

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionData as GenericProfileActionDataModule
export GenericProfileActionDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfilesData as GenericProfilesDataModule
export GenericProfilesDataModule
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileData as GenericProfileDataModule
export GenericProfileDataModule

var GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATHValue: string
var GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATHSet = false
var GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATHFailed = false
proc DEFAULT_PROFILE_ACTIONS_PATH*(t: typedesc[GenericProfiles]): string =
    if not GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATHSet:
        GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATHSet = true
        try:
            GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATHValue = jstr(GenericProfiles.DEFAULT_PROFILES_PATH) & jstr("actions/")
        except JException:
            GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATHFailed = true
            raise
    elif GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfiles")
    GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATHValue

var GenericProfiles_DEFAULT_FILEValue: string
var GenericProfiles_DEFAULT_FILESet = false
var GenericProfiles_DEFAULT_FILEFailed = false
proc DEFAULT_FILE*(t: typedesc[GenericProfiles]): string =
    if not GenericProfiles_DEFAULT_FILESet:
        GenericProfiles_DEFAULT_FILESet = true
        try:
            GenericProfiles_DEFAULT_FILEValue = jstr(GenericProfiles.DEFAULT_PROFILES_PATH) & jstr("profiles.xml")
        except JException:
            GenericProfiles_DEFAULT_FILEFailed = true
            raise
    elif GenericProfiles_DEFAULT_FILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfiles")
    GenericProfiles_DEFAULT_FILEValue


# Java field initializers run after the base initializer
proc initFieldsGenericProfiles(this: GenericProfiles) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc initGenericProfiles*(this: GenericProfiles, fileName: string) =
        this.initFieldsGenericProfiles()
        this.fileName = fileName
        this.profilesDefaultListModelHelper = newDefaultListModelHelper()
        this.hashMap = StdUtil.getInstance().createHashMap()
        if newJFile(fileName).isFile():
            var bytes: JArray[int8] = newJArray[int8](100000, default(int8))
            var idFile: FileInputStream = newFileInputStream(fileName)
            var length: int32 = idFile.read(bytes)
            var data: string = jNewString(bytes)
            var endIndex: int32 = jLastIndexOf(data, uint16(ord('>')))
            var document: Document = DomDocumentHelper.create(jSubstring(data, 0, endIndex +% 1))
            var nodeList: NodeList = document.getElementsByTagName(GenericProfilesData.NAME)
            this.logUtil.putF(jstr("Number Of Profiles Specified: ") & jstr(nodeList.getLength()), this, "Contructor")
            if (not jIsNil(nodeList)):
                this.initProfiles(nodeList.item(0))
                discard
            else:
                raise newJException("Exception", jstr(GenericProfileActionData.NAME) & jstr(" Name Node Node Children"))
            this.logUtil.putF(jstr(jstr("Loaded: ") & jstr(this.hashMap.size())) & jstr(" Configuration Profile Actions"), this, "Contructor")
            discard
        else:
            this.logUtil.putF(jstr("No Generic Profile: ") & jstr(fileName), this, "Contructor")
        this.getDefaultListModelHelper().initDefaultModelList()

proc newGenericProfiles*(fileName: string): GenericProfiles =
    result = jnewNamed(GenericProfiles(), "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles")
    initGenericProfiles(result, fileName)

method initProfiles*(this: GenericProfiles, node: Node) {.base.} =
        var nodeList: NodeList = node.getChildNodes()
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var profileNameNode: Node = nodeList.item(index)
                if profileNameNode.getNodeName().compareTo(GenericProfileData.NAME) == 0:
                    var genericProfile: GenericProfile = newGenericProfile(profileNameNode)
                    this.hashMap.put(genericProfile.getName(), genericProfile)
                    this.getDefaultListModelHelper().add(genericProfile.getName())

method getDefaultListModelHelper*(this: GenericProfiles): DefaultListModelHelper {.base, discardable.} =
        return this.profilesDefaultListModelHelper

method get*(this: GenericProfiles, name: string): GenericProfile {.base, discardable.} =
        var genericProfile: GenericProfile = GenericProfile(JObject(this.hashMap.get(name)))
        if (jIsNil(genericProfile)):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(jstr(jstr(jstr("No Generic Profile Named: ") & jstr(name)) & jstr(" availability was: ")) & jstr(this.hashMap), this, commonStrings.GET)
        return genericProfile

method add*(this: GenericProfiles, name: string) {.base.} =
        this.hashMap.put(name, newGenericProfile(name))
        this.getDefaultListModelHelper().add(name)
        this.getDefaultListModelHelper().initDefaultModelList()
        this.save()

method remove*(this: GenericProfiles, name: string) {.base.} =
        this.hashMap.remove(name)
        this.getDefaultListModelHelper().remove(name)
        this.getDefaultListModelHelper().initDefaultModelList()
        this.save()

method toXmlNode*(this: GenericProfiles, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(GenericProfilesData.NAME)
        var set: Set = this.hashMap.keySet()
        let nameArray: JArray[JObject] = set.toArray()
        let size: int32 = nameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var genericProfile: GenericProfile = GenericProfile(JObject(this.hashMap.get(jCastString(nameArray[index]))))
                node.appendChild(genericProfile.toXmlNode(document))
        return node

method toXmlDoc*(this: GenericProfiles): Document {.base, discardable.} =
        var document: Document = DomDocumentHelper.create()
        var node: Node = this.toXmlNode(document)
        document.appendChild(node)
        return document

method save*(this: GenericProfiles) {.base.} =
        var idFile: FileOutputStream = newFileOutputStream(this.fileName)
        var idOutData: DataOutputStream = newDataOutputStream(idFile)
        var documentString: string = XmlDocumentHelper.toString(this.toXmlDoc())
        idOutData.writeBytes(documentString)

when defined(jStaticCheck):
    proc jStaticCheckGenericProfiles() {.used.} =
        discard GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH
        discard GenericProfiles.DEFAULT_FILE


when defined(jClinits):
    proc jclinitGenericProfiles*() =
        discard GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH
        discard GenericProfiles.DEFAULT_FILE


