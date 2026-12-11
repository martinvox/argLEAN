import ArgLean.Kernel.Syntax
import ArgLean.Kernel.History

namespace ArgLean

def a108 : Article where
  id := "108"
  title := "Artículo 108"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1860, "1860", 18600925, .create law!"Artículo 108.- Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda; ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso federal; ni dictar los códigos civil, comercial, penal y de minería después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación, dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros; ni admitir nuevas órdenes religiosas."⟩,
    ⟨.convencion 1949, "1949", 19490311, .omit⟩,
    ⟨.proclama 1956, "1956", 19560427, .create law!"Artículo 108.- Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda; ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso federal; ni dictar los códigos civil, comercial, penal y de minería después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación, dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros; ni admitir nuevas órdenes religiosas."⟩,
    ⟨.convencion 1957, "1957", 19571024, .splice 13 law!".- Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda; ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso federal; ni dictar los códigos civil, comercial, penal y de minería después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación," law!": Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda, ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso Federal; ni dictar los códigos Civil, Comercial, Penal y de Minería, después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación"⟩,
    ⟨.convencion 1994, "1994", 19940822, .splice 13 law!": Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda, ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso Federal; ni dictar los códigos Civil, Comercial, Penal y de Minería, después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros; ni admitir nuevas órdenes religiosas" law!".- El Poder Judicial de la Nación será ejercido por una Corte Suprema de Justicia, y por los demás tribunales inferiores que el Congreso estableciere en el territorio de la Nación"⟩
  ]
  today := some law!"Artículo 108.- El Poder Judicial de la Nación será ejercido por una Corte Suprema de Justicia, y por los demás tribunales inferiores que el Congreso estableciere en el territorio de la Nación."

theorem a108_ok : a108.ok = true := by decide +kernel
theorem a108_accounted : a108.accounted = true := by decide +kernel
theorem a108_snapshots : a108.snapshots = [
    some none,
    some (some law!"Artículo 108.- Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda; ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso federal; ni dictar los códigos civil, comercial, penal y de minería después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación, dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros; ni admitir nuevas órdenes religiosas."),
    some (some law!"Artículo 108.- Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda; ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso federal; ni dictar los códigos civil, comercial, penal y de minería después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación, dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros; ni admitir nuevas órdenes religiosas."),
    some (some law!"Artículo 108.- Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda; ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso federal; ni dictar los códigos civil, comercial, penal y de minería después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación, dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros; ni admitir nuevas órdenes religiosas."),
    some none,
    some (some law!"Artículo 108.- Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda; ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso federal; ni dictar los códigos civil, comercial, penal y de minería después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación, dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros; ni admitir nuevas órdenes religiosas."),
    some (some law!"Artículo 108: Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda, ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso Federal; ni dictar los códigos Civil, Comercial, Penal y de Minería, después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros; ni admitir nuevas órdenes religiosas."),
    some (some law!"Artículo 108.- El Poder Judicial de la Nación será ejercido por una Corte Suprema de Justicia, y por los demás tribunales inferiores que el Congreso estableciere en el territorio de la Nación.")] := by decide +kernel

def a109 : Article where
  id := "109"
  title := "Artículo 109"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1860, "1860", 18600925, .create law!"Artículo 109.- Ninguna provincia puede declarar ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte suprema de justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley."⟩,
    ⟨.convencion 1949, "1949", 19490311, .omit⟩,
    ⟨.proclama 1956, "1956", 19560427, .create law!"Artículo 109.- Ninguna provincia puede declarar ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte suprema de justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley."⟩,
    ⟨.convencion 1957, "1957", 19571024, .splice 13 law!".- Ninguna provincia puede declarar ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte suprema de j" law!": Ninguna provincia puede declarar ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte Suprema de J"⟩,
    ⟨.convencion 1994, "1994", 19940822, .splice 13 law!": Ninguna provincia puede declarar ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte Suprema de Justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley" law!".- En ningún caso el presidente de la Nación puede ejercer funciones judiciales, arrogarse el conocimiento de causas pendientes o restablecer las fenecidas"⟩
  ]
  today := some law!"Artículo 109.- En ningún caso el presidente de la Nación puede ejercer funciones judiciales, arrogarse el conocimiento de causas pendientes o restablecer las fenecidas."

theorem a109_ok : a109.ok = true := by decide +kernel
theorem a109_accounted : a109.accounted = true := by decide +kernel
theorem a109_snapshots : a109.snapshots = [
    some none,
    some (some law!"Artículo 109.- Ninguna provincia puede declarar ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte suprema de justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley."),
    some (some law!"Artículo 109.- Ninguna provincia puede declarar ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte suprema de justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley."),
    some (some law!"Artículo 109.- Ninguna provincia puede declarar ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte suprema de justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley."),
    some none,
    some (some law!"Artículo 109.- Ninguna provincia puede declarar ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte suprema de justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley."),
    some (some law!"Artículo 109: Ninguna provincia puede declarar ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte Suprema de Justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley."),
    some (some law!"Artículo 109.- En ningún caso el presidente de la Nación puede ejercer funciones judiciales, arrogarse el conocimiento de causas pendientes o restablecer las fenecidas.")] := by decide +kernel

def a110 : Article where
  id := "110"
  title := "Artículo 110"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1860, "1860", 18600925, .create law!"Artículo 110.- Los gobernadores de provincias son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación."⟩,
    ⟨.convencion 1949, "1949", 19490311, .omit⟩,
    ⟨.proclama 1956, "1956", 19560427, .create law!"Artículo 110.- Los gobernadores de provincias son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación."⟩,
    ⟨.convencion 1957, "1957", 19571024, .splice 13 law!".- Los gobernadores de provincias" law!": Los gobernadores de provincia"⟩,
    ⟨.convencion 1994, "1994", 19940822, .splice 13 law!": Los gobernadores de provincia son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación" law!".- Los jueces de la Corte Suprema y de los tribunales inferiores de la Nación conservarán sus empleos mientras dure su buena conducta, y recibirán por sus servicios una compensación que determinará la ley, y que no podrá ser disminuida en manera alguna, mientras permaneciesen en sus funciones"⟩
  ]
  today := some law!"Artículo 110.- Los jueces de la Corte Suprema y de los tribunales inferiores de la Nación conservarán sus empleos mientras dure su buena conducta, y recibirán por sus servicios una compensación que determinará la ley, y que no podrá ser disminuida en manera alguna, mientras permaneciesen en sus funciones."

theorem a110_ok : a110.ok = true := by decide +kernel
theorem a110_accounted : a110.accounted = true := by decide +kernel
theorem a110_snapshots : a110.snapshots = [
    some none,
    some (some law!"Artículo 110.- Los gobernadores de provincias son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación."),
    some (some law!"Artículo 110.- Los gobernadores de provincias son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación."),
    some (some law!"Artículo 110.- Los gobernadores de provincias son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación."),
    some none,
    some (some law!"Artículo 110.- Los gobernadores de provincias son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación."),
    some (some law!"Artículo 110: Los gobernadores de provincia son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación."),
    some (some law!"Artículo 110.- Los jueces de la Corte Suprema y de los tribunales inferiores de la Nación conservarán sus empleos mientras dure su buena conducta, y recibirán por sus servicios una compensación que determinará la ley, y que no podrá ser disminuida en manera alguna, mientras permaneciesen en sus funciones.")] := by decide +kernel

def a111 : Article where
  id := "111"
  title := "Artículo 111"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 111.- Ninguno podrá ser miembro de la Corte Suprema de Justicia, sin ser abogado de la Nación con ocho años de ejercicio, y tener las calidades requeridas para ser senador."⟩
  ]
  today := some law!"Artículo 111.- Ninguno podrá ser miembro de la Corte Suprema de Justicia, sin ser abogado de la Nación con ocho años de ejercicio, y tener las calidades requeridas para ser senador."

theorem a111_ok : a111.ok = true := by decide +kernel
theorem a111_accounted : a111.accounted = true := by decide +kernel
theorem a111_snapshots : a111.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 111.- Ninguno podrá ser miembro de la Corte Suprema de Justicia, sin ser abogado de la Nación con ocho años de ejercicio, y tener las calidades requeridas para ser senador.")] := by decide +kernel

def a112 : Article where
  id := "112"
  title := "Artículo 112"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 112.- En la primera instalación de la Corte Suprema, los individuos nombrados prestarán juramento en manos del Presidente de la Nación, de desempeñar sus obligaciones, administrando justicia bien y legalmente, y en conformidad a lo que prescribe la Constitución. En lo sucesivo lo prestarán ante el presidente de la misma Corte."⟩
  ]
  today := some law!"Artículo 112.- En la primera instalación de la Corte Suprema, los individuos nombrados prestarán juramento en manos del Presidente de la Nación, de desempeñar sus obligaciones, administrando justicia bien y legalmente, y en conformidad a lo que prescribe la Constitución. En lo sucesivo lo prestarán ante el presidente de la misma Corte."

theorem a112_ok : a112.ok = true := by decide +kernel
theorem a112_accounted : a112.accounted = true := by decide +kernel
theorem a112_snapshots : a112.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 112.- En la primera instalación de la Corte Suprema, los individuos nombrados prestarán juramento en manos del Presidente de la Nación, de desempeñar sus obligaciones, administrando justicia bien y legalmente, y en conformidad a lo que prescribe la Constitución. En lo sucesivo lo prestarán ante el presidente de la misma Corte.")] := by decide +kernel

def a113 : Article where
  id := "113"
  title := "Artículo 113"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 113.- La Corte Suprema dictará su reglamento interior y nombrará a sus empleados."⟩
  ]
  today := some law!"Artículo 113.- La Corte Suprema dictará su reglamento interior y nombrará a sus empleados."

theorem a113_ok : a113.ok = true := by decide +kernel
theorem a113_accounted : a113.accounted = true := by decide +kernel
theorem a113_snapshots : a113.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 113.- La Corte Suprema dictará su reglamento interior y nombrará a sus empleados.")] := by decide +kernel

def a114 : Article where
  id := "114"
  title := "Artículo 114"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 114.- El Consejo de la Magistratura, regulado por una ley especial sancionada por la mayoría absoluta de la totalidad de los miembros de cada Cámara, tendrá a su cargo la selección de los magistrados y la administración del Poder Judicial. El Consejo será integrado periódicamente de modo que se procure el equilibrio entre la representación de los órganos políticos resultantes de la elección popular, de los jueces de todas las instancias y de los abogados de la matrícula federal. Será integrado, asimismo, por otras personas del ámbito académico y científico, en el número y la forma que indique la ley. Serán sus atribuciones: 1. Seleccionar mediante concursos públicos los postulantes a las magistraturas inferiores. 2. Emitir propuestas en ternas vinculantes, para el nombramiento de los magistrados de los tribunales inferiores. 3. Administrar los recursos y ejecutar el presupuesto que la ley asigne a la administración de justicia. 4. Ejercer facultades disciplinarias sobre magistrados. 5. Decidir la apertura del procedimiento de remoción de magistrados, en su caso ordenar la suspensión, y formular la acusación correspondiente. 6. Dictar los reglamentos relacionados con la organización judicial y todos aquellos que sean necesarios para asegurar la independencia de los jueces y la eficaz prestación de los servicios de justicia."⟩
  ]
  today := some law!"Artículo 114.- El Consejo de la Magistratura, regulado por una ley especial sancionada por la mayoría absoluta de la totalidad de los miembros de cada Cámara, tendrá a su cargo la selección de los magistrados y la administración del Poder Judicial. El Consejo será integrado periódicamente de modo que se procure el equilibrio entre la representación de los órganos políticos resultantes de la elección popular, de los jueces de todas las instancias y de los abogados de la matrícula federal. Será integrado, asimismo, por otras personas del ámbito académico y científico, en el número y la forma que indique la ley. Serán sus atribuciones: 1. Seleccionar mediante concursos públicos los postulantes a las magistraturas inferiores. 2. Emitir propuestas en ternas vinculantes, para el nombramiento de los magistrados de los tribunales inferiores. 3. Administrar los recursos y ejecutar el presupuesto que la ley asigne a la administración de justicia. 4. Ejercer facultades disciplinarias sobre magistrados. 5. Decidir la apertura del procedimiento de remoción de magistrados, en su caso ordenar la suspensión, y formular la acusación correspondiente. 6. Dictar los reglamentos relacionados con la organización judicial y todos aquellos que sean necesarios para asegurar la independencia de los jueces y la eficaz prestación de los servicios de justicia."

theorem a114_ok : a114.ok = true := by decide +kernel
theorem a114_accounted : a114.accounted = true := by decide +kernel
theorem a114_snapshots : a114.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 114.- El Consejo de la Magistratura, regulado por una ley especial sancionada por la mayoría absoluta de la totalidad de los miembros de cada Cámara, tendrá a su cargo la selección de los magistrados y la administración del Poder Judicial. El Consejo será integrado periódicamente de modo que se procure el equilibrio entre la representación de los órganos políticos resultantes de la elección popular, de los jueces de todas las instancias y de los abogados de la matrícula federal. Será integrado, asimismo, por otras personas del ámbito académico y científico, en el número y la forma que indique la ley. Serán sus atribuciones: 1. Seleccionar mediante concursos públicos los postulantes a las magistraturas inferiores. 2. Emitir propuestas en ternas vinculantes, para el nombramiento de los magistrados de los tribunales inferiores. 3. Administrar los recursos y ejecutar el presupuesto que la ley asigne a la administración de justicia. 4. Ejercer facultades disciplinarias sobre magistrados. 5. Decidir la apertura del procedimiento de remoción de magistrados, en su caso ordenar la suspensión, y formular la acusación correspondiente. 6. Dictar los reglamentos relacionados con la organización judicial y todos aquellos que sean necesarios para asegurar la independencia de los jueces y la eficaz prestación de los servicios de justicia.")] := by decide +kernel

def a115 : Article where
  id := "115"
  title := "Artículo 115"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 115.- Los jueces de los tribunales inferiores de la Nación serán removidos por las causales expresadas en el Artículo 53, por un jurado de enjuiciamiento integrado por legisladores, magistrados y abogados de la matrícula federal. Su fallo, que será irrecurrible, no tendrá más efecto que destituir al acusado. Pero la parte condenada quedará no obstante sujeta a acusación, juicio y castigo conforme a las leyes ante los tribunales ordinarios. Corresponderá archivar las actuaciones y, en su caso, reponer al juez suspendido, si transcurrieren ciento ochenta días contados desde la decisión de abrir el procedimiento de remoción, sin que haya sido dictado el fallo. En la ley especial a que se refiere el Artículo 114, se determinará la integración y procedimiento de este jurado."⟩
  ]
  today := some law!"Artículo 115.- Los jueces de los tribunales inferiores de la Nación serán removidos por las causales expresadas en el Artículo 53, por un jurado de enjuiciamiento integrado por legisladores, magistrados y abogados de la matrícula federal. Su fallo, que será irrecurrible, no tendrá más efecto que destituir al acusado. Pero la parte condenada quedará no obstante sujeta a acusación, juicio y castigo conforme a las leyes ante los tribunales ordinarios. Corresponderá archivar las actuaciones y, en su caso, reponer al juez suspendido, si transcurrieren ciento ochenta días contados desde la decisión de abrir el procedimiento de remoción, sin que haya sido dictado el fallo. En la ley especial a que se refiere el Artículo 114, se determinará la integración y procedimiento de este jurado."

theorem a115_ok : a115.ok = true := by decide +kernel
theorem a115_accounted : a115.accounted = true := by decide +kernel
theorem a115_snapshots : a115.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 115.- Los jueces de los tribunales inferiores de la Nación serán removidos por las causales expresadas en el Artículo 53, por un jurado de enjuiciamiento integrado por legisladores, magistrados y abogados de la matrícula federal. Su fallo, que será irrecurrible, no tendrá más efecto que destituir al acusado. Pero la parte condenada quedará no obstante sujeta a acusación, juicio y castigo conforme a las leyes ante los tribunales ordinarios. Corresponderá archivar las actuaciones y, en su caso, reponer al juez suspendido, si transcurrieren ciento ochenta días contados desde la decisión de abrir el procedimiento de remoción, sin que haya sido dictado el fallo. En la ley especial a que se refiere el Artículo 114, se determinará la integración y procedimiento de este jurado.")] := by decide +kernel

def a116 : Article where
  id := "116"
  title := "Artículo 116"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 116.- Corresponde a la Corte Suprema y a los tribunales inferiores de la Nación, el conocimiento y decisión de todas las causas que versen sobre puntos regidos por la Constitución, y por las leyes de la Nación, con la reserva hecha en el inc. 12 del Artículo 75: y por los tratados con las naciones extranjeras: de las causas concernientes a embajadores, ministros públicos y cónsules extranjeros: de las causas de almirantazgo y jurisdicción marítima: de los asuntos en que la Nación sea parte: de las causas que se susciten entre dos o más provincias; entre una provincia y los vecinos de otra; entre los vecinos de diferentes provincias; y entre una provincia o sus vecinos, contra un Estado o ciudadano extranjero."⟩
  ]
  today := some law!"Artículo 116.- Corresponde a la Corte Suprema y a los tribunales inferiores de la Nación, el conocimiento y decisión de todas las causas que versen sobre puntos regidos por la Constitución, y por las leyes de la Nación, con la reserva hecha en el inc. 12 del Artículo 75: y por los tratados con las naciones extranjeras: de las causas concernientes a embajadores, ministros públicos y cónsules extranjeros: de las causas de almirantazgo y jurisdicción marítima: de los asuntos en que la Nación sea parte: de las causas que se susciten entre dos o más provincias; entre una provincia y los vecinos de otra; entre los vecinos de diferentes provincias; y entre una provincia o sus vecinos, contra un Estado o ciudadano extranjero."

theorem a116_ok : a116.ok = true := by decide +kernel
theorem a116_accounted : a116.accounted = true := by decide +kernel
theorem a116_snapshots : a116.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 116.- Corresponde a la Corte Suprema y a los tribunales inferiores de la Nación, el conocimiento y decisión de todas las causas que versen sobre puntos regidos por la Constitución, y por las leyes de la Nación, con la reserva hecha en el inc. 12 del Artículo 75: y por los tratados con las naciones extranjeras: de las causas concernientes a embajadores, ministros públicos y cónsules extranjeros: de las causas de almirantazgo y jurisdicción marítima: de los asuntos en que la Nación sea parte: de las causas que se susciten entre dos o más provincias; entre una provincia y los vecinos de otra; entre los vecinos de diferentes provincias; y entre una provincia o sus vecinos, contra un Estado o ciudadano extranjero.")] := by decide +kernel

def a117 : Article where
  id := "117"
  title := "Artículo 117"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 117.- En estos casos la Corte Suprema ejercerá su jurisdicción por apelación según las reglas y excepciones que prescriba el Congreso; pero en todos los asuntos concernientes a embajadores, ministros y cónsules extranjeros, y en los que alguna provincia fuese parte, la ejercerá originaria y exclusivamente."⟩
  ]
  today := some law!"Artículo 117.- En estos casos la Corte Suprema ejercerá su jurisdicción por apelación según las reglas y excepciones que prescriba el Congreso; pero en todos los asuntos concernientes a embajadores, ministros y cónsules extranjeros, y en los que alguna provincia fuese parte, la ejercerá originaria y exclusivamente."

theorem a117_ok : a117.ok = true := by decide +kernel
theorem a117_accounted : a117.accounted = true := by decide +kernel
theorem a117_snapshots : a117.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 117.- En estos casos la Corte Suprema ejercerá su jurisdicción por apelación según las reglas y excepciones que prescriba el Congreso; pero en todos los asuntos concernientes a embajadores, ministros y cónsules extranjeros, y en los que alguna provincia fuese parte, la ejercerá originaria y exclusivamente.")] := by decide +kernel

def a118 : Article where
  id := "118"
  title := "Artículo 118"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 118.- Todos los juicios criminales ordinarios, que no se deriven del derecho de acusación concedido a la Cámara de Diputados se terminarán por jurados, luego que se establezca en la República esta institución. La actuación de estos juicios se hará en la misma provincia donde se hubiere cometido el delito; pero cuando éste se cometa fuera de los límites de la Nación, contra el derecho de gentes, el Congreso determinará por una ley especial el lugar en que haya de seguirse el juicio."⟩
  ]
  today := some law!"Artículo 118.- Todos los juicios criminales ordinarios, que no se deriven del derecho de acusación concedido a la Cámara de Diputados se terminarán por jurados, luego que se establezca en la República esta institución. La actuación de estos juicios se hará en la misma provincia donde se hubiere cometido el delito; pero cuando éste se cometa fuera de los límites de la Nación, contra el derecho de gentes, el Congreso determinará por una ley especial el lugar en que haya de seguirse el juicio."

theorem a118_ok : a118.ok = true := by decide +kernel
theorem a118_accounted : a118.accounted = true := by decide +kernel
theorem a118_snapshots : a118.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 118.- Todos los juicios criminales ordinarios, que no se deriven del derecho de acusación concedido a la Cámara de Diputados se terminarán por jurados, luego que se establezca en la República esta institución. La actuación de estos juicios se hará en la misma provincia donde se hubiere cometido el delito; pero cuando éste se cometa fuera de los límites de la Nación, contra el derecho de gentes, el Congreso determinará por una ley especial el lugar en que haya de seguirse el juicio.")] := by decide +kernel

def a119 : Article where
  id := "119"
  title := "Artículo 119"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 119.- La traición contra la Nación consistirá únicamente en tomar las armas contra ella, o en unirse a sus enemigos prestándoles ayuda y socorro. El Congreso fijará por una ley especial la pena de este delito; pero ella no pasará de la persona del delincuente, ni la infamia del reo se transmitirá a sus parientes de cualquier grado."⟩
  ]
  today := some law!"Artículo 119.- La traición contra la Nación consistirá únicamente en tomar las armas contra ella, o en unirse a sus enemigos prestándoles ayuda y socorro. El Congreso fijará por una ley especial la pena de este delito; pero ella no pasará de la persona del delincuente, ni la infamia del reo se transmitirá a sus parientes de cualquier grado."

theorem a119_ok : a119.ok = true := by decide +kernel
theorem a119_accounted : a119.accounted = true := by decide +kernel
theorem a119_snapshots : a119.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 119.- La traición contra la Nación consistirá únicamente en tomar las armas contra ella, o en unirse a sus enemigos prestándoles ayuda y socorro. El Congreso fijará por una ley especial la pena de este delito; pero ella no pasará de la persona del delincuente, ni la infamia del reo se transmitirá a sus parientes de cualquier grado.")] := by decide +kernel

def a120 : Article where
  id := "120"
  title := "Artículo 120"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 120.- El Ministerio Público es un órgano independiente con autonomía funcional y autarquía financiera que tiene por función promover la actuación de la justicia en defensa de la legalidad de los intereses generales de la sociedad en coordinación con las demás autoridades de la República. Está integrado por un procurador general de la Nación y un defensor general de la Nación y los demás miembros que la ley establezca. Sus miembros gozan de inmunidades funcionales e intangibilidad de remuneraciones."⟩
  ]
  today := some law!"Artículo 120.- El Ministerio Público es un órgano independiente con autonomía funcional y autarquía financiera que tiene por función promover la actuación de la justicia en defensa de la legalidad de los intereses generales de la sociedad en coordinación con las demás autoridades de la República. Está integrado por un procurador general de la Nación y un defensor general de la Nación y los demás miembros que la ley establezca. Sus miembros gozan de inmunidades funcionales e intangibilidad de remuneraciones."

theorem a120_ok : a120.ok = true := by decide +kernel
theorem a120_accounted : a120.accounted = true := by decide +kernel
theorem a120_snapshots : a120.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 120.- El Ministerio Público es un órgano independiente con autonomía funcional y autarquía financiera que tiene por función promover la actuación de la justicia en defensa de la legalidad de los intereses generales de la sociedad en coordinación con las demás autoridades de la República. Está integrado por un procurador general de la Nación y un defensor general de la Nación y los demás miembros que la ley establezca. Sus miembros gozan de inmunidades funcionales e intangibilidad de remuneraciones.")] := by decide +kernel

def a121 : Article where
  id := "121"
  title := "Artículo 121"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 121.- Las provincias conservan todo el poder no delegado por esta Constitución al Gobierno federal, y el que expresamente se hayan reservado por pactos especiales al tiempo de su incorporación."⟩
  ]
  today := some law!"Artículo 121.- Las provincias conservan todo el poder no delegado por esta Constitución al Gobierno federal, y el que expresamente se hayan reservado por pactos especiales al tiempo de su incorporación."

theorem a121_ok : a121.ok = true := by decide +kernel
theorem a121_accounted : a121.accounted = true := by decide +kernel
theorem a121_snapshots : a121.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 121.- Las provincias conservan todo el poder no delegado por esta Constitución al Gobierno federal, y el que expresamente se hayan reservado por pactos especiales al tiempo de su incorporación.")] := by decide +kernel

def a122 : Article where
  id := "122"
  title := "Artículo 122"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 122.- Se dan sus propias instituciones locales y se rigen por ellas. Eligen sus gobernadores, sus legisladores y demás funcionarios de provincia, sin intervención del Gobierno federal."⟩
  ]
  today := some law!"Artículo 122.- Se dan sus propias instituciones locales y se rigen por ellas. Eligen sus gobernadores, sus legisladores y demás funcionarios de provincia, sin intervención del Gobierno federal."

theorem a122_ok : a122.ok = true := by decide +kernel
theorem a122_accounted : a122.accounted = true := by decide +kernel
theorem a122_snapshots : a122.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 122.- Se dan sus propias instituciones locales y se rigen por ellas. Eligen sus gobernadores, sus legisladores y demás funcionarios de provincia, sin intervención del Gobierno federal.")] := by decide +kernel

def a123 : Article where
  id := "123"
  title := "Artículo 123"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 123.- Cada provincia dicta su propia constitución, conforme a lo dispuesto por el Artículo 5° asegurando la autonomía municipal y reglando su alcance y contenido en el orden institucional, político, administrativo, económico y financiero."⟩
  ]
  today := some law!"Artículo 123.- Cada provincia dicta su propia constitución, conforme a lo dispuesto por el Artículo 5° asegurando la autonomía municipal y reglando su alcance y contenido en el orden institucional, político, administrativo, económico y financiero."

theorem a123_ok : a123.ok = true := by decide +kernel
theorem a123_accounted : a123.accounted = true := by decide +kernel
theorem a123_snapshots : a123.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 123.- Cada provincia dicta su propia constitución, conforme a lo dispuesto por el Artículo 5° asegurando la autonomía municipal y reglando su alcance y contenido en el orden institucional, político, administrativo, económico y financiero.")] := by decide +kernel

def a124 : Article where
  id := "124"
  title := "Artículo 124"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 124.- Las provincias podrán crear regiones para el desarrollo económico y social y establecer órganos con facultades para el cumplimiento de sus fines y podrán también celebrar convenios internacionales en tanto no sean incompatibles con la política exterior de la Nación y no afecten las facultades delegadas al Gobierno federal o el crédito público de la Nación; con conocimiento del Congreso Nacional. La ciudad de Buenos Aires tendrá el régimen que se establezca a tal efecto. Corresponde a las provincias el dominio originario de los recursos naturales existentes en su territorio."⟩
  ]
  today := some law!"Artículo 124.- Las provincias podrán crear regiones para el desarrollo económico y social y establecer órganos con facultades para el cumplimiento de sus fines y podrán también celebrar convenios internacionales en tanto no sean incompatibles con la política exterior de la Nación y no afecten las facultades delegadas al Gobierno federal o el crédito público de la Nación; con conocimiento del Congreso Nacional. La ciudad de Buenos Aires tendrá el régimen que se establezca a tal efecto. Corresponde a las provincias el dominio originario de los recursos naturales existentes en su territorio."

theorem a124_ok : a124.ok = true := by decide +kernel
theorem a124_accounted : a124.accounted = true := by decide +kernel
theorem a124_snapshots : a124.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 124.- Las provincias podrán crear regiones para el desarrollo económico y social y establecer órganos con facultades para el cumplimiento de sus fines y podrán también celebrar convenios internacionales en tanto no sean incompatibles con la política exterior de la Nación y no afecten las facultades delegadas al Gobierno federal o el crédito público de la Nación; con conocimiento del Congreso Nacional. La ciudad de Buenos Aires tendrá el régimen que se establezca a tal efecto. Corresponde a las provincias el dominio originario de los recursos naturales existentes en su territorio.")] := by decide +kernel

def a125 : Article where
  id := "125"
  title := "Artículo 125"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 125.- Las provincias pueden celebrar tratados parciales para fines de administración de justicia, de intereses económicos y trabajos de utilidad común, con conocimiento del Congreso Federal; y promover su industria, la inmigración, la construcción de ferrocarriles y canales navegables, la colonización de tierras de propiedad provincial, la introducción y establecimiento de nuevas industrias, la importación de capitales extranjeros y la exploración de sus ríos, por leyes protectoras de estos fines, y con sus recursos propios. Las provincias y la ciudad de Buenos Aires pueden conservar organismos de seguridad social para los empleados públicos y los profesionales; y promover el progreso económico, el desarrollo humano, la generación de empleo, la educación, la ciencia, el conocimiento y la cultura."⟩
  ]
  today := some law!"Artículo 125.- Las provincias pueden celebrar tratados parciales para fines de administración de justicia, de intereses económicos y trabajos de utilidad común, con conocimiento del Congreso Federal; y promover su industria, la inmigración, la construcción de ferrocarriles y canales navegables, la colonización de tierras de propiedad provincial, la introducción y establecimiento de nuevas industrias, la importación de capitales extranjeros y la exploración de sus ríos, por leyes protectoras de estos fines, y con sus recursos propios. Las provincias y la ciudad de Buenos Aires pueden conservar organismos de seguridad social para los empleados públicos y los profesionales; y promover el progreso económico, el desarrollo humano, la generación de empleo, la educación, la ciencia, el conocimiento y la cultura."

theorem a125_ok : a125.ok = true := by decide +kernel
theorem a125_accounted : a125.accounted = true := by decide +kernel
theorem a125_snapshots : a125.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 125.- Las provincias pueden celebrar tratados parciales para fines de administración de justicia, de intereses económicos y trabajos de utilidad común, con conocimiento del Congreso Federal; y promover su industria, la inmigración, la construcción de ferrocarriles y canales navegables, la colonización de tierras de propiedad provincial, la introducción y establecimiento de nuevas industrias, la importación de capitales extranjeros y la exploración de sus ríos, por leyes protectoras de estos fines, y con sus recursos propios. Las provincias y la ciudad de Buenos Aires pueden conservar organismos de seguridad social para los empleados públicos y los profesionales; y promover el progreso económico, el desarrollo humano, la generación de empleo, la educación, la ciencia, el conocimiento y la cultura.")] := by decide +kernel

def a126 : Article where
  id := "126"
  title := "Artículo 126"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 126.- Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda; ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso Federal; ni dictar los Códigos Civil, Comercial, Penal y de Minería, después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros."⟩
  ]
  today := some law!"Artículo 126.- Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda; ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso Federal; ni dictar los Códigos Civil, Comercial, Penal y de Minería, después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros."

theorem a126_ok : a126.ok = true := by decide +kernel
theorem a126_accounted : a126.accounted = true := by decide +kernel
theorem a126_snapshots : a126.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 126.- Las provincias no ejercen el poder delegado a la Nación. No pueden celebrar tratados parciales de carácter político; ni expedir leyes sobre comercio, o navegación interior o exterior; ni establecer aduanas provinciales; ni acuñar moneda; ni establecer bancos con facultad de emitir billetes, sin autorización del Congreso Federal; ni dictar los Códigos Civil, Comercial, Penal y de Minería, después que el Congreso los haya sancionado; ni dictar especialmente leyes sobre ciudadanía y naturalización, bancarrotas, falsificación de moneda o documentos del Estado; ni establecer derechos de tonelaje; ni armar buques de guerra o levantar ejércitos, salvo el caso de invasión exterior o de un peligro tan inminente que no admita dilación dando luego cuenta al Gobierno federal; ni nombrar o recibir agentes extranjeros.")] := by decide +kernel

def a127 : Article where
  id := "127"
  title := "Artículo 127"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 127.- Ninguna provincia puede declarar, ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte Suprema de Justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley."⟩
  ]
  today := some law!"Artículo 127.- Ninguna provincia puede declarar, ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte Suprema de Justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley."

theorem a127_ok : a127.ok = true := by decide +kernel
theorem a127_accounted : a127.accounted = true := by decide +kernel
theorem a127_snapshots : a127.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 127.- Ninguna provincia puede declarar, ni hacer la guerra a otra provincia. Sus quejas deben ser sometidas a la Corte Suprema de Justicia y dirimidas por ella. Sus hostilidades de hecho son actos de guerra civil, calificados de sedición o asonada, que el Gobierno federal debe sofocar y reprimir conforme a la ley.")] := by decide +kernel

def a128 : Article where
  id := "128"
  title := "Artículo 128"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 128.- Los gobernadores de provincia son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación."⟩
  ]
  today := some law!"Artículo 128.- Los gobernadores de provincia son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación."

theorem a128_ok : a128.ok = true := by decide +kernel
theorem a128_accounted : a128.accounted = true := by decide +kernel
theorem a128_snapshots : a128.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 128.- Los gobernadores de provincia son agentes naturales del Gobierno federal para hacer cumplir la Constitución y las leyes de la Nación.")] := by decide +kernel

def a129 : Article where
  id := "129"
  title := "Artículo 129"
  chapter := "Segunda Parte, Título I, Sección III-IV y Título II: Poder Judicial y Gobiernos de Provincia"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Artículo 129.- La ciudad de Buenos Aires tendrá un régimen de Gobierno autónomo con facultades propias de legislación y jurisdicción, y su jefe de gobierno será elegido directamente por el pueblo de la ciudad. Una ley garantizará los intereses del Estado nacional mientras la ciudad de Buenos Aires sea capital de la Nación. En el marco de lo dispuesto en este artículo, el Congreso de la Nación convocará a los habitantes de la ciudad de Buenos Aires para que, mediante los representantes que elijan a ese efecto, dicten el Estatuto Organizativo de sus instituciones."⟩
  ]
  today := some law!"Artículo 129.- La ciudad de Buenos Aires tendrá un régimen de Gobierno autónomo con facultades propias de legislación y jurisdicción, y su jefe de gobierno será elegido directamente por el pueblo de la ciudad. Una ley garantizará los intereses del Estado nacional mientras la ciudad de Buenos Aires sea capital de la Nación. En el marco de lo dispuesto en este artículo, el Congreso de la Nación convocará a los habitantes de la ciudad de Buenos Aires para que, mediante los representantes que elijan a ese efecto, dicten el Estatuto Organizativo de sus instituciones."

theorem a129_ok : a129.ok = true := by decide +kernel
theorem a129_accounted : a129.accounted = true := by decide +kernel
theorem a129_snapshots : a129.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Artículo 129.- La ciudad de Buenos Aires tendrá un régimen de Gobierno autónomo con facultades propias de legislación y jurisdicción, y su jefe de gobierno será elegido directamente por el pueblo de la ciudad. Una ley garantizará los intereses del Estado nacional mientras la ciudad de Buenos Aires sea capital de la Nación. En el marco de lo dispuesto en este artículo, el Congreso de la Nación convocará a los habitantes de la ciudad de Buenos Aires para que, mediante los representantes que elijan a ese efecto, dicten el Estatuto Organizativo de sus instituciones.")] := by decide +kernel

def segundaParteJudicial : List Article := [a108, a109, a110, a111, a112, a113, a114, a115, a116, a117, a118, a119, a120, a121, a122, a123, a124, a125, a126, a127, a128, a129]

end ArgLean
