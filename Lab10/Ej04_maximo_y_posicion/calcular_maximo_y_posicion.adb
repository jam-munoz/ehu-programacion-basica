with datos; use datos;

procedure calcular_maximo_y_posicion(L: in Lista; Max, Pos_Max: out Integer) is
   -- pre:
   -- post: Max contendra el mayor valor de L y Pos_Max su posicion
   --       Si L es vacia entonces Pos_Max vale cero
	p: Lista := L;
	pos: Integer := 2;
begin
	if p = null then
		Pos_Max := 0;
	else
		Max := p.Info;
		Pos_Max := 1;
		p := p.next;
	end if;
	while p /= null loop
		if p.Info > Max then
			Max := p.Info;
			Pos_Max := pos;
		end if;
		pos := pos + 1;
		p := p.next;
	end loop;
end calcular_maximo_y_posicion;
