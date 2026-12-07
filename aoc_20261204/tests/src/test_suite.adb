with Test_Barcode_Reader;

package body Test_Suite is

   function Suite return AUnit.Test_Suites.Access_Test_Suite is
      Ret : constant AUnit.Test_Suites.Access_Test_Suite :=
        new AUnit.Test_Suites.Test_Suite;
   begin
      Ret.Add_Test (new Test_Barcode_Reader.Test_Case);
      return Ret;
   end Suite;

end Test_Suite;
