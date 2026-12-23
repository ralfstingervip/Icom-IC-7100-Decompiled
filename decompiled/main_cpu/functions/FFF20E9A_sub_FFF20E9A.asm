; ============================================================================
; Function: sub_FFF20E9A
; Address:  0xFFF20E9A - 0xFFF20EC8 (size=46 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF20E9A:
  ; XREF IN: 0xFFF7F3FC(Data_Offset)
  FFF20E9A  3943C8            bsr.w   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF20E9D  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF20EA3  5834              movu.b  [r3], r4
  FFF20EA5  FB5277C10000      mov.l   #byte_C177, r5  ; XREF OUT: 0x0000C177:byte_C177
  FFF20EAB  FE0154            mov.b   r4, [r1, r5]
  FFF20EAE  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF20EB4  F054              bset    #4, [r5].b
  FFF20EB6  6602              mov.l   #0, r2
  FFF20EB8  FB12C80EF2FF      mov.l   #sub_FFF20EC8, r1  ; XREF OUT: 0xFFF20EC8:sub_FFF20EC8
  FFF20EBE  6624              mov.l   #2, r4
  FFF20EC0  EF23              mov.l   r2, r3
  FFF20EC2  398EDD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF20EC5  6611              mov.l   #1, r1
  FFF20EC7  02                rts
