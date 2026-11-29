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


with org.allbinary.util.CircularIndexUtil_Package; use org.allbinary.util.CircularIndexUtil_Package;
with org.allbinary.util.CircularIndexUtil_Package_References;
with org.allbinary.game.layer.weapon.WeaponLayer_Package; use org.allbinary.game.layer.weapon.WeaponLayer_Package;
with org.allbinary.game.layer.weapon.WeaponLayer_Package_References;
with org.allbinary.game.layer.weapon.CollidableWeaponBehavior_Package;
with org.allbinary.game.layer.weapon.WeaponLayer_Package;

package body org.allbinary.game.layer.weapon.WeaponLayerArrayLayerCircularStaticPool_Package is

   subtype CircularIndexUtil_Access is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access;
   function "=" (Left, Right : CircularIndexUtil_Access) return Boolean renames org.allbinary.util.CircularIndexUtil_Package_References."=";
   subtype CircularIndexUtil_Access_Array is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array;
   function "=" (Left, Right : CircularIndexUtil_Access_Array) return Boolean renames org.allbinary.util.CircularIndexUtil_Package_References."=";
   subtype CircularIndexUtil_Access_Array_Access is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array_Access;
   function "=" (Left, Right : CircularIndexUtil_Access_Array_Access) return Boolean renames org.allbinary.util.CircularIndexUtil_Package_References."=";
   subtype CircularIndexUtil_Access_Array_Access_Array is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array_Access_Array;
   function "=" (Left, Right : CircularIndexUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.util.CircularIndexUtil_Package_References."=";
   subtype CircularIndexUtil_Access_Array_Access_Array_Access is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CircularIndexUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.util.CircularIndexUtil_Package_References."=";
   subtype WeaponLayer_Access is org.allbinary.game.layer.weapon.WeaponLayer_Package_References.WeaponLayer_Access;
   function "=" (Left, Right : WeaponLayer_Access) return Boolean renames org.allbinary.game.layer.weapon.WeaponLayer_Package_References."=";
   subtype WeaponLayer_Access_Array is org.allbinary.game.layer.weapon.WeaponLayer_Package_References.WeaponLayer_Access_Array;
   function "=" (Left, Right : WeaponLayer_Access_Array) return Boolean renames org.allbinary.game.layer.weapon.WeaponLayer_Package_References."=";
   subtype WeaponLayer_Access_Array_Access is org.allbinary.game.layer.weapon.WeaponLayer_Package_References.WeaponLayer_Access_Array_Access;
   function "=" (Left, Right : WeaponLayer_Access_Array_Access) return Boolean renames org.allbinary.game.layer.weapon.WeaponLayer_Package_References."=";
   subtype WeaponLayer_Access_Array_Access_Array is org.allbinary.game.layer.weapon.WeaponLayer_Package_References.WeaponLayer_Access_Array_Access_Array;
   function "=" (Left, Right : WeaponLayer_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.weapon.WeaponLayer_Package_References."=";
   subtype WeaponLayer_Access_Array_Access_Array_Access is org.allbinary.game.layer.weapon.WeaponLayer_Package_References.WeaponLayer_Access_Array_Access_Array_Access;
   function "=" (Left, Right : WeaponLayer_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.weapon.WeaponLayer_Package_References."=";
   procedure Initialize_Fields (This : in out WeaponLayerArrayLayerCircularStaticPool'Class) is
   begin
      null;
      This.MAX := 5;
      This.circularIndexUtil := CircularIndexUtil_Package.createInstance (This.MAX);
      This.WEAPONLAYER_ARRAY := new WeaponLayer_Access_Array_Access_Array'(0 .. ((This.MAX) * (2)) - 1 => null);
      This.TWO_WEAPONLAYER_ARRAY := new WeaponLayer_Access_Array_Access_Array'(0 .. (This.MAX) - 1 => null);
      This.THREE_WEAPONLAYER_ARRAY := new WeaponLayer_Access_Array_Access_Array'(0 .. (This.MAX) - 1 => null);
   end Initialize_Fields;

   procedure Initialize (This : in out WeaponLayerArrayLayerCircularStaticPool'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return WeaponLayerArrayLayerCircularStaticPool_Access is
      This : constant WeaponLayerArrayLayerCircularStaticPool_Access := new WeaponLayerArrayLayerCircularStaticPool;
   begin
      WeaponLayerArrayLayerCircularStaticPool_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return WeaponLayerArrayLayerCircularStaticPool_Access is
   begin
        return WeaponLayerArrayLayerCircularStaticPool_Package.instance;
   end getInstance;

   procedure init (This : in out WeaponLayerArrayLayerCircularStaticPool) is
      index : Integer;
   begin
        for index in 0 .. (This.MAX) - 1 loop
            This.WEAPONLAYER_ARRAY (index) := new WeaponLayer_Access_Array'(0 .. (1) - 1 => null);
            This.TWO_WEAPONLAYER_ARRAY (index) := new WeaponLayer_Access_Array'(0 .. (2) - 1 => null);
            This.THREE_WEAPONLAYER_ARRAY (index) := new WeaponLayer_Access_Array'(0 .. (3) - 1 => null);
        end loop;
        This.WEAPONLAYER_ARRAY := This.WEAPONLAYER_ARRAY;
        This.TWO_WEAPONLAYER_ARRAY := This.TWO_WEAPONLAYER_ARRAY;
        This.THREE_WEAPONLAYER_ARRAY := This.THREE_WEAPONLAYER_ARRAY;
   end init;

   function getWeaponLayerArrays (This : in out WeaponLayerArrayLayerCircularStaticPool; size : Integer) return WeaponLayer_Access_Array_Access_Array_Access is
   begin
        if (size) = (1) then
            return This.WEAPONLAYER_ARRAY;
        elsif (size) = (2) then
            return This.TWO_WEAPONLAYER_ARRAY;
        elsif (size) = (3) then
            return This.THREE_WEAPONLAYER_ARRAY;
        end if;
        Java_Throw (Java_New_Exception ("RuntimeException"));
   end getWeaponLayerArrays;

   --  throws Exception
   function getInstanceArray (This : in out WeaponLayerArrayLayerCircularStaticPool; size : Integer) return WeaponLayer_Access_Array_Access is
      weaponLayerArray : WeaponLayer_Access_Array_Access;
   begin
        weaponLayerArray := WeaponLayerArrayLayerCircularStaticPool'Class (This).getWeaponLayerArrays (size) (This.circularIndexUtil.getIndex);
        declare Java_Result renames This.circularIndexUtil.next; pragma Unreferenced (Java_Result); begin null; end;
        return weaponLayerArray;
   end getInstanceArray;

   procedure getWeaponLayerArrays (This : in out WeaponLayerArrayLayerCircularStaticPool; size : Integer) is
      Java_Result : constant WeaponLayer_Access_Array_Access_Array_Access := WeaponLayerArrayLayerCircularStaticPool'Class (This).getWeaponLayerArrays (size => size);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getWeaponLayerArrays;

   procedure getInstanceArray (This : in out WeaponLayerArrayLayerCircularStaticPool; size : Integer) is
      Java_Result : constant WeaponLayer_Access_Array_Access := WeaponLayerArrayLayerCircularStaticPool'Class (This).getInstanceArray (size => size);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstanceArray;

begin
   null;
   instance := WeaponLayerArrayLayerCircularStaticPool_Package.Create;

end org.allbinary.game.layer.weapon.WeaponLayerArrayLayerCircularStaticPool_Package;


