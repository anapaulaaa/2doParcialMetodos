function insertarCita(monto,cantidad)

conexion = mysql("mysql2026","root","AnapauLa0308/");

query = sprintf(['INSERT INTO citas_medicas.cita_medica_01 ' ...
'(ESTADO_01,MONTO_CITA_01,CANTIDAD_PERSONAS_01) ' ...
'VALUES (%d,%.2f,%d);'], ...
1,monto,cantidad);

execute(conexion,query)
close(conexion)
clear conexion query

end