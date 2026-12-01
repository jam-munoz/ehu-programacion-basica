package datos is

	type Nodo;
	type Lista is access Nodo;
	type Nodo is
		record
			Info : Integer;
			Next  : Lista;
		end record;

end datos;
