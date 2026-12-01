with datos; use datos;
with eliminar_aparicion;

procedure eliminar_todas_las_apariciones (
      L   : in out Lista;
      Num : in     Integer ) is
   -- Pre:
   -- Post: se han eliminado de L todas las apariciones de Num
	p: Lista := L;
	trail: Lista := null;
	aparece: Boolean := True;
begin
	while aparece loop
		aparece := eliminar_aparicion(L, Num);
	end loop;
end eliminar_todas_las_apariciones;

