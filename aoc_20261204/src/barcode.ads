with Symbol_Conversions;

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
end Barcode;
