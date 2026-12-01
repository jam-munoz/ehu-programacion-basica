with datos, Ada.Text_Io;
use datos, Ada.Text_Io;

procedure mover_posicion(L: in out Lista; N: Integer) is
	p1: Lista := L;
	p2: Lista := null;
	pos: Integer := 1;
begin
	if L /= null and then N > 0 then
		while P1.next /= null and then Pos < N loop
			P1 := P1.next;
			Pos := Pos + 1;
		end loop;

		if P1.next /= null then
			P2 := P1.next;
			P1.next := null;
			P1 := L;
			L := P2;
			while P2.next /= null loop
				P2 := P2.next;
			end loop;
			P2.next := P1;
		end if;
	end if;
end mover_posicion;
