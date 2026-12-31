import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import { spawnSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const backend=path.resolve(path.dirname(fileURLToPath(import.meta.url)),'..');
process.loadEnvFile(path.join(backend,'.env'));
const database=process.env.DB_NAME;
if (!database || !/^[a-zA-Z0-9_]+$/.test(database) || !process.env.DB_USER || !process.env.DB_PASSWORD) throw new Error('Database configuration is missing.');
const stamp=new Date().toISOString().replaceAll(':','-').replaceAll('.','-');
const directory=path.join(backend,'.local','cloud-backups',stamp);
fs.mkdirSync(directory,{recursive:true,mode:0o700});
const optionFile=path.join(directory,'.mysql-backup.cnf');
const output=path.join(directory,`${database}.sql`);
const partial=output+'.partial';
const quote=value=>'"'+String(value).replaceAll('\\','\\\\').replaceAll('"','\\"').replaceAll('\n','\\n').replaceAll('\r','\\r').replaceAll('\t','\\t')+'"';
const config=['[client]',`user=${quote(process.env.DB_USER)}`,`password=${quote(process.env.DB_PASSWORD)}`];
if(process.env.DB_SOCKET_PATH) config.push(`socket=${quote(process.env.DB_SOCKET_PATH)}`);
else config.push(`host=${quote(process.env.DB_HOST??'127.0.0.1')}`,`port=${Number(process.env.DB_PORT??3306)}`);
fs.writeFileSync(optionFile,config.join('\n')+'\n',{mode:0o600,flag:'wx'});
let fd;
try {
 fd=fs.openSync(partial,'wx',0o600);
 const result=spawnSync('/usr/local/mysql/bin/mysqldump',[
   `--defaults-extra-file=${optionFile}`,'--single-transaction','--skip-lock-tables',
   '--no-tablespaces','--set-gtid-purged=OFF','--column-statistics=0','--skip-triggers',
   '--default-character-set=utf8mb4','--hex-blob','--skip-add-drop-table','--skip-add-locks',
   '--skip-extended-insert','--complete-insert',database,
 ],{stdio:['ignore',fd,'pipe'],timeout:120000});
 fs.closeSync(fd);fd=undefined;
 if(result.status!==0) {
   // Do not print the credentials file or SQL rows.
   const error=result.error?.code??String(result.stderr??'').match(/(?:Error|error):?\s*(\d+)/)?.[1]??'DUMP_FAILED';
   throw new Error(`MySQL backup failed (${error}). Partial file retained for diagnosis.`);
 }
 const bytes=fs.readFileSync(partial);
 if(!bytes.includes(Buffer.from('-- Dump completed on '))) throw new Error('Backup completion marker is missing.');
 const sql=bytes.toString('utf8');
 const counts={};
 for(const match of sql.matchAll(/^CREATE TABLE `([^`]+)`/gm))counts[match[1]]=0;
 for(const match of sql.matchAll(/^INSERT INTO `([^`]+)`/gm))counts[match[1]]=(counts[match[1]]??0)+1;
 if(!Object.hasOwn(counts,'users')||!Object.hasOwn(counts,'products'))throw new Error('Expected application tables are missing.');
 fs.renameSync(partial,output);
 const manifest={createdAt:new Date().toISOString(),database,bytes:bytes.length,
   sha256:crypto.createHash('sha256').update(bytes).digest('hex'),tableRows:counts,
   notes:'Consistent InnoDB snapshot. Sensitive local backup: private directory, mode 0600, ignored by Git. No source data changed.'};
 fs.writeFileSync(path.join(directory,'manifest.json'),JSON.stringify(manifest,null,2)+'\n',{mode:0o600,flag:'wx'});
 console.log(JSON.stringify({backup:output,...manifest}));
} finally { if(fd!==undefined)fs.closeSync(fd);fs.unlinkSync(optionFile); }
