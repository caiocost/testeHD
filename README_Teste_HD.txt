TESTE DE VELOCIDADE DE DISCO - STANDALONE
=========================================

Arquivos necessários:
- teste_hd.ps1 (script PowerShell principal)
- teste_hd.bat (executor automático)
- ju.mp4 (arquivo de teste - qualquer arquivo grande serve)
- README_Teste_HD.txt (este arquivo)

COMO USAR:
==========

1. COPIE todos os arquivos para a máquina de destino
2. Execute um dos comandos abaixo:

   Opção A - Mais fácil (duplo clique):
   - Clique duas vezes em "teste_hd.bat"
   
   Opção B - Linha de comando:
   - Abra PowerShell como Administrador
   - Execute: .\teste_hd.ps1
   
   Opção C - Com arquivo personalizado:
   - Execute: .\teste_hd.ps1 -Arquivo "meu_arquivo.mp4"

REQUISITOS:
===========
- Windows 7/8/10/11
- PowerShell (já vem no Windows)
- Arquivo de teste (ju.mp4 ou outro arquivo grande)

RESULTADOS:
===========
O teste mostra:
- Leitura sequencial (MB/s)
- Escrita sequencial (MB/s)
- Tamanho do arquivo usado

EXEMPLO DE SAÍDA:
=================
Teste de Velocidade de Disco
Arquivo: ju.mp4 (110.98 MB)
Pasta: C:\Users\caioc\Downloads

Testando Leitura Sequencial...
Leitura seq.: 3689.82 MB/s
Testando Escrita Sequencial...
Escrita seq.: 2135.67 MB/s

Teste concluido!

NOTAS:
======
- Use arquivos grandes (>50MB) para resultados mais precisos
- SSD: esperado >500 MB/s
- HDD: esperado 50-200 MB/s
- Resultados podem variar com carga do sistema

TROUBLESHOOTING:
================
- Se der erro de "ExecutionPolicy": execute como Administrador
- Se arquivo não encontrado: verifique se ju.mp4 está na mesma pasta
- Se PowerShell não encontrado: atualize o Windows
