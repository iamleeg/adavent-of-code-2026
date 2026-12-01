with AUnit.Assertions;
with Counted_Sets;

package body Counted_Set_Tests is

   procedure Test_Zero_Count_In_New_Collection (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Set : Counted_Sets.Set;
      Count : Integer;
   begin
      Count := Counted_Sets.Count(Set, 1);
      AUnit.Assertions.Assert (Count = 0, "Empty set should count no numbers.");
   end Test_Zero_Count_In_New_Collection;

   procedure Test_Adding_Element_Counts_It (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Set : Counted_Sets.Set;
      Count : Integer;
   begin
      Set.Insert(1);
      Count := Counted_Sets.Count(Set, 1);
      AUnit.Assertions.Assert (Count = 1, "Set should count its members.");
   end Test_Adding_Element_Counts_It;

   overriding
   function Name (T : Test_Case) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Sample Tests");
   end Name;

   overriding
   procedure Register_Tests (T : in out Test_Case) is
   begin
      AUnit.Test_Cases.Registration.Register_Routine
        (Test    => T,
         Routine => Test_Zero_Count_In_New_Collection'Access,
         Name    => "Zero count in new collection");
      AUnit.Test_Cases.Registration.Register_Routine
        (Test    => T,
         Routine => Test_Adding_Element_Counts_It'Access,
         Name    => "Adding element counts it");
   end Register_Tests;

end Counted_Set_Tests;
