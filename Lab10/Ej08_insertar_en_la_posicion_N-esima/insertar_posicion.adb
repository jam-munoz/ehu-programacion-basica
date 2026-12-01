with datos, Ada.Text_Io;
use datos, Ada.Text_Io;

procedure insertar_posicion(L: in out Lista; P, E: Integer) is
	ptr: Lista := L;
	trail: Lista := null;
	pos: Integer := 1;
	new_node: Lista;
begin
	new_node := new Nodo;
	new_node.info := E;
	new_node.next := null;

	while ptr /= null and then pos < P loop
		pos := pos + 1;
		trail := ptr;
		ptr := ptr.next;
	end loop;
	if trail = null then
		new_node.next := L;
		L := new_node;
	else
		trail.next := new_node;
		new_node.next := ptr;
	end if;
end insertar_posicion;
