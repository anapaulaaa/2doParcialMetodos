function modificarCita(id,monto,cantidad)

conexion = mysql("mysql2026","root","AnapauLa0308/");

query = sprintf(['UPDATE citas_medicas.cita_medica_01 SET ' ...
'MONTO_CITA_01=%.2f, CANTIDAD_PERSONAS_01=%d ' ...
'WHERE ID_CITA_MEDICA_01=%d;'], ...
monto,cantidad,id);

execute(conexion,query)
close(conexion)
clear conexion query

end