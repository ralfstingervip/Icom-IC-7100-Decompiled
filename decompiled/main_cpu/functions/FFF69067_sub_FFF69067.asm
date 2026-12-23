; ============================================================================
; Function: sub_FFF69067
; Address:  0xFFF69067 - 0xFFF69080 (size=25 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF11030 (sub_FFF11030) [Code_Near_Call]
; ============================================================================

sub_FFF69067:
  ; XREF IN: 0xFFF6AE6F(Data_Offset)
  FFF69067  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF6906D  F84401            mov.b   #1, [r4]
  FFF69070  F81401            mov.b   #1, [r1]
  FFF69073  FB121990F6FF      mov.l   #loc_FFF69019, r1  ; XREF OUT: 0xFFF69019:loc_FFF69019
  FFF69079  05B77FFA          bsr.a   sub_FFF11030  ; XREF OUT: 0xFFF11030:sub_FFF11030
  FFF6907D  6651              mov.l   #5, r1
  FFF6907F  02                rts
