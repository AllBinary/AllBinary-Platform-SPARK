-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
--  Generated Code Do Not Modify

package org.allbinary.AvianUtil_SPARK with SPARK_Mode => On is
   procedure isAvian_SPARK (Java_Result : out Boolean);
end org.allbinary.AvianUtil_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.AvianUtil_SPARK with SPARK_Mode => On is

   procedure isAvian_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isAvian_SPARK;

end org.allbinary.AvianUtil_SPARK;

with org.allbinary.AvianUtil_SPARK;


package body org.allbinary.AvianUtil_Package is

   procedure Initialize_Fields (This : in out AvianUtil'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out AvianUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return AvianUtil_Access is
      This : constant AvianUtil_Access := new AvianUtil;
   begin
      AvianUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function isAvian return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.AvianUtil_SPARK.isAvian_SPARK (Java_Result);
        return Java_Result;
   end isAvian;

end org.allbinary.AvianUtil_Package;


