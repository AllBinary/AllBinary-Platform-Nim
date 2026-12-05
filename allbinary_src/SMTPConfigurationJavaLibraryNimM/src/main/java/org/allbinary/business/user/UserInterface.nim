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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/modules/configuration/UserConfigurationInterface as UserConfigurationInterfaceModule
export UserConfigurationInterfaceModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule

type
    UserInterface* = ref object of TableMappingInterface

converter jAsValidationInterface*(value: UserInterface): ValidationInterface = cast[ValidationInterface](value)
proc newUserInterface*(): UserInterface = UserInterface()



method setUserName*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setUserName")

method setPrefixName*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPrefixName")

method setFirstName*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setFirstName")

method setLastName*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setLastName")

method setMiddleName*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setMiddleName")

method setSuffixName*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSuffixName")

method setCompany*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setCompany")

method setPositionAtCompany*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPositionAtCompany")

method setMainEmail*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setMainEmail")

method setSecondaryEmail*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSecondaryEmail")

method setHomePhone*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setHomePhone")

method setCellPhone*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setCellPhone")

method setWorkPhone*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setWorkPhone")

method setOtherContact*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setOtherContact")

method setElectronicContact*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setElectronicContact")

method setFax*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setFax")

method setRole*(this: UserInterface, aRole: UserRole) {.base.} =
        raise newJException("AbstractMethodError", "setRole")

method setEncryption*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setEncryption")

method setSecret*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSecret")

method setPassword*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPassword")

method setPermissions*(this: UserInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPermissions")

method enable*(this: UserInterface) {.base.} =
        raise newJException("AbstractMethodError", "enable")

method setEnable*(this: UserInterface, enable: string) {.base.} =
        raise newJException("AbstractMethodError", "setEnable")

method getUserName*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserName")

method getPrefixName*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPrefixName")

method getFirstName*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFirstName")

method getLastName*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLastName")

method getMiddleName*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMiddleName")

method getSuffixName*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSuffixName")

method getCompany*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCompany")

method getPositionAtCompany*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPositionAtCompany")

method getMainEmail*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMainEmail")

method getSecondaryEmail*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSecondaryEmail")

method getHomePhone*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHomePhone")

method getCellPhone*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCellPhone")

method getWorkPhone*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWorkPhone")

method getOtherContact*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOtherContact")

method getElectronicContact*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getElectronicContact")

method getFax*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFax")

method getRole*(this: UserInterface): UserRole {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRole")

method getEncryption*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getEncryption")

method getSecret*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSecret")

method getPassword*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPassword")

method getPermissions*(this: UserInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPermissions")

method getUserConfigurationInterface*(this: UserInterface): UserConfigurationInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserConfigurationInterface")

method setUserConfigurationInterface*(this: UserInterface, userConfigurationInterface: UserConfigurationInterface) {.base.} =
        raise newJException("AbstractMethodError", "setUserConfigurationInterface")

method toPasswordHashMap*(this: UserInterface): HashMap {.base, discardable.} =
        raise newJException("AbstractMethodError", "toPasswordHashMap")

method validateSession*(this: UserInterface, weblisketSession: WeblisketSessionInterface) {.base.} =
        raise newJException("AbstractMethodError", "validateSession")

method updateSession*(this: UserInterface, weblisketSession: WeblisketSessionInterface) {.base.} =
        raise newJException("AbstractMethodError", "updateSession")

method isSessionValid*(this: UserInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isSessionValid")

