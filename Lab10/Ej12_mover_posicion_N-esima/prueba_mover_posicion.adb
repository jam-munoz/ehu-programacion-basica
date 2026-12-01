with Ada.Text_IO, datos;
with crear_lista_vacia, insertar_al_comienzo, escribir, mover_posicion;
use Ada.Text_IO, datos;

procedure Prueba_Mover_Posicion is

   Lis : Lista;

   procedure Pedir_Return is
   begin
      Put_Line ("pulsa return para continuar ");
      Skip_Line;
   end Pedir_Return;

   procedure Mostrar (Etiqueta : String) is
   begin
      Put_Line (Etiqueta);
      Escribir (Lis);
      New_Line;
   end Mostrar;

begin
   Put_Line ("Programa de prueba: Mover_Posicion (rotacion a la izquierda)");
   Put_Line ("***********************************************************");
   New_Line;

   -- Caso 1: N < longitud, rotacion tipica
   Crear_Lista_Vacia (Lis);
   Insertar_Al_Comienzo (Lis, 4);
   Insertar_Al_Comienzo (Lis, 9);
   Insertar_Al_Comienzo (Lis, 7);
   Insertar_Al_Comienzo (Lis, 5);
   Put_Line ("Caso 1: rotar [5, 7, 9, 4] por N = 2");
   Mostrar ("Antes:  ");
   Mover_Posicion (Lis, 2);
   Mostrar ("Despues (esperado [9, 4, 5, 7]): ");
   Pedir_Return;

   -- Caso 2: N = 1
   Crear_Lista_Vacia (Lis);
   Insertar_Al_Comienzo (Lis, 3);
   Insertar_Al_Comienzo (Lis, 2);
   Insertar_Al_Comienzo (Lis, 1);
   Put_Line ("Caso 2: rotar [1, 2, 3] por N = 1");
   Mostrar ("Antes:  ");
   Mover_Posicion (Lis, 1);
   Mostrar ("Despues (esperado [2, 3, 1]): ");
   Pedir_Return;

   -- Caso 3: N = longitud (rotar por la longitud = identidad)
   Crear_Lista_Vacia (Lis);
   Insertar_Al_Comienzo (Lis, 3);
   Insertar_Al_Comienzo (Lis, 2);
   Insertar_Al_Comienzo (Lis, 1);
   Put_Line ("Caso 3: rotar [1, 2, 3] por N = 3 (identidad)");
   Mostrar ("Antes:  ");
   Mover_Posicion (Lis, 3);
   Mostrar ("Despues (esperado [1, 2, 3]): ");
   Pedir_Return;

   -- Caso 4: N > longitud (no-op)
   Crear_Lista_Vacia (Lis);
   Insertar_Al_Comienzo (Lis, 3);
   Insertar_Al_Comienzo (Lis, 2);
   Insertar_Al_Comienzo (Lis, 1);
   Put_Line ("Caso 4: rotar [1, 2, 3] por N = 7 (no-op)");
   Mostrar ("Antes:  ");
   Mover_Posicion (Lis, 7);
   Mostrar ("Despues (esperado [1, 2, 3]): ");
   Pedir_Return;

   -- Caso 5: N = 0 (no-op)
   Crear_Lista_Vacia (Lis);
   Insertar_Al_Comienzo (Lis, 3);
   Insertar_Al_Comienzo (Lis, 2);
   Insertar_Al_Comienzo (Lis, 1);
   Put_Line ("Caso 5: rotar [1, 2, 3] por N = 0 (no-op)");
   Mostrar ("Antes:  ");
   Mover_Posicion (Lis, 0);
   Mostrar ("Despues (esperado [1, 2, 3]): ");
   Pedir_Return;

   -- Caso 6: un solo elemento, N = 1 (no-op, N = longitud)
   Crear_Lista_Vacia (Lis);
   Insertar_Al_Comienzo (Lis, 42);
   Put_Line ("Caso 6: rotar [42] por N = 1 (no-op)");
   Mostrar ("Antes:  ");
   Mover_Posicion (Lis, 1);
   Mostrar ("Despues (esperado [42]): ");
   Pedir_Return;

   -- Caso 7: lista vacia (no debe crashear)
   Crear_Lista_Vacia (Lis);
   Put_Line ("Caso 7: rotar lista vacia por N = 3 (no debe crashear)");
   Mostrar ("Antes:  ");
   Mover_Posicion (Lis, 3);
   Mostrar ("Despues (esperado []): ");
   Pedir_Return;

   Put_Line ("Fin de las pruebas.");
end Prueba_Mover_Posicion;
