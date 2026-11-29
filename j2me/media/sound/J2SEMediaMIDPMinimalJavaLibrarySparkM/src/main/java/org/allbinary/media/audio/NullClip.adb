-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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

package org.allbinary.media.audio.NullClip_SPARK with SPARK_Mode => On is
   procedure getFrameLength_SPARK (Java_Result : out Integer);
   procedure getMicrosecondLength_SPARK (Java_Result : out Long_Long_Integer);
   procedure isRunning_SPARK (Java_Result : out Boolean);
   procedure isActive_SPARK (Java_Result : out Boolean);
   procedure getBufferSize_SPARK (Java_Result : out Integer);
   procedure available_SPARK (Java_Result : out Integer);
   procedure getFramePosition_SPARK (Java_Result : out Integer);
   procedure getLongFramePosition_SPARK (Java_Result : out Long_Long_Integer);
   procedure getMicrosecondPosition_SPARK (Java_Result : out Long_Long_Integer);
   procedure getLevel_SPARK (Java_Result : out Float);
   procedure isOpen_SPARK (Java_Result : out Boolean);
end org.allbinary.media.audio.NullClip_SPARK;

with AllBinary_Java; use AllBinary_Java;
package body org.allbinary.media.audio.NullClip_SPARK with SPARK_Mode => On is

   procedure getFrameLength_SPARK (Java_Result : out Integer) is
   begin
        Java_Result := 0;
        return;
   end getFrameLength_SPARK;

   procedure getMicrosecondLength_SPARK (Java_Result : out Long_Long_Integer) is
   begin
        Java_Result := 0;
        return;
   end getMicrosecondLength_SPARK;

   procedure isRunning_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isRunning_SPARK;

   procedure isActive_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isActive_SPARK;

   procedure getBufferSize_SPARK (Java_Result : out Integer) is
   begin
        Java_Result := 0;
        return;
   end getBufferSize_SPARK;

   procedure available_SPARK (Java_Result : out Integer) is
   begin
        Java_Result := 0;
        return;
   end available_SPARK;

   procedure getFramePosition_SPARK (Java_Result : out Integer) is
   begin
        Java_Result := 0;
        return;
   end getFramePosition_SPARK;

   procedure getLongFramePosition_SPARK (Java_Result : out Long_Long_Integer) is
   begin
        Java_Result := 0;
        return;
   end getLongFramePosition_SPARK;

   procedure getMicrosecondPosition_SPARK (Java_Result : out Long_Long_Integer) is
   begin
        Java_Result := 0;
        return;
   end getMicrosecondPosition_SPARK;

   procedure getLevel_SPARK (Java_Result : out Float) is
   begin
        Java_Result := 0.0;
        return;
   end getLevel_SPARK;

   procedure isOpen_SPARK (Java_Result : out Boolean) is
   begin
        Java_Result := False;
        return;
   end isOpen_SPARK;

end org.allbinary.media.audio.NullClip_SPARK;

with org.allbinary.media.audio.NullClip_SPARK;

with org.allbinary.media.audio.NullJ2SEControl_Package; use org.allbinary.media.audio.NullJ2SEControl_Package;
with org.allbinary.media.audio.NullJ2SEControl_Package_References;
with org.allbinary.media.audio.NullAudioFormat_Package; use org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullJ2SEControl_Package;

package body org.allbinary.media.audio.NullClip_Package is

   subtype NullJ2SEControl_Access is org.allbinary.media.audio.NullJ2SEControl_Package_References.NullJ2SEControl_Access;
   function "=" (Left, Right : NullJ2SEControl_Access) return Boolean renames org.allbinary.media.audio.NullJ2SEControl_Package_References."=";
   subtype NullJ2SEControl_Access_Array is org.allbinary.media.audio.NullJ2SEControl_Package_References.NullJ2SEControl_Access_Array;
   function "=" (Left, Right : NullJ2SEControl_Access_Array) return Boolean renames org.allbinary.media.audio.NullJ2SEControl_Package_References."=";
   subtype NullJ2SEControl_Access_Array_Access is org.allbinary.media.audio.NullJ2SEControl_Package_References.NullJ2SEControl_Access_Array_Access;
   function "=" (Left, Right : NullJ2SEControl_Access_Array_Access) return Boolean renames org.allbinary.media.audio.NullJ2SEControl_Package_References."=";
   subtype NullJ2SEControl_Access_Array_Access_Array is org.allbinary.media.audio.NullJ2SEControl_Package_References.NullJ2SEControl_Access_Array_Access_Array;
   function "=" (Left, Right : NullJ2SEControl_Access_Array_Access_Array) return Boolean renames org.allbinary.media.audio.NullJ2SEControl_Package_References."=";
   subtype NullJ2SEControl_Access_Array_Access_Array_Access is org.allbinary.media.audio.NullJ2SEControl_Package_References.NullJ2SEControl_Access_Array_Access_Array_Access;
   function "=" (Left, Right : NullJ2SEControl_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.media.audio.NullJ2SEControl_Package_References."=";
   procedure Initialize_Fields (This : in out NullClip'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NullClip'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NullClip_Access is
      This : constant NullClip_Access := new NullClip;
   begin
      NullClip_Package.Initialize (This.all);
      return This;
   end Create;


   --  throws LineUnavailableException
   procedure open (This : in out NullClip; format_Param : access AudioFormat_Package.AudioFormat'Class; data : Short_Short_Integer_Array_Access; offset : Integer; bufferSize : Integer) is
      format : constant AudioFormat_Access := AudioFormat_Access (format_Param);
   begin
        null;
   end open;

   --  throws LineUnavailableException, IOException
   procedure open (This : in out NullClip; stream_Param : access AudioInputStream_Package.AudioInputStream'Class) is
      stream : constant AudioInputStream_Access := AudioInputStream_Access (stream_Param);
   begin
        null;
   end open;

   function getFrameLength (This : in out NullClip) return Integer is
      Java_Result : Integer;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.getFrameLength_SPARK (Java_Result);
        return Java_Result;
   end getFrameLength;

   function getMicrosecondLength (This : in out NullClip) return Long_Long_Integer is
      Java_Result : Long_Long_Integer;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.getMicrosecondLength_SPARK (Java_Result);
        return Java_Result;
   end getMicrosecondLength;

   procedure setFramePosition (This : in out NullClip; frames : Integer) is
   begin
        null;
   end setFramePosition;

   procedure setMicrosecondPosition (This : in out NullClip; microseconds : Long_Long_Integer) is
   begin
        null;
   end setMicrosecondPosition;

   procedure setLoopPoints (This : in out NullClip; start : Integer; end_Id : Integer) is
   begin
        null;
   end setLoopPoints;

   procedure loop_Id (This : in out NullClip; count : Integer) is
   begin
        null;
   end loop_Id;

   procedure drain (This : in out NullClip) is
   begin
        null;
   end drain;

   procedure flush (This : in out NullClip) is
   begin
        null;
   end flush;

   procedure start (This : in out NullClip) is
   begin
        null;
   end start;

   procedure stop (This : in out NullClip) is
   begin
        null;
   end stop;

   function isRunning (This : in out NullClip) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.isRunning_SPARK (Java_Result);
        return Java_Result;
   end isRunning;

   function isActive (This : in out NullClip) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.isActive_SPARK (Java_Result);
        return Java_Result;
   end isActive;

   function getFormat (This : in out NullClip) return AudioFormat_Access is
   begin
        return AudioFormat_Access (NullAudioFormat_Package.NULL_AUDIO_FORMAT);
   end getFormat;

   function getBufferSize (This : in out NullClip) return Integer is
      Java_Result : Integer;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.getBufferSize_SPARK (Java_Result);
        return Java_Result;
   end getBufferSize;

   function available (This : in out NullClip) return Integer is
      Java_Result : Integer;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.available_SPARK (Java_Result);
        return Java_Result;
   end available;

   function getFramePosition (This : in out NullClip) return Integer is
      Java_Result : Integer;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.getFramePosition_SPARK (Java_Result);
        return Java_Result;
   end getFramePosition;

   function getLongFramePosition (This : in out NullClip) return Long_Long_Integer is
      Java_Result : Long_Long_Integer;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.getLongFramePosition_SPARK (Java_Result);
        return Java_Result;
   end getLongFramePosition;

   function getMicrosecondPosition (This : in out NullClip) return Long_Long_Integer is
      Java_Result : Long_Long_Integer;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.getMicrosecondPosition_SPARK (Java_Result);
        return Java_Result;
   end getMicrosecondPosition;

   function getLevel (This : in out NullClip) return Float is
      Java_Result : Float;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.getLevel_SPARK (Java_Result);
        return Java_Result;
   end getLevel;

   function getLineInfo (This : in out NullClip) return Info_Access is
   begin
        return Info_Package.Create (Java_Object'Class (This)'Tag, NullAudioFormat_Package.NULL_AUDIO_FORMAT);
   end getLineInfo;

   --  throws LineUnavailableException
   procedure open (This : in out NullClip) is
   begin
        null;
   end open;

   procedure close (This : in out NullClip) is
   begin
        null;
   end close;

   function isOpen (This : in out NullClip) return Boolean is
      Java_Result : Boolean;
   begin
        Standard.org.allbinary.media.audio.NullClip_SPARK.isOpen_SPARK (Java_Result);
        return Java_Result;
   end isOpen;

   function getControls (This : in out NullClip) return Control_Access_Array_Access is
   begin
        return new Control_Access_Array'(0 .. (0) - 1 => null);
   end getControls;

   function isControlSupported (This : in out NullClip; control_Param : access Type_Package.Type'Class) return Boolean is
      control : constant Type_Access := Type_Access (control_Param);
   begin
        return False;
   end isControlSupported;

   function getControl (This : in out NullClip; control_Param : access Type_Package.Type'Class) return Control_Access is
      control : constant Type_Access := Type_Access (control_Param);
   begin
        return Control_Access (NullClip_Package.NULL_CONTROL);
   end getControl;

   procedure addLineListener (This : in out NullClip; listener_Param : access LineListener_Package.LineListener'Class) is
      listener : constant LineListener_Access := LineListener_Access (listener_Param);
   begin
        null;
   end addLineListener;

   procedure removeLineListener (This : in out NullClip; listener_Param : access LineListener_Package.LineListener'Class) is
      listener : constant LineListener_Access := LineListener_Access (listener_Param);
   begin
        null;
   end removeLineListener;

   procedure isControlSupported (This : in out NullClip; control_Param : access Type_Package.Type'Class) is
      Java_Result : constant Boolean := NullClip'Class (This).isControlSupported (control_Param => control_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isControlSupported;

   procedure getControl (This : in out NullClip; control_Param : access Type_Package.Type'Class) is
      Java_Result : constant Control_Access := NullClip'Class (This).getControl (control_Param => control_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getControl;

begin
   null;
   NULL_CONTROL := NullJ2SEControl_Package.Create (BooleanControl_Package.Type_Id.MUTE);

end org.allbinary.media.audio.NullClip_Package;


