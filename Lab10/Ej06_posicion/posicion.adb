with datos; use datos;

function posicion (
      L   : Lista;
      Num : Integer ) return Natural is
   -- pre:  la lista L  no tiene elementos repetidos
   -- post: el resultado es la posicion de la primera aparicion de Num,
   --       en el caso de que Num pertenezca a L; y cero en otro caso
	p: Lista := L;
	encontrado: Boolean := False;
	pos: Integer := 1;
begin
	while not encontrado and then p /= null loop
		if p.Info = Num then
			encontrado := True;
		else
			p := p.next;
			pos := pos + 1;
		end if;
	end loop;
	if not encontrado then
		pos := 0;
	end if;
	return pos;
end posicion;


