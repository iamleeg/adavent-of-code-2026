package Distances is

   type Waypoint is
   (
      Red,
      Orange,
      Yellow,
      Green,
      Blue,
      Violet
   );

   function Distance (From, To : Waypoint) return Positive;
   function Next_Waypoint (Code : Character) return Waypoint;

   Waypoint_Exception : exception;

end Distances;