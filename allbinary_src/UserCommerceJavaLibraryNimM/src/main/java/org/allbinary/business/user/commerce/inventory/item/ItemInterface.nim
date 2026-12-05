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
# package org.allbinary.business.user.commerce.inventory.item

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule

type
    ItemInterface* = ref object of TableMappingInterface

proc newItemInterface*(): ItemInterface = ItemInterface()



method setId*(this: ItemInterface, itemId: string) {.base.} =
        raise newJException("AbstractMethodError", "setId")

method setNumber*(this: ItemInterface, number: string) {.base.} =
        raise newJException("AbstractMethodError", "setNumber")

method setInBaskets*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setInBaskets")

method setWeight*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setWeight")

method setEnabled*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setEnabled")

method setNewOrUsed*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setNewOrUsed")

method setSummary*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSummary")

method setDistributor*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setDistributor")

method setIdUsedByDistributor*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setIdUsedByDistributor")

method setProducedBy*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setProducedBy")

method setProductionDate*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setProductionDate")

method setStartProductionDate*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setStartProductionDate")

method setDescription*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setDescription")

method setKeywords*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setKeywords")

method setCategory*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setCategory")

method setType*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setType")

method setSmallImage*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSmallImage")

method setMediumImage*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setMediumImage")

method setLargeImage*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setLargeImage")

method setTimeEntered*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTimeEntered")

method setLastModified*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setLastModified")

method setPrice*(this: ItemInterface, value: Money) {.base.} =
        raise newJException("AbstractMethodError", "setPrice")

method setComment*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setComment")

method setCustoms*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setCustoms")

method setDownloads*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setDownloads")

method setGroups*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setGroups")

method setOptions*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setOptions")

method setPermissions*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPermissions")

method setSpecials*(this: ItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecials")

method getId*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getId")

method getNumber*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNumber")

method getInBaskets*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInBaskets")

method getWeight*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWeight")

method getEnabled*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getEnabled")

method getNewOrUsed*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNewOrUsed")

method getSummary*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSummary")

method getDistributor*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDistributor")

method getIdUsedByDistributor*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getIdUsedByDistributor")

method getProducedBy*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProducedBy")

method getProductionDate*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProductionDate")

method getStartProductionDate*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStartProductionDate")

method getDescription*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDescription")

method getKeywords*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getKeywords")

method getCategory*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCategory")

method getType*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getType")

method getSmallImage*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSmallImage")

method getMediumImage*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMediumImage")

method getLargeImage*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLargeImage")

method getTimeEntered*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTimeEntered")

method getLastModified*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLastModified")

method getPrice*(this: ItemInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPrice")

method getComment*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getComment")

method getCustoms*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCustoms")

method getDownloads*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDownloads")

method getGroups*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGroups")

method getOptions*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOptions")

method getPermissions*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPermissions")

method getSpecials*(this: ItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecials")

method getTotal*(this: ItemInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTotal")

