-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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

package org.allbinary.thread.NullPriorityRunnable_SPARK with SPARK_Mode => On is
   procedure getPriority_SPARK (Java_Result : out Integer);
   procedure isDone_SPARK (Java_Result : out Boolean);
end org.allbinary.thread.NullPriorityRunnable_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.thread.NullPriorityRunnable_SPARK with SPARK_Mode => On is

   procedure getPriority_SPARK (Java_Result : out Integer) is
   begin
        Java_Result := 0;
        return;
   end getPriority_SPARK;

   procedure isDone_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := True;
        return;
   end isDone_SPARK;

end org.allbinary.thread.NullPriorityRunnable_SPARK;

with org.allbinary.thread.NullPriorityRunnable_SPARK;


package body org.allbinary.thread.NullPriorityRunnable_Package is

   procedure Initialize_Fields (This : in out NullPriorityRunnable'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NullPriorityRunnable'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NullPriorityRunnable_Access is
      This : constant NullPriorityRunnable_Access := new NullPriorityRunnable;
   begin
      NullPriorityRunnable_Package.Initialize (This.all);
      return This;
   end Create;


   function getPriority (This : in out NullPriorityRunnable) return Integer is
      Java_Result : Integer;
   begin
        Standard.org.allbinary.thread.NullPriorityRunnable_SPARK.getPriority_SPARK (Java_Result);
        return Java_Result;
   end getPriority;

   function isDone (This : in out NullPriorityRunnable) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.thread.NullPriorityRunnable_SPARK.isDone_SPARK (Java_Result);
        return Java_Result;
   end isDone;

   procedure reset (This : in out NullPriorityRunnable) is
   begin
        null;
   end reset;

   procedure run (This : in out NullPriorityRunnable) is
   begin
        null;
   end run;

end org.allbinary.thread.NullPriorityRunnable_Package;


