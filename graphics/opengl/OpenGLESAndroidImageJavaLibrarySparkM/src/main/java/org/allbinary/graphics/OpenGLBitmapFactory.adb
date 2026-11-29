--  Generated Code Do Not Modify


with java.io.InputStream_Package; use java.io.InputStream_Package;
with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;
with android.graphics.Bitmap_Package; use android.graphics.Bitmap_Package;
with android.graphics.BitmapFactory_Package; use android.graphics.BitmapFactory_Package;
with org.allbinary.platform.graphics.PlatformBitmapBaseFactory_Package; use org.allbinary.platform.graphics.PlatformBitmapBaseFactory_Package;
with org.allbinary.platform.graphics.PlatformBitmapBase_Package; use org.allbinary.platform.graphics.PlatformBitmapBase_Package;
with org.allbinary.platform.graphics.PlatformBitmapBase_Package_References;
with org.microemu.android.device.AndroidImageInterface_Package; use org.microemu.android.device.AndroidImageInterface_Package;
with org.allbinary.graphics.OpenGLBitmapConfig_Package; use org.allbinary.graphics.OpenGLBitmapConfig_Package;
with org.allbinary.graphics.OpenGLBitmapConfig_Package_References;
with org.allbinary.graphics.OpenGLBitmap_Package; use org.allbinary.graphics.OpenGLBitmap_Package;
with org.allbinary.graphics.OpenGLBitmap_Package_References;
with org.allbinary.graphics.OpenGLBitmap_Package;
with org.allbinary.graphics.OpenGLBitmapConfig_Package;

package body org.allbinary.graphics.OpenGLBitmapFactory_Package is

   package Bitmap_Package renames Standard.android.graphics.Bitmap_Package;
   package BitmapFactory_Package renames Standard.android.graphics.BitmapFactory_Package;
   package AndroidImageInterface_Package renames Standard.org.microemu.android.device.AndroidImageInterface_Package;
   subtype Image_Access is javax.microedition.lcdui.Image_Package_References.Image_Access;
   function "=" (Left, Right : Image_Access) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array is javax.microedition.lcdui.Image_Package_References.Image_Access_Array;
   function "=" (Left, Right : Image_Access_Array) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access is javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array is javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array;
   function "=" (Left, Right : Image_Access_Array_Access_Array) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array_Access is javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access_Array_Access) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype PlatformBitmapBase_Access is org.allbinary.platform.graphics.PlatformBitmapBase_Package_References.PlatformBitmapBase_Access;
   function "=" (Left, Right : PlatformBitmapBase_Access) return Boolean renames org.allbinary.platform.graphics.PlatformBitmapBase_Package_References."=";
   subtype PlatformBitmapBase_Access_Array is org.allbinary.platform.graphics.PlatformBitmapBase_Package_References.PlatformBitmapBase_Access_Array;
   function "=" (Left, Right : PlatformBitmapBase_Access_Array) return Boolean renames org.allbinary.platform.graphics.PlatformBitmapBase_Package_References."=";
   subtype PlatformBitmapBase_Access_Array_Access is org.allbinary.platform.graphics.PlatformBitmapBase_Package_References.PlatformBitmapBase_Access_Array_Access;
   function "=" (Left, Right : PlatformBitmapBase_Access_Array_Access) return Boolean renames org.allbinary.platform.graphics.PlatformBitmapBase_Package_References."=";
   subtype PlatformBitmapBase_Access_Array_Access_Array is org.allbinary.platform.graphics.PlatformBitmapBase_Package_References.PlatformBitmapBase_Access_Array_Access_Array;
   function "=" (Left, Right : PlatformBitmapBase_Access_Array_Access_Array) return Boolean renames org.allbinary.platform.graphics.PlatformBitmapBase_Package_References."=";
   subtype PlatformBitmapBase_Access_Array_Access_Array_Access is org.allbinary.platform.graphics.PlatformBitmapBase_Package_References.PlatformBitmapBase_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PlatformBitmapBase_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.platform.graphics.PlatformBitmapBase_Package_References."=";
   subtype OpenGLBitmapConfig_Access is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access;
   function "=" (Left, Right : OpenGLBitmapConfig_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array_Access is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array_Access;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array_Access_Array is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array_Access_Array;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array_Access_Array_Access is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array_Access_Array_Access;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmap_Access is org.allbinary.graphics.OpenGLBitmap_Package_References.OpenGLBitmap_Access;
   function "=" (Left, Right : OpenGLBitmap_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmap_Package_References."=";
   subtype OpenGLBitmap_Access_Array is org.allbinary.graphics.OpenGLBitmap_Package_References.OpenGLBitmap_Access_Array;
   function "=" (Left, Right : OpenGLBitmap_Access_Array) return Boolean renames org.allbinary.graphics.OpenGLBitmap_Package_References."=";
   subtype OpenGLBitmap_Access_Array_Access is org.allbinary.graphics.OpenGLBitmap_Package_References.OpenGLBitmap_Access_Array_Access;
   function "=" (Left, Right : OpenGLBitmap_Access_Array_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmap_Package_References."=";
   subtype OpenGLBitmap_Access_Array_Access_Array is org.allbinary.graphics.OpenGLBitmap_Package_References.OpenGLBitmap_Access_Array_Access_Array;
   function "=" (Left, Right : OpenGLBitmap_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.OpenGLBitmap_Package_References."=";
   subtype OpenGLBitmap_Access_Array_Access_Array_Access is org.allbinary.graphics.OpenGLBitmap_Package_References.OpenGLBitmap_Access_Array_Access_Array_Access;
   function "=" (Left, Right : OpenGLBitmap_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmap_Package_References."=";
   procedure Initialize_Fields (This : in out OpenGLBitmapFactory'Class) is
   begin
      null;
      This.ARGB_8888 := OpenGLBitmapConfig_Package.Create (Bitmap_Package.Config.ARGB_8888);
   end Initialize_Fields;

   procedure Initialize (This : in out OpenGLBitmapFactory'Class) is
   begin
      PlatformBitmapBaseFactory_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return OpenGLBitmapFactory_Access is
      This : constant OpenGLBitmapFactory_Access := new OpenGLBitmapFactory;
   begin
      OpenGLBitmapFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return OpenGLBitmapFactory_Access is
   begin
        return OpenGLBitmapFactory_Package.instance;
   end getInstance;

   function createBitmap (This : in out OpenGLBitmapFactory; width : Integer; height : Integer; config_Param : access OpenGLBitmapConfig_Package.OpenGLBitmapConfig'Class) return OpenGLBitmap_Access is
      config : constant OpenGLBitmapConfig_Access := OpenGLBitmapConfig_Access (config_Param);
   begin
        return OpenGLBitmap_Package.Create (Bitmap_Package.createBitmap (width, height, config.bitmapConfig));
   end createBitmap;

   --  throws IOException
   function decodeStream (This : in out OpenGLBitmapFactory; inputStream_Param : access InputStream_Package.InputStream'Class) return OpenGLBitmap_Access is
      inputStream : constant InputStream_Access := InputStream_Access (inputStream_Param);
   begin
        return OpenGLBitmap_Package.Create (BitmapFactory_Package.decodeStream (inputStream));
   end decodeStream;

   function createBitmap (This : in out OpenGLBitmapFactory; image_Param : access Image_Package.Image'Class) return PlatformBitmapBase_Access is
      image : constant Image_Access := Image_Access (image_Param);
   begin
        return PlatformBitmapBase_Access (OpenGLBitmap_Package.Create (AndroidImageInterface_Access (image).getBitmap));
   end createBitmap;

   procedure createBitmap (This : in out OpenGLBitmapFactory; width : Integer; height : Integer; config_Param : access OpenGLBitmapConfig_Package.OpenGLBitmapConfig'Class) is
      Java_Result : constant OpenGLBitmap_Access := OpenGLBitmapFactory'Class (This).createBitmap (width => width, height => height, config_Param => config_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createBitmap;

   procedure decodeStream (This : in out OpenGLBitmapFactory; inputStream_Param : access InputStream_Package.InputStream'Class) is
      Java_Result : constant OpenGLBitmap_Access := OpenGLBitmapFactory'Class (This).decodeStream (inputStream_Param => inputStream_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end decodeStream;

   procedure createBitmap (This : in out OpenGLBitmapFactory; image_Param : access Image_Package.Image'Class) is
      Java_Result : constant PlatformBitmapBase_Access := OpenGLBitmapFactory'Class (This).createBitmap (image_Param => image_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createBitmap;

begin
   null;
   instance := OpenGLBitmapFactory_Package.Create;

end org.allbinary.graphics.OpenGLBitmapFactory_Package;


