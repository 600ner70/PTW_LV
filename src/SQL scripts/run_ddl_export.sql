SET LONG 1000000
SET LONGCHUNKSIZE 1000000
SET PAGESIZE 0
SET LINESIZE 32767
SET FEEDBACK OFF
SET ECHO OFF
SET VERIFY OFF
SET TRIMSPOOL ON
SET TERMOUT OFF


Error starting at line : 60 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting table ' || table_name || CHR(10) ||
       'SPOOL tables/' || LOWER(table_name) || '.sql' || CHR(10) ||
       'SELECT REGEXP_REPLACE(DBMS_METADATA.GET_DDL(''TABLE'', ''' || table_name || ''', ''PTW_PRO''),' ||
       ' ''\s*INSERT /\*\+\s+APPEND\s+NESTED_TABLE_SET_REFS.*$'', NULL, 1, 0, ''n'') FROM DUAL;' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   dba_tables
WHERE  owner = 'PTW_PRO'
ORDER  BY table_name
Error at Command Line : 60 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/

Error starting at line : 72 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting index ' || index_name || CHR(10) ||
       'SPOOL indexes/' || LOWER(index_name) || '.sql' || CHR(10) ||
       'SELECT DBMS_METADATA.GET_DDL(''INDEX'', ''' || index_name || ''', ''PTW_PRO'') FROM DUAL;' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   dba_indexes
WHERE  owner = 'PTW_PRO'
AND    index_type <> 'LOB'          -- skip Oracle's automatic SYS_IL...$$ LOB indexes
AND    index_name NOT IN (
         SELECT index_name FROM dba_constraints
         WHERE owner = 'PTW_PRO' AND index_name IS NOT NULL
       )
ORDER  BY index_name
Error at Command Line : 72 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/

Error starting at line : 86 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting sequence ' || sequence_name || CHR(10) ||
       'SPOOL sequences/' || LOWER(sequence_name) || '.sql' || CHR(10) ||
       'SELECT DBMS_METADATA.GET_DDL(''SEQUENCE'', ''' || sequence_name || ''', ''PTW_PRO'') FROM DUAL;' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   dba_sequences
WHERE  sequence_owner = 'PTW_PRO'
AND    sequence_name NOT LIKE 'ISEQ$$%'
ORDER  BY sequence_name
Error at Command Line : 86 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/

Error starting at line : 96 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting view ' || view_name || CHR(10) ||
       'SPOOL views/' || LOWER(view_name) || '.sql' || CHR(10) ||
       'SELECT DBMS_METADATA.GET_DDL(''VIEW'', ''' || view_name || ''', ''PTW_PRO'') FROM DUAL;' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   dba_views
WHERE  owner = 'PTW_PRO'
ORDER  BY view_name
Error at Command Line : 96 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/

Error starting at line : 105 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting trigger ' || trigger_name || CHR(10) ||
       'SPOOL triggers/' || LOWER(trigger_name) || '.sql' || CHR(10) ||
       'SELECT DBMS_METADATA.GET_DDL(''TRIGGER'', ''' || trigger_name || ''', ''PTW_PRO'') FROM DUAL;' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   dba_triggers
WHERE  owner = 'PTW_PRO'
ORDER  BY trigger_name
Error at Command Line : 105 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/

Error starting at line : 114 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting procedure ' || object_name || CHR(10) ||
       'SPOOL procedures/' || LOWER(object_name) || '.sql' || CHR(10) ||
       'SELECT DBMS_METADATA.GET_DDL(''PROCEDURE'', ''' || object_name || ''', ''PTW_PRO'') FROM DUAL;' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   dba_procedures
WHERE  owner = 'PTW_PRO'
AND    object_type = 'PROCEDURE'
ORDER  BY object_name
Error at Command Line : 114 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/

Error starting at line : 126 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting function ' || object_name || CHR(10) ||
       'SPOOL functions/' || LOWER(object_name) || '.sql' || CHR(10) ||
       'SELECT DBMS_METADATA.GET_DDL(''FUNCTION'', ''' || object_name || ''', ''PTW_PRO'') FROM DUAL;' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   dba_procedures
WHERE  owner = 'PTW_PRO'
AND    object_type = 'FUNCTION'
ORDER  BY object_name
Error at Command Line : 126 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/

Error starting at line : 137 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting package spec ' || object_name || CHR(10) ||
       'SPOOL packages/' || LOWER(object_name) || '.pks.sql' || CHR(10) ||
       'SELECT DBMS_METADATA.GET_DDL(''PACKAGE_SPEC'', ''' || object_name || ''', ''PTW_PRO'') FROM DUAL;' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   dba_objects
WHERE  owner = 'PTW_PRO'
AND    object_type = 'PACKAGE'
ORDER  BY object_name
Error at Command Line : 137 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/

Error starting at line : 146 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting package body ' || object_name || CHR(10) ||
       'SPOOL packages/' || LOWER(object_name) || '.pkb.sql' || CHR(10) ||
       'SELECT DBMS_METADATA.GET_DDL(''PACKAGE_BODY'', ''' || object_name || ''', ''PTW_PRO'') FROM DUAL;' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   dba_objects
WHERE  owner = 'PTW_PRO'
AND    object_type = 'PACKAGE BODY'
ORDER  BY object_name
Error at Command Line : 146 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/

Error starting at line : 156 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting synonym ' || synonym_name || CHR(10) ||
       'SPOOL synonyms/' || LOWER(synonym_name) || '.sql' || CHR(10) ||
       'SELECT DBMS_METADATA.GET_DDL(''SYNONYM'', ''' || synonym_name || ''', ''PTW_PRO'') FROM DUAL;' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   dba_synonyms
WHERE  owner = 'PTW_PRO'
ORDER  BY synonym_name
Error at Command Line : 156 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/

Error starting at line : 167 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
In command -
SELECT 'PROMPT Exporting RLS policies for ' || table_name || CHR(10) ||
       'SPOOL policies/' || LOWER(table_name) || '_policies.sql' || CHR(10) ||
       'SET SERVEROUTPUT ON' || CHR(10) ||
       'BEGIN' || CHR(10) ||
       '    DBMS_OUTPUT.PUT_LINE(DBMS_METADATA.GET_DEPENDENT_DDL(''RLS_POLICY'', ''' || table_name || ''', ''PTW_PRO''));' || CHR(10) ||
       'EXCEPTION WHEN OTHERS THEN' || CHR(10) ||
       '    IF SQLCODE NOT IN (-31603, -31608) THEN RAISE; END IF;' || CHR(10) ||
       'END;' || CHR(10) ||
       '/' || CHR(10) ||
       'SPOOL OFF' || CHR(10)
FROM   (SELECT DISTINCT object_name AS table_name
        FROM dba_policies WHERE object_owner = 'PTW_PRO')
Error at Command Line : 167 Column : 1 File @ C:\Users\pauld\OneDrive\Documents\stuart\GIT\PTW_LV\src\SQL scripts\generate_ddl_scripts.sql
Error report -
SQL Error: ORA-17008: Closed connection
Help: https://docs.oracle.com/error-help/db/ora-17008/
PROMPT DDL export complete.
