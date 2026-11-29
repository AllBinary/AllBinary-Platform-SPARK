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

package org.allbinary.graphics.opengles.OpenGLCapabilities_SPARK with SPARK_Mode => On is
   procedure isInitialized_SPARK (Java_Result : out Boolean);
   procedure isGlExtensionDrawTexture_SPARK (Java_Result : out Boolean);
   procedure isVertexBufferObjectSupport_SPARK (Java_Result : out Boolean);
   procedure isTextureSizeValid_SPARK (widthAndHeight : Integer; Java_Result : out Boolean);
end org.allbinary.graphics.opengles.OpenGLCapabilities_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.graphics.opengles.OpenGLCapabilities_SPARK with SPARK_Mode => On is

   procedure isInitialized_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := True;
        return;
   end isInitialized_SPARK;

   procedure isGlExtensionDrawTexture_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isGlExtensionDrawTexture_SPARK;

   procedure isVertexBufferObjectSupport_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isVertexBufferObjectSupport_SPARK;

   procedure isTextureSizeValid_SPARK (widthAndHeight : Integer; Java_Result : out Boolean) is
   begin
        Java_Result := True;
        return;
   end isTextureSizeValid_SPARK;

end org.allbinary.graphics.opengles.OpenGLCapabilities_SPARK;

with org.allbinary.graphics.opengles.OpenGLCapabilities_SPARK;

with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;

package body org.allbinary.graphics.opengles.OpenGLCapabilities_Package is

   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   procedure Initialize_Fields (This : in out OpenGLCapabilities'Class) is
   begin
      null;
      This.CUSTOM_GL_SURFACE_VIEW := True;
      This.VERSION_1_0 := To_Unbounded_String ("1.0");
      This.VERSION_1_1 := To_Unbounded_String ("1.1");
      This.VERSION_2_0 := To_Unbounded_String ("2.0");
      This.VERSION_3_0 := To_Unbounded_String ("3.0");
      This.VERSION_3_1 := To_Unbounded_String ("3.1");
      This.VERSION_3_2 := To_Unbounded_String ("3.2");
      This.VERSION_HIGHER_THAN_EXISTS := To_Unbounded_String ("999.999");
      This.glVersion := StringUtil_Package.getInstance.EMPTY_STRING;
      This.shaderVersion := 0;
      This.glInstanceVersion := StringUtil_Package.getInstance.EMPTY_STRING;
      This.maxTextureSize := 64;
   end Initialize_Fields;


   function getInstance return OpenGLCapabilities_Access is
   begin
        return OpenGLCapabilities_Package.instance;
   end getInstance;

   procedure Initialize (This : in out OpenGLCapabilities'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return OpenGLCapabilities_Access is
      This : constant OpenGLCapabilities_Access := new OpenGLCapabilities;
   begin
      OpenGLCapabilities_Package.Initialize (This.all);
      return This;
   end Create;

   function isInitialized (This : in out OpenGLCapabilities) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.graphics.opengles.OpenGLCapabilities_SPARK.isInitialized_SPARK (Java_Result);
        return Java_Result;
   end isInitialized;

   procedure initCapabilities (This : in out OpenGLCapabilities; gl_Param : access Java_Object'Class) is
      gl : constant Java_Object_Access := Java_Object_Access (gl_Param);
   begin
        null;
   end initCapabilities;

   function isGlExtensionDrawTexture (This : in out OpenGLCapabilities) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.graphics.opengles.OpenGLCapabilities_SPARK.isGlExtensionDrawTexture_SPARK (Java_Result);
        return Java_Result;
   end isGlExtensionDrawTexture;

   function getGlVersion (This : in out OpenGLCapabilities) return Unbounded_String is
   begin
        return This.glVersion;
   end getGlVersion;

   function isVertexBufferObjectSupport (This : in out OpenGLCapabilities) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.graphics.opengles.OpenGLCapabilities_SPARK.isVertexBufferObjectSupport_SPARK (Java_Result);
        return Java_Result;
   end isVertexBufferObjectSupport;

   function isTextureSizeValid (This : in out OpenGLCapabilities; widthAndHeight : Integer) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.graphics.opengles.OpenGLCapabilities_SPARK.isTextureSizeValid_SPARK (widthAndHeight, Java_Result);
        return Java_Result;
   end isTextureSizeValid;

   procedure isTextureSizeValid (This : in out OpenGLCapabilities; widthAndHeight : Integer) is
      Java_Result : constant Boolean := OpenGLCapabilities'Class (This).isTextureSizeValid (widthAndHeight => widthAndHeight);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isTextureSizeValid;

   procedure initCapabilities (This : in out OpenGLCapabilities; Value : Unbounded_String) is
   begin
      OpenGLCapabilities'Class (This).initCapabilities (Java_Box (Value));
   end initCapabilities;

begin
   null;
   instance := OpenGLCapabilities_Package.Create;

end org.allbinary.graphics.opengles.OpenGLCapabilities_Package;


