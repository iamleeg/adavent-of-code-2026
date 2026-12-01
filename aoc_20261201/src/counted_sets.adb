package body Counted_Sets is
   function Count (Container : Set; Value : Integer) return Natural is
   begin
      if Integer_Maps.Contains (Container.Counts, Value) then
         return Integer_Maps.Element (Container.Counts, Value);
      else
         return 0;
      end if;
   end Count;

   procedure Insert (Container : in out Set; Value : Integer) is
      Previous : Integer;
   begin
      if Integer_Maps.Contains (Container.Counts, Value) then
         Previous := Integer_Maps.Element (Container.Counts, Value);
         Integer_Maps.Replace (Container.Counts, Value, Previous + 1);
      else
         Integer_Maps.Insert (Container.Counts, Value, 1);
      end if;
   end Insert;
end Counted_Sets;