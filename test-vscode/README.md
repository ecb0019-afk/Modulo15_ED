# test-vscode

Práctica: Pruebas Unitarias con JUnit 5 en VS Code

Archivos creados:

- [pom.xml](pom.xml)
- [src/main/java/entornos/CalculadoraRiesgo.java](src/main/java/entornos/CalculadoraRiesgo.java)
- [src/test/java/entornos/CalculadoraRiesgoTest.java](src/test/java/entornos/CalculadoraRiesgoTest.java)

Cómo ejecutar los tests desde la terminal:

```bash
cd test-vscode
mvn test
```

Notas para la entrega (lo que se evalúa):

- Abre el Matraz (Testing Explorer) en la barra lateral izquierda y ejecuta todos los tests.
- Usa las opciones `Run | Debug` (Codelens) sobre cada `@Test`.
- Para depurar, pon un breakpoint en `CalculadoraRiesgo.java` y pulsa `Debug` en el test.
- Incluye en el README una captura del Testing Explorer o del depurador y sube el proyecto a Git.

Usar el Maven Wrapper (si no quieres instalar Maven globalmente):

Windows PowerShell:

```powershell
cd test-vscode
.\mvnw.ps1 test
```

Windows cmd.exe:

```cmd
cd test-vscode
mvnw.cmd test
```

Unix / WSL:

```bash
cd test-vscode
./mvnw test
```
