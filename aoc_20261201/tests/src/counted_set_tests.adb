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
      Set.Insert (1);
      Count := Counted_Sets.Count (Set, 1);
      AUnit.Assertions.Assert (Count = 1, "Set should count its members.");
   end Test_Adding_Element_Counts_It;

   procedure Test_Adding_Element_Twice_Counts_Two (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Set : Counted_Sets.Set;
      Count : Integer;
   begin
      Set.Insert (1);
      Set.Insert (1);
      Count := Counted_Sets.Count (Set, 1);
      AUnit.Assertions.Assert (Count = 2, "Set tracks multiple insertions.");
   end Test_Adding_Element_Twice_Counts_Two;

   procedure Test_Adding_Different_Elements_Counts_Each_Once (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Set : Counted_Sets.Set;
      Count : Integer;
   begin
      Set.Insert (1);
      Set.Insert (2);
      Count := Counted_Sets.Count (Set, 1);
      AUnit.Assertions.Assert (Count = 1, "Set tracks elements separately.");
   end Test_Adding_Different_Elements_Counts_Each_Once;

   procedure Test_Retrieving_Members_Of_Empty_Set (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Set : Counted_Sets.Set;
      Members : constant Counted_Sets.Member_Vectors.Vector := Counted_Sets.Members (Set);
   begin
      AUnit.Assertions.Assert (Counted_Sets.Member_Vectors.Is_Empty (Members), "No members of empty set");
   end Test_Retrieving_Members_Of_Empty_Set;

   procedure Test_Retrieving_Members_Of_Nonempty_Set (T: in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Set : Counted_Sets.Set;
      Members : Counted_Sets.Member_Vectors.Vector;
      First_Member : Counted_Sets.Member;
   begin
      Counted_Sets.Insert (Set, 3);
      Counted_Sets.Insert (Set, 3);
      Members := Counted_Sets.Members (Set);
      First_Member := Counted_Sets.Member_Vectors.Element (Members, 1);
      AUnit.Assertions.Assert (First_Member.Element = 3, "Member correctly records Element");
      AUnit.Assertions.Assert (First_Member.Count = 2, "Member correctly records Count");
   end Test_Retrieving_Members_Of_Nonempty_Set;

   procedure Test_Members_Sorted_By_Frequency (T: in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Set : Counted_Sets.Set;
      Members : Counted_Sets.Member_Vectors.Vector;
      A_Member : Counted_Sets.Member;
   begin
      Counted_Sets.Insert (Set, 1);
      Counted_Sets.Insert (Set, 3);
      Counted_Sets.Insert (Set, 3);
      Members := Counted_Sets.Members(Set);
      A_Member := Counted_Sets.Member_Vectors.Element (Members, 1);
      AUnit.Assertions.Assert (A_Member.Element = 3, "Most frequent member first");
      A_Member := Counted_Sets.Member_Vectors.Element (Members, 2);
      AUnit.Assertions.Assert (A_Member.Element = 1, "Least frequent member last");
   end Test_Members_Sorted_By_Frequency;

   overriding
   function Name (T : Test_Case) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Counted Set Tests");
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
      AUnit.Test_Cases.Registration.Register_Routine
         (Test    => T,
          Routine => Test_Adding_Element_Twice_Counts_Two'Access,
          Name    => "Adding element twice counts double");
      AUnit.Test_Cases.Registration.Register_Routine
         (Test    => T,
          Routine => Test_Adding_Different_Elements_Counts_Each_Once'Access,
          Name    => "Elements counted separately");
      AUnit.Test_Cases.Registration.Register_Routine
         (Test    => T,
          Routine => Test_Retrieving_Members_Of_Empty_Set'Access,
          Name    => "Members 0 for empty set");
      AUnit.Test_Cases.Registration.Register_Routine
         (Test    => T,
          Routine => Test_Members_Sorted_By_Frequency'Access,
          Name    => "Members 0 for empty set");
   end Register_Tests;

end Counted_Set_Tests;
