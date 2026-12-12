# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

{.warning[UnusedImport]: off.}
import allbinary_java

type
    SqlStrings* = ref object of JObject
        CREATE_DATABASE*: string
        DROP_TABLE*: string
        CREATE_TABLE*: string
        START*: string
        SELECT*: string
        FROM*: string
        SELECT_ALL*: string
        WHERE*: string
        AND*: string
        UPDATE*: string
        SET*: string
        SELECT_ALL_FROM*: string
        DELETE*: string
        LIKE_QUOTE*: string
        INSERT_INTO*: string
        VALUES*: string
        ORDER_BY*: string
        COUNT*: string
        ASC*: string
        DESC*: string
        PRIMARY_KEY*: string
        END*: string
        EQUAL_QUOTE*: string
        CLOSE_QUOTE*: string
        EQUAL_QUOTE_NO_SPACE*: string
        ESCAPE*: string
        DOUBLE_ESCAPE*: string
        MORE_THAN_QUOTE*: string
        LESS_THAN_QUOTE*: string
        SINGLE_QUOTE_COMMA_SEP*: string
        ID*: string
        SQL_STATEMENT_LABEL*: string
        COLUMN_VALUE*: string
        CREATE_RETURN*: string
        FIELD_VALUE*: string

proc newSqlStrings*(): SqlStrings
proc getInstance*(t: typedesc[SqlStrings]): SqlStrings {.discardable.}

import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule

var SqlStrings_instanceValue: SqlStrings
var SqlStrings_instanceSet = false
var SqlStrings_instanceFailed = false
proc instance*(t: typedesc[SqlStrings]): SqlStrings =
    if not SqlStrings_instanceSet:
        SqlStrings_instanceSet = true
        try:
            SqlStrings_instanceValue = newSqlStrings()
        except JException:
            SqlStrings_instanceFailed = true
            raise
    elif SqlStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SqlStrings")
    SqlStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsSqlStrings(this: SqlStrings) =
    this.CREATE_DATABASE = "CREATE DATABASE "
    this.DROP_TABLE = "DROP TABLE "
    this.CREATE_TABLE = "CREATE TABLE "
    this.START = " ("
    this.SELECT = "SELECT "
    this.FROM = " FROM "
    this.SELECT_ALL = "SELECT *"
    this.WHERE = " WHERE "
    this.AND = " AND "
    this.UPDATE = "UPDATE "
    this.SET = " SET "
    this.SELECT_ALL_FROM = jstr(this.SELECT_ALL) & jstr(this.FROM)
    this.DELETE = "DELETE"
    this.LIKE_QUOTE = " LIKE \""
    this.INSERT_INTO = "INSERT INTO "
    this.VALUES = " VALUES ('"
    this.ORDER_BY = "ORDER BY"
    this.COUNT = "COUNT("
    this.ASC = "ASC"
    this.DESC = "DESC"
    this.PRIMARY_KEY = "PRIMARY KEY("
    this.END = ") )"
    this.EQUAL_QUOTE = " = \""
    this.CLOSE_QUOTE = CommonSeps.getInstance().QUOTE
    this.EQUAL_QUOTE_NO_SPACE = "=\""
    this.ESCAPE = "\\"
    this.DOUBLE_ESCAPE = "\\\\"
    this.MORE_THAN_QUOTE = " > \""
    this.LESS_THAN_QUOTE = " < \""
    this.SINGLE_QUOTE_COMMA_SEP = "','"
    this.ID = "ID"
    this.SQL_STATEMENT_LABEL = "SQL Statement: "
    this.COLUMN_VALUE = "\nColumn Value: "
    this.CREATE_RETURN = " Created Successfully"
    this.FIELD_VALUE = "\nField Value: "
    discard

proc initSqlStrings*(this: SqlStrings) =
    this.initFieldsSqlStrings()

proc newSqlStrings*(): SqlStrings =
    result = jnewNamed(SqlStrings(), "org.allbinary.logic.communication.sql.SqlStrings")
    initSqlStrings(result)

proc getInstance*(t: typedesc[SqlStrings]): SqlStrings {.discardable.} =
        return SqlStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckSqlStrings() {.used.} =
        discard SqlStrings.getInstance()
        discard SqlStrings.instance


when defined(jClinits):
    proc jclinitSqlStrings*() =
        discard SqlStrings.instance


