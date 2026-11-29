--  Generated Code Do Not Modify


with android.content.Context_Package; use android.content.Context_Package;
with android.content.Context_Package_References;
with android.view.View_Package; use android.view.View_Package;
with android.view.View_Package_References;
with android.widget.Toast_Package; use android.widget.Toast_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.android.MakeToast_Package; use org.allbinary.android.MakeToast_Package;
with org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.logic.java.exception_Id.ExceptionUtil_Package;
with org.allbinary.logic.communication.log.Log_Package;
with org.allbinary.logic.communication.log.LogFormatUtil_Package;
with org.allbinary.android.MakeToast_Package;
with org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.time.TimeStampUtil_Package;

package body org.allbinary.android.ToastUtil_Package is

   package Toast_Package renames Standard.android.widget.Toast_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype Context_Access is android.content.Context_Package_References.Context_Access;
   function "=" (Left, Right : Context_Access) return Boolean renames android.content.Context_Package_References."=";
   subtype Context_Access_Array is android.content.Context_Package_References.Context_Access_Array;
   function "=" (Left, Right : Context_Access_Array) return Boolean renames android.content.Context_Package_References."=";
   subtype Context_Access_Array_Access is android.content.Context_Package_References.Context_Access_Array_Access;
   function "=" (Left, Right : Context_Access_Array_Access) return Boolean renames android.content.Context_Package_References."=";
   subtype Context_Access_Array_Access_Array is android.content.Context_Package_References.Context_Access_Array_Access_Array;
   function "=" (Left, Right : Context_Access_Array_Access_Array) return Boolean renames android.content.Context_Package_References."=";
   subtype Context_Access_Array_Access_Array_Access is android.content.Context_Package_References.Context_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Context_Access_Array_Access_Array_Access) return Boolean renames android.content.Context_Package_References."=";
   subtype View_Access is android.view.View_Package_References.View_Access;
   function "=" (Left, Right : View_Access) return Boolean renames android.view.View_Package_References."=";
   subtype View_Access_Array is android.view.View_Package_References.View_Access_Array;
   function "=" (Left, Right : View_Access_Array) return Boolean renames android.view.View_Package_References."=";
   subtype View_Access_Array_Access is android.view.View_Package_References.View_Access_Array_Access;
   function "=" (Left, Right : View_Access_Array_Access) return Boolean renames android.view.View_Package_References."=";
   subtype View_Access_Array_Access_Array is android.view.View_Package_References.View_Access_Array_Access_Array;
   function "=" (Left, Right : View_Access_Array_Access_Array) return Boolean renames android.view.View_Package_References."=";
   subtype View_Access_Array_Access_Array_Access is android.view.View_Package_References.View_Access_Array_Access_Array_Access;
   function "=" (Left, Right : View_Access_Array_Access_Array_Access) return Boolean renames android.view.View_Package_References."=";
   subtype LogUtil_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access;
   function "=" (Left, Right : LogUtil_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   procedure Initialize_Fields (This : in out ToastUtil'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
   end Initialize_Fields;

   procedure Initialize (This : in out ToastUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return ToastUtil_Access is
      This : constant ToastUtil_Access := new ToastUtil;
   begin
      ToastUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return ToastUtil_Access is
   begin
        return ToastUtil_Package.instance;
   end getInstance;

   procedure makeToast (This : in out ToastUtil; view_Param : access View_Package.View'Class; context_Param : access Context_Package.Context'Class; message : Unbounded_String; time : Integer) is
      view : constant View_Access := View_Access (view_Param);
      context : constant Context_Access := Context_Access (context_Param);
   begin
        view.post (MakeToast_Package.Create (context, message, time));
   end makeToast;

begin
   null;
   instance := ToastUtil_Package.Create;

end org.allbinary.android.ToastUtil_Package;


with android.content.Context_Package; use android.content.Context_Package;
with android.content.Context_Package_References;
with android.view.View_Package; use android.view.View_Package;
with android.view.View_Package_References;
with android.widget.Toast_Package; use android.widget.Toast_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.android.ToastUtil_Package; use org.allbinary.android.ToastUtil_Package;
with org.allbinary.android.ToastUtil_Package_References;
with org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.logic.java.exception_Id.ExceptionUtil_Package;
with org.allbinary.logic.communication.log.Log_Package;
with org.allbinary.logic.communication.log.LogFormatUtil_Package;
with org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.time.TimeStampUtil_Package;
with org.allbinary.android.ToastUtil_Package;

package body org.allbinary.android.MakeToast_Package is

   package Toast_Package renames Standard.android.widget.Toast_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype Context_Access is android.content.Context_Package_References.Context_Access;
   function "=" (Left, Right : Context_Access) return Boolean renames android.content.Context_Package_References."=";
   subtype Context_Access_Array is android.content.Context_Package_References.Context_Access_Array;
   function "=" (Left, Right : Context_Access_Array) return Boolean renames android.content.Context_Package_References."=";
   subtype Context_Access_Array_Access is android.content.Context_Package_References.Context_Access_Array_Access;
   function "=" (Left, Right : Context_Access_Array_Access) return Boolean renames android.content.Context_Package_References."=";
   subtype Context_Access_Array_Access_Array is android.content.Context_Package_References.Context_Access_Array_Access_Array;
   function "=" (Left, Right : Context_Access_Array_Access_Array) return Boolean renames android.content.Context_Package_References."=";
   subtype Context_Access_Array_Access_Array_Access is android.content.Context_Package_References.Context_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Context_Access_Array_Access_Array_Access) return Boolean renames android.content.Context_Package_References."=";
   subtype View_Access is android.view.View_Package_References.View_Access;
   function "=" (Left, Right : View_Access) return Boolean renames android.view.View_Package_References."=";
   subtype View_Access_Array is android.view.View_Package_References.View_Access_Array;
   function "=" (Left, Right : View_Access_Array) return Boolean renames android.view.View_Package_References."=";
   subtype View_Access_Array_Access is android.view.View_Package_References.View_Access_Array_Access;
   function "=" (Left, Right : View_Access_Array_Access) return Boolean renames android.view.View_Package_References."=";
   subtype View_Access_Array_Access_Array is android.view.View_Package_References.View_Access_Array_Access_Array;
   function "=" (Left, Right : View_Access_Array_Access_Array) return Boolean renames android.view.View_Package_References."=";
   subtype View_Access_Array_Access_Array_Access is android.view.View_Package_References.View_Access_Array_Access_Array_Access;
   function "=" (Left, Right : View_Access_Array_Access_Array_Access) return Boolean renames android.view.View_Package_References."=";
   subtype LogUtil_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access;
   function "=" (Left, Right : LogUtil_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype ToastUtil_Access is org.allbinary.android.ToastUtil_Package_References.ToastUtil_Access;
   function "=" (Left, Right : ToastUtil_Access) return Boolean renames org.allbinary.android.ToastUtil_Package_References."=";
   subtype ToastUtil_Access_Array is org.allbinary.android.ToastUtil_Package_References.ToastUtil_Access_Array;
   function "=" (Left, Right : ToastUtil_Access_Array) return Boolean renames org.allbinary.android.ToastUtil_Package_References."=";
   subtype ToastUtil_Access_Array_Access is org.allbinary.android.ToastUtil_Package_References.ToastUtil_Access_Array_Access;
   function "=" (Left, Right : ToastUtil_Access_Array_Access) return Boolean renames org.allbinary.android.ToastUtil_Package_References."=";
   subtype ToastUtil_Access_Array_Access_Array is org.allbinary.android.ToastUtil_Package_References.ToastUtil_Access_Array_Access_Array;
   function "=" (Left, Right : ToastUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.android.ToastUtil_Package_References."=";
   subtype ToastUtil_Access_Array_Access_Array_Access is org.allbinary.android.ToastUtil_Package_References.ToastUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ToastUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.android.ToastUtil_Package_References."=";
   procedure Initialize_Fields (This : in out MakeToast'Class) is
   begin
      null;
      
      
      
   end Initialize_Fields;

    
   procedure Initialize (This : in out MakeToast'Class; context_Param : access Context_Package.Context'Class; string_Id : Unbounded_String; time : Integer) is
      context : constant Context_Access := Context_Access (context_Param);
   begin
      Initialize_Fields (This);
            This.context := context;
            This.string_Id := string_Id;
            This.time := time;
   end Initialize;

   function Create (context_Param : access Context_Package.Context'Class; string_Id : Unbounded_String; time : Integer) return MakeToast_Access is
      This : constant MakeToast_Access := new MakeToast;
   begin
      MakeToast_Package.Initialize (This.all, context_Param, string_Id, time);
      return This;
   end Create;
    
   procedure run (This : in out MakeToast) is
      logUtil : LogUtil_Access;
      commonStrings : CommonStrings_Access;
   begin
            logUtil := LogUtil_Package.getInstance;
            begin
                Toast_Package.makeText (This.context, This.string_Id, This.time).show;
            exception
                when Java_Occurrence : others =>
                    declare
                        e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                    begin
                commonStrings := CommonStrings_Package.getInstance;
                logUtil.put (commonStrings.EXCEPTION_Id, MakeToast_Access'(This'Unchecked_Access), commonStrings.RUN, e);
                    end;
            end;
   end run;

end org.allbinary.android.MakeToast_Package;


