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


with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.util.BasicArrayList_Package_References;
with org.allbinary.util.BasicArrayListD_Package; use org.allbinary.util.BasicArrayListD_Package;
with org.allbinary.TsUtil_Package; use org.allbinary.TsUtil_Package;
with org.allbinary.logic.StdUtil_Package; use org.allbinary.logic.StdUtil_Package;
with org.allbinary.logic.communication.http.AcceptableResponseFactory_Package; use org.allbinary.logic.communication.http.AcceptableResponseFactory_Package;
with org.allbinary.util.ABHashMap_Package;
with org.allbinary.util.ABHashtable_Package;
with org.allbinary.util.ABStack_Package;
with org.allbinary.util.ABVector_Package;
with org.allbinary.logic.communication.http.AcceptableResponse_Package;
with org.allbinary.logic.communication.http.AcceptableResponseFactory_Package;
with org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.logic.java.exception_Id.ExceptionUtil_Package;
with org.allbinary.logic.communication.log.Log_Package;
with org.allbinary.logic.communication.log.LogFormatUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.time.TimeStampUtil_Package;

package body org.allbinary.logic.communication.http.AcceptableResponseUtil_Package is

   package BasicArrayListD_Package renames Standard.org.allbinary.util.BasicArrayListD_Package;
   package TsUtil_Package renames Standard.org.allbinary.TsUtil_Package;
   subtype BasicArrayList_Access is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access;
   function "=" (Left, Right : BasicArrayList_Access) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array;
   function "=" (Left, Right : BasicArrayList_Access_Array) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array_Access is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array_Access;
   function "=" (Left, Right : BasicArrayList_Access_Array_Access) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array_Access_Array is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array_Access_Array;
   function "=" (Left, Right : BasicArrayList_Access_Array_Access_Array) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array_Access_Array_Access is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BasicArrayList_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   procedure Initialize_Fields (This : in out AcceptableResponseUtil'Class) is
   begin
      null;
      This.candidateVector := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.tagNameVector := BasicArrayList_Access (BasicArrayListD_Package.Create);
   end Initialize_Fields;

   procedure Initialize (This : in out AcceptableResponseUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return AcceptableResponseUtil_Access is
      This : constant AcceptableResponseUtil_Access := new AcceptableResponseUtil;
   begin
      AcceptableResponseUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return AcceptableResponseUtil_Access is
   begin
        return AcceptableResponseUtil_Package.instance;
   end getInstance;

   --  Java static initializer: call this once
   procedure Initializer is
   begin
        TsUtil_Package.getInstance.hashCode (AcceptableResponseFactory_Package.getInstance.HTML);
   end Initializer;

   function get (This : in out AcceptableResponseUtil; index : Integer) return Unbounded_String is
   begin
        return Java_Unbox (This.candidateVector.get (index));
   end get;

   function getTagName (This : in out AcceptableResponseUtil; index : Integer) return Unbounded_String is
   begin
        return Java_Unbox (This.tagNameVector.get (index));
   end getTagName;

   function size (This : in out AcceptableResponseUtil) return Integer is
   begin
        return This.candidateVector.size;
   end size;

   procedure get (This : in out AcceptableResponseUtil; index : Integer) is
      Java_Result : constant Unbounded_String := AcceptableResponseUtil'Class (This).get (index => index);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end get;

   procedure getTagName (This : in out AcceptableResponseUtil; index : Integer) is
      Java_Result : constant Unbounded_String := AcceptableResponseUtil'Class (This).getTagName (index => index);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getTagName;

begin
   null;
   instance := AcceptableResponseUtil_Package.Create;

end org.allbinary.logic.communication.http.AcceptableResponseUtil_Package;


