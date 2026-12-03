with Ada.Text_IO;
with Distances; use Distances;

procedure Aoc_20261202 is
   Program : constant String := "input for Day 2";
   Location : Waypoint := Red;
   Destination : Waypoint;
   Displacement : Natural := 0;
   Cursor : Positive := Program'First;
begin
   while Cursor <= Program'Last loop
      Destination := Next_Waypoint (Program (Cursor));
      Displacement := Displacement + Distance (Location, Destination);
      Location := Destination;
      Cursor := Cursor + 1;
   end loop;
   Ada.Text_IO.Put_Line ("Distance traveled: " & Displacement'Img);
end Aoc_20261202;
