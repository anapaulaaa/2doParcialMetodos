function anularCita(id)

conexion = mysql("mysql2026","root","AnapauLa0308/");

query = sprintf('UPDATE citas_medicas.cita_medica_01 SET ESTADO_01=0 WHERE ID_CITA_MEDICA_01=%d;', id);

execute(conexion,query)
close(conexion)
clear conexion query

end