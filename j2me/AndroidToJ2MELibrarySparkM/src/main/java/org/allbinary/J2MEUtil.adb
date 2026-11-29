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

package org.allbinary.J2MEUtil_SPARK with SPARK_Mode => On is
   procedure isJ2ME_SPARK (Java_Result : out Boolean);
   procedure isJ2SE_SPARK (Java_Result : out Boolean);
   procedure isHTML_SPARK (Java_Result : out Boolean);
end org.allbinary.J2MEUtil_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.J2MEUtil_SPARK with SPARK_Mode => On is

   procedure isJ2ME_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isJ2ME_SPARK;

   procedure isJ2SE_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isJ2SE_SPARK;

   procedure isHTML_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isHTML_SPARK;

end org.allbinary.J2MEUtil_SPARK;

with org.allbinary.J2MEUtil_SPARK;


package body org.allbinary.J2MEUtil_Package is

   procedure Initialize_Fields (This : in out J2MEUtil'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out J2MEUtil'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return J2MEUtil_Access is
      This : constant J2MEUtil_Access := new J2MEUtil;
   begin
      J2MEUtil_Package.Initialize (This.all);
      return This;
   end Create;

   function isJ2ME return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.J2MEUtil_SPARK.isJ2ME_SPARK (Java_Result);
        return Java_Result;
   end isJ2ME;

   function isJ2SE return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.J2MEUtil_SPARK.isJ2SE_SPARK (Java_Result);
        return Java_Result;
   end isJ2SE;

   function isHTML return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.J2MEUtil_SPARK.isHTML_SPARK (Java_Result);
        return Java_Result;
   end isHTML;

end org.allbinary.J2MEUtil_Package;


