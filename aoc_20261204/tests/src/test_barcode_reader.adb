with AUnit.Assertions;
with Barcode;

package body Test_Barcode_Reader is

use Barcode;

function Satisfies_Barcode
   (Instructions : Instruction_Conversions.Symbol_Vectors.Vector;
    Barcode_Data : Barcode_Conversions.Symbol_Vectors.Vector) return Boolean is
    First_Instruction : Natural := Instructions.First_Index;
    Instruction_Length : Natural := Instructions.Last_Index - Instructions.First_Index + 1;
begin
   for I in Barcode_Data.First_Index .. Barcode_Data.Last_Index loop
      declare
         Symbol : BarcodeEntry := Barcode_Data (I);
         BarcodeChar : Character := Barcode_Conversions.Character_Of (Symbol);
         EffectiveInstructionIndex : Natural := I - Barcode_Data.First_Index;
         InstructionIndex : Positive := First_Instruction + (EffectiveInstructionIndex mod Instruction_Length); 
         InstructionChar : Character := Instruction_Conversions.Character_Of (Instructions (InstructionIndex));
      begin
         if (Symbol /= '?' and BarcodeChar /= InstructionChar) then
            return False;
         end if;
      end;
   end loop;
   return True;
end Satisfies_Barcode;

procedure Test_Same_Character_Satisfies_Barcode (T : in out AUnit.Test_Cases.Test_Case'Class) is
   pragma Unreferenced(T);
   Barcode_Data : constant Barcode_Conversions.Symbol_Vectors.Vector :=
      Barcode_Conversions.To_Vector ("r");
   Instructions : constant Instruction_Conversions.Symbol_Vectors.Vector :=
      Instruction_Conversions.To_Vector ("r");
begin
   AUnit.Assertions.Assert
     (Satisfies_Barcode (Instructions, Barcode_Data),
      "Identical character works");
end Test_Same_Character_Satisfies_Barcode;

procedure Test_Character_Satisfies_Wildcard (T : in out AUnit.Test_Cases.Test_Case'Class) is
   pragma Unreferenced(T);
   Barcode_Data : constant Barcode_Conversions.Symbol_Vectors.Vector :=
      Barcode_Conversions.To_Vector ("?");
   Instructions : constant Instruction_Conversions.Symbol_Vectors.Vector :=
      Instruction_Conversions.To_Vector ("r");
begin
   AUnit.Assertions.Assert
      (Satisfies_Barcode (Instructions, Barcode_Data),
       "Wildcard matching works");
end Test_Character_Satisfies_Wildcard;

procedure Test_Wrong_Character_Is_No_Match (T : in out AUnit.Test_Cases.Test_Case'Class) is
   pragma Unreferenced(T);
   Barcode_Data : constant Barcode_Conversions.Symbol_Vectors.Vector :=
      Barcode_Conversions.To_Vector ("o");
   Instructions : constant Instruction_Conversions.Symbol_Vectors.Vector :=
      Instruction_Conversions.To_Vector ("r");
begin
   AUnit.Assertions.Assert
      (Satisfies_Barcode (Instructions, Barcode_Data) = False,
       "Incorrect character is no match");
end Test_Wrong_Character_Is_No_Match;

procedure Test_Instructions_Loop_To_Barcode_Length (T : in out AUnit.Test_Cases.Test_Case'Class) is
   pragma Unreferenced(T);
   Barcode_Data : constant Barcode_Conversions.Symbol_Vectors.Vector :=
      Barcode_Conversions.To_Vector ("rr");
   Instructions : constant Instruction_Conversions.Symbol_Vectors.Vector :=
      Instruction_Conversions.To_Vector ("r");
begin
   AUnit.Assertions.Assert
      (Satisfies_Barcode (Instructions, Barcode_Data),
       "Repeat short instructions");
end Test_Instructions_Loop_To_Barcode_Length;

procedure Test_Example_In_Rubric (T : in out AUnit.Test_Cases.Test_Case'Class) is
   pragma Unreferenced(T);
   Barcode_Data : constant Barcode.Barcode_Conversions.Symbol_Vectors.Vector :=
      Barcode.Barcode_Conversions.To_Vector ("rgbrgbrgbr");
   Instructions : constant Barcode.Instruction_Conversions.Symbol_Vectors.Vector :=
      Barcode.Instruction_Conversions.To_Vector ("rgb");
begin
   AUnit.Assertions.Assert
      (Satisfies_Barcode (Instructions, Barcode_Data),
       "Example from problem rubric");
end Test_Example_In_Rubric;

overriding
function Name (T : Test_Case) return AUnit.Message_String is
   pragma Unreferenced (T);
begin
   return AUnit.Format ("Barcode Reader Tests");
end Name;

overriding
procedure Register_Tests (T : in out Test_Case) is
begin
   AUnit.Test_Cases.Registration.Register_Routine
   (Test => T,
   Routine => Test_Same_Character_Satisfies_Barcode'Access,
   Name => "Single-character identical strings match");
   AUnit.Test_Cases.Registration.Register_Routine
   (Test => T,
   Routine => Test_Character_Satisfies_Wildcard'Access,
   Name => "Single-character string matches single wildcard");
   AUnit.Test_Cases.Registration.Register_Routine
   (Test => T,
   Routine => Test_Wrong_Character_Is_No_Match'Access,
   Name => "Different single character doesn't match");
   AUnit.Test_Cases.Registration.Register_Routine
   (Test => T,
   Routine => Test_Instructions_Loop_To_Barcode_Length'Access,
   Name => "Loop instructions to reach required length");
   AUnit.Test_Cases.Registration.Register_Routine
   (Test => T,
   Routine => Test_Example_In_Rubric'Access,
   Name => "Use longer worked example");
end Register_Tests;

end Test_Barcode_Reader;
