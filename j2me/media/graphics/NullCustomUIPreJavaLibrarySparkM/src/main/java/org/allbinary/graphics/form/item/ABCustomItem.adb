--  Generated Code Do Not Modify

package org.allbinary.graphics.form.item.ABCustomItem_SPARK with SPARK_Mode => On is
   procedure isFocusable_SPARK (Java_Result : out Boolean);
   procedure getHeight_SPARK (Java_Result : out Integer);
   procedure getValue_SPARK (Java_Result : out Float);
   procedure getMinimumWidth_SPARK (Java_Result : out Integer);
   procedure getMinimumHeight_SPARK (Java_Result : out Integer);
end org.allbinary.graphics.form.item.ABCustomItem_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.graphics.form.item.ABCustomItem_SPARK with SPARK_Mode => On is

   procedure isFocusable_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isFocusable_SPARK;

   procedure getHeight_SPARK (Java_Result : out Integer) is
   begin
        Java_Result := 0;
        return;
   end getHeight_SPARK;

   procedure getValue_SPARK (Java_Result : out Float) is
   begin
        Java_Result := 0.0;
        return;
   end getValue_SPARK;

   procedure getMinimumWidth_SPARK (Java_Result : out Integer) is
   begin
        Java_Result := 0;
        return;
   end getMinimumWidth_SPARK;

   procedure getMinimumHeight_SPARK (Java_Result : out Integer) is
   begin
        Java_Result := 0;
        return;
   end getMinimumHeight_SPARK;

end org.allbinary.graphics.form.item.ABCustomItem_SPARK;

with org.allbinary.graphics.form.item.ABCustomItem_SPARK;

with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with javax.microedition.lcdui.Graphics_Package_References;
with javax.microedition.lcdui.Screen_Package; use javax.microedition.lcdui.Screen_Package;
with javax.microedition.lcdui.Screen_Package_References;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.BasicColor_Package_References;
with org.allbinary.graphics.color.BasicColorFactory_Package; use org.allbinary.graphics.color.BasicColorFactory_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with javax.microedition.lcdui.Alert_Package;
with javax.microedition.lcdui.AlertType_Package;
with org.microemu.device.ui.AlertUI_Package;
with javax.microedition.lcdui.BaseDisplay_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.microemu.device.ui.CanvasUI_Package;
with javax.microedition.lcdui.ChoiceGroup_Package;
with javax.microedition.lcdui.ChoiceItem_Package;
with javax.microedition.lcdui.Command_Package;
with javax.microedition.lcdui.CommandListener_Package;
with org.microemu.device.ui.CommandUI_Package;
with org.microemu.device.Device_Package;
with org.microemu.device.DeviceDisplay_Package;
with javax.microedition.lcdui.Display_Package;
with javax.microedition.lcdui.DisplayAccessor_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.microemu.device.ui.DisplayableUI_Package;
with javax.microedition.lcdui.Event_Package;
with org.microemu.device.ui.EventDispatcher_Package;
with javax.microedition.lcdui.Font_Package;
with org.microemu.device.FontManager_Package;
with javax.microedition.lcdui.Form_Package;
with org.microemu.device.ui.FormUI_Package;
with javax.microedition.lcdui.Gauge_Package;
with javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.ImageStringItem_Package;
with org.microemu.device.InputMethod_Package;
with org.microemu.device.InputMethodEvent_Package;
with org.microemu.device.InputMethodListener_Package;
with javax.microedition.lcdui.Item_Package;
with javax.microedition.lcdui.ItemCommandListener_Package;
with javax.microedition.lcdui.ItemStateListener_Package;
with javax.microedition.lcdui.List_Package;
with org.microemu.device.ui.ListUI_Package;
with javax.microedition.midlet.MIDlet_Package;
with org.microemu.device.MutableImage_Package;
with org.microemu.device.ui.PaintEvent_Package;
with org.microemu.device.ui.PointerEvent_Package;
with javax.microedition.lcdui.StringComponent_Package;
with org.allbinary.thread.SynchObject_Package;
with javax.microedition.lcdui.TextBox_Package;
with org.microemu.device.ui.TextBoxUI_Package;
with javax.microedition.lcdui.TextField_Package;
with javax.microedition.lcdui.Ticker_Package;
with org.microemu.device.ui.UIFactory_Package;

package body org.allbinary.graphics.form.item.ABCustomItem_Package is

   package BasicColorFactory_Package renames Standard.org.allbinary.graphics.color.BasicColorFactory_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   subtype Graphics_Access is javax.microedition.lcdui.Graphics_Package_References.Graphics_Access;
   function "=" (Left, Right : Graphics_Access) return Boolean renames javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array is javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array;
   function "=" (Left, Right : Graphics_Access_Array) return Boolean renames javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array_Access is javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array_Access;
   function "=" (Left, Right : Graphics_Access_Array_Access) return Boolean renames javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array_Access_Array is javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array_Access_Array;
   function "=" (Left, Right : Graphics_Access_Array_Access_Array) return Boolean renames javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array_Access_Array_Access is javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Graphics_Access_Array_Access_Array_Access) return Boolean renames javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Screen_Access is javax.microedition.lcdui.Screen_Package_References.Screen_Access;
   function "=" (Left, Right : Screen_Access) return Boolean renames javax.microedition.lcdui.Screen_Package_References."=";
   subtype Screen_Access_Array is javax.microedition.lcdui.Screen_Package_References.Screen_Access_Array;
   function "=" (Left, Right : Screen_Access_Array) return Boolean renames javax.microedition.lcdui.Screen_Package_References."=";
   subtype Screen_Access_Array_Access is javax.microedition.lcdui.Screen_Package_References.Screen_Access_Array_Access;
   function "=" (Left, Right : Screen_Access_Array_Access) return Boolean renames javax.microedition.lcdui.Screen_Package_References."=";
   subtype Screen_Access_Array_Access_Array is javax.microedition.lcdui.Screen_Package_References.Screen_Access_Array_Access_Array;
   function "=" (Left, Right : Screen_Access_Array_Access_Array) return Boolean renames javax.microedition.lcdui.Screen_Package_References."=";
   subtype Screen_Access_Array_Access_Array_Access is javax.microedition.lcdui.Screen_Package_References.Screen_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Screen_Access_Array_Access_Array_Access) return Boolean renames javax.microedition.lcdui.Screen_Package_References."=";
   subtype BasicColor_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access;
   function "=" (Left, Right : BasicColor_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array;
   function "=" (Left, Right : BasicColor_Access_Array) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access;
   function "=" (Left, Right : BasicColor_Access_Array_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array;
   function "=" (Left, Right : BasicColor_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BasicColor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   procedure Initialize_Fields (This : in out ABCustomItem'Class) is
   begin
      null;
   end Initialize_Fields;


   function getNullInstance return ABCustomItem_Access is
   begin
        if (Java_Object_Access (ABCustomItem_Package.NULL_CUSTOM_ITEM)) = (Java_Object_Access (NullUtil_Package.getInstance.NULL_OBJECT)) then
            ABCustomItem_Package.NULL_CUSTOM_ITEM := Java_Object_Access (ABCustomItem_Package.Create (StringUtil_Package.getInstance.EMPTY_STRING, BasicColorFactory_Package.getInstance.BLACK, BasicColorFactory_Package.getInstance.WHITE));
        end if;
        return ABCustomItem_Access (ABCustomItem_Package.NULL_CUSTOM_ITEM);
   end getNullInstance;

   procedure Initialize (This : in out ABCustomItem'Class; label : Unbounded_String; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) is
      backgroundBasicColor : constant BasicColor_Access := BasicColor_Access (backgroundBasicColor_Param);
      foregroundBasicColor : constant BasicColor_Access := BasicColor_Access (foregroundBasicColor_Param);
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create (label : Unbounded_String; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return ABCustomItem_Access is
      This : constant ABCustomItem_Access := new ABCustomItem;
   begin
      ABCustomItem_Package.Initialize (This.all, label, backgroundBasicColor_Param, foregroundBasicColor_Param);
      return This;
   end Create;

   procedure setOwner (This : in out ABCustomItem; owner_Param : access Screen_Package.Screen'Class) is
      owner : constant Screen_Access := Screen_Access (owner_Param);
   begin
        null;
   end setOwner;

   procedure paintXY (This : in out ABCustomItem; graphics_Param : access Graphics_Package.Graphics'Class; x : Integer; y : Integer) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        null;
   end paintXY;

   procedure paintUnselected (This : in out ABCustomItem; graphics_Param : access Graphics_Package.Graphics'Class; x : Integer; y : Integer) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        null;
   end paintUnselected;

   function isFocusable (This : in out ABCustomItem) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.graphics.form.item.ABCustomItem_SPARK.isFocusable_SPARK (Java_Result);
        return Java_Result;
   end isFocusable;

   function getLabel (This : in out ABCustomItem) return Unbounded_String is
   begin
        return StringUtil_Package.getInstance.EMPTY_STRING;
   end getLabel;

   procedure setLabel (This : in out ABCustomItem; label : Unbounded_String) is
   begin
        null;
   end setLabel;

   function getHeight (This : in out ABCustomItem) return Integer is
      Java_Result : Integer;
   begin
        Standard.org.allbinary.graphics.form.item.ABCustomItem_SPARK.getHeight_SPARK (Java_Result);
        return Java_Result;
   end getHeight;

   procedure setHeight (This : in out ABCustomItem; height : Integer) is
   begin
        null;
   end setHeight;

   function getValue (This : in out ABCustomItem) return Float is
      Java_Result : Float;
   begin
        Standard.org.allbinary.graphics.form.item.ABCustomItem_SPARK.getValue_SPARK (Java_Result);
        return Java_Result;
   end getValue;

   procedure setValue (This : in out ABCustomItem; value : Float) is
   begin
        null;
   end setValue;

   function getMinimumWidth (This : in out ABCustomItem) return Integer is
      Java_Result : Integer;
   begin
        Standard.org.allbinary.graphics.form.item.ABCustomItem_SPARK.getMinimumWidth_SPARK (Java_Result);
        return Java_Result;
   end getMinimumWidth;

   function getMinimumHeight (This : in out ABCustomItem) return Integer is
      Java_Result : Integer;
   begin
        Standard.org.allbinary.graphics.form.item.ABCustomItem_SPARK.getMinimumHeight_SPARK (Java_Result);
        return Java_Result;
   end getMinimumHeight;

   procedure preMeasurement (This : in out ABCustomItem; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        null;
   end preMeasurement;

begin
   null;
   NULL_CUSTOM_ITEM := NullUtil_Package.getInstance.NULL_OBJECT;

end org.allbinary.graphics.form.item.ABCustomItem_Package;


