; ============================================================================
; Function: sub_FFF20E3D
; Address:  0xFFF20E3D - 0xFFF20E56 (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF20E3D:
  ; XREF IN: 0xFFF20D92(Data_Offset)
  FFF20E3D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20E43  B94D              movu.w  0Ah[r4], r5
  FFF20E45  61B5              cmp     #0Bh, r5
  FFF20E47  1E                bne.s   loc_FFF20E4D  ; XREF OUT: 0xFFF20E4D:loc_FFF20E4D
  FFF20E48  0527B101          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF20E4C  0F                bra.s   loc_FFF20E53  ; XREF OUT: 0xFFF20E53:loc_FFF20E53
loc_FFF20E4D:
  ; XREF IN: 0xFFF20E47(Code_Near_Jump)
  FFF20E4D  66B1              mov.l   #0Bh, r1
  FFF20E4F  059EB201          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF20E53:
  ; XREF IN: 0xFFF20E4C(Code_Near_Jump)
  FFF20E53  6641              mov.l   #4, r1
  FFF20E55  02                rts
