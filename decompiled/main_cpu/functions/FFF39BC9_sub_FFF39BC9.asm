; ============================================================================
; Function: sub_FFF39BC9
; Address:  0xFFF39BC9 - 0xFFF39BE4 (size=27 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF39D9D (sub_FFF39D9D) [Code_Near_Call]
; ============================================================================

sub_FFF39BC9:
  ; XREF IN: 0xFFF39B7C(Data_Offset)
  FFF39BC9  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39BCF  B94D              movu.w  0Ah[r4], r5
  FFF39BD1  755517            cmp     #17h, r5
  FFF39BD4  1D                bne.s   loc_FFF39BD9  ; XREF OUT: 0xFFF39BD9:loc_FFF39BD9
  FFF39BD5  059A2300          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF39BD9:
  ; XREF IN: 0xFFF39BD4(Code_Near_Jump)
  FFF39BD9  6611              mov.l   #1, r1
  FFF39BDB  39C201            bsr.w   sub_FFF39D9D  ; XREF OUT: 0xFFF39D9D:sub_FFF39D9D
  FFF39BDE  6111              cmp     #1, r1
  FFF39BE0  1B                bne.s   loc_FFF39BE3  ; XREF OUT: 0xFFF39BE3:loc_FFF39BE3
  FFF39BE1  6601              mov.l   #0, r1
loc_FFF39BE3:
  ; XREF IN: 0xFFF39BE0(Code_Near_Jump)
  FFF39BE3  02                rts
