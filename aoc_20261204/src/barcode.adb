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

end Barcode;
