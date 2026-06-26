// Base de conocimiento del Asistente Bot.
// Estructura: areas → categorías (mismo nombre que public.categories) → FAQs.
// Editar este archivo es lo único necesario para ampliar el bot.

export const KB = {
  areas: [
    {
      key: 'infraestructura',
      label: 'Infraestructura / Hardware',
      hint: 'PC, internet, impresoras, celulares, redes, CCTV',
      categories: [
        {
          name: 'Equipo de Computo',
          faqs: [
            {
              q: 'Mi PC no enciende',
              a: 'Prueba estos pasos:\n1. Verifica que el cable de poder esté firme en el CPU y en la toma.\n2. Revisa que el regulador o UPS esté encendido.\n3. Si tienes luces en el gabinete pero no hay video, verifica el cable del monitor (HDMI/VGA) y que el monitor esté prendido.\n4. Mantén presionado el botón de encendido 10 segundos y vuelve a intentar.',
            },
            {
              q: 'La PC está muy lenta',
              a: 'Reinicia el equipo (no solo cerrar sesión: apagar y prender). Si sigue lento:\n1. Cierra programas que no estés usando.\n2. Revisa si hay actualizaciones pendientes de Windows.\n3. Verifica que tengas al menos 10 GB libres en el disco C:.',
            },
            {
              q: 'El teclado o mouse no responde',
              a: 'Desconecta y vuelve a conectar el cable USB en otro puerto. Si es inalámbrico, cambia las pilas o recarga el dispositivo. Reinicia la PC después de reconectarlo.',
            },
          ],
        },
        {
          name: 'Internet',
          faqs: [
            {
              q: 'No tengo conexión a internet',
              a: 'Pasos rápidos:\n1. Verifica si el cable de red está bien conectado a tu PC.\n2. Mira si tus compañeros del mismo piso también están sin internet (si es así, es problema general).\n3. Reinicia tu equipo.\n4. Si usas Wi-Fi, desconecta y vuelve a conectarte a la red.',
            },
            {
              q: 'El internet está muy lento',
              a: 'Cierra videollamadas o descargas pesadas. Reinicia tu equipo. Si el problema continúa después de 10 minutos, abre un ticket: posiblemente sea saturación del enlace y soporte deba revisar.',
            },
          ],
        },
        {
          name: 'Impresoras',
          faqs: [
            {
              q: 'La impresora no imprime',
              a: 'Verifica:\n1. Que la impresora esté encendida y sin alertas en pantalla.\n2. Que tenga papel y no esté atascada.\n3. En tu PC, abre "Dispositivos e impresoras" y asegúrate que esté como predeterminada.\n4. Cancela cualquier trabajo pendiente en la cola e intenta de nuevo.',
            },
            {
              q: 'Atasco de papel',
              a: 'Apaga la impresora. Abre las tapas y retira el papel atascado tirando suavemente en la dirección del papel (nunca al revés). Cierra todo y enciéndela.',
            },
            {
              q: 'Se acabó el tóner',
              a: 'Necesitas reemplazo. Abre un ticket indicando el modelo de la impresora y su ubicación para que compras y soporte coordinen.',
            },
          ],
        },
        {
          name: 'Celulares',
          faqs: [
            {
              q: 'Mi celular de la empresa no carga',
              a: 'Prueba con otro cable y otro cargador. Limpia el puerto de carga con aire. Si después de 30 minutos enchufado no enciende, abre ticket.',
            },
            {
              q: 'No tengo señal o datos',
              a: 'Activa y desactiva el modo avión. Reinicia el celular. Verifica que los datos móviles estén activados en Ajustes. Si persiste, abre ticket indicando tu número de línea.',
            },
          ],
        },
        {
          name: 'CCTV',
          faqs: [
            {
              q: 'No veo las cámaras',
              a: 'Verifica que tu equipo tenga internet. Si usas el cliente web, prueba refrescar la página. Si es la app, ciérrala y vuelve a abrirla. Si ninguna cámara responde, probablemente sea el grabador (DVR/NVR) — abre ticket.',
            },
          ],
        },
      ],
    },
    {
      key: 'desarrollo',
      label: 'Sistemas / Desarrollo',
      hint: 'ERP, CRM, Nómina, BI, accesos a sistemas',
      categories: [
        {
          name: 'ERP Encontrol',
          faqs: [
            {
              q: 'No puedo iniciar sesión',
              a: 'Verifica:\n1. Estar conectado a la red de la empresa o VPN.\n2. Que el caps lock no esté activado.\n3. Tu usuario y contraseña.\nSi sigue sin entrar, posiblemente tu cuenta esté bloqueada — abre ticket.',
            },
            {
              q: 'Error al guardar un movimiento',
              a: 'Copia el texto exacto del mensaje de error y revisa que los campos obligatorios (en rojo o con asterisco) estén llenos. Si el error continúa, abre ticket y pega el mensaje completo.',
            },
            {
              q: 'No puedo generar / imprimir factura',
              a: 'Confirma que el cliente tenga RFC válido y régimen fiscal cargado. Si todo está correcto y aún falla, abre ticket con el folio del documento.',
            },
          ],
        },
        {
          name: 'CRM Ventas Anterior',
          faqs: [
            {
              q: 'Olvidé mi contraseña',
              a: 'Pide reseteo abriendo un ticket: el equipo de sistemas la regenera. Por seguridad no se manda por chat.',
            },
            {
              q: 'No aparecen mis prospectos',
              a: 'Verifica los filtros aplicados (estado, fecha, asesor). Limpia filtros y refresca. Si tus prospectos siguen sin verse, abre ticket.',
            },
          ],
        },
        {
          name: 'Nomina Plus',
          faqs: [
            {
              q: 'No me deja imprimir el recibo',
              a: 'Verifica que la impresora esté operativa (intenta imprimir cualquier otra cosa). Si funciona normalmente pero el recibo no sale, abre ticket con el número de empleado.',
            },
            {
              q: 'Cálculo de nómina con error',
              a: 'No intentes corregir manualmente. Abre ticket con el periodo y el empleado afectado para que el equipo lo revise.',
            },
          ],
        },
        {
          name: 'BI',
          faqs: [
            {
              q: 'El reporte no carga datos',
              a: 'Refresca el dashboard. Verifica que el rango de fechas elegido tenga datos. Si el reporte queda en blanco con datos correctos, abre ticket indicando el nombre del reporte.',
            },
          ],
        },
      ],
    },
  ],
};

export function findArea(key) {
  return KB.areas.find(a => a.key === key) || null;
}

export function findCategory(areaKey, name) {
  return findArea(areaKey)?.categories.find(c => c.name === name) || null;
}
