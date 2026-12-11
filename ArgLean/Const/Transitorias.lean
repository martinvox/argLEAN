import ArgLean.Kernel.Syntax
import ArgLean.Kernel.History

namespace ArgLean

def t1 : Article where
  id := "DT 1"
  title := "Disposición Transitoria 1ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Primera. La Nación Argentina ratifica su legítima e imprescriptible soberanía sobre las islas Malvinas, Georgias del Sur y Sandwich del Sur y los espacios marítimos e insulares correspondientes, por ser parte integrante del territorio nacional. La recuperación de dichos territorios y el ejercicio pleno de la soberanía, respetando el modo de vida de sus habitantes, y conforme a los principios del derecho internacional, constituyen un objetivo permanente e irrenunciable del pueblo argentino."⟩
  ]
  today := some law!"Primera. La Nación Argentina ratifica su legítima e imprescriptible soberanía sobre las islas Malvinas, Georgias del Sur y Sandwich del Sur y los espacios marítimos e insulares correspondientes, por ser parte integrante del territorio nacional. La recuperación de dichos territorios y el ejercicio pleno de la soberanía, respetando el modo de vida de sus habitantes, y conforme a los principios del derecho internacional, constituyen un objetivo permanente e irrenunciable del pueblo argentino."

theorem t1_ok : t1.ok = true := by decide +kernel
theorem t1_accounted : t1.accounted = true := by decide +kernel
theorem t1_snapshots : t1.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Primera. La Nación Argentina ratifica su legítima e imprescriptible soberanía sobre las islas Malvinas, Georgias del Sur y Sandwich del Sur y los espacios marítimos e insulares correspondientes, por ser parte integrante del territorio nacional. La recuperación de dichos territorios y el ejercicio pleno de la soberanía, respetando el modo de vida de sus habitantes, y conforme a los principios del derecho internacional, constituyen un objetivo permanente e irrenunciable del pueblo argentino.")] := by decide +kernel

def t2 : Article where
  id := "DT 2"
  title := "Disposición Transitoria 2ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Segunda. Las acciones positivas a que alude el Artículo 37 en su último párrafo no podrán ser inferiores a las vigentes al tiempo de sancionarse esta Constitución y durarán lo que la ley determine. (Corresponde al Artículo 37)"⟩
  ]
  today := some law!"Segunda. Las acciones positivas a que alude el Artículo 37 en su último párrafo no podrán ser inferiores a las vigentes al tiempo de sancionarse esta Constitución y durarán lo que la ley determine. (Corresponde al Artículo 37)"

theorem t2_ok : t2.ok = true := by decide +kernel
theorem t2_accounted : t2.accounted = true := by decide +kernel
theorem t2_snapshots : t2.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Segunda. Las acciones positivas a que alude el Artículo 37 en su último párrafo no podrán ser inferiores a las vigentes al tiempo de sancionarse esta Constitución y durarán lo que la ley determine. (Corresponde al Artículo 37)")] := by decide +kernel

def t3 : Article where
  id := "DT 3"
  title := "Disposición Transitoria 3ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Tercera. La ley que reglamente el ejercicio de la iniciativa popular deberá ser aprobada dentro de los dieciocho meses de esta sanción. (Corresponde al Artículo 39)"⟩
  ]
  today := some law!"Tercera. La ley que reglamente el ejercicio de la iniciativa popular deberá ser aprobada dentro de los dieciocho meses de esta sanción. (Corresponde al Artículo 39)"

theorem t3_ok : t3.ok = true := by decide +kernel
theorem t3_accounted : t3.accounted = true := by decide +kernel
theorem t3_snapshots : t3.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Tercera. La ley que reglamente el ejercicio de la iniciativa popular deberá ser aprobada dentro de los dieciocho meses de esta sanción. (Corresponde al Artículo 39)")] := by decide +kernel

def t4 : Article where
  id := "DT 4"
  title := "Disposición Transitoria 4ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Cuarta. Los actuales integrantes del Senado de la Nación desempeñarán su cargo hasta la extinción del mandato correspondiente a cada uno. En ocasión de renovarse un tercio del Senado en mil novecientos noventa y cinco, por finalización de los mandatos de todos los senadores elegidos en mil novecientos ochenta y seis, será designado además un tercer senador por distrito por cada Legislatura. El conjunto de los senadores por cada distrito se integrará, en lo posible, de modo que correspondan dos bancas al partido político o alianza electoral que tenga el mayor número de miembros en la legislatura, y la restante al partido político o alianza electoral que le siga en número de miembros de ella. En caso de empate, se hará prevalecer al partido político o alianza electoral que hubiera obtenido mayor cantidad de sufragios en la elección legislativa provincial inmediata anterior. La elección de los senadores que reemplacen a aquellos cuyos mandatos vencen en mil novecientos noventa y ocho, así como la elección de quien reemplace a cualquiera de los actuales senadores en caso de aplicación del Artículo 62, se hará por estas mismas reglas de designación. Empero, el partido político o alianza electoral que tenga el mayor número de miembros en la Legislatura al tiempo de la elección del senador, tendrá derecho a que sea elegido su candidato, con la sola limitación de que no resulten los tres senadores de un mismo partido político o alianza electoral. Estas reglas serán también aplicables a la elección de los senadores por la ciudad de Buenos Aires, en mil novecientos noventa y cinco por el cuerpo electoral, y en mil novecientos noventa y ocho, por el órgano legislativo de la ciudad. La elección de todos los senadores a que se refiere esta cláusula se llevará a cabo con una anticipación no menor de sesenta ni mayor de noventa días al momento en que el senador deba asumir su función. En todos los casos, los candidatos a senadores serán propuestos por los partidos políticos o alianzas electorales. El cumplimiento de las exigencias legales y estatutarias para ser proclamado candidato será certificado por la Justicia Electoral Nacional y comunicado a la Legislatura. Toda vez que se elija un senador nacional se designará un suplente, quien asumirá en los casos del Artículo 62. Los mandatos de los senadores elegidos por aplicación de esta cláusula transitoria durarán hasta el nueve de diciembre del dos mil uno. (Corresponde al Artículo 54)"⟩
  ]
  today := some law!"Cuarta. Los actuales integrantes del Senado de la Nación desempeñarán su cargo hasta la extinción del mandato correspondiente a cada uno. En ocasión de renovarse un tercio del Senado en mil novecientos noventa y cinco, por finalización de los mandatos de todos los senadores elegidos en mil novecientos ochenta y seis, será designado además un tercer senador por distrito por cada Legislatura. El conjunto de los senadores por cada distrito se integrará, en lo posible, de modo que correspondan dos bancas al partido político o alianza electoral que tenga el mayor número de miembros en la legislatura, y la restante al partido político o alianza electoral que le siga en número de miembros de ella. En caso de empate, se hará prevalecer al partido político o alianza electoral que hubiera obtenido mayor cantidad de sufragios en la elección legislativa provincial inmediata anterior. La elección de los senadores que reemplacen a aquellos cuyos mandatos vencen en mil novecientos noventa y ocho, así como la elección de quien reemplace a cualquiera de los actuales senadores en caso de aplicación del Artículo 62, se hará por estas mismas reglas de designación. Empero, el partido político o alianza electoral que tenga el mayor número de miembros en la Legislatura al tiempo de la elección del senador, tendrá derecho a que sea elegido su candidato, con la sola limitación de que no resulten los tres senadores de un mismo partido político o alianza electoral. Estas reglas serán también aplicables a la elección de los senadores por la ciudad de Buenos Aires, en mil novecientos noventa y cinco por el cuerpo electoral, y en mil novecientos noventa y ocho, por el órgano legislativo de la ciudad. La elección de todos los senadores a que se refiere esta cláusula se llevará a cabo con una anticipación no menor de sesenta ni mayor de noventa días al momento en que el senador deba asumir su función. En todos los casos, los candidatos a senadores serán propuestos por los partidos políticos o alianzas electorales. El cumplimiento de las exigencias legales y estatutarias para ser proclamado candidato será certificado por la Justicia Electoral Nacional y comunicado a la Legislatura. Toda vez que se elija un senador nacional se designará un suplente, quien asumirá en los casos del Artículo 62. Los mandatos de los senadores elegidos por aplicación de esta cláusula transitoria durarán hasta el nueve de diciembre del dos mil uno. (Corresponde al Artículo 54)"

theorem t4_ok : t4.ok = true := by decide +kernel
theorem t4_accounted : t4.accounted = true := by decide +kernel
theorem t4_snapshots : t4.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Cuarta. Los actuales integrantes del Senado de la Nación desempeñarán su cargo hasta la extinción del mandato correspondiente a cada uno. En ocasión de renovarse un tercio del Senado en mil novecientos noventa y cinco, por finalización de los mandatos de todos los senadores elegidos en mil novecientos ochenta y seis, será designado además un tercer senador por distrito por cada Legislatura. El conjunto de los senadores por cada distrito se integrará, en lo posible, de modo que correspondan dos bancas al partido político o alianza electoral que tenga el mayor número de miembros en la legislatura, y la restante al partido político o alianza electoral que le siga en número de miembros de ella. En caso de empate, se hará prevalecer al partido político o alianza electoral que hubiera obtenido mayor cantidad de sufragios en la elección legislativa provincial inmediata anterior. La elección de los senadores que reemplacen a aquellos cuyos mandatos vencen en mil novecientos noventa y ocho, así como la elección de quien reemplace a cualquiera de los actuales senadores en caso de aplicación del Artículo 62, se hará por estas mismas reglas de designación. Empero, el partido político o alianza electoral que tenga el mayor número de miembros en la Legislatura al tiempo de la elección del senador, tendrá derecho a que sea elegido su candidato, con la sola limitación de que no resulten los tres senadores de un mismo partido político o alianza electoral. Estas reglas serán también aplicables a la elección de los senadores por la ciudad de Buenos Aires, en mil novecientos noventa y cinco por el cuerpo electoral, y en mil novecientos noventa y ocho, por el órgano legislativo de la ciudad. La elección de todos los senadores a que se refiere esta cláusula se llevará a cabo con una anticipación no menor de sesenta ni mayor de noventa días al momento en que el senador deba asumir su función. En todos los casos, los candidatos a senadores serán propuestos por los partidos políticos o alianzas electorales. El cumplimiento de las exigencias legales y estatutarias para ser proclamado candidato será certificado por la Justicia Electoral Nacional y comunicado a la Legislatura. Toda vez que se elija un senador nacional se designará un suplente, quien asumirá en los casos del Artículo 62. Los mandatos de los senadores elegidos por aplicación de esta cláusula transitoria durarán hasta el nueve de diciembre del dos mil uno. (Corresponde al Artículo 54)")] := by decide +kernel

def t5 : Article where
  id := "DT 5"
  title := "Disposición Transitoria 5ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Quinta. Todos los integrantes del Senado serán elegidos en la forma indicada en el Artículo 54 dentro de los dos meses anteriores al diez de diciembre del dos mil uno, decidiéndose por la suerte, luego que todos se reúnan, quienes deban salir en el primero y segundo bienio. (Corresponde al Artículo 56)"⟩
  ]
  today := some law!"Quinta. Todos los integrantes del Senado serán elegidos en la forma indicada en el Artículo 54 dentro de los dos meses anteriores al diez de diciembre del dos mil uno, decidiéndose por la suerte, luego que todos se reúnan, quienes deban salir en el primero y segundo bienio. (Corresponde al Artículo 56)"

theorem t5_ok : t5.ok = true := by decide +kernel
theorem t5_accounted : t5.accounted = true := by decide +kernel
theorem t5_snapshots : t5.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Quinta. Todos los integrantes del Senado serán elegidos en la forma indicada en el Artículo 54 dentro de los dos meses anteriores al diez de diciembre del dos mil uno, decidiéndose por la suerte, luego que todos se reúnan, quienes deban salir en el primero y segundo bienio. (Corresponde al Artículo 56)")] := by decide +kernel

def t6 : Article where
  id := "DT 6"
  title := "Disposición Transitoria 6ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Sexta. Un régimen de coparticipación conforme lo dispuesto en el inc. 2 del Artículo 75 y la reglamentación del organismo fiscal federal, serán establecidos antes de la finalización del año 1996; la distribución de competencias, servicios y funciones vigentes a la sanción de esta reforma, no podrá modificarse sin la aprobación de la provincia interesada; tampoco podrá modificarse en desmedro de las provincias la distribución de recursos vigente a la sanción de esta reforma y en ambos casos hasta el dictado del mencionado régimen de coparticipación. La presente cláusula no afecta los reclamos administrativos o judiciales en trámite originados por diferencias por distribución de competencias, servicios, funciones o recursos entre la Nación y las provincias. (Corresponde al Artículo 75 inc. 2)."⟩
  ]
  today := some law!"Sexta. Un régimen de coparticipación conforme lo dispuesto en el inc. 2 del Artículo 75 y la reglamentación del organismo fiscal federal, serán establecidos antes de la finalización del año 1996; la distribución de competencias, servicios y funciones vigentes a la sanción de esta reforma, no podrá modificarse sin la aprobación de la provincia interesada; tampoco podrá modificarse en desmedro de las provincias la distribución de recursos vigente a la sanción de esta reforma y en ambos casos hasta el dictado del mencionado régimen de coparticipación. La presente cláusula no afecta los reclamos administrativos o judiciales en trámite originados por diferencias por distribución de competencias, servicios, funciones o recursos entre la Nación y las provincias. (Corresponde al Artículo 75 inc. 2)."

theorem t6_ok : t6.ok = true := by decide +kernel
theorem t6_accounted : t6.accounted = true := by decide +kernel
theorem t6_snapshots : t6.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Sexta. Un régimen de coparticipación conforme lo dispuesto en el inc. 2 del Artículo 75 y la reglamentación del organismo fiscal federal, serán establecidos antes de la finalización del año 1996; la distribución de competencias, servicios y funciones vigentes a la sanción de esta reforma, no podrá modificarse sin la aprobación de la provincia interesada; tampoco podrá modificarse en desmedro de las provincias la distribución de recursos vigente a la sanción de esta reforma y en ambos casos hasta el dictado del mencionado régimen de coparticipación. La presente cláusula no afecta los reclamos administrativos o judiciales en trámite originados por diferencias por distribución de competencias, servicios, funciones o recursos entre la Nación y las provincias. (Corresponde al Artículo 75 inc. 2).")] := by decide +kernel

def t7 : Article where
  id := "DT 7"
  title := "Disposición Transitoria 7ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Séptima. El Congreso ejercerá en la ciudad de Buenos Aires mientras sea capital de la Nación las atribuciones legislativas que conserve con arreglo al Artículo 129. (Corresponde al Artículo 75 inc. 30)."⟩
  ]
  today := some law!"Séptima. El Congreso ejercerá en la ciudad de Buenos Aires mientras sea capital de la Nación las atribuciones legislativas que conserve con arreglo al Artículo 129. (Corresponde al Artículo 75 inc. 30)."

theorem t7_ok : t7.ok = true := by decide +kernel
theorem t7_accounted : t7.accounted = true := by decide +kernel
theorem t7_snapshots : t7.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Séptima. El Congreso ejercerá en la ciudad de Buenos Aires mientras sea capital de la Nación las atribuciones legislativas que conserve con arreglo al Artículo 129. (Corresponde al Artículo 75 inc. 30).")] := by decide +kernel

def t8 : Article where
  id := "DT 8"
  title := "Disposición Transitoria 8ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Octava. La legislación delegada preexistente que no contenga plazo establecido para su ejercicio caducará a los cinco años de la vigencia de esta disposición excepto aquella que el Congreso de la Nación ratifique expresamente por una nueva ley. (Corresponde al Artículo 76)."⟩
  ]
  today := some law!"Octava. La legislación delegada preexistente que no contenga plazo establecido para su ejercicio caducará a los cinco años de la vigencia de esta disposición excepto aquella que el Congreso de la Nación ratifique expresamente por una nueva ley. (Corresponde al Artículo 76)."

theorem t8_ok : t8.ok = true := by decide +kernel
theorem t8_accounted : t8.accounted = true := by decide +kernel
theorem t8_snapshots : t8.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Octava. La legislación delegada preexistente que no contenga plazo establecido para su ejercicio caducará a los cinco años de la vigencia de esta disposición excepto aquella que el Congreso de la Nación ratifique expresamente por una nueva ley. (Corresponde al Artículo 76).")] := by decide +kernel

def t9 : Article where
  id := "DT 9"
  title := "Disposición Transitoria 9ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Novena. El mandato del presidente en ejercicio al momento de sancionarse esta reforma deberá ser considerado como primer período. (Corresponde al Artículo 90)"⟩
  ]
  today := some law!"Novena. El mandato del presidente en ejercicio al momento de sancionarse esta reforma deberá ser considerado como primer período. (Corresponde al Artículo 90)"

theorem t9_ok : t9.ok = true := by decide +kernel
theorem t9_accounted : t9.accounted = true := by decide +kernel
theorem t9_snapshots : t9.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Novena. El mandato del presidente en ejercicio al momento de sancionarse esta reforma deberá ser considerado como primer período. (Corresponde al Artículo 90)")] := by decide +kernel

def t10 : Article where
  id := "DT 10"
  title := "Disposición Transitoria 10ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Décima. El mandato del Presidente de la Nación que asuma su cargo el 8 de julio de 1995 se extinguirá el 10 de diciembre de 1999. (Corresponde al Artículo 90)"⟩
  ]
  today := some law!"Décima. El mandato del Presidente de la Nación que asuma su cargo el 8 de julio de 1995 se extinguirá el 10 de diciembre de 1999. (Corresponde al Artículo 90)"

theorem t10_ok : t10.ok = true := by decide +kernel
theorem t10_accounted : t10.accounted = true := by decide +kernel
theorem t10_snapshots : t10.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Décima. El mandato del Presidente de la Nación que asuma su cargo el 8 de julio de 1995 se extinguirá el 10 de diciembre de 1999. (Corresponde al Artículo 90)")] := by decide +kernel

def t11 : Article where
  id := "DT 11"
  title := "Disposición Transitoria 11ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Undécimo. La caducidad de los nombramientos y la duración limitada previstas en el Artículo 99 inc. 4 entrarán en vigencia a los cinco años de la sanción de esta reforma constitucional. (Corresponde al Artículo 99 inc. 4)"⟩
  ]
  today := some law!"Undécimo. La caducidad de los nombramientos y la duración limitada previstas en el Artículo 99 inc. 4 entrarán en vigencia a los cinco años de la sanción de esta reforma constitucional. (Corresponde al Artículo 99 inc. 4)"

theorem t11_ok : t11.ok = true := by decide +kernel
theorem t11_accounted : t11.accounted = true := by decide +kernel
theorem t11_snapshots : t11.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Undécimo. La caducidad de los nombramientos y la duración limitada previstas en el Artículo 99 inc. 4 entrarán en vigencia a los cinco años de la sanción de esta reforma constitucional. (Corresponde al Artículo 99 inc. 4)")] := by decide +kernel

def t12 : Article where
  id := "DT 12"
  title := "Disposición Transitoria 12ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Duodécima. Las prescripciones establecidas en los arts. 100 y 101 del capítulo cuarto de la sección segunda de la segunda parte de esta Constitución referidas al jefe de gabinete de ministros, entrarán en vigencia el 8 de julio de 1995. El jefe de gabinete de ministros será designado por primera vez el 8 de julio de 1995 hasta esa fecha sus facultades serán ejercitadas por el Presidente de la República. (Corresponde a los arts. 99 inc. 7, 100 y 101.)"⟩
  ]
  today := some law!"Duodécima. Las prescripciones establecidas en los arts. 100 y 101 del capítulo cuarto de la sección segunda de la segunda parte de esta Constitución referidas al jefe de gabinete de ministros, entrarán en vigencia el 8 de julio de 1995. El jefe de gabinete de ministros será designado por primera vez el 8 de julio de 1995 hasta esa fecha sus facultades serán ejercitadas por el Presidente de la República. (Corresponde a los arts. 99 inc. 7, 100 y 101.)"

theorem t12_ok : t12.ok = true := by decide +kernel
theorem t12_accounted : t12.accounted = true := by decide +kernel
theorem t12_snapshots : t12.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Duodécima. Las prescripciones establecidas en los arts. 100 y 101 del capítulo cuarto de la sección segunda de la segunda parte de esta Constitución referidas al jefe de gabinete de ministros, entrarán en vigencia el 8 de julio de 1995. El jefe de gabinete de ministros será designado por primera vez el 8 de julio de 1995 hasta esa fecha sus facultades serán ejercitadas por el Presidente de la República. (Corresponde a los arts. 99 inc. 7, 100 y 101.)")] := by decide +kernel

def t13 : Article where
  id := "DT 13"
  title := "Disposición Transitoria 13ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Decimotercera. A partir de los trescientos sesenta días de la vigencia de esta reforma los magistrados inferiores solamente podrán ser designados por el procedimiento previsto en la presente Constitución. Hasta tanto se aplicará el sistema vigente con anterioridad. (Corresponde al Artículo 114)"⟩
  ]
  today := some law!"Decimotercera. A partir de los trescientos sesenta días de la vigencia de esta reforma los magistrados inferiores solamente podrán ser designados por el procedimiento previsto en la presente Constitución. Hasta tanto se aplicará el sistema vigente con anterioridad. (Corresponde al Artículo 114)"

theorem t13_ok : t13.ok = true := by decide +kernel
theorem t13_accounted : t13.accounted = true := by decide +kernel
theorem t13_snapshots : t13.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Decimotercera. A partir de los trescientos sesenta días de la vigencia de esta reforma los magistrados inferiores solamente podrán ser designados por el procedimiento previsto en la presente Constitución. Hasta tanto se aplicará el sistema vigente con anterioridad. (Corresponde al Artículo 114)")] := by decide +kernel

def t14 : Article where
  id := "DT 14"
  title := "Disposición Transitoria 14ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Decimocuarta. Las causas en trámite ante la Cámara de Diputados al momento de instalarse el Consejo de la Magistratura, les serán remitidas a efectos del inc. 5 del Artículo 114. Las ingresadas en el Senado continuarán allí hasta su terminación. (Corresponde al Artículo 115)"⟩
  ]
  today := some law!"Decimocuarta. Las causas en trámite ante la Cámara de Diputados al momento de instalarse el Consejo de la Magistratura, les serán remitidas a efectos del inc. 5 del Artículo 114. Las ingresadas en el Senado continuarán allí hasta su terminación. (Corresponde al Artículo 115)"

theorem t14_ok : t14.ok = true := by decide +kernel
theorem t14_accounted : t14.accounted = true := by decide +kernel
theorem t14_snapshots : t14.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Decimocuarta. Las causas en trámite ante la Cámara de Diputados al momento de instalarse el Consejo de la Magistratura, les serán remitidas a efectos del inc. 5 del Artículo 114. Las ingresadas en el Senado continuarán allí hasta su terminación. (Corresponde al Artículo 115)")] := by decide +kernel

def t15 : Article where
  id := "DT 15"
  title := "Disposición Transitoria 15ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Decimoquinta. Hasta tanto se constituyan los poderes que surjan del nuevo régimen de autonomía de la ciudad de Buenos Aires, el Congreso ejercerá una legislación exclusiva sobre su territorio, en los mismos términos que hasta la sanción de la presente. El jefe de Gobierno será elegido durante el año mil novecientos noventa y cinco. La ley prevista en los párrafos segundo y tercero del Artículo 129, deberá ser sancionada dentro del plazo de doscientos setenta días a partir de la vigencia de esta Constitución Hasta tanto se haya dictado el Estatuto Organizativo la designación y remoción de los jueces de la ciudad de Buenos Aires se regirá por las disposiciones de los arts. 114 y 115 de esta Constitución. (Corresponde al Artículo 129)"⟩
  ]
  today := some law!"Decimoquinta. Hasta tanto se constituyan los poderes que surjan del nuevo régimen de autonomía de la ciudad de Buenos Aires, el Congreso ejercerá una legislación exclusiva sobre su territorio, en los mismos términos que hasta la sanción de la presente. El jefe de Gobierno será elegido durante el año mil novecientos noventa y cinco. La ley prevista en los párrafos segundo y tercero del Artículo 129, deberá ser sancionada dentro del plazo de doscientos setenta días a partir de la vigencia de esta Constitución Hasta tanto se haya dictado el Estatuto Organizativo la designación y remoción de los jueces de la ciudad de Buenos Aires se regirá por las disposiciones de los arts. 114 y 115 de esta Constitución. (Corresponde al Artículo 129)"

theorem t15_ok : t15.ok = true := by decide +kernel
theorem t15_accounted : t15.accounted = true := by decide +kernel
theorem t15_snapshots : t15.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Decimoquinta. Hasta tanto se constituyan los poderes que surjan del nuevo régimen de autonomía de la ciudad de Buenos Aires, el Congreso ejercerá una legislación exclusiva sobre su territorio, en los mismos términos que hasta la sanción de la presente. El jefe de Gobierno será elegido durante el año mil novecientos noventa y cinco. La ley prevista en los párrafos segundo y tercero del Artículo 129, deberá ser sancionada dentro del plazo de doscientos setenta días a partir de la vigencia de esta Constitución Hasta tanto se haya dictado el Estatuto Organizativo la designación y remoción de los jueces de la ciudad de Buenos Aires se regirá por las disposiciones de los arts. 114 y 115 de esta Constitución. (Corresponde al Artículo 129)")] := by decide +kernel

def t16 : Article where
  id := "DT 16"
  title := "Disposición Transitoria 16ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Decimosexta. Esta reforma entra en vigencia al día siguiente de su publicación. Los miembros de la Convención Constituyente, el presidente de la Nación Argentina, los presidentes de las Cámaras Legislativas y el presidente de la Corte Suprema de Justicia prestan juramento en un mismo acto el día 24 de agosto de 1994, en el Palacio San José, Concepción del Uruguay, provincia de Entre Ríos. Cada poder del Estado y las autoridades provinciales y municipales disponen lo necesario para que sus miembros y funcionarios juren esta Constitución"⟩
  ]
  today := some law!"Decimosexta. Esta reforma entra en vigencia al día siguiente de su publicación. Los miembros de la Convención Constituyente, el presidente de la Nación Argentina, los presidentes de las Cámaras Legislativas y el presidente de la Corte Suprema de Justicia prestan juramento en un mismo acto el día 24 de agosto de 1994, en el Palacio San José, Concepción del Uruguay, provincia de Entre Ríos. Cada poder del Estado y las autoridades provinciales y municipales disponen lo necesario para que sus miembros y funcionarios juren esta Constitución"

theorem t16_ok : t16.ok = true := by decide +kernel
theorem t16_accounted : t16.accounted = true := by decide +kernel
theorem t16_snapshots : t16.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Decimosexta. Esta reforma entra en vigencia al día siguiente de su publicación. Los miembros de la Convención Constituyente, el presidente de la Nación Argentina, los presidentes de las Cámaras Legislativas y el presidente de la Corte Suprema de Justicia prestan juramento en un mismo acto el día 24 de agosto de 1994, en el Palacio San José, Concepción del Uruguay, provincia de Entre Ríos. Cada poder del Estado y las autoridades provinciales y municipales disponen lo necesario para que sus miembros y funcionarios juren esta Constitución")] := by decide +kernel

def t17 : Article where
  id := "DT 17"
  title := "Disposición Transitoria 17ª"
  chapter := "Disposiciones Transitorias"
  adopted := none
  edits := [
    ⟨.convencion 1994, "1994", 19940822, .create law!"Decimoséptima. El texto constitucional ordenado, sancionado por esta Convención Constituyente, reemplaza al hasta ahora vigente."⟩
  ]
  today := some law!"Decimoséptima. El texto constitucional ordenado, sancionado por esta Convención Constituyente, reemplaza al hasta ahora vigente."

theorem t17_ok : t17.ok = true := by decide +kernel
theorem t17_accounted : t17.accounted = true := by decide +kernel
theorem t17_snapshots : t17.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some none,
    some (some law!"Decimoséptima. El texto constitucional ordenado, sancionado por esta Convención Constituyente, reemplaza al hasta ahora vigente.")] := by decide +kernel

def transitorias : List Article := [t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, t15, t16, t17]

end ArgLean
