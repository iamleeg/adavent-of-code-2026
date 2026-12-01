private with Ada.Containers.Hashed_Maps;

package Counted_Sets is
   type Set is tagged private;
   
   function Count (Container : Set; Value : Integer) return Natural;
   procedure Insert (Container : in out Set; Value : Integer);

   private
   
   function Hash (Key : Integer) return Ada.Containers.Hash_Type is
      (Ada.Containers.Hash_Type'Mod (Key));

      package Integer_Maps is new Ada.Containers.Hashed_Maps
         (Key_Type        => Integer,
          Element_Type    => Integer,
          Hash            => Hash,
          Equivalent_Keys => "=");

      type Set is tagged record
         Counts : Integer_Maps.Map;
      end record;
end Counted_Sets;
