with Ada.Text_IO;
with Counted_Sets;

procedure aoc_20261201 is
   File : Ada.Text_IO.File_Type;
   Counter : Counted_Sets.Set;
   Frequencies : Counted_Sets.Member_Vectors.Vector;

   procedure Print_Product_Of_Three
      (Label  : String;
       Vector : Counted_Sets.Member_Vectors.Vector;
       First  : Positive)
   is
      M1, M2, M3 : Counted_Sets.Member;
      Result     : Integer;
   begin
      M1 := Counted_Sets.Member_Vectors.Element (Vector, First);
      M2 := Counted_Sets.Member_Vectors.Element (Vector, First + 1);
      M3 := Counted_Sets.Member_Vectors.Element (Vector, First + 2);
      Result := M1.Element * M2.Element * M3.Element;
      Ada.Text_IO.Put_Line (Label & Result'Img);
   end Print_Product_Of_Three;
begin
   --  1. Open File
   Ada.Text_IO.Open (File, Ada.Text_IO.In_File, "manifest.dat");

   --  2. Loop until end of File
      while not Ada.Text_IO.End_Of_File (File) loop
         declare
            --  3. Read the next Line
            Line : constant String := Ada.Text_IO.Get_Line (File);
         begin
            --  4. Check that we have content
            if Line'Length > 0 then
               --  5. Read the Line as an Integer
               declare
                  Value : constant Integer := Integer'Value (Line);
               begin
                  --  6. Count the Value
                  Counter.Insert (Value);
               end;
            end if;
         end;
      end loop;
      --  7. Retrieve a list of tuples (Element, Count), sorted by Count
      Frequencies := Counted_Sets.Members (Counter);
      --  8. Select the three most-frequent members
      Print_Product_Of_Three
         (Label  => "Product of most common items",
          Vector => Frequencies,
          First => 1);
      --  9. Do the same with the least-frequent members
      Print_Product_Of_Three
         (Label => "Product of least common items",
          Vector => Frequencies,
          First => Counted_Sets.Member_Vectors.Last_Index (Frequencies) - 2);
end aoc_20261201;
