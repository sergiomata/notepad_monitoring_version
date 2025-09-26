## Pasos a seguir para poder ejecutar el codigo

    Para iniciar el contenedor que tiene el jenkins

    ./run.sh /workspace/Jenkinsfile.dev

# En Jenkins

    Ingresar a jenkins usando 
    http://localhost:8080

    Crear una usuario y comtraseña e instalar los plugins recomendados (por ahora no necesitamos mas)

    Nos pedira el id generado

# Pasos para obtener el id

    1.- docker ps -a para obtener el id del contenedor 


    2. docker logs (container id) , esto nos dara el id que se coloca dentro de jenkins

# Instalar mailx

    Ingresamos al bash del contenedor con la siguiente instruccion

    docker exec -it  (container id) bash

    Y corremos el apt-get install para instalar mailx

    apt-get update && apt-get install -y mailutils

# Borrar el lock_file.txt

    La localización del lock_file se encuentra en 

    /var/jenkins_home/workspace/<nombre-del-job>/

    dentro pueden correr 

    rm -rf lock_file.txt

## TODO: crear una imagen con el mail configurado