with Ada.Containers.Ordered_Sets;
with AUnit.Assertions;
with Barcode;

package body Test_Barcode_Symbols is

use Barcode;
use Ada.Containers;

package Instruction_Sets is new Ordered_Sets
   (Element_Type => Instruction);

function Unique_Instructions (Barcode_Data : Barcode_Conversions.Symbol_Vectors.Vector) return Instruction_Sets.Set
is
   S : Instruction_Sets.Set;
begin
   for B of Barcode_Data loop
      if B /= '?' then
         S.Insert (To_Instruction (B));
      end if;
   end loop;
   return S;
end Unique_Instructions;

procedure Test_Empty_Set_For_Pure_Wildcards (T : in out AUnit.Test_Cases.Test_Case'Class) is
   pragma Unreferenced (T);
   B : constant Barcode.Barcode_Conversions.Symbol_Vectors.Vector :=
      Barcode.Barcode_Conversions.To_Vector ("???");
   S : constant Instruction_Sets.Set := Unique_Instructions (B);
begin
   AUnit.Assertions.Assert (S.Length = 0, "No instructions needed");
end Test_Empty_Set_For_Pure_Wildcards;

procedure Test_Unit_Set_For_Single_Character_Barcode (T : in out AUnit.Test_Cases.Test_Case'Class) is
   pragma Unreferenced (T);
   B : constant Barcode.Barcode_Conversions.Symbol_Vectors.Vector :=
      Barcode.Barcode_Conversions.To_Vector ("r");
   S : constant Instruction_Sets.Set := Unique_Instructions (B);
begin
   AUnit.Assertions.Assert (S.Length = 1, "One instruction needed");
   AUnit.Assertions.Assert (S.Contains ('r'), "Code from barcode is in instructions set");
end Test_Unit_Set_For_Single_Character_Barcode;

procedure Test_Instruction_Set_For_Complex_Barcode (T : in out AUnit.Test_Cases.Test_Case'Class) is
   pragma Unreferenced (T);
   B : constant Barcode.Barcode_Conversions.Symbol_Vectors.Vector :=
      Barcode.Barcode_Conversions.To_Vector ("o??v???y");
   S : constant Instruction_Sets.Set := Unique_Instructions (B);
begin
   AUnit.Assertions.Assert (S.Length = 3, "All three codes are represented");
   AUnit.Assertions.Assert (S.Contains ('o') and S.Contains ('v') and S.Contains ('y'), "Codes came from barcode");
end Test_Instruction_Set_For_Complex_Barcode;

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
   AUnit.Test_Cases.Registration.Register_Routine
   (Test => T,
   Routine => Test_Unit_Set_For_Single_Character_Barcode'Access,
   Name => "No instructions required for pure wildcard barcode");
   AUnit.Test_Cases.Registration.Register_Routine
   (Test => T,
   Routine => Test_Instruction_Set_For_Complex_Barcode'Access,
   Name => "Read one of the barcodes from the problem rubric");
end Register_Tests;

end Test_Barcode_Symbols;
