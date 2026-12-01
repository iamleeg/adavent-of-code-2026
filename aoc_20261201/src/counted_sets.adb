package body Counted_Sets is
   function Contains (Container : Set; Value : Integer) return Boolean is
   begin
      return Integer_Maps.Contains (Container.Counts, Value);
   end Contains;

   function Element (Container : Set; Value : Integer) return Integer is
   begin
      return Integer_Maps.Element (Container.Counts, Value);
   end Element;

   function Count (Container : Set; Value : Integer) return Natural is
   begin
      if Contains (Container, Value) then
         return Element (Container, Value);
      else
         return 0;
      end if;
   end Count;

   procedure Insert (Container : in out Set; Value : Integer) is
      Previous : Integer;
   begin
      if Contains (Container, Value) then
         Previous := Element (Container, Value);
         Integer_Maps.Replace (Container.Counts, Value, Previous + 1);
      else
         Integer_Maps.Insert (Container.Counts, Value, 1);
      end if;
   end Insert;
end Counted_Sets;