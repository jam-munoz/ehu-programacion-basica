with datos; use datos;

procedure posicion_lista_ordenada (
      L    :        Lista;
      Num  :        Integer;
      Esta :    out Boolean;
      Pos  :    out Natural  ) is
   -- pre: L esta ordenada, con sus valores de menor a mayor
   -- post: Esta valdra true si Num pertenece a L y false si no
   --       Pos es la posicion de la primera aparicion de Num,
   --       en caso de que Num pertenezca a L, y si no
   --       sera la posicion en que deberia colocarse Num
	p: Lista := L;
begin
	Esta := False;
	Pos := 1;
	while not Esta and then p /= null and then p.Info <= num loop
		if num = p.info then
			Esta := True;
		else
			Pos := pos + 1;
			p := p.next;
		end if;
	end loop;
end posicion_lista_ordenada;
