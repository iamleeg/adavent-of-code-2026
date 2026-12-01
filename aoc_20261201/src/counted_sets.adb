package body Counted_Sets is
   function Count (Container : Set; Value : Integer) return Natural is
   begin
      return 0;
   end Count;

   procedure Insert (Container : Set; Value : Integer) is
   begin
      Integer_Maps.Insert (Set, Value, 1);
   end Insert;
end Counted_Sets;