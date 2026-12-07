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

   function Vector_Less_Than
     (Left, Right : Instruction_Conversions.Symbol_Vectors.Vector) return Boolean is
      use Instruction_Conversions.Symbol_Vectors;
   begin
      if Left.Length /= Right.Length then
         return Left.Length < Right.Length;
      end if;
      for I in Left.First_Index .. Left.Last_Index loop
         if Left (I) /= Right (I) then
            return Left (I) < Right (I);
         end if;
      end loop;
      return False;
   end Vector_Less_Than;

   function Find_Programs
     (Alphabet : Instruction_Sets.Set; Length : Positive) return Program_Sets.Set is
      use Instruction_Conversions;
      K       : constant Ada.Containers.Count_Type := Alphabet.Length;
      Results : Program_Sets.Set;
      Current : Symbol_Vectors.Vector;
      Used    : Instruction_Sets.Set;

      procedure Backtrack (Position : Positive) is
      begin
         --  Prune: not enough slots left to cover the unused symbols
         if Integer (Length) - Position + 1 < Integer (K) - Integer (Used.Length) then
            return;
         end if;
         if Position > Length then
            if Used.Length = K then
               Results.Insert (Current);
            end if;
            return;
         end if;
         for Cursor in Alphabet.Iterate loop
            declare
               Symbol   : constant Instruction := Instruction_Sets.Element (Cursor);
               Was_Used : constant Boolean := Used.Contains (Symbol);
            begin
               Current.Append (Symbol);
               if not Was_Used then
                  Used.Insert (Symbol);
               end if;
               Backtrack (Position + 1);
               if not Was_Used then
                  Used.Delete (Symbol);
               end if;
               Current.Delete_Last;
            end;
         end loop;
      end Backtrack;
   begin
      Backtrack (1);
      return Results;
   end Find_Programs;

   function Generate_Program (Code : String) return String is
      V : Barcode_Conversions.Symbol_Vectors.Vector := Barcode_Conversions.To_Vector (Code); -- raise if incompatible
      N : constant Positive := Positive (V.Length);
   begin
      --  Base case: single-character barcode
      if N = 1 then
         if V (V.First_Index) = '?' then
            return "r";
         else
            return String'(1 => Image_Char (To_Instruction (V (V.First_Index))));
         end if;
      end if;
      declare
         Instructions_Needed : constant Instruction_Sets.Set := Unique_Instructions (V);
      begin
         --  Degenerate case: all-wildcard barcode, any single instruction satisfies it
         if Instructions_Needed.Is_Empty then
            return "r";
         end if;
         --  For each candidate program length L (increasing), try to derive a satisfactory program.
         for L in Instructions_Needed.Length .. V.Length loop
            declare
               LPos     : constant Positive := Positive (L);
               Slots    : array (0 .. LPos - 1) of Character := (others => ASCII.NUL);
               Feasible : Boolean := True;
            begin
               for I in V.First_Index .. V.Last_Index loop
                  declare
                     R : constant Natural := (I - V.First_Index) mod LPos;
                     C : constant Character := Barcode_Conversions.Character_Of (V (I));
                  begin
                     if C /= '?' then
                        if Slots (R) = ASCII.NUL then
                           Slots (R) := C;
                        elsif Slots (R) /= C then
                           Feasible := False;
                           exit;
                        end if;
                     end if;
                  end;
               end loop;
               if Feasible then
                  declare
                     P : String (1 .. LPos);
                  begin
                     for J in P'Range loop
                        P (J) := (if Slots (J - 1) = ASCII.NUL then 'r' else Slots (J - 1));
                     end loop;
                     return P;
                  end;
               end if;
            end;
         end loop;
         raise Constraint_Error with "No program in length range satisfies constraints";
      end;
   end Generate_Program;
end Barcode;
