with datos; use datos;

function media ( L : in Lista ) return Float is
   -- pre:  ??? Escribe la precondicion!!!
   -- post: ??? Escribe la postcondicion!!!
	suma: Float := 0.0;
	cuantos: Float := 0.0;
	p: Lista := L;
begin
	while p /= null loop
		suma := suma + Float(p.info);
		cuantos := cuantos + 1.0;
		p := p.next;
	end loop;
	if cuantos = 0.0 then
		suma := 0.0;
		cuantos := 1.0;
	end if;
	return suma / cuantos;
end media;
