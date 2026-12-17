* SYNTAX TEST "source.cics-csd" "DFHCSDUP input"
*--- comment record ---*
*<------------------------ comment.line.asterisk.cics-csd
DEFINE PROGRAM(COTRTLIC) GROUP(CARDDEMO)
*<------ keyword.control.command.cics-csd
*      ^^^^^^^ storage.type.resource.cics-csd
*             ^ punctuation.section.parens.begin.cics-csd
*              ^^^^^^^^ entity.name.resource.cics-csd
*                      ^ punctuation.section.parens.end.cics-csd
*                        ^^^^^ storage.type.resource.cics-csd
*                              ^^^^^^^^ entity.name.resource.cics-csd
       LANGUAGE(COBOL) RELOAD(YES) RESIDENT(NO) TWASIZE(0)
*      ^^^^^^^^ entity.other.attribute-name.cics-csd
*               ^^^^^ string.unquoted.value.cics-csd
*                      ^^^^^^ entity.other.attribute-name.cics-csd
*                             ^^^ constant.language.boolean.cics-csd
*                                           ^^ constant.language.boolean.cics-csd
*                                                       ^ constant.numeric.integer.cics-csd
       WAITTIME(0,0,0) DEFINETIME(23/03/06 23:47:41)
*               ^ constant.numeric.integer.cics-csd
*                ^ punctuation.separator.comma.cics-csd
*                                 ^^^^^^^^ - constant.numeric.integer.cics-csd
       DSNAME01(AWS.M2.NOTES.LOADLIB)
*               ^^^^^^^^^^^^^^^^^^^^ string.unquoted.value.cics-csd - constant.numeric.integer.cics-csd constant.language.boolean.cics-csd
 DEFINE TRANSACTION(CTLI) GROUP(CARDDEMO)
*^^^^^^ keyword.control.command.cics-csd
*       ^^^^^^^^^^^ storage.type.resource.cics-csd
*                   ^^^^ entity.name.resource.cics-csd
 DESCRIPTION(CREDIT CARD TRAN TYPE INQ MAP)
*^^^^^^^^^^^ entity.other.attribute-name.cics-csd
*            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.unquoted.description.cics-csd
*                                         ^ punctuation.section.parens.end.cics-csd
       DESCRIPTION(Call the patchRedbook (RFC6902) operation) PROGRAM(X)
*                                                  ^^^^^^^^^ string.unquoted.description.cics-csd
*                                                           ^ punctuation.section.parens.end.cics-csd
*                                                             ^^^^^^^ entity.other.attribute-name.cics-csd - storage.type.resource.cics-csd
       DESCRIPTION('It''s the BANK menu') STATUS(ENABLED)
*                  ^ punctuation.definition.string.begin.cics-csd
*                  ^^^^^^^^^^^^^^^^^^^^^ string.quoted.single.cics-csd
*                     ^^ constant.character.escape.cics-csd
*                                      ^ punctuation.definition.string.end.cics-csd
*                                       ^ punctuation.section.parens.end.cics-csd
*                                         ^^^^^^ entity.other.attribute-name.cics-csd
* quoted value: the apostrophe must open the value; a ) inside it is text
       PATH('/a)b') PORT(80)
*           ^^^^^^ string.quoted.single.cics-csd
*                 ^ punctuation.section.parens.end.cics-csd
*                   ^^^^ entity.other.attribute-name.cics-csd
       DESCRIPTION('unclosed quoted value ends at the end of the record
*                   ^^^^^^^^ string.quoted.single.cics-csd
DEFINE FILE(QUOTE1) GROUP(BANK)
*<------ keyword.control.command.cics-csd - string.quoted.single.cics-csd
* a lone apostrophe inside unquoted text does not open a string
 DEFINE PROGRAM(X) DESCRIPTION(It's the menu) STATUS(ENABLED)
*                              ^^^^^^^^^^^^^ string.unquoted.description.cics-csd - string.quoted.single.cics-csd
*                                           ^ punctuation.section.parens.end.cics-csd
*                                             ^^^^^^ entity.other.attribute-name.cics-csd
       DESCRIPTION(It''s fine) HOST(o'neil) PORT(80)
*                    ^^ string.unquoted.description.cics-csd constant.character.escape.cics-csd - string.quoted.single.cics-csd
*                                   ^^^^^^ string.unquoted.value.cics-csd - string.quoted.single.cics-csd
*                                         ^ punctuation.section.parens.end.cics-csd
*                                           ^^^^ entity.other.attribute-name.cics-csd
* DESCRIPTION abbreviates down to DESC; the value stays free text
 DEFINE PROGRAM(X) DESC(Run 10 times YES) STATUS(ENABLED)
*                  ^^^^ entity.other.attribute-name.cics-csd
*                       ^^^^^^^^^^^^^^^^ string.unquoted.description.cics-csd - constant.numeric.integer.cics-csd constant.language.boolean.cics-csd
*                                         ^^^^^^ entity.other.attribute-name.cics-csd
       DESCR(call (RFC6902) op) DESCRIPT(NO)
*            ^^^^^^^^^^^^^^^^^ string.unquoted.description.cics-csd
*                                        ^^ string.unquoted.description.cics-csd - constant.language.boolean.cics-csd
* nested parens in an ordinary value
       HOST(a(1)b) PORT(80)
*           ^^^^^ string.unquoted.value.cics-csd
*                ^ punctuation.section.parens.end.cics-csd
*                  ^^^^ entity.other.attribute-name.cics-csd
*                       ^^ constant.numeric.integer.cics-csd
* continuation: an * in column 72 carries the value onto the next record
       DESCRIPTION(A description that is long enough to need a second  *
*                                                                      ^ punctuation.separator.continuation.cics-csd
continuation record) RESIDENT(NO)
*<------------------- string.unquoted.description.cics-csd
*                  ^ punctuation.section.parens.end.cics-csd
*                    ^^^^^^^^ entity.other.attribute-name.cics-csd
*                             ^^ constant.language.boolean.cics-csd
* trailing blanks after the column-72 *
       DESCRIPTION(A description long enough to need a second record   *        
*                                                                      ^ punctuation.separator.continuation.cics-csd
*                                                                       ^^^^^^^^ comment.line.sequence-number.cics-csd
record text) RESIDENT(NO)
*<----------- string.unquoted.description.cics-csd
*          ^ punctuation.section.parens.end.cics-csd
*            ^^^^^^^^ entity.other.attribute-name.cics-csd
* a sequence number in columns 73-80
       DESCRIPTION(A description long enough to need a second record   *00010000
*                                                                      ^ punctuation.separator.continuation.cics-csd
*                                                                       ^^^^^^^^ comment.line.sequence-number.cics-csd - constant.numeric.integer.cics-csd
record text) RESIDENT(NO)
*<----------- string.unquoted.description.cics-csd
*          ^ punctuation.section.parens.end.cics-csd
DEFINE PROGRAM(SEQ1) GROUP(G)                                           00020000
*<------ keyword.control.command.cics-csd
*                                                                       ^^^^^^^^ comment.line.sequence-number.cics-csd
       DESCRIPTION(unclosed, no continuation, sequence number follows   00030000
*                                                                       ^^^^^^^^ comment.line.sequence-number.cics-csd - string.unquoted.description.cics-csd
DEFINE FILE(SEQ2) GROUP(G)
*<------ keyword.control.command.cics-csd - string.unquoted.description.cics-csd
* an * at the end of a record in any column but 72 is not a continuation
       DESCRIPTION(short *
*                        ^ string.unquoted.description.cics-csd - punctuation.separator.continuation.cics-csd
* a comment record
*<------------------ comment.line.asterisk.cics-csd - string.unquoted.description.cics-csd
       DESCRIPTION(ends at column 71 with an asterisk                 *
*                                                                     ^ string.unquoted.description.cics-csd - punctuation.separator.continuation.cics-csd
* another comment record
*<------------------------ comment.line.asterisk.cics-csd - string.unquoted.description.cics-csd
       DESCRIPTION(asterisk in column 73                                *
*                                                                       ^ comment.line.sequence-number.cics-csd - punctuation.separator.continuation.cics-csd
* a third comment record
*<------------------------ comment.line.asterisk.cics-csd - string.unquoted.description.cics-csd
       DESCRIPTION(unclosed value ends at the end of the record
DEFINE FILE(CUSTOMER) GROUP(BANK) ADD(YES) DELETE(YES)
*<------ keyword.control.command.cics-csd
*      ^^^^ storage.type.resource.cics-csd
*                                 ^^^ entity.other.attribute-name.cics-csd
*                                          ^^^^^^ entity.other.attribute-name.cics-csd
       DELETE(YES) ADD(NO)
*      ^^^^^^ entity.other.attribute-name.cics-csd - keyword.control.command.cics-csd
*                  ^^^ entity.other.attribute-name.cics-csd - keyword.control.command.cics-csd
* a resource type gets the same scopes on the command record or a later one
DEFINE
*<------ keyword.control.command.cics-csd
  PROGRAM(P1) GROUP(G)
* ^^^^^^^ storage.type.resource.cics-csd
*         ^^ entity.name.resource.cics-csd
*             ^^^^^ storage.type.resource.cics-csd
*                   ^ entity.name.resource.cics-csd
DEFINE TRANSACTION(T1) GROUP(G)
*      ^^^^^^^^^^^ storage.type.resource.cics-csd
       PROGRAM(P1) TASKDATALOC(ANY)
*      ^^^^^^^ entity.other.attribute-name.cics-csd - storage.type.resource.cics-csd
*              ^^ string.unquoted.value.cics-csd - entity.name.resource.cics-csd
DELETE GROUP(ZSMSGRP) ALL
*<------ keyword.control.command.cics-csd
*      ^^^^^ storage.type.resource.cics-csd
*            ^^^^^^^ entity.name.resource.cics-csd
*                     ^^^ keyword.other.option.cics-csd
* inside a DELETE statement REMOVE is an operand unless GROUP( or LIST(
* follows on its record; after any other command it starts a statement
DELETE GROUP(G)
       REMOVE
*      ^^^^^^ keyword.other.option.cics-csd - keyword.control.command.cics-csd
REMOVE GROUP(G) LIST(L1)
*<------ keyword.control.command.cics-csd
*      ^^^^^ storage.type.resource.cics-csd
*               ^^^^ storage.type.resource.cics-csd
*                    ^^ entity.name.resource.cics-csd
DELETE GROUP(G) REMOVE
*               ^^^^^^ keyword.other.option.cics-csd
LIST ALL
*<---- keyword.control.command.cics-csd
REMOVE
*<------ keyword.control.command.cics-csd
       GROUP(G) LIST(L1)
*      ^^^^^ storage.type.resource.cics-csd
*               ^^^^ storage.type.resource.cics-csd
ADD GROUP(LIFECORE) LIST(LCLIST)
*<--- keyword.control.command.cics-csd
*   ^^^^^ storage.type.resource.cics-csd
*         ^^^^^^^^ entity.name.resource.cics-csd
*                   ^^^^ storage.type.resource.cics-csd
*                        ^^^^^^ entity.name.resource.cics-csd
LIST ALL OBJECTS
*<---- keyword.control.command.cics-csd
*    ^^^ keyword.other.option.cics-csd
*        ^^^^^^^ keyword.other.option.cics-csd
SCAN ALL PROGRAM(DFHMIRS)
*    ^^^ keyword.other.option.cics-csd
*        ^^^^^^^ storage.type.resource.cics-csd
*                ^^^^^^^ entity.name.resource.cics-csd
define urimap(zsmsmsg) group(zsmsgrp) host(*) path(/messages)
*<------ keyword.control.command.cics-csd
*      ^^^^^^ storage.type.resource.cics-csd
*                                          ^ string.unquoted.value.cics-csd - punctuation.separator.continuation.cics-csd
       portnumber(9081)
*      ^^^^^^^^^^ entity.other.attribute-name.cics-csd
*                 ^^^^ constant.numeric.integer.cics-csd
DEF DB2TRAN(CTLITRAN) GROUP(CARDDEMO)
*<--- keyword.control.command.cics-csd
*   ^^^^^^^ storage.type.resource.cics-csd
INITIALIZE
*<---------- keyword.control.command.cics-csd
UPGRADE USING(DFHCURDS) REPLACE
*<------- keyword.control.command.cics-csd
*       ^^^^^ entity.other.attribute-name.cics-csd
*                       ^^^^^^^ keyword.other.option.cics-csd
APPEND LIST(LIST1) TO(LIST2)
*<------ keyword.control.command.cics-csd
*      ^^^^ storage.type.resource.cics-csd
*           ^^^^^ entity.name.resource.cics-csd
*                  ^^ entity.other.attribute-name.cics-csd
COPY GROUP(OLDGRP) TO(NEWGRP) MERGE
*<---- keyword.control.command.cics-csd
*                             ^^^^^ keyword.other.option.cics-csd
SERVICE FROMCSD(DFHCSD) LEVEL(030)
*<------- keyword.control.command.cics-csd
*       ^^^^^^^ entity.other.attribute-name.cics-csd
*                             ^^^ constant.numeric.integer.cics-csd
ALTER PROGRAM(P1) GROUP(G) RELOAD(YES)
*<----- keyword.control.command.cics-csd
*     ^^^^^^^ storage.type.resource.cics-csd
*             ^^ entity.name.resource.cics-csd
*                          ^^^^^^ entity.other.attribute-name.cics-csd
CHECK GROUP(DFH+)
*<----- keyword.control.command.cics-csd
*           ^^^^ entity.name.resource.cics-csd
DELETE PROGRAM(PAY+) GROUP(G)
*              ^^^^ entity.name.resource.cics-csd
SCAN ALL PROGRAM(DFH*)
*                ^^^^ entity.name.resource.cics-csd
EXTRACT GROUP(G) USERPROGRAM(DFH0CBDC) OBJECTS
*<------- keyword.control.command.cics-csd
*                ^^^^^^^^^^^ entity.other.attribute-name.cics-csd
*                                      ^^^^^^^ keyword.other.option.cics-csd
MIGRATE TABLE(DFHTCT5$) TOGROUP(G)
*<------- keyword.control.command.cics-csd
*       ^^^^^ storage.type.resource.cics-csd
*             ^^^^^^^^ entity.name.resource.cics-csd
*                       ^^^^^^^ entity.other.attribute-name.cics-csd
VERIFY
*<------ keyword.control.command.cics-csd
USERDEFINE PROGRAM(P2) GROUP(G)
*<---------- keyword.control.command.cics-csd
*          ^^^^^^^ storage.type.resource.cics-csd
*                  ^^ entity.name.resource.cics-csd
* a comment needs * in column 1
DEFINE FILE(F3) GROUP(G)
   * not a comment
*  ^ - comment.line.asterisk.cics-csd
* a continued record may begin with * (APAR PH20091); it is not a comment
       HOST(www.example.com.a.long.host.name.split.at.column           *
*                                                                      ^ punctuation.separator.continuation.cics-csd
*.example.com) PORT(80)
*<------------- string.unquoted.value.cics-csd - comment.line.asterisk.cics-csd
*            ^ punctuation.section.parens.end.cics-csd
*                   ^^ constant.numeric.integer.cics-csd
