import ArgLean.Kernel.Syntax
import ArgLean.Kernel.History

namespace ArgLean

def dt1949_1 : Article where
  id := "DT 1949 1"
  title := "Disposición Transitoria de 1949, 1ª"
  chapter := "Disposiciones Transitorias de 1949"
  adopted := none
  edits := [
    ⟨.convencion 1949, "1949", 19490311, .create law!"Primera: Hasta tanto el Congreso sancione la ley orgánica de los ministerios, el despacho de los negocios de la Nación estará a cargo de los siguientes departamentos: Relaciones Exteriores; Defensa Nacional; Ejército; Marina; Aeronáutica; Economía; Hacienda; Finanzas; Obras Públicas; Agricultura; Industria y Comercio; Trabajo y Previsión; Transportes; Interior; Justicia; Educación; Salud Pública; Comunicaciones; Asuntos Políticos; Asuntos Técnicos."⟩,
    ⟨.proclama 1956, "1956", 19560427, .omit⟩
  ]
  today := none

theorem dt1949_1_ok : dt1949_1.ok = true := by decide +kernel
theorem dt1949_1_accounted : dt1949_1.accounted = true := by decide +kernel
theorem dt1949_1_snapshots : dt1949_1.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some (some law!"Primera: Hasta tanto el Congreso sancione la ley orgánica de los ministerios, el despacho de los negocios de la Nación estará a cargo de los siguientes departamentos: Relaciones Exteriores; Defensa Nacional; Ejército; Marina; Aeronáutica; Economía; Hacienda; Finanzas; Obras Públicas; Agricultura; Industria y Comercio; Trabajo y Previsión; Transportes; Interior; Justicia; Educación; Salud Pública; Comunicaciones; Asuntos Políticos; Asuntos Técnicos."),
    some none,
    some none,
    some none] := by decide +kernel

def dt1949_2 : Article where
  id := "DT 1949 2"
  title := "Disposición Transitoria de 1949, 2ª"
  chapter := "Disposiciones Transitorias de 1949"
  adopted := none
  edits := [
    ⟨.convencion 1949, "1949", 19490311, .create law!"Segunda: Esta Constitución entrará en vigencia a partir de la fecha de su publicación en el Diario de Sesiones."⟩,
    ⟨.proclama 1956, "1956", 19560427, .omit⟩
  ]
  today := none

theorem dt1949_2_ok : dt1949_2.ok = true := by decide +kernel
theorem dt1949_2_accounted : dt1949_2.accounted = true := by decide +kernel
theorem dt1949_2_snapshots : dt1949_2.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some (some law!"Segunda: Esta Constitución entrará en vigencia a partir de la fecha de su publicación en el Diario de Sesiones."),
    some none,
    some none,
    some none] := by decide +kernel

def dt1949_3 : Article where
  id := "DT 1949 3"
  title := "Disposición Transitoria de 1949, 3ª"
  chapter := "Disposiciones Transitorias de 1949"
  adopted := none
  edits := [
    ⟨.convencion 1949, "1949", 19490311, .create law!"Tercera: El presidente de la Nación jurará ante la Convención Nacional Constituyente cumplir y hacer cumplir esta Constitución. Los presidentes de las cámaras legislativas jurarán esta Constitución ante los cuerpos respectivos en la primera sesión preparatoria del período legislativo siguiente a la sanción de aquélla, y los miembros de cada cuerpo ante su presidente. El juramento que prescribe el artículo 32 de la Constitución deberá ser prestado por todo ciudadano que se halle actualmente en el ejercicio de úna función pública. La falta de cumplimiento del juramento a que se refiere el presente artículo hará cesar inmediatamente a aquel que se negara a hacerlo en el desempeño de su mandato, función o empleo."⟩,
    ⟨.proclama 1956, "1956", 19560427, .omit⟩
  ]
  today := none

theorem dt1949_3_ok : dt1949_3.ok = true := by decide +kernel
theorem dt1949_3_accounted : dt1949_3.accounted = true := by decide +kernel
theorem dt1949_3_snapshots : dt1949_3.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some (some law!"Tercera: El presidente de la Nación jurará ante la Convención Nacional Constituyente cumplir y hacer cumplir esta Constitución. Los presidentes de las cámaras legislativas jurarán esta Constitución ante los cuerpos respectivos en la primera sesión preparatoria del período legislativo siguiente a la sanción de aquélla, y los miembros de cada cuerpo ante su presidente. El juramento que prescribe el artículo 32 de la Constitución deberá ser prestado por todo ciudadano que se halle actualmente en el ejercicio de úna función pública. La falta de cumplimiento del juramento a que se refiere el presente artículo hará cesar inmediatamente a aquel que se negara a hacerlo en el desempeño de su mandato, función o empleo."),
    some none,
    some none,
    some none] := by decide +kernel

def dt1949_4 : Article where
  id := "DT 1949 4"
  title := "Disposición Transitoria de 1949, 4ª"
  chapter := "Disposiciones Transitorias de 1949"
  adopted := none
  edits := [
    ⟨.convencion 1949, "1949", 19490311, .create law!"Cuarta: Durante el primer período legislativo siguiente a la sanción de la presente disposición, deberá solicitarse nuevamente el acuerdo del Senado a que se refieren los incisos 5 y 10 del artículo 83 de la Constitución Nacional y las leyes especiales que exijan igual requisito."⟩,
    ⟨.proclama 1956, "1956", 19560427, .omit⟩
  ]
  today := none

theorem dt1949_4_ok : dt1949_4.ok = true := by decide +kernel
theorem dt1949_4_accounted : dt1949_4.accounted = true := by decide +kernel
theorem dt1949_4_snapshots : dt1949_4.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some (some law!"Cuarta: Durante el primer período legislativo siguiente a la sanción de la presente disposición, deberá solicitarse nuevamente el acuerdo del Senado a que se refieren los incisos 5 y 10 del artículo 83 de la Constitución Nacional y las leyes especiales que exijan igual requisito."),
    some none,
    some none,
    some none] := by decide +kernel

def dt1949_5 : Article where
  id := "DT 1949 5"
  title := "Disposición Transitoria de 1949, 5ª"
  chapter := "Disposiciones Transitorias de 1949"
  adopted := none
  edits := [
    ⟨.convencion 1949, "1949", 19490311, .create law!"Quinta: Autorízase por esta única vez a las Legislaturas provinciales para reformar totalmente sus constituciones respectivas, con el fin de adaptarlas a los principios, declaraciones, derechos y garantías consagrados en esta Constitución. A tal efecto, en las provincias con poder legislativo bicameral, ambas Cámaras reunidas constituirán la Asamblea Constituyente, la que procederá a elegir sus autoridades propias y a tomar sus decisiones por mayoría absoluta. La reforma de las constituciones provinciales deberá efectuarse en el plazo de noventa días a contar de la sanción presente, con la excepción de aquellas provincias cuyo poder legislativo no se halle constituido, caso en el cual el plazo se computará a partir de la fecha de su constitución."⟩,
    ⟨.proclama 1956, "1956", 19560427, .omit⟩
  ]
  today := none

theorem dt1949_5_ok : dt1949_5.ok = true := by decide +kernel
theorem dt1949_5_accounted : dt1949_5.accounted = true := by decide +kernel
theorem dt1949_5_snapshots : dt1949_5.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some (some law!"Quinta: Autorízase por esta única vez a las Legislaturas provinciales para reformar totalmente sus constituciones respectivas, con el fin de adaptarlas a los principios, declaraciones, derechos y garantías consagrados en esta Constitución. A tal efecto, en las provincias con poder legislativo bicameral, ambas Cámaras reunidas constituirán la Asamblea Constituyente, la que procederá a elegir sus autoridades propias y a tomar sus decisiones por mayoría absoluta. La reforma de las constituciones provinciales deberá efectuarse en el plazo de noventa días a contar de la sanción presente, con la excepción de aquellas provincias cuyo poder legislativo no se halle constituido, caso en el cual el plazo se computará a partir de la fecha de su constitución."),
    some none,
    some none,
    some none] := by decide +kernel

def dt1949_6 : Article where
  id := "DT 1949 6"
  title := "Disposición Transitoria de 1949, 6ª"
  chapter := "Disposiciones Transitorias de 1949"
  adopted := none
  edits := [
    ⟨.convencion 1949, "1949", 19490311, .create law!"Sexta: A los efectos de unificar los mandatos legislativos cuya duración regla esta Constitución, dispónese que los mandatos de los senadores y diputados nacionales en ejercicio caducarán el 30 de abril de 1952. El mandato de los senadores cuya elección se efectúe para llenar las vacantes de los que concluyen el 30 de abril de 1949, expirará asimismo el 30 de abril de 1952. La elección correspondiente deberá realizarse por el procedimiento de elección por las legislaturas, que establecía el artículo 46 de la Constitución."⟩,
    ⟨.proclama 1956, "1956", 19560427, .omit⟩
  ]
  today := none

theorem dt1949_6_ok : dt1949_6.ok = true := by decide +kernel
theorem dt1949_6_accounted : dt1949_6.accounted = true := by decide +kernel
theorem dt1949_6_snapshots : dt1949_6.snapshots = [
    some none,
    some none,
    some none,
    some none,
    some (some law!"Sexta: A los efectos de unificar los mandatos legislativos cuya duración regla esta Constitución, dispónese que los mandatos de los senadores y diputados nacionales en ejercicio caducarán el 30 de abril de 1952. El mandato de los senadores cuya elección se efectúe para llenar las vacantes de los que concluyen el 30 de abril de 1949, expirará asimismo el 30 de abril de 1952. La elección correspondiente deberá realizarse por el procedimiento de elección por las legislaturas, que establecía el artículo 46 de la Constitución."),
    some none,
    some none,
    some none] := by decide +kernel

def transitorias1949 : List Article := [dt1949_1, dt1949_2, dt1949_3, dt1949_4, dt1949_5, dt1949_6]

end ArgLean
