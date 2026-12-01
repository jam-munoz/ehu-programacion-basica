with datos, Ada.Text_Io;
use datos, Ada.Text_Io;

procedure eliminar_primera_aparicion (
      L   : in out Lista;
      Num : in     Integer ) is
	-- Pre:
	-- Post: se ha eliminado de L la primera aparicion de Num
	--       en caso de que Num no estuviera en L se escribiria un mensaje
	p: Lista := L;
	trail: Lista := null;
begin
	while p /= null and then num /= p.Info loop
		trail := p;
		p := p.next;
	end loop;

	if p = null then
		Put_Line("No se ha encontrado el numero");
	elsif trail = null then
		L := L.next;
	else
		trail.next := p.next;
	end if;
end eliminar_primera_aparicion;
