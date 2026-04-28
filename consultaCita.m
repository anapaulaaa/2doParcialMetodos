function resultado = consultaCita()

conn = mysql("mysql2026","root","AnapauLa0308/");

query = ['SELECT ID_CITA_MEDICA_01, MONTO_CITA_01, CANTIDAD_PERSONAS_01 ' ...
         'FROM citas_medicas.cita_medica_01 WHERE ESTADO_01=1 ORDER BY ID_CITA_MEDICA_01 DESC'];

data = fetch(conn,query);

close(conn)
clear conn query

if isstruct(data)
    resultado = struct2table(data);
elseif iscell(data)
    resultado = cell2table(data);
else
    resultado = data;
end

end