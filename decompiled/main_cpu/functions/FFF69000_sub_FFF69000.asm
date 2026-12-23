; ============================================================================
; Function: sub_FFF69000
; Address:  0xFFF69000 - 0xFFF69019 (size=25 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF11030 (sub_FFF11030) [Code_Near_Call]
; ============================================================================

sub_FFF69000:
  ; XREF IN: 0xFFF6AE52(Data_Offset)
  FFF69000  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF69006  F84401            mov.b   #1, [r4]
  FFF69009  F81401            mov.b   #1, [r1]
  FFF6900C  FB12ED8FF6FF      mov.l   #loc_FFF68FED, r1  ; XREF OUT: 0xFFF68FED:loc_FFF68FED
  FFF69012  051E80FA          bsr.a   sub_FFF11030  ; XREF OUT: 0xFFF11030:sub_FFF11030
  FFF69016  6651              mov.l   #5, r1
  FFF69018  02                rts
