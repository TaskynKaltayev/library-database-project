pg_dump -h localhost -U postgres -F c -f C:\backup\library.backup library
createdb -h localhost -U postgres library_restored
pg_restore -h localhost -U postgres -d library_restored C:\backup\library.backup
