with Distance_Tests;

package body Test_Suite is

   function Suite return AUnit.Test_Suites.Access_Test_Suite is
      Ret : constant AUnit.Test_Suites.Access_Test_Suite :=
        new AUnit.Test_Suites.Test_Suite;
   begin
      Ret.Add_Test (new Distance_Tests.Test_Case);
      return Ret;
   end Suite;

end Test_Suite;
