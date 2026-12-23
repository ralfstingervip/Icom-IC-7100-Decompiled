; ============================================================================
; Function: sub_FFF37E22
; Address:  0xFFF37E22 - 0xFFF37E44 (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF437C5 (sub_FFF437C5) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF37E22:
  ; XREF IN: 0xFFF801A0(Data_Offset)
  FFF37E22  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37E28  B0CD              movu.b  3[r4], r5
  FFF37E2A  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF37E30  CB45B405          mov.b   r5, 5B4h[r4]
  FFF37E34  0591B900          bsr.a   sub_FFF437C5  ; XREF OUT: 0xFFF437C5:sub_FFF437C5
  FFF37E38  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF37E3E  391EF7            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF37E41  6641              mov.l   #4, r1
  FFF37E43  02                rts
