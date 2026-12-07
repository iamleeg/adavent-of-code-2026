with AUnit.Assertions;
with Barcode;

package body Test_Program_Generation is

   use Barcode;

   procedure Check_Program
     (Code, Expected_Program : String; Expected_Length : Positive) is
      pragma Unreferenced (Expected_Program);
      P : constant String := Generate_Program (Code);
   begin
      AUnit.Assertions.Assert
        (P'Length = Expected_Length,
         "Program for " & Code & " has minimal length" & Expected_Length'Img);
      AUnit.Assertions.Assert
        (Satisfies_Barcode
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
