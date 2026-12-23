; ============================================================================
; Function: sub_FFF4BC2D
; Address:  0xFFF4BC2D - 0xFFF4BC42 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF57EC5 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF57F0D (sub_FFF57EA9) [Code_Near_Call]
; ============================================================================

sub_FFF4BC2D:
  ; XREF IN: 0xFFF57EC5(Code_Near_Call), 0xFFF57F0D(Code_Near_Call)
  FFF4BC2D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4BC33  B94D              movu.w  0Ah[r4], r5
  FFF4BC35  6601              mov.l   #0, r1
  FFF4BC37  75558B            cmp     #-75h, r5
  FFF4BC3A  15                beq.s   loc_FFF4BC3F  ; XREF OUT: 0xFFF4BC3F:loc_FFF4BC3F
  FFF4BC3B  75558C            cmp     #-74h, r5
  FFF4BC3E  1B                bne.s   loc_FFF4BC41  ; XREF OUT: 0xFFF4BC41:loc_FFF4BC41
loc_FFF4BC3F:
  ; XREF IN: 0xFFF4BC3A(Code_Near_Jump)
  FFF4BC3F  6611              mov.l   #1, r1
loc_FFF4BC41:
  ; XREF IN: 0xFFF4BC3E(Code_Near_Jump)
  FFF4BC41  02                rts
