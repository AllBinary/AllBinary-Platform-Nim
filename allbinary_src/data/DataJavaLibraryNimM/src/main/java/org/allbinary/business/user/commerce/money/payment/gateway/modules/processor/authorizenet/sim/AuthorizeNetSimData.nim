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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AuthorizeNetSimData* = ref object of JObject

proc newAuthorizeNetSimData*(): AuthorizeNetSimData
proc initAuthorizeNetSimData*(this: AuthorizeNetSimData)

var AuthorizeNetSimData_X_FP_HASHValue: string
var AuthorizeNetSimData_X_FP_HASHSet = false
proc X_FP_HASH*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_FP_HASHSet:
        AuthorizeNetSimData_X_FP_HASHSet = true
        AuthorizeNetSimData_X_FP_HASHValue = "x_fp_hash"
    AuthorizeNetSimData_X_FP_HASHValue

var AuthorizeNetSimData_X_FP_SEQUENCEValue: string
var AuthorizeNetSimData_X_FP_SEQUENCESet = false
proc X_FP_SEQUENCE*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_FP_SEQUENCESet:
        AuthorizeNetSimData_X_FP_SEQUENCESet = true
        AuthorizeNetSimData_X_FP_SEQUENCEValue = "x_fp_sequence"
    AuthorizeNetSimData_X_FP_SEQUENCEValue

var AuthorizeNetSimData_X_FP_TIMESTAMPValue: string
var AuthorizeNetSimData_X_FP_TIMESTAMPSet = false
proc X_FP_TIMESTAMP*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_FP_TIMESTAMPSet:
        AuthorizeNetSimData_X_FP_TIMESTAMPSet = true
        AuthorizeNetSimData_X_FP_TIMESTAMPValue = "x_fp_timestamp"
    AuthorizeNetSimData_X_FP_TIMESTAMPValue

var AuthorizeNetSimData_X_SHOW_FORMValue: string
var AuthorizeNetSimData_X_SHOW_FORMSet = false
proc X_SHOW_FORM*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_SHOW_FORMSet:
        AuthorizeNetSimData_X_SHOW_FORMSet = true
        AuthorizeNetSimData_X_SHOW_FORMValue = "x_show_form"
    AuthorizeNetSimData_X_SHOW_FORMValue

var AuthorizeNetSimData_X_HEADER_HTML_PAYMENT_FORMValue: string
var AuthorizeNetSimData_X_HEADER_HTML_PAYMENT_FORMSet = false
proc X_HEADER_HTML_PAYMENT_FORM*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_HEADER_HTML_PAYMENT_FORMSet:
        AuthorizeNetSimData_X_HEADER_HTML_PAYMENT_FORMSet = true
        AuthorizeNetSimData_X_HEADER_HTML_PAYMENT_FORMValue = "x_header_html_payment_form"
    AuthorizeNetSimData_X_HEADER_HTML_PAYMENT_FORMValue

var AuthorizeNetSimData_X_FOOTER_HTML_PAYMENT_FORMValue: string
var AuthorizeNetSimData_X_FOOTER_HTML_PAYMENT_FORMSet = false
proc X_FOOTER_HTML_PAYMENT_FORM*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_FOOTER_HTML_PAYMENT_FORMSet:
        AuthorizeNetSimData_X_FOOTER_HTML_PAYMENT_FORMSet = true
        AuthorizeNetSimData_X_FOOTER_HTML_PAYMENT_FORMValue = "x_footer_html_payment_form"
    AuthorizeNetSimData_X_FOOTER_HTML_PAYMENT_FORMValue

var AuthorizeNetSimData_X_HEADER_HTML_RECEIPTValue: string
var AuthorizeNetSimData_X_HEADER_HTML_RECEIPTSet = false
proc X_HEADER_HTML_RECEIPT*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_HEADER_HTML_RECEIPTSet:
        AuthorizeNetSimData_X_HEADER_HTML_RECEIPTSet = true
        AuthorizeNetSimData_X_HEADER_HTML_RECEIPTValue = "x_header_html_receipt"
    AuthorizeNetSimData_X_HEADER_HTML_RECEIPTValue

var AuthorizeNetSimData_X_FOOTER_HTML_RECEIPTValue: string
var AuthorizeNetSimData_X_FOOTER_HTML_RECEIPTSet = false
proc X_FOOTER_HTML_RECEIPT*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_FOOTER_HTML_RECEIPTSet:
        AuthorizeNetSimData_X_FOOTER_HTML_RECEIPTSet = true
        AuthorizeNetSimData_X_FOOTER_HTML_RECEIPTValue = "x_footer_html_receipt"
    AuthorizeNetSimData_X_FOOTER_HTML_RECEIPTValue

var AuthorizeNetSimData_X_RECEIPT_LINK_TEXTValue: string
var AuthorizeNetSimData_X_RECEIPT_LINK_TEXTSet = false
proc X_RECEIPT_LINK_TEXT*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_RECEIPT_LINK_TEXTSet:
        AuthorizeNetSimData_X_RECEIPT_LINK_TEXTSet = true
        AuthorizeNetSimData_X_RECEIPT_LINK_TEXTValue = "x_receipt_link_text"
    AuthorizeNetSimData_X_RECEIPT_LINK_TEXTValue

var AuthorizeNetSimData_X_RECEIPT_LINK_URLValue: string
var AuthorizeNetSimData_X_RECEIPT_LINK_URLSet = false
proc X_RECEIPT_LINK_URL*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_RECEIPT_LINK_URLSet:
        AuthorizeNetSimData_X_RECEIPT_LINK_URLSet = true
        AuthorizeNetSimData_X_RECEIPT_LINK_URLValue = "x_receipt_link_url"
    AuthorizeNetSimData_X_RECEIPT_LINK_URLValue

var AuthorizeNetSimData_X_LOGO_URLValue: string
var AuthorizeNetSimData_X_LOGO_URLSet = false
proc X_LOGO_URL*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_LOGO_URLSet:
        AuthorizeNetSimData_X_LOGO_URLSet = true
        AuthorizeNetSimData_X_LOGO_URLValue = "x_logo_url"
    AuthorizeNetSimData_X_LOGO_URLValue

var AuthorizeNetSimData_X_BACKGROUND_URLValue: string
var AuthorizeNetSimData_X_BACKGROUND_URLSet = false
proc X_BACKGROUND_URL*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_BACKGROUND_URLSet:
        AuthorizeNetSimData_X_BACKGROUND_URLSet = true
        AuthorizeNetSimData_X_BACKGROUND_URLValue = "x_background_url"
    AuthorizeNetSimData_X_BACKGROUND_URLValue

var AuthorizeNetSimData_X_COLOR_BACKGROUNDValue: string
var AuthorizeNetSimData_X_COLOR_BACKGROUNDSet = false
proc X_COLOR_BACKGROUND*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_COLOR_BACKGROUNDSet:
        AuthorizeNetSimData_X_COLOR_BACKGROUNDSet = true
        AuthorizeNetSimData_X_COLOR_BACKGROUNDValue = "x_color_background"
    AuthorizeNetSimData_X_COLOR_BACKGROUNDValue

var AuthorizeNetSimData_X_COLOR_LINKValue: string
var AuthorizeNetSimData_X_COLOR_LINKSet = false
proc X_COLOR_LINK*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_COLOR_LINKSet:
        AuthorizeNetSimData_X_COLOR_LINKSet = true
        AuthorizeNetSimData_X_COLOR_LINKValue = "x_color_link"
    AuthorizeNetSimData_X_COLOR_LINKValue

var AuthorizeNetSimData_X_COLOR_TEXTValue: string
var AuthorizeNetSimData_X_COLOR_TEXTSet = false
proc X_COLOR_TEXT*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_COLOR_TEXTSet:
        AuthorizeNetSimData_X_COLOR_TEXTSet = true
        AuthorizeNetSimData_X_COLOR_TEXTValue = "x_color_text"
    AuthorizeNetSimData_X_COLOR_TEXTValue

var AuthorizeNetSimData_X_RELAY_URLValue: string
var AuthorizeNetSimData_X_RELAY_URLSet = false
proc X_RELAY_URL*(t: typedesc[AuthorizeNetSimData]): string =
    if not AuthorizeNetSimData_X_RELAY_URLSet:
        AuthorizeNetSimData_X_RELAY_URLSet = true
        AuthorizeNetSimData_X_RELAY_URLValue = "x_relay_url"
    AuthorizeNetSimData_X_RELAY_URLValue



proc initAuthorizeNetSimData*(this: AuthorizeNetSimData) =
        discard
        discard

proc newAuthorizeNetSimData*(): AuthorizeNetSimData =
    result = AuthorizeNetSimData()
    initAuthorizeNetSimData(result)

