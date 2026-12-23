; ============================================================================
; Function: sub_FFF1F0CD
; Address:  0xFFF1F0CD - 0xFFF1F0E6 (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1F0CD:
  ; XREF IN: 0xFFF1F07D(Data_Offset)
  FFF1F0CD  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F0D3  B94D              movu.w  0Ah[r4], r5
  FFF1F0D5  61A5              cmp     #0Ah, r5
  FFF1F0D7  1E                bne.s   loc_FFF1F0DD  ; XREF OUT: 0xFFF1F0DD:loc_FFF1F0DD
  FFF1F0D8  0597CE01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF1F0DC  0F                bra.s   loc_FFF1F0E3  ; XREF OUT: 0xFFF1F0E3:loc_FFF1F0E3
loc_FFF1F0DD:
  ; XREF IN: 0xFFF1F0D7(Code_Near_Jump)
  FFF1F0DD  66A1              mov.l   #0Ah, r1
  FFF1F0DF  050ED001          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF1F0E3:
  ; XREF IN: 0xFFF1F0DC(Code_Near_Jump)
  FFF1F0E3  6641              mov.l   #4, r1
  FFF1F0E5  02                rts
