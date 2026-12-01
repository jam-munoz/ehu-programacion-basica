with datos; use datos;

function interseccion(L1, L2: in Lista) return Lista is
   -- pre: L1 no tiene elementos repetidos.
   --      L2 no tiene elementos repetidos.
   -- post: la lista que se devuelve contiene los elementos que estan en L1 y L2,
   --       es decir, la interseccion de L1 y L2
	L3: Lista := null;
	tail: Lista := null;
	p1: Lista := L1;
	p2: Lista;
	new_node: Lista;
begin
	while p1 /= null loop
		p2 := L2;
		while p2 /= null loop
			if p1.info = p2.info then
				new_node := new Nodo;
				new_node.info := p1.info;
				new_node.next := null;
				if L3 = null then
					tail := new_node;
					L3 := tail;
				else
					tail.next := new_node;
					tail := tail.next;
				end if;
			end if;
			p2 := p2.next;
		end loop;
		p1 := p1.next;
	end loop;
	return L3;
end interseccion;
