with Ada.Containers.Vectors;

generic
   type Symbol is (<>);   --  enumeration with character literals
   with function Image_Char (S : Symbol) return Character;
package Symbol_Conversions is

   package Symbol_Vectors is new Ada.Containers.Vectors
     (Index_Type   => Positive,
      Element_Type => Symbol);

   function Character_Of (S : Symbol) return Character;

   function To_Symbol (C : Character) return Symbol;

   function To_Vector (S : String) return Symbol_Vectors.Vector;

   function To_String (V : Symbol_Vectors.Vector) return String;

end Symbol_Conversions;
