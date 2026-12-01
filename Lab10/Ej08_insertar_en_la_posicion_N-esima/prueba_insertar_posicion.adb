with Ada.Text_Io, datos;
with crear_lista_vacia, insertar_al_comienzo, escribir, insertar_posicion;
use Ada.Text_Io, datos;

procedure prueba_insertar_posicion is

   Lis : Lista; -- variable del programa principal

   procedure pedir_return is
   begin
      put_line("pulsa return para continuar ");
      skip_line;
   end pedir_return;

begin -- programa principal
   -- Casos de prueba:

   put_line("Programa de prueba: ");
   put_line("*********");

   crear_lista_vacia(Lis);
   put_line("Caso de prueba 1: Insertar en la lista vacia ");
   insertar_posicion(Lis, 2, 5);
   put_line("Ahora deberia escribir la lista <5>");
   escribir(Lis);
   new_line;
   new_line;
   pedir_return;

   crear_lista_vacia(Lis);
   insertar_al_comienzo(Lis, 4);
   insertar_al_comienzo(Lis, 9);
   insertar_al_comienzo(Lis, 7);
   insertar_al_comienzo(Lis, 5);
   put_line("Caso de prueba 2.1: valor que no esta en la lista.");
   put_line("Llamada a: Insertar_Primera_Aparicion(Lis, 8)");
   put_line("La lista inicial contiene ");
   escribir(Lis);
   insertar_posicion(Lis, 1, 8);
   put_line("Ahora deberia escribir la lista <8, 5, 7, 9, 4> ");
   escribir(Lis);
   new_line;
   new_line;
   pedir_return;

   crear_lista_vacia(Lis);
   insertar_al_comienzo(Lis, 8);
   put_line("Caso de prueba 2.2.1: Valor que si esta en la lista. ");
   put_line("Lista de un solo elemento");
   put_line("Llamada a: Insertar_Primera_Aparicion(Lis, 8)");
   put_line("La lista inicial contiene ");
   escribir(Lis);
   insertar_posicion(Lis, 2, 0);
   put_line("Ahora deberia escribir la lista <8, 0> ");
   escribir(Lis);
   new_line;
   new_line;
   pedir_return;

   crear_lista_vacia(Lis);
   insertar_al_comienzo(Lis, 8);
   insertar_al_comienzo(Lis, 10);
   insertar_al_comienzo(Lis, 12);
   put_line("Caso de prueba 2.2.2: Valor que si esta en la lista.");
   put_line("    Lista con mas de un elemento. Insertar en medio.");
   put_line("Llamada a: Insertar_Primera_Aparicion(Lis, 10)");
   put_line("La lista inicial contiene ");
   escribir(Lis);
   insertar_posicion(Lis, 2, 5);
   put_line("Ahora deberia escribir la lista <12, 5, 10, 8> ");
   escribir(Lis);
   new_line;
   new_line;
   pedir_return;

   crear_lista_vacia(Lis);
   insertar_al_comienzo(Lis, 12);
   insertar_al_comienzo(Lis, 10);
   insertar_al_comienzo(Lis, 8);
   put_line("Caso de prueba 2.2.3: Valor que si esta en la lista.");
   put_line("   Lista con mas de un elemento. Insertar el anteultimo.");
   put_line("Llamada a: Insertar_Primera_Aparicion(Lis, 12)");
   put_line("La lista inicial contiene ");
   escribir(Lis);
   insertar_posicion(Lis, 3, 5);
   put_line("Ahora deberia escribir la lista <8, 10, 5, 12> ");
   escribir(Lis);
   new_line;
   new_line;
   pedir_return;

   put_line("Se acabo la prueba. Agur ");

end prueba_insertar_posicion;
