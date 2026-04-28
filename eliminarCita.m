function eliminarCita(id)

conexion = mysql("mysql2026","root","AnapauLa0308/");

query = sprintf('DELETE FROM citas_medicas.cita_medica_01 WHERE ID_CITA_MEDICA_01=%d;', id);

execute(conexion,query)
close(conexion)
clear conexion query

end