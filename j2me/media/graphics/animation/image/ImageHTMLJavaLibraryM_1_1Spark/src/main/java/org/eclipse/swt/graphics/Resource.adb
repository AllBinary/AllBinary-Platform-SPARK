--  Generated Code Do Not Modify

package org.eclipse.swt.graphics.Resource_SPARK with SPARK_Mode => On is
   procedure isDisposed_SPARK (Java_Result : out Boolean);
end org.eclipse.swt.graphics.Resource_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.eclipse.swt.graphics.Resource_SPARK with SPARK_Mode => On is

   procedure isDisposed_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isDisposed_SPARK;

end org.eclipse.swt.graphics.Resource_SPARK;

with org.eclipse.swt.graphics.Resource_SPARK;


package body org.eclipse.swt.graphics.Resource_Package is

   procedure Initialize_Fields (This : in out Resource'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out Resource'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return Resource_Access is
      This : constant Resource_Access := new Resource;
   begin
      Resource_Package.Initialize (This.all);
      return This;
   end Create;


   procedure dispose (This : in out Resource) is
   begin
        null;
   end dispose;

   function isDisposed (This : in out Resource) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.eclipse.swt.graphics.Resource_SPARK.isDisposed_SPARK (Java_Result);
        return Java_Result;
   end isDisposed;

end org.eclipse.swt.graphics.Resource_Package;


