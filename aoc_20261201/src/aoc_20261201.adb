with Ada.Text_IO;
with Counted_Sets;

procedure aoc_20261201 is
   File : Ada.Text_IO.File_Type;
   Counter : Counted_Sets.Set;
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
      -- 7. Retrieve a list of tuples (Element, Count)
end aoc_20261201;
