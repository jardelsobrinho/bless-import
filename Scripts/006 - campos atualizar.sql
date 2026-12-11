/* BlessImport - banco de configurações (BLESS_IMPORT, dialeto 3)
   006 - campos que a atualização altera nos registros que já existem no destino
         (S = atualiza; N = só grava na inserção). Os perfis existentes ficam com todos marcados.

   Executar:
   "C:\Program Files (x86)\Firebird\Firebird_4_0\isql.exe" -q -user SYSDBA -password pmpsyfwr localhost:BLESS_IMPORT -i "006 - campos atualizar.sql"
*/

SET SQL DIALECT 3;

ALTER TABLE PERFIL_CAMPO ADD ATUALIZAR CHAR(1) DEFAULT 'S' NOT NULL;
COMMIT;

ALTER TABLE PERFIL_CAMPO ADD CONSTRAINT CK_PERFIL_CAMPO_ATUALIZAR CHECK (ATUALIZAR IN ('S', 'N'));
COMMIT;
