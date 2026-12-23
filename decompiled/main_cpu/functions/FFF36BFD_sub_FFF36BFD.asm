; ============================================================================
; Function: sub_FFF36BFD
; Address:  0xFFF36BFD - 0xFFF36C36 (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36BE2 (sub_FFF3698E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF36C36 (sub_FFF36C36) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Jump]
; ============================================================================

sub_FFF36BFD:
  ; XREF IN: 0xFFF36BE2(Code_Near_Call)
  FFF36BFD  FB42CFB10000      mov.l   #byte_B1CF, r4  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF36C03  F04D              bclr    #5, [r4].b
  FFF36C05  FB5224DA0000      mov.l   #byte_DA24, r5  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF36C0B  3C5200            mov.b   #0, 2[r5]
  FFF36C0E  392800            bsr.w   sub_FFF36C36  ; XREF OUT: 0xFFF36C36:sub_FFF36C36
  FFF36C11  FB42CFB10000      mov.l   #byte_B1CF, r4  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF36C17  F04E              bclr    #6, [r4].b
  FFF36C19  6101              cmp     #0, r1
  FFF36C1B  201A              beq.b   loc_FFF36C35  ; XREF OUT: 0xFFF36C35:loc_FFF36C35
  FFF36C1D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF36C23  594534            movu.b  34h[r4], r5
  FFF36C26  FD78C5C000        tst     #0C0h, r5
  FFF36C2B  12                beq.s   loc_FFF36C35  ; XREF OUT: 0xFFF36C35:loc_FFF36C35
  FFF36C2C  397CFC            bsr.w   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF36C2F  6621              mov.l   #2, r1
  FFF36C31  049FEFFC          bra.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF36C35:
  ; XREF IN: 0xFFF36C1B(Code_Near_Jump), 0xFFF36C2B(Code_Near_Jump)
  FFF36C35  02                rts
