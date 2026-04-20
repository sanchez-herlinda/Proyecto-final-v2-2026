import 'dart:io';

void main() async {
  print('--- Agente interactivo para enviar a GitHub ---');

  // 1. Preguntar por el link del nuevo repositorio
  stdout.write('1. Ingresa el link del repositorio de GitHub: ');
  String? repoLink = stdin.readLineSync()?.trim();

  if (repoLink == null || repoLink.isEmpty) {
    print('Error: El link del repositorio no puede estar vacío.');
    return;
  }

  // 2. Preguntar por el commit como entrada de dato
  stdout.write('2. Ingresa el mensaje del commit: ');
  String? commitMessage = stdin.readLineSync()?.trim();

  if (commitMessage == null || commitMessage.isEmpty) {
    print('Error: El mensaje de commit no puede estar vacío.');
    return;
  }

  // 3. Establecer la rama main por default o pedir nombre de la rama
  stdout.write('3. Ingresa el nombre de la rama (deja en blanco para usar "main"): ');
  String? branchName = stdin.readLineSync()?.trim();
  
  if (branchName == null || branchName.isEmpty) {
    branchName = 'main';
    print('   -> Usando la rama por defecto: main');
  } else {
    print('   -> Usando la rama: $branchName');
  }

  print('\n=======================================');
  print('Iniciando proceso de envío a GitHub...');
  print('=======================================\n');

  // Comandos de Git
  // Inicializar git (por si no lo está)
  await runCommand('git', ['init']);

  // Agregar archivos
  await runCommand('git', ['add', '.']);

  // Hacer commit
  await runCommand('git', ['commit', '-m', commitMessage]);

  // Cambiar a la rama seleccionada
  await runCommand('git', ['branch', '-M', branchName]);

  // Remover repositorio remoto 'origin' si existe para evitar errores
  await runCommand('git', ['remote', 'remove', 'origin'], ignoreError: true);
  
  // Agregar el nuevo repositorio como remoto
  await runCommand('git', ['remote', 'add', 'origin', repoLink]);

  // Hacer push
  print('\nEnviando archivos a GitHub, por favor espera...');
  await runCommand('git', ['push', '-u', 'origin', branchName]);

  print('\n=======================================');
  print('¡Proceso completado!');
  print('=======================================');
}

Future<void> runCommand(String executable, List<String> arguments, {bool ignoreError = false}) async {
  print('> \$executable ${arguments.join(' ')}');
  var result = await Process.run(executable, arguments);
  
  if (result.stdout.toString().trim().isNotEmpty) {
    print(result.stdout.toString().trim());
  }
  
  if (result.stderr.toString().trim().isNotEmpty && !ignoreError) {
    // Si ignoreError es false, imprimimos el stderr de todas formas.
    // Git suele lanzar mucha información en stderr aunque sean operaciones exitosas (como `git push`).
    print(result.stderr.toString().trim());
  }
}
