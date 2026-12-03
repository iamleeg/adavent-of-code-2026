with Ada.Containers.Ordered_Maps;
with Ada.Text_IO;

procedure Aoc_20261203 is
   type Coordinate is record
      X, Y : Positive;
   end record;

   function "<" (Left, Right : Coordinate) return Boolean is
   begin
      return (Left.X < Right.X
      or else (Left.X = Right.X and then Left.Y < Right.Y));
   end "<";

   type Population is (Tree);

   package TreeMaps is new Ada.Containers.Ordered_Maps
   (Key_Type => Coordinate,
   Element_Type => Population,
   "<" => "<");

   File : Ada.Text_IO.File_Type;
   Map : TreeMaps.Map;
   C : Coordinate := (1, 1);
   Char : Character;
   SquareCount : Natural := 0;
begin
   --  1. open the file.
   Ada.Text_IO.Open (File, Ada.Text_IO.In_File, "map.txt");
   --  2. create an Ordered_Map of Key => Coordinate, Element => Tree.
   --  3. set the coordinates cursor to (1,1).
   --  4. for each character in the file:
   while not Ada.Text_IO.End_Of_File (File) loop
      if Ada.Text_IO.End_Of_Line (File) then
   --     If it's '\n', advance the cursor column and reset the cursor row.
         C.X := 1;
         C.Y := C.Y + 1;
         Ada.Text_IO.Skip_Line (File);
      else
         Ada.Text_IO.Get (File, Char);
   --     If it's '#', store a Tree in the map and advance the cursor row.
         if Char = '#' then
            TreeMaps.Insert (Map, C, Tree);
         end if;
   --     If it's '.' (or not #), advance the cursor row.
         C.X := C.X + 1;
      end if;
   end loop;
   --  5. Determine the largest row and column.
   declare
      XMax : Positive := C.X;
      YMax : Positive := C.Y;
      LargestSquare : Positive;
      Here, East, South, SouthEast : Coordinate;
   begin
      --  6. For each Coordinate in the map (by definition it has a tree):
      for Current in Map.Iterate loop
         Here := TreeMaps.Key (Current);
      --     If its row and column (x,y) are both smaller than the maximum:
         if Here.X < XMax and Here.Y < YMax then
            LargestSquare := Positive'Min (XMax - Here.X, YMax - Here.Y);
            for I in 1 .. LargestSquare loop
      --        For each value I from 1 up to the edge of the map:
               East := (Here.X + I, Here.Y);
               South := (Here.X, Here.Y + I);
               SouthEast := (Here.X + I, Here.Y + I);
      --          If there's a Tree at (x+I, y), (x, y+I) _and_ (x+I, y+I):
               if Map.Contains (East) and Map.Contains (South) and Map.Contains(SouthEast) then
      --            Increment the square count.
                  SquareCount := SquareCount + 1;
               end if;
            end loop;
         end if;
      end loop;
   end;
   --  7. Print the square count.
   Ada.Text_IO.Put_Line ("Count of Squares: " & SquareCount'Img);
end Aoc_20261203;
