; ============================================================================
; Function: sub_FFF22AE5
; Address:  0xFFF22AE5 - 0xFFF22B0B (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF22A92 (sub_FFF22A0E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF22B57 (sub_FFF22B57) [Code_Near_Call]
; ============================================================================

sub_FFF22AE5:
  ; XREF IN: 0xFFF22A92(Code_Near_Call)
  FFF22AE5  FB4203D60000      mov.l   #byte_D603, r4  ; XREF OUT: 0x0000D603:byte_D603
  FFF22AEB  E014              mov.l   [r1], [r4]
  FFF22AED  EF41              mov.l   r4, r1
  FFF22AEF  396800            bsr.w   sub_FFF22B57  ; XREF OUT: 0xFFF22B57:sub_FFF22B57
  FFF22AF2  FB1207D60000      mov.l   #byte_D607, r1  ; XREF OUT: 0x0000D607:byte_D607
  FFF22AF8  6663              mov.l   #6, r3
  FFF22AFA  66F2              mov.l   #0Fh, r2
  FFF22AFC  7F88              sstr.b
  FFF22AFE  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22B04  F1550B            bset    #5, 0Bh[r5].b
  FFF22B07  3C5A00            mov.b   #0, 0Ah[r5]
  FFF22B0A  02                rts
