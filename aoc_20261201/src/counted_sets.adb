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

   function "<" (Left, Right : Member) return Boolean is
   begin
      if Left.Count /= Right.Count then
         return Left.Count > Right.Count;
      else
         return Left.Element < Right.Element;
      end if;
   end "<";

   package Member_Sorting is new Member_Vectors.Generic_Sorting;

   function Members (Container : Set) return Member_Vectors.Vector is	
      Result : Member_Vectors.Vector; 
      Cursor : Integer_Maps.Cursor := Integer_Maps.First(Container.Counts);	
   begin
      while Integer_Maps.Has_Element (Cursor) loop
         Result.Append
         (Member'(Element => Integer_Maps.Key (Cursor),
                  Count   => Natural (Integer_Maps.Element (Cursor))));
         Integer_Maps.Next (Cursor);
      end loop;
      Member_Sorting.Sort (Result);
      return Result;
   end Members;   
end Counted_Sets;
