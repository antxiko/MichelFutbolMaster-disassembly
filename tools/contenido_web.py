#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Michel Fútbol Master'
EDITOR = 'Dinamic'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/MichelFutbolMaster-disassembly'
SHA1 = '7b1948181e5ece4ec417ba1d2618a2435b75fba0'
TAM = 85425
CODIGO = 35703
DATOS = 49722
RUTINAS = 1606
INSTRUCCIONES = 16335
COMENTARIOS = 8644


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Michel F&uacute;tbol Master</em> es un juego de Dinamic de 1989 para MSX. Todos los derechos sobre el juego siguen '
       'siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Michel F&uacute;tbol Master</em> is a 1989 Dinamic game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Michel F&uacute;tbol Master - desensamblado comentado',
        'claim': 'Un partido en una cara y cinco pruebas en la otra. Aqu&iacute; est&aacute; <b>todo lo que decide el juego</b>: '
                 'cu&aacute;ndo es falta, desde d&oacute;nde tira el ordenador y c&oacute;mo se tira un penalti que no se para. '
                 'Y sus secretos: <b>FAFULIN FAFULON</b>, 48 bytes que faltan y cuelgan el juego, y <b>un palo que juega con el '
                 'ordenador</b>.',
        'ficha': ['Dinamic - <b>1989</b>',
                  'partido de <b>Pedro Sudon</b>',
                  'Super Skills de <b>Javier Fafula</b>',
                  'gr&aacute;ficos de <b>J. Cubedo</b> y <b>Snatcho</b>',
                  'cinta de <b>dos caras</b>',
                  'Volcado <b>7b194818...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. Donde se ha tocado la memoria para llegar a una escena, se dice.'},
 'en': {'titulo': 'Michel F&uacute;tbol Master - commented disassembly',
        'claim': 'A match on one side and five events on the other. Here is <b>everything the game decides</b>: when it is a '
                 'foul, where the computer shoots from and how to take a penalty nobody can save. And its secrets: <b>FAFULIN '
                 'FAFULON</b>, 48 missing bytes that hang the game, and <b>a post that plays for the computer</b>.',
        'ficha': ['Dinamic - <b>1989</b>',
                  'match by <b>Pedro Sudon</b>',
                  'Super Skills by <b>Javier Fafula</b>',
                  'graphics by <b>J. Cubedo</b> and <b>Snatcho</b>',
                  '<b>two-sided</b> tape',
                  'Dump <b>7b194818...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours. Where the memory was touched to reach a scene, it '
                 'is said.'}}

PAGINAS = [[('THE-MATCH.html',
   'EL-PARTIDO.html',
   'The match',
   'El partido',
   'the keys, the fouls, the set pieces, the computer and the tournament',
   'las teclas, las faltas, los saques, el ordenador y el campeonato'),
  ('SUPER-SKILLS.html',
   'SUPER-SKILLS.html',
   'Super Skills',
   'Super Skills',
   'the five events, with what it takes to pass each one',
   'las cinco pruebas, con lo que hace falta para pasar cada una'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the pitch, the players, the keepers and Michel in pieces',
   'el campo, los jugadores, los porteros y Michel a trozos'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'nineteen effects in MP3, and no music',
   'diecinueve efectos en MP3, y ninguna m&uacute;sica'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'the eight squads, the records and everything it writes',
   'las ocho plantillas, los r&eacute;cords y todo lo que escribe')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'FAFULIN FAFULON, the 48 missing bytes and the post that helps the computer',
   'FAFULIN FAFULON, los 48 bytes que faltan y el palo que ayuda al ordenador')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tapes, a compiled match and events written by hand',
   'las cintas, un partido compilado y unas pruebas escritas a mano')]]

VIEJAS = {}

LOGOTIPO = 'portada.png'
