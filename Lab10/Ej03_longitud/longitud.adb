with datos; use datos;

function longitud ( L : Lista ) return Natural is
  -- pre: ??? Escribe la precondicion!!!
  -- post: ??? Escribe la postcondicion!!!
	cuantos: Integer := 0;
	p: Lista := L;
begin
	while p /= null loop
		cuantos := cuantos + 1;
		p := p.next;
	end loop;
	return cuantos;
end longitud;
