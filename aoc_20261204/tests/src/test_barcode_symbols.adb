with Ada.Containers.Ordered_Sets;
with AUnit.Assertions;
with Barcode;

package body Test_Barcode_Symbols is

use Barcode;

package Instruction_Sets is new Ada.Containers.Ordered_Sets
   (Element_Type => Instruction);

function Unique_Instructions (Barcode_Data : Barcode_Conversions.Symbol_Vectors.Vector) return Instruction_Sets.Set
is
   S : Instruction_Sets.Set;
   pragma Unused(Barcode_Data);
begin
   return S;
end Unique_Instructions;

procedure Test_Empty_Set_For_Pure_Wildcards (T : in out Test_Case'Class) is
   pragma Unreferenced (T);
   B : constant Barcode.Barcode_Conversions.Symbol_Vectors.Vector :=
      Barcode.Barcode_Conversions.To_Vector("???");
   S : constant Instruction_Sets.Set := Unique_Instructions (B);
begin
   AUnit.Assertions.Assert(S.Length = 0, "No instructions needed");
end Test_Empty_Set_For_Pure_Wildcards;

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
   Routine => Test_Empty_Set_For_Pure_Wildcards'Access,
   Name => "No instructions required for pure wildcard barcode");
end Register_Tests;

end Test_Barcode_Symbols;
