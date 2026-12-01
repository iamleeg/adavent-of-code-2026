package body Counted_Sets is
   function Count (Container : Set; Value : Integer) return Natural is
   begin
      if Integer_Maps.Contains (Container.Counts, Value) then
         return 1;
      else
         return 0;
      end if;
   end Count;

   procedure Insert (Container : in out Set; Value : Integer) is
   begin
      Integer_Maps.Insert (Container.Counts, Value, 1);
   end Insert;
end Counted_Sets;