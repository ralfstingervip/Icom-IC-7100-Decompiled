; ============================================================================
; Function: sub_FFF1830A
; Address:  0xFFF1830A - 0xFFF1832D (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD1F (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF197E9 (sub_FFF197E9) [Code_Near_Jump]
; ============================================================================

sub_FFF1830A:
  ; XREF IN: 0xFFF1BD1F(Code_Near_Call)
  FFF1830A  7FB8              clrpsw  i
loc_FFF1830C:
  ; XREF IN: 0xFFF18311(Code_Near_Jump)
  FFF1830C  FD6A05            mvfc    psw, r5
  FFF1830F  7D05              btst    #10h, r5
  FFF18311  21FB              bne.b   loc_FFF1830C  ; XREF OUT: 0xFFF1830C:loc_FFF1830C
  FFF18313  FB423AAA0000      mov.l   #byte_AA3A, r4  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF18319  5845              movu.b  [r4], r5
  FFF1831B  64F5              and     #0Fh, r5
  FFF1831D  C345              mov.b   r5, [r4]
  FFF1831F  7FA8              setpsw  i
  FFF18321  FB423CAA0000      mov.l   #byte_AA3C, r4  ; XREF OUT: 0x0000AA3C:byte_AA3C
  FFF18327  F84400            mov.b   #0, [r4]
  FFF1832A  38BF14            bra.w   sub_FFF197E9  ; XREF OUT: 0xFFF197E9:sub_FFF197E9
