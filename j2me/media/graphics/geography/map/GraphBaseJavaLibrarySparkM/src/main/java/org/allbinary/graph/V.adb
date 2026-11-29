--  Generated Code Do Not Modify

package org.allbinary.graph.V_SPARK with SPARK_Mode => On is
   procedure getId_SPARK (Java_Result : out Integer);
end org.allbinary.graph.V_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.graph.V_SPARK with SPARK_Mode => On is

   procedure getId_SPARK (Java_Result : out Integer) is
   begin
        Java_Result := 0;
        return;
   end getId_SPARK;

end org.allbinary.graph.V_SPARK;

with org.allbinary.graph.V_SPARK;


package body org.allbinary.graph.V_Package is

   procedure Initialize_Fields (This : in out V'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out V'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return V_Access is
      This : constant V_Access := new V;
   begin
      V_Package.Initialize (This.all);
      return This;
   end Create;


   function getId (This : in out V) return Integer is
      Java_Result : Integer;
   begin
        Standard.org.allbinary.graph.V_SPARK.getId_SPARK (Java_Result);
        return Java_Result;
   end getId;

end org.allbinary.graph.V_Package;


