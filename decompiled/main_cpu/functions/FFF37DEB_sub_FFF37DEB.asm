; ============================================================================
; Function: sub_FFF37DEB
; Address:  0xFFF37DEB - 0xFFF37E14 (size=41 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF37DEB:
  ; XREF IN: 0xFFF80170(Data_Offset)
  FFF37DEB  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37DF1  B0CD              movu.b  3[r4], r5
  FFF37DF3  6135              cmp     #3, r5
  FFF37DF5  2A0D              bgt.b   loc_FFF37E02  ; XREF OUT: 0xFFF37E02:loc_FFF37E02
  FFF37DF7  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF37DFD  CB45E101          mov.b   r5, 1E1h[r4]
  FFF37E01  0F                bra.s   loc_FFF37E08  ; XREF OUT: 0xFFF37E08:loc_FFF37E08
loc_FFF37E02:
  ; XREF IN: 0xFFF37DF5(Code_Near_Jump)
  FFF37E02  6681              mov.l   #8, r1
  FFF37E04  05E94200          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF37E08:
  ; XREF IN: 0xFFF37E01(Code_Near_Jump)
  FFF37E08  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF37E0E  394EF7            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF37E11  6641              mov.l   #4, r1
  FFF37E13  02                rts
