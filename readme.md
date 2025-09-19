# Comandos básicos de Tofu

## tofu init 
* Qué hace:
Inicializa tu proyecto. Descarga los providers (ej. AWS, Azure, Google Cloud) que usas en los archivos .tf y prepara el directorio de trabajo.

* 📌 Ejemplo práctico:
Si tu main.tf usa AWS, tofu init descargará el plugin de AWS para que Tofu sepa cómo hablar con Amazon.

## tofu plan =

* Qué hace:
Muestra un plan de ejecución: te dice qué va a crear, cambiar o eliminar en tu infraestructura, sin aplicar nada todavía.

* 📌 Ejemplo práctico:
Si defines un bucket S3 en tu main.tf, tofu plan te mostrará:

    aws_s3_bucket.example → se va a crear

    algo → se va a modificar

    algo → se va a eliminar

    Esto es como un borrador antes de ejecutar de verdad.
## tofu apply
* Qué hace:
Aplica los cambios que viste en el plan. Aquí es donde realmente se crean, cambian o borran los recursos en la infraestructura.

* 📌 Ejemplo práctico:
Si el plan mostró que iba a crear un bucket S3, tofu apply lo crea en tu cuenta de AWS.
Cuando ejecutas este comando, Tofu te pedirá confirmación (yes) antes de aplicar.

## Tofu apply -auto-approve
* Qué hace:
Es igual a tofu apply, pero omite la confirmación manual.
Normalmente, cuando corres:

```bash
    tofu apply
```
.

Tofu te muestra el plan y te pide que escribas yes para confirmar.
Con -auto-approve, aplica los cambios automáticamente sin preguntarte.

* 📌 Ejemplo práctico:
```bash
tofu apply -auto-approve
``` 

Crea/actualiza/elimina los recursos definidos en tus archivos .tf.

No te pedirá confirmación.

Útil en scripts automáticos o CI/CD, donde no hay una persona para teclear yes.

### ⚠️ Precaución:

Es rápido y cómodo, pero también peligroso, porque podrías aplicar cambios o eliminar recursos por error sin darte cuenta.

Se recomienda usarlo solo cuando estés seguro de lo que contiene tu código o en entornos de pruebas.

## En resumen:

tofu init → prepara el proyecto.

tofu plan → muestra lo que va a pasar.

tofu apply → ejecuta los cambios en la infraestructura. 

tofu apply -auto-approve → ejecuta los cambios en la infraestructura sin preguntar.