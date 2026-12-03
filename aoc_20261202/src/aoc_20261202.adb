with Ada.Text_IO;
with Distances; use Distances;
with Counted_Sets;

procedure Aoc_20261202 is
   Program : constant String := "<input program>";
   Location : Waypoint := Red;
   Destination : Waypoint;
   Displacement : Natural := 0;
   Cursor : Positive := Program'First;
   Counts : Counted_Sets.Set;

   procedure Traverse_Counted_Waypoints
      (Counts : Counted_Sets.Set; Start : Waypoint; Current : Waypoint; Displacement : in out Natural) is
      Location : Waypoint := Start;
   begin
      for I in 1 .. Counted_Sets.Count (Counts, Waypoint'Pos(Current)) loop
         if I /= 1 then
            Location := Current;
         end if;
         Displacement := Displacement + Distance(Location, Current);
      end loop;
   end Traverse_Counted_Waypoints;
begin
   while Cursor <= Program'Last loop
      Destination := Next_Waypoint (Program (Cursor));
      Counted_Sets.Insert(Counts, Waypoint'Pos(Destination));
      Displacement := Displacement + Distance (Location, Destination);
      Location := Destination;
      Cursor := Cursor + 1;
   end loop;
   Ada.Text_IO.Put_Line ("Distance traveled: " & Displacement'Img);

   Displacement := 0;
   Location := Red;
   Traverse_Counted_Waypoints (Counts, Location, Red, Displacement);
   for W in reverse Waypoint'Succ (Waypoint'First) .. Waypoint'Last loop
      if Counted_Sets.Count (Counts, Waypoint'Pos (W)) > 0 then
         Traverse_Counted_Waypoints (Counts, Location, W, Displacement);
         Location := W;
      end if;
   end loop;
   Ada.Text_IO.Put_Line ("Largest possible distance: " & Displacement'Img);
end Aoc_20261202;
