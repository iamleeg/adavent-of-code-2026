package body Symbol_Conversions is

   function Character_Of (S : Symbol) return Character is (Image_Char (S));

   function To_Symbol (C : Character) return Symbol is
   begin
      for S in Symbol loop
         if Image_Char (S) = C then
            return S;
         end if;
      end loop;
      raise Constraint_Error with "Not a valid symbol: " & C'Img;
   end To_Symbol;

   function To_Vector (S : String) return Symbol_Vectors.Vector is
      V : Symbol_Vectors.Vector;
   begin
      for C of S loop
         V.Append (To_Symbol (C));
      end loop;
      return V;
   end To_Vector;

   function To_String (V : Symbol_Vectors.Vector) return String is
      S : String (1 .. Natural (V.Length));
   begin
      for I in S'Range loop
         S (I) := Image_Char (V.Element (I));
      end loop;
      return S;
   end To_String;

end Symbol_Conversions;
