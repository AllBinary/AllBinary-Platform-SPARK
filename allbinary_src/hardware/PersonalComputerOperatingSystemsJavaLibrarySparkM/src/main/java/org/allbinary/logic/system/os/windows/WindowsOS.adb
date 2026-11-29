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

package org.allbinary.logic.system.os.windows.WindowsOS_SPARK with SPARK_Mode => On is
   procedure isAutoHide_SPARK (Java_Result : out Boolean);
end org.allbinary.logic.system.os.windows.WindowsOS_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.logic.system.os.windows.WindowsOS_SPARK with SPARK_Mode => On is

   procedure isAutoHide_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := True;
        return;
   end isAutoHide_SPARK;

end org.allbinary.logic.system.os.windows.WindowsOS_SPARK;

with org.allbinary.logic.system.os.windows.WindowsOS_SPARK;

with org.allbinary.logic.system.os.GenericOperatingSystem_Package; use org.allbinary.logic.system.os.GenericOperatingSystem_Package;
with org.allbinary.logic.java.character_Id.CharacterSet_Package;

package body org.allbinary.logic.system.os.windows.WindowsOS_Package is

   procedure Initialize_Fields (This : in out WindowsOS'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out WindowsOS'Class) is
   begin
      GenericOperatingSystem_Package.Initialize (This);
      Initialize_Fields (This);
        This.scalable := True;
   end Initialize;

   function Create return WindowsOS_Access is
      This : constant WindowsOS_Access := new WindowsOS;
   begin
      WindowsOS_Package.Initialize (This.all);
      return This;
   end Create;

   function isAutoHide (This : in out WindowsOS) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.logic.system.os.windows.WindowsOS_SPARK.isAutoHide_SPARK (Java_Result);
        return Java_Result;
   end isAutoHide;

end org.allbinary.logic.system.os.windows.WindowsOS_Package;


