# Integração com Android padrão

Este fork preserva a integração nativa existente: assistente digital, acessibilidade
e permissões do Android. Não implementa hooks específicos da Motorola nem presume root.
Android 14/API 34 e suporte a aplicativos ARM64 são os requisitos básicos do APK atual.
Moto G15/Android 15 é o alvo informado pelo contexto da conversa, ainda não inspecionado.

## Compilação verificável

O workflow `Android standard APK` executa lint, testes unitários e assembleDebug.
O artefato só é enviado se todos passarem. Não usa chaves de release nem serviços de IA.
O APK debug usa a assinatura de desenvolvimento do runner; recompilações podem ter
assinaturas diferentes. Não desinstale uma versão existente para contornar conflito
sem antes exportar os dados e decidir explicitamente pela substituição.

## Instalação

Com ADB já instalado e um dispositivo autorizado conectado:

```bash
adb devices -l
bash scripts/install-standard-android.sh /caminho/Eta.apk SERIAL
```

O script verifica API e ABI, instala preservando dados, consulta o pacote instalado,
inicia o app e abre o seletor de assistente. Se houver múltiplos aparelhos, use SERIAL.
Ele não habilita depuração, não concede permissões e não modifica configurações seguras.
Escolha Eta no seletor e configure o provedor no próprio app. Contextos enviados ao
provedor podem incluir conteúdo da tela: habilite apenas os recursos desejados.

## Aceitação no aparelho

1. Confirmar instalação e abertura sem falha.
2. Selecionar Eta como assistente digital nas configurações.
3. Configurar um provedor disponível, sem presumir gratuidade ou cota ilimitada.
4. Testar abertura pelo gesto de assistente disponível no aparelho.
5. Testar conversa e, se habilitada pelo usuário, acessibilidade em aplicativo de teste.
6. Negar uma permissão e verificar que o aplicativo apresenta a limitação.

Root, LSPosed, botão de energia e tela virtual exigem validação separada. Build e testes
unitários não comprovam funcionamento físico. Nenhuma instalação ou teste no aparelho
foi realizado durante a criação destes arquivos.
