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

package org.allbinary.debug.NoDebug_SPARK with SPARK_Mode => On is
   procedure getMaxTime_SPARK (Java_Result : out Long_Long_Integer);
   procedure getStartTime_SPARK (Java_Result : out Long_Long_Integer);
   procedure isRunning_SPARK (Java_Result : out Boolean);
end org.allbinary.debug.NoDebug_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.debug.NoDebug_SPARK with SPARK_Mode => On is

   procedure getMaxTime_SPARK (Java_Result : out Long_Long_Integer) is
   begin
        Java_Result := 10000;
        return;
   end getMaxTime_SPARK;

   procedure getStartTime_SPARK (Java_Result : out Long_Long_Integer) is
   begin
        Java_Result := 0;
        return;
   end getStartTime_SPARK;

   procedure isRunning_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isRunning_SPARK;

end org.allbinary.debug.NoDebug_SPARK;

with org.allbinary.debug.NoDebug_SPARK;


package body org.allbinary.debug.NoDebug_Package is

   procedure Initialize_Fields (This : in out NoDebug'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NoDebug'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NoDebug_Access is
      This : constant NoDebug_Access := new NoDebug;
   begin
      NoDebug_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return DebugInterface_Access is
   begin
        return NoDebug_Package.SINGLETON;
   end getInstance;

   procedure start (This : in out NoDebug) is
   begin
        null;
   end start;

   procedure stop (This : in out NoDebug) is
   begin
        null;
   end stop;

   function getMaxTime (This : in out NoDebug) return Long_Long_Integer is
      Java_Result : Long_Long_Integer;
   begin
        Standard.org.allbinary.debug.NoDebug_SPARK.getMaxTime_SPARK (Java_Result);
        return Java_Result;
   end getMaxTime;

   function getStartTime (This : in out NoDebug) return Long_Long_Integer is
      Java_Result : Long_Long_Integer;
   begin
        Standard.org.allbinary.debug.NoDebug_SPARK.getStartTime_SPARK (Java_Result);
        return Java_Result;
   end getStartTime;

   function isRunning (This : in out NoDebug) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.debug.NoDebug_SPARK.isRunning_SPARK (Java_Result);
        return Java_Result;
   end isRunning;

begin
   null;
   SINGLETON := DebugInterface_Access (NoDebug_Package.Create);

end org.allbinary.debug.NoDebug_Package;


