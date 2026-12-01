with datos; use datos;

procedure insertar_al_final (
      L   : in out Lista;
      Num : in     Integer ) is
   -- pre:
   -- post: se ha insertado Num al final de L
	p: Lista := L;
	new_node: Lista;
begin
	new_node := new Nodo;
	new_node.info := Num;
	new_node.next := null;

	if L = null then
		L := new_node;
	else
		while p.next /= null loop
			p := p.next;
		end loop;
		p.next := new_node;
	end if;
end insertar_al_final;

