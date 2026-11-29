--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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

package org.allbinary.AndroidUtil_SPARK with SPARK_Mode => On is
   procedure isMemoryRestrictive_SPARK (Java_Result : out Boolean);
   procedure isAndroid_SPARK (Java_Result : out Boolean);
end org.allbinary.AndroidUtil_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.AndroidUtil_SPARK with SPARK_Mode => On is

   procedure isMemoryRestrictive_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isMemoryRestrictive_SPARK;

   procedure isAndroid_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isAndroid_SPARK;

end org.allbinary.AndroidUtil_SPARK;

with org.allbinary.AndroidUtil_SPARK;


package body org.allbinary.AndroidUtil_Package is

   procedure Initialize_Fields (This : in out AndroidUtil'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out AndroidUtil'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return AndroidUtil_Access is
      This : constant AndroidUtil_Access := new AndroidUtil;
   begin
      AndroidUtil_Package.Initialize (This.all);
      return This;
   end Create;

   function isMemoryRestrictive return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.AndroidUtil_SPARK.isMemoryRestrictive_SPARK (Java_Result);
        return Java_Result;
   end isMemoryRestrictive;

   function isAndroid return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.AndroidUtil_SPARK.isAndroid_SPARK (Java_Result);
        return Java_Result;
   end isAndroid;

end org.allbinary.AndroidUtil_Package;


