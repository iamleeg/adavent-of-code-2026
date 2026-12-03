package body Distances is

   function Distance (From, To : Waypoint) return Positive is
   Difference : Integer;
   begin
      Difference := Waypoint'Pos(To) - Waypoint'Pos(From);
      if Difference > 0 then
         return Difference;
      else
         declare
            Waypoints : constant Positive := Waypoint'Pos (Waypoint'Last) + 1;
         begin
            return Difference + Waypoints;
         end;
      end if;
   end Distance;

   function Next_Waypoint (Code : Character) return Waypoint is
   begin
      case Code is
         when 'r' =>
            return Red;
         when 'o' =>
            return Orange;
         when 'y' =>
            return Yellow;
         when 'g' =>
            return Green;
         when 'b' =>
            return Blue;
         when 'v' =>
            return Violet;
         when others =>
            raise Waypoint_Exception with "Unknown waypoint";
      end case;
   end Next_Waypoint;
end Distances;