; ============================================================================
; Function: sub_FFF37E8A
; Address:  0xFFF37E8A - 0xFFF37EA8 (size=30 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF37E8A:
  ; XREF IN: 0xFFF801D0(Data_Offset), 0xFFF80200(Data_Offset)
  FFF37E8A  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37E90  B0CD              movu.b  3[r4], r5
  FFF37E92  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF37E98  CB455D01          mov.b   r5, 15Dh[r4]
  FFF37E9C  FB12877EF3FF      mov.l   #sub_FFF37E87, r1  ; XREF OUT: 0xFFF37E87:sub_FFF37E87
  FFF37EA2  39BAF6            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF37EA5  6641              mov.l   #4, r1
  FFF37EA7  02                rts
