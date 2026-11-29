--  Generated Code Do Not Modify

package org.allbinary.KotlinUtil_SPARK with SPARK_Mode => On is
   procedure isKotlin_SPARK (Java_Result : out Boolean);
end org.allbinary.KotlinUtil_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.KotlinUtil_SPARK with SPARK_Mode => On is

   procedure isKotlin_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isKotlin_SPARK;

end org.allbinary.KotlinUtil_SPARK;

with org.allbinary.KotlinUtil_SPARK;

with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;

package body org.allbinary.KotlinUtil_Package is

   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   procedure Initialize_Fields (This : in out KotlinUtil'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out KotlinUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return KotlinUtil_Access is
      This : constant KotlinUtil_Access := new KotlinUtil;
   begin
      KotlinUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function isKotlin return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.KotlinUtil_SPARK.isKotlin_SPARK (Java_Result);
        return Java_Result;
   end isKotlin;

   function getShortName return Unbounded_String is
   begin
        return StringUtil_Package.getInstance.EMPTY_STRING;
   end getShortName;

end org.allbinary.KotlinUtil_Package;


