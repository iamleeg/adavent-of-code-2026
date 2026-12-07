with Test_Barcode_Reader;
with Test_Barcode_Symbols;
with Test_Program_Generation;

package body Test_Suite is

   function Suite return AUnit.Test_Suites.Access_Test_Suite is
      Ret : constant AUnit.Test_Suites.Access_Test_Suite :=
        new AUnit.Test_Suites.Test_Suite;
   begin
      Ret.Add_Test (new Test_Barcode_Reader.Test_Case);
      Ret.Add_Test (new Test_Barcode_Symbols.Test_Case);
      Ret.Add_Test (new Test_Program_Generation.Test_Case);
      return Ret;
   end Suite;

end Test_Suite;
