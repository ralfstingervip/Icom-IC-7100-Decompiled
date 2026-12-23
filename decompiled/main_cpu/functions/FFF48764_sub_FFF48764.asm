; ============================================================================
; Function: sub_FFF48764
; Address:  0xFFF48764 - 0xFFF4877B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF544ED (sub_FFF544D3) [Code_Near_Call]
; ============================================================================

sub_FFF48764:
  ; XREF IN: 0xFFF544ED(Code_Near_Call)
  FFF48764  6605              mov.l   #0, r5
  FFF48766  FB4227DD0000      mov.l   #byte_DD27, r4  ; XREF OUT: 0x0000DD27:byte_DD27
  FFF4876C  C345              mov.b   r5, [r4]
  FFF4876E  804D              mov.b   r5, 1[r4]
  FFF48770  FB4229DD0000      mov.l   #byte_DD29, r4  ; XREF OUT: 0x0000DD29:byte_DD29
  FFF48776  804D              mov.b   r5, 1[r4]
  FFF48778  C345              mov.b   r5, [r4]
  FFF4877A  02                rts
