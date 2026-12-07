with Ada.Text_IO;
with Barcode;

procedure Aoc_20261204 is
   File : Ada.Text_IO.File_Type;
   Total : Natural := 0;
begin
   --  1. Open File
   Ada.Text_IO.Open (File, Ada.Text_IO.In_File, "barcodes.txt");

   --  2. Loop until end of File.
   while not Ada.Text_IO.End_Of_File (File) loop
      declare
         Line : constant String := Ada.Text_IO.Get_Line (File);
         --  3. Calculate the shortest necessary program
         Program : constant String := Barcode.Generate_Program (Line);
         Length : Positive := Program'Length;
      begin
         Total := Total + Length;
      end;
   end loop;
   Ada.Text_IO.Put_Line ("Minimal program length: " & Total'Img);
end Aoc_20261204;
