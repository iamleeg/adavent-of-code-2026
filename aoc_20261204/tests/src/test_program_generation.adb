with AUnit.Assertions;
with Ada.Containers;
with Barcode;

package body Test_Program_Generation is

   use Barcode;
   use Ada.Containers;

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
      end if;
      return "r";
   end Generate_Program;

   procedure Test_Zero_Instruction_Program (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      P : constant String := Generate_Program ("?");
   begin
      AUnit.Assertions.Assert (P = "r", "Arbitrarily pick 'r' in trivial case");
   end Test_Zero_Instruction_Program;

   procedure Test_One_Instruction_Program (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      P : constant String := Generate_Program ("o");
   begin
      AUnit.Assertions.Assert (P = "o", "Match the one symbol in single-symbol case");
   end Test_One_Instruction_Program;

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
   end Register_Tests;

end Test_Program_Generation;
