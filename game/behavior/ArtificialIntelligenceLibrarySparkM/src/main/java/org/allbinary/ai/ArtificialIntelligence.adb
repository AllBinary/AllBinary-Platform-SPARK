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

package org.allbinary.ai.ArtificialIntelligence_SPARK with SPARK_Mode => On is
   procedure getId_SPARK (Java_Result : out Integer);
end org.allbinary.ai.ArtificialIntelligence_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.ai.ArtificialIntelligence_SPARK with SPARK_Mode => On is

   procedure getId_SPARK (Java_Result : out Integer) is
   begin
        Java_Result := 1;
        return;
   end getId_SPARK;

end org.allbinary.ai.ArtificialIntelligence_SPARK;

with org.allbinary.ai.ArtificialIntelligence_SPARK;

with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package_References;

package body org.allbinary.ai.ArtificialIntelligence_Package is

   subtype AllBinaryLayerManager_Access is org.allbinary.layer.AllBinaryLayerManager_Package_References.AllBinaryLayerManager_Access;
   function "=" (Left, Right : AllBinaryLayerManager_Access) return Boolean renames org.allbinary.layer.AllBinaryLayerManager_Package_References."=";
   subtype AllBinaryLayerManager_Access_Array is org.allbinary.layer.AllBinaryLayerManager_Package_References.AllBinaryLayerManager_Access_Array;
   function "=" (Left, Right : AllBinaryLayerManager_Access_Array) return Boolean renames org.allbinary.layer.AllBinaryLayerManager_Package_References."=";
   subtype AllBinaryLayerManager_Access_Array_Access is org.allbinary.layer.AllBinaryLayerManager_Package_References.AllBinaryLayerManager_Access_Array_Access;
   function "=" (Left, Right : AllBinaryLayerManager_Access_Array_Access) return Boolean renames org.allbinary.layer.AllBinaryLayerManager_Package_References."=";
   subtype AllBinaryLayerManager_Access_Array_Access_Array is org.allbinary.layer.AllBinaryLayerManager_Package_References.AllBinaryLayerManager_Access_Array_Access_Array;
   function "=" (Left, Right : AllBinaryLayerManager_Access_Array_Access_Array) return Boolean renames org.allbinary.layer.AllBinaryLayerManager_Package_References."=";
   subtype AllBinaryLayerManager_Access_Array_Access_Array_Access is org.allbinary.layer.AllBinaryLayerManager_Package_References.AllBinaryLayerManager_Access_Array_Access_Array_Access;
   function "=" (Left, Right : AllBinaryLayerManager_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.layer.AllBinaryLayerManager_Package_References."=";
   procedure Initialize_Fields (This : in out ArtificialIntelligence'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return ArtificialIntelligence_Access is
   begin
        return ArtificialIntelligence_Package.instance;
   end getInstance;

   procedure Initialize (This : in out ArtificialIntelligence'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return ArtificialIntelligence_Access is
      This : constant ArtificialIntelligence_Access := new ArtificialIntelligence;
   begin
      ArtificialIntelligence_Package.Initialize (This.all);
      return This;
   end Create;

   --  throws Exception
   procedure processAI (This : in out ArtificialIntelligence; layerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class) is
      layerManager : constant AllBinaryLayerManager_Access := AllBinaryLayerManager_Access (layerManager_Param);
   begin
        null;
   end processAI;

   function getId (This : in out ArtificialIntelligence) return Integer is
      Java_Result : Integer;
   begin
        Standard.org.allbinary.ai.ArtificialIntelligence_SPARK.getId_SPARK (Java_Result);
        return Java_Result;
   end getId;

begin
   null;
   
   instance := ArtificialIntelligence_Package.Create;

end org.allbinary.ai.ArtificialIntelligence_Package;


