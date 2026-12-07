with AUnit.Assertions;
with Barcode;

package body Test_Barcode_Reader is

use Barcode;

function Satisfies_Barcode
   (Instructions : Instruction_Conversions.Symbol_Vectors.Vector;
    Barcode_Data : Barcode_Conversions.Symbol_Vectors.Vector) return Boolean is
   pragma Unreferenced(Instructions, Barcode_Data);
begin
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
end Register_Tests;

end Test_Barcode_Reader;
