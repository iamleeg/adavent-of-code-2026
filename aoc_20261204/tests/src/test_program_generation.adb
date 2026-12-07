with AUnit.Assertions;
with Ada.Containers;
with Ada.Containers.Ordered_Sets;
with Barcode;
with Symbol_Conversions;

package body Test_Program_Generation is

   use Barcode;
   use Ada.Containers;

   function Vector_Less_Than
     (Left, Right : Instruction_Conversions.Symbol_Vectors.Vector) return Boolean is
      use Instruction_Conversions.Symbol_Vectors;
   begin
      if Left.Length /= Right.Length then
         return Left.Length < Right.Length;
      end if;
      for I in Left.First_Index .. Left.Last_Index loop
         if Left (I) /= Right (I) then
            return Left (I) < Right (I);
         end if;
      end loop;
      return False;
   end Vector_Less_Than;

   use type Instruction_Conversions.Symbol_Vectors.Vector;

   package Program_Sets is new Ada.Containers.Ordered_Sets
     (Element_Type => Instruction_Conversions.Symbol_Vectors.Vector,
      "<"          => Vector_Less_Than);

   --  Find every program of a given length that uses the required instructions at least once each.
   function Find_Programs
     (Alphabet : Barcode.Instruction_Sets.Set; Length : Positive) return Program_Sets.Set is
      use Instruction_Conversions;
      K       : constant Ada.Containers.Count_Type := Alphabet.Length;
      Results : Program_Sets.Set;
      Current : Symbol_Vectors.Vector;
      Used    : Barcode.Instruction_Sets.Set;

      procedure Backtrack (Position : Positive) is
      begin
         --  Prune: not enough slots left to use all symbols
         if Integer (Length) - Position + 1 < Integer (K) - Integer (Used.Length) then
            return;
         end if;
         if Position > Length then
            if Used.Length = K then
               Results.Insert (Current);
            end if;
            return;
         end if;
         for Cursor in Alphabet.Iterate loop
            declare
               Symbol    : constant Instruction := Barcode.Instruction_Sets.Element (Cursor);
               Was_Used  : constant Boolean := Used.Contains (Symbol);
            begin
               Current.Append (Symbol);
               if not Was_Used then
                  Used.Insert (Symbol);
               end if;
               Backtrack (Position + 1);
               if not Was_Used then
                  Used.Delete (Symbol);
               end if;
               Current.Delete_Last;
            end;
         end loop;
      end Backtrack;
   begin
      Backtrack (1);
      return Results;
   end Find_Programs;

   function Generate_Program (Code : String) return String is
      V : Barcode_Conversions.Symbol_Vectors.Vector := Barcode_Conversions.To_Vector (Code); -- raise if incompatible
   begin
      --  Base case: if barcode has one character, return it (arbitrarily picking if wildcard)
      if V.Length = 1 then
         if V (V.First_Index) = '?' then
            return "r";
         else
            return String'(1 => Image_Char (Barcode.To_Instruction (V (V.First_Index))));
         end if;
      else
         declare
            Instructions_Needed : Barcode.Instruction_Sets.Set := Barcode.Unique_Instructions (V);
         begin
            for I in Instructions_Needed.Length .. V.Length loop
               declare
                  All_Programs : constant Program_Sets.Set := Find_Programs (Instructions_Needed, Positive (I));
               begin
                  for P of All_Programs loop
                     if Barcode.Satisfies_Barcode (P, V) then
                        return Barcode.Instruction_Conversions.To_String(P);
                     end if;
                  end loop;
               end;
            end loop;
            raise Constraint_Error with "No program in length range satisfies constraints";
         end;
      end if;
   end Generate_Program;

   procedure Check_Program
     (Code, Expected_Program : String; Expected_Length : Positive) is
      pragma Unreferenced (Expected_Program);
      P : constant String := Generate_Program (Code);
   begin
      AUnit.Assertions.Assert
        (P'Length = Expected_Length,
         "Program for " & Code & " has minimal length" & Expected_Length'Img);
      AUnit.Assertions.Assert
        (Barcode.Satisfies_Barcode
           (Instruction_Conversions.To_Vector (P),
            Barcode_Conversions.To_Vector (Code)),
         "Program " & P & " satisfies barcode " & Code);
   end Check_Program;

   procedure Test_Zero_Instruction_Program (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      Check_Program ("?", "r", 1);
   end Test_Zero_Instruction_Program;

   procedure Test_One_Instruction_Program (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      Check_Program ("o", "o", 1);
   end Test_One_Instruction_Program;

   procedure Test_Wildcard_Prefix_Program (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      Check_Program ("?rv", "vr", 2);
   end Test_Wildcard_Prefix_Program;

   procedure Test_Rubric_Example_Program (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      Check_Program ("rgbrgbrgbr", "rgb", 3);
   end Test_Rubric_Example_Program;

   procedure Test_Complex_Barcode_Program (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      Check_Program ("o??v???y", "ovyvo", 5);
   end Test_Complex_Barcode_Program;

   overriding
   function Name (T : Test_Case) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Barcode Symbols Tests");
   end Name;

   overriding
   procedure Register_Tests (T : in out Test_Case) is
   begin
      AUnit.Test_Cases.Registration.Register_Routine
      (Test => T,
      Routine => Test_Zero_Instruction_Program'Access,
      Name => "One instruction emitted as shortest possible program with no required instructions");
      AUnit.Test_Cases.Registration.Register_Routine
      (Test => T,
      Routine => Test_One_Instruction_Program'Access,
      Name => "One instruction emitted as shortest possible program with one required instruction");
      AUnit.Test_Cases.Registration.Register_Routine
      (Test => T,
      Routine => Test_Wildcard_Prefix_Program'Access,
      Name => "Wildcard-prefix barcode gets minimal satisfying program");
      AUnit.Test_Cases.Registration.Register_Routine
      (Test => T,
      Routine => Test_Rubric_Example_Program'Access,
      Name => "Rubric barcode gets minimal satisfying program");
      AUnit.Test_Cases.Registration.Register_Routine
      (Test => T,
      Routine => Test_Complex_Barcode_Program'Access,
      Name => "Complex barcode gets minimal satisfying program");
   end Register_Tests;

end Test_Program_Generation;
