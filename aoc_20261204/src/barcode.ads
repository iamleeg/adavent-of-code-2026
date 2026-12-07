with Symbol_Conversions;
with Ada.Containers.Ordered_Sets;

use Ada.Containers;

package Barcode is

   type BarcodeEntry is ('r', 'o', 'y', 'g', 'b', 'v', '?');
   type Instruction is ('r', 'o', 'y', 'g', 'b', 'v');

   function Image_Char (B : BarcodeEntry) return Character;
   function Image_Char (I : Instruction) return Character;

   package Barcode_Conversions is
      new Symbol_Conversions (BarcodeEntry, Image_Char);

   package Instruction_Conversions is
      new Symbol_Conversions (Instruction, Image_Char);

   function Satisfies_Barcode
      (Instructions : Instruction_Conversions.Symbol_Vectors.Vector;
      Barcode_Data : Barcode_Conversions.Symbol_Vectors.Vector) return Boolean;

   function To_Instruction (B : BarcodeEntry) return Instruction;

   package Instruction_Sets is new Ordered_Sets
      (Element_Type => Instruction);

   function Unique_Instructions (Barcode_Data : Barcode_Conversions.Symbol_Vectors.Vector) return Instruction_Sets.Set;

   --  Set of Programs: lexicographic order on instruction vectors
   function Vector_Less_Than
     (Left, Right : Instruction_Conversions.Symbol_Vectors.Vector) return Boolean;

   use type Instruction_Conversions.Symbol_Vectors.Vector;

   package Program_Sets is new Ordered_Sets
     (Element_Type => Instruction_Conversions.Symbol_Vectors.Vector,
      "<"          => Vector_Less_Than);

   --  All vectors of the given Length over Alphabet that use every
   --  element of Alphabet at least once.
   function Find_Programs
     (Alphabet : Instruction_Sets.Set; Length : Positive) return Program_Sets.Set;

   --  Shortest program (as a string) whose instructions satisfy the barcode.
   function Generate_Program (Code : String) return String;

end Barcode;
