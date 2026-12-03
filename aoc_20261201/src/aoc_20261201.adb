with Ada.Text_IO;
with Counted_Sets;

procedure aoc_20261201 is
   File : Ada.Text_IO.File_Type;
   Counter : Counted_Sets.Set;
   Frequencies : Counted_Sets.Member_Vectors.Vector;
begin
   -- 1. Open File
   Ada.Text_IO.Open (File, Ada.Text_IO.In_File, "manifest.dat");
   
   -- 2. Loop until end of File
      while not Ada.Text_IO.End_Of_File (File) loop
         declare
            -- 3. Read the next Line
            Line : constant String := Ada.Text_IO.Get_Line (File);
         begin
            -- 4. Check that we have content
            if Line'Length > 0 then
               -- 5. Read the Line as an Integer
               declare
                  Value : constant Integer := Integer'Value (Line);
               begin
                  -- 6. Count the Value
                  Counter.Insert(Value);
               end;
            end if;
         end;
      end loop;
      -- 7. Retrieve a list of tuples (Element, Count), sorted by Count
      Frequencies := Counted_Sets.Members (Counter);
      -- 8. Select the three most-frequent members
      declare
         M1, M2, M3 : Counted_Sets.Member;
         Result : Integer;
      begin
         M1 := Counted_Sets.Member_Vectors.Element (Frequencies, 1);
         M2 := Counted_Sets.Member_Vectors.Element (Frequencies, 2);
         M3 := Counted_Sets.Member_Vectors.Element (Frequencies, 3);
         -- 9. Do the challenge thing: multiply the Elements together
         Result := M1.Element * M2.Element * M3.Element;
         -- 10. Print the Result!
         Ada.Text_IO.Put_Line ("Product of most common items " & Result'Img);
      end;
      -- 11. Do the same with the least-frequent members
      declare
         M1, M2, M3 : Counted_Sets.Member;
         Last_Index : constant Integer := Counted_Sets.Member_Vectors.Last_Index (Frequencies)
         Result : Integer;
      begin
         M1 := Counted_Sets.Member_Vectors.Element (Frequencies, Last_Index);
         M2 := Counted_Sets.Member_Vectors.Element (Frequencies, Last_Index - 1);
         M3 := Counted_Sets.Member_Vectors.Element (Frequencies, Last_Index - 2);
         Result := M1.Element * M2.Element * M3.Element;
         Ada.Text_IO.Put_Line ("Product of least common items " & Result'Img);
      end;
end aoc_20261201;
