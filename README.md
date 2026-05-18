# Deploymachine
Esto solo es un simple script de bash, que desplega las maquinas de dockerlabs y configura un entorno para estudiar y practicar con los laboratorios.

# Instalación
No requiere herramientas externas, un entorno normal de linux como kali, parrot u otros, no requiere de otras herramientas.

Solo copia y pega el siguiente comando en tu terminal, para instalar correctamente **deploymachine**

```bash
curl -s https://raw.githubusercontent.com/l-craft-l/Deploymachine/refs/heads/main/instalacion.sh | bash
```

# Uso
Una vez que ya tengas el script instalado, solo tienes que usar el siguiente comando:

```py
[i] Uso: deploymachine <maquina.zip/directorio_maquina>
```

Y automaticamente dependiendo del tipo de archivo si es un zip, automaticamente va descomprimir, configurar y desplegar la maquina con un simple comando, y si quieres desplegar la maquina nuevamente despues de ser descomprimido, solo tienes que ejecutar el comando y el directorio de la maquina principal.

Este binario tambien analiza si es un entorno de pivoting con multiples maquinas y configura el entorno automaticamente, algo parecido como esto:

```bash
┌──(craft㉿kali)-[~]
└─$ deploymachine pentest.zip 
[i] Descomprimiendo...
[i] Se detecto multiples maquinas...
[*] Creando entorno de pivoting...
[!] Lanzando maquina pentest...
```

Y su estructura va ser la siguiente:

```bash
┌──(craft㉿kali)-[~]
└─$ tree pentest 
pentest
├── maquina1
│   ├── enumeration
│   ├── exploits
│   └── files
├── maquina2
│   ├── enumeration
│   ├── exploits
│   └── files
└── maquina3
    ├── enumeration
    ├── exploits
    └── files
```

Como ves genera multiples carpetas para que almacenes diferentes archivos en su respectiva ubicación.
En caso de que desees cambiar estos directorios con los tuyos propios puedes cambiar la siguiente linea del archivo:

```bash
workspace="enumeration files exploits" <- modifica los directorios de trabajo que desees.
```
