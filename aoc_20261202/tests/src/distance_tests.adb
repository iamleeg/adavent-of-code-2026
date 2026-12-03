with AUnit.Assertions;
with Distances; use Distances;

package body Distance_Tests is

   procedure Test_Distance_From_Red_To_Green (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      AUnit.Assertions.Assert (Distance (Red, Green) = 3, "r -> g is 3 moves");
   end Test_Distance_From_Red_To_Green;

   procedure Test_Distance_From_Orange_To_Orange (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      AUnit.Assertions.Assert (Distance (Orange, Orange) = 6, "o -> o wraps around");
   end Test_Distance_From_Orange_To_Orange;

   overriding
   function Name (T : Test_Case) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Distance Tests");
   end Name;

   overriding
   procedure Register_Tests (T : in out Test_Case) is
   begin
      AUnit.Test_Cases.Registration.Register_Routine
      (Test    => T,
       Routine => Test_Distance_From_Red_To_Green'Access,
       Name    => "Distance from r->g is 3");
      AUnit.Test_Cases.Registration.Register_Routine
      (Test    => T,
       Routine => Test_Distance_From_Orange_To_Orange'Access,
       Name    => "Distance from r->g is 3");
   end Register_Tests;
end Distance_Tests;