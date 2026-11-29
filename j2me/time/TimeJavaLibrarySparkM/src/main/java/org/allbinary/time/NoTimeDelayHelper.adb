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

package org.allbinary.time.NoTimeDelayHelper_SPARK with SPARK_Mode => On is
   procedure isTimeTNT_SPARK (Java_Result : out Boolean);
   procedure isTimeSinceTNT_SPARK (delay_Id : Integer; Java_Result : out Boolean);
   procedure isTime_SPARK (currentTime : Long_Long_Integer; Java_Result : out Boolean);
   procedure isTimeSince_SPARK (delay_Id : Integer; currentTime : Long_Long_Integer; Java_Result : out Boolean);
end org.allbinary.time.NoTimeDelayHelper_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.time.NoTimeDelayHelper_SPARK with SPARK_Mode => On is

   procedure isTimeTNT_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := True;
        return;
   end isTimeTNT_SPARK;

   procedure isTimeSinceTNT_SPARK (delay_Id : Integer; Java_Result : out Boolean) is
   begin
        Java_Result := True;
        return;
   end isTimeSinceTNT_SPARK;

   procedure isTime_SPARK (currentTime : Long_Long_Integer; Java_Result : out Boolean) is
   begin
        Java_Result := True;
        return;
   end isTime_SPARK;

   procedure isTimeSince_SPARK (delay_Id : Integer; currentTime : Long_Long_Integer; Java_Result : out Boolean) is
   begin
        Java_Result := True;
        return;
   end isTimeSince_SPARK;

end org.allbinary.time.NoTimeDelayHelper_SPARK;

with org.allbinary.time.NoTimeDelayHelper_SPARK;


package body org.allbinary.time.NoTimeDelayHelper_Package is

   procedure Initialize_Fields (This : in out NoTimeDelayHelper'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out NoTimeDelayHelper'Class) is
   begin
        TimeDelayHelper_Package.Initialize (This, 0);
   end Initialize;

   function Create return NoTimeDelayHelper_Access is
      This : constant NoTimeDelayHelper_Access := new NoTimeDelayHelper;
   begin
      NoTimeDelayHelper_Package.Initialize (This.all);
      return This;
   end Create;

   function isTimeTNT (This : in out NoTimeDelayHelper) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.time.NoTimeDelayHelper_SPARK.isTimeTNT_SPARK (Java_Result);
        return Java_Result;
   end isTimeTNT;

   function isTimeSinceTNT (This : in out NoTimeDelayHelper; delay_Id : Integer) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.time.NoTimeDelayHelper_SPARK.isTimeSinceTNT_SPARK (delay_Id, Java_Result);
        return Java_Result;
   end isTimeSinceTNT;

   function isTime (This : in out NoTimeDelayHelper; currentTime : Long_Long_Integer) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.time.NoTimeDelayHelper_SPARK.isTime_SPARK (currentTime, Java_Result);
        return Java_Result;
   end isTime;

   function isTimeSince (This : in out NoTimeDelayHelper; delay_Id : Integer; currentTime : Long_Long_Integer) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.time.NoTimeDelayHelper_SPARK.isTimeSince_SPARK (delay_Id, currentTime, Java_Result);
        return Java_Result;
   end isTimeSince;

   procedure isTimeSinceTNT (This : in out NoTimeDelayHelper; delay_Id : Integer) is
      Java_Result : constant Boolean := NoTimeDelayHelper'Class (This).isTimeSinceTNT (delay_Id => delay_Id);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isTimeSinceTNT;

   procedure isTime (This : in out NoTimeDelayHelper; currentTime : Long_Long_Integer) is
      Java_Result : constant Boolean := NoTimeDelayHelper'Class (This).isTime (currentTime => currentTime);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isTime;

   procedure isTimeSince (This : in out NoTimeDelayHelper; delay_Id : Integer; currentTime : Long_Long_Integer) is
      Java_Result : constant Boolean := NoTimeDelayHelper'Class (This).isTimeSince (delay_Id => delay_Id, currentTime => currentTime);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isTimeSince;

begin
   null;
   SINGLETON := NoTimeDelayHelper_Package.Create;

end org.allbinary.time.NoTimeDelayHelper_Package;


