; ============================================================================
; Function: sub_FFF3DBB2
; Address:  0xFFF3DBB2 - 0xFFF3DBD5 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D504 (sub_FFF3D4AC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3DA3B (sub_FFF3DA3B) [Code_Near_Call]
;   -> 0xFFF3DA51 (sub_FFF3DA51) [Code_Near_Call]
; ============================================================================

sub_FFF3DBB2:
  ; XREF IN: 0xFFF3D504(Code_Near_Call)
  FFF3DBB2  7EA6              push.l  r6
  FFF3DBB4  3987FE            bsr.w   sub_FFF3DA3B  ; XREF OUT: 0xFFF3DA3B:sub_FFF3DA3B
  FFF3DBB7  6606              mov.l   #0, r6
  FFF3DBB9  6101              cmp     #0, r1
  FFF3DBBB  18                bne.s   loc_FFF3DBC3  ; XREF OUT: 0xFFF3DBC3:loc_FFF3DBC3
  FFF3DBBC  3995FE            bsr.w   sub_FFF3DA51  ; XREF OUT: 0xFFF3DA51:sub_FFF3DA51
  FFF3DBBF  6101              cmp     #0, r1
  FFF3DBC1  200F              beq.b   loc_FFF3DBD0  ; XREF OUT: 0xFFF3DBD0:loc_FFF3DBD0
loc_FFF3DBC3:
  ; XREF IN: 0xFFF3DBBB(Code_Near_Jump)
  FFF3DBC3  FB423ED90000      mov.l   #byte_D93E, r4  ; XREF OUT: 0x0000D93E:byte_D93E
  FFF3DBC9  5845              movu.b  [r4], r5
  FFF3DBCB  6105              cmp     #0, r5
  FFF3DBCD  13                beq.s   loc_FFF3DBD0  ; XREF OUT: 0xFFF3DBD0:loc_FFF3DBD0
  FFF3DBCE  6616              mov.l   #1, r6
loc_FFF3DBD0:
  ; XREF IN: 0xFFF3DBC1(Code_Near_Jump), 0xFFF3DBCD(Code_Near_Jump)
  FFF3DBD0  EF61              mov.l   r6, r1
  FFF3DBD2  3F6601            rtsd    #4, r6-r6
