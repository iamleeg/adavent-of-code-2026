package body Barcode is

   function Image_Char (B : BarcodeEntry) return Character is
   begin
      case B is
         when 'r' => return 'r';
         when 'o' => return 'o';
         when 'y' => return 'y';
         when 'g' => return 'g';
         when 'b' => return 'b';
         when 'v' => return 'v';
         when '?' => return '?';
      end case;
   end Image_Char;

   function Image_Char (I : Instruction) return Character is
   begin
      case I is
         when 'r' => return 'r';
         when 'o' => return 'o';
         when 'y' => return 'y';
         when 'g' => return 'g';
         when 'b' => return 'b';
         when 'v' => return 'v';
      end case;
   end Image_Char;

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

   function To_Instruction (B : BarcodeEntry) return Instruction is
   C : Character := Barcode_Conversions.Character_Of (B);
   begin
      if B = '?' then
         raise Constraint_Error with "No instruction produces a wildcard";
      end if;
      return Instruction_Conversions.To_Symbol (C);
   end To_Instruction;


   function Unique_Instructions (Barcode_Data : Barcode_Conversions.Symbol_Vectors.Vector) return Instruction_Sets.Set
   is
      S : Instruction_Sets.Set;
   begin
      for B of Barcode_Data loop
         if B /= '?' then
            S.Include (To_Instruction (B));
         end if;
      end loop;
      return S;
   end Unique_Instructions;
end Barcode;
